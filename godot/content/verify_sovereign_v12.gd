# AI-use disclosure: Codex authored visible-core collision and multi-phase final-encounter regression checks.
extends SceneTree
var game
var checks:int=0
var failures:Array[String]=[]
func _initialize()->void:call_deferred("run")
func check(value:bool,why:String)->void:
    checks+=1
    if not value:failures.append(why);push_error(why)
func fixture(index:int=7,stance:int=1)->void:
    game.life=index;game.fight_index=index;game._reset_bodies();game.mode="fight";game.phase=stance
    game.boss.x=520.0;game.boss.y=56.0 if stance==2 else 0.0;game.boss.hp=700;game.boss.invuln=0;game.boss.transition=0;game.boss.guarding=false
    game.enemy.x=460.0;game.enemy.state="wait";game.enemy.decision=100;game.enemy.ability_cd=100;game.enemy.mobility_cd=100
func hazard(bottom:float,height:float,x:float=520,width:float=80,low:bool=false)->Dictionary:
    return {"x":x,"y":bottom,"width":width,"height":height,"low":low}
func projectile_at(screen:Vector2,radius:float=8,low:bool=false)->bool:
    var hp:float=game.boss.hp
    game._projectile(Vector2(screen.x,game.FLOOR-screen.y),Vector2.ZERO,radius,low,10,false,0)
    game._projectile_step(0.001)
    game._clear_effects()
    return game.boss.hp<hp
func geometry_cases()->void:
    fixture()
    var ground:Rect2=game._boss_hurtbox()
    check(ground.is_equal_approx(Rect2(494,game.FLOOR-142,52,138)),"The standing king's persistent core matches the authored body, excluding crown, cape and sword.")
    check(game._boss_overlaps_hazard(hazard(0,45,520,80,true)),"A real low lane overlaps the standing lower body.")
    check(not game._boss_overlaps_hazard(hazard(180,38)),"A grounded king stays visibly below the retuned high beam.")
    check(not game._boss_overlaps_hazard(hazard(0,300,100,80)),"A distant tall hazard cannot hit through horizontal separation.")
    fixture(7,2)
    var air:Rect2=game._boss_hurtbox()
    check(air.is_equal_approx(Rect2(492,game.FLOOR-56-166,56,154)),"The hovering king's full visible core reaches logical68..222 rather than legacy foot+85.")
    check(game._boss_overlaps_hazard(hazard(180,38)),"The high beam intersects the actual hovering upper torso.")
    check(not game._boss_overlaps_hazard(hazard(0,45,520,80,true)),"The low lane passes below the visible hovering core.")
    check(game._boss_overlaps_hazard(hazard(0,130)),"A sufficiently tall ground slam reaches the hanging lower body.")
    var before:float=game.boss.hp
    if game._boss_overlaps_hazard(hazard(0,130,520,80,true)):game._hurt_boss(10,true,{})
    check(game.boss.hp<before,"Accepted body contact is not discarded by a second legacy foot-height low-attack immunity.")
    game.king.who="ascended"
    for motion in ["idle","sovereign_combo_0","sovereign_combo_2","sovereign_throw","sovereign_reap","sovereign_nova"]:
        game.king.pose(motion,2,-1,172)
        check(game._boss_hurtbox().is_equal_approx(air),"Weapon/cape animation %s cannot inflate or shrink the persistent airborne core."%motion)
    fixture();ground=game._boss_hurtbox()
    check(projectile_at(ground.get_center()),"A projectile inside the standing visible torso causes real damage.")
    fixture(7,2);air=game._boss_hurtbox()
    check(projectile_at(Vector2(air.get_center().x,air.position.y+8)),"A projectile hits the airborne upper torso missed by the old foot+42 circle.")
    fixture(7,2);air=game._boss_hurtbox()
    check(not projectile_at(Vector2(air.get_center().x,game.FLOOR-24),6,true),"A true low projectile travels below the airborne hurt body.")
    fixture();ground=game._boss_hurtbox()
    check(projectile_at(Vector2(ground.position.x-7,ground.get_center().y),8),"A nearby projectile overlapping the actual body edge still hits.")
    fixture();ground=game._boss_hurtbox()
    check(not projectile_at(Vector2(ground.position.x-9,ground.get_center().y),8),"A projectile outside the body's edge does not cause a phantom hit.")
    fixture();ground=game._boss_hurtbox()
    check(not projectile_at(ground.position-Vector2(7,7),8),"A projectile outside a rectangle corner respects its circular radius, not a square inflated bound.")
    fixture();ground=game._boss_hurtbox()
    check(projectile_at(ground.position-Vector2(5,5),8),"A circular projectile touching the visible corner genuinely hits.")
    fixture()
    check(not projectile_at(Vector2(520,game.FLOOR-170),5),"A crown-only projectile contact cannot expand the actual body hurtbox.")
    fixture(7,2)
    check(not projectile_at(Vector2(100,game.FLOOR-190),12),"A high projectile at a distant horizontal lane cannot hit the king.")
func melee_case(index:int,stance:int,distance:float,facing:int=1)->bool:
    fixture(index,stance)
    game.enemy.x=game.boss.x-distance;game.enemy.state="attack";game.enemy.attack_dir=facing
    game.enemy.windup=float(game.Rules.MELEE[index].tell)-0.005
    game.powers._used_ultimate=true
    var hp:float=game.boss.hp
    game._enemy_step(0.01)
    return game.boss.hp<hp
func melee_cases()->void:
    check(melee_case(0,1,50),"A close low weapon hits the standing king's actual lower body.")
    check(not melee_case(0,2,50),"A short blade below the hovering core cannot hit just because feet are nearby.")
    check(melee_case(4,2,60),"A taller close weapon reaches the visible hanging body instead of testing foot separation alone.")
    check(not melee_case(4,2,400),"A distant tall weapon cannot inflict a phantom melee hit.")
    check(not melee_case(4,2,60,-1),"A committed attack facing away does not strike the king behind its actual volume.")
func royal_attack_cases()->void:
    for stance in [1,2]:
        for combo in range(3):
            fixture(0,stance);game.enemy.hp=1000;game.enemy.max=1000;game.boss.facing=1;game.boss.combo=combo-1;game.boss.combo_until=100
            game._start_move("cleave");game.move.stage="active";game.move.t=0
            var volume:Rect2=game._royal_attack_rect("cleave",combo)
            check(volume.has_area() and volume.size.x>100,"Every phase/combo creates a real typed forward attack volume.")
            game.enemy.x=volume.get_center().x;game.enemy.y=game.FLOOR-volume.get_center().y-34
            game._active_hit()
            check(game.enemy.hp<1000,"Each royal sword attack damages a body that genuinely overlaps its actual volume.")
    fixture(0);game.enemy.hp=1000;game.enemy.max=1000;game.boss.facing=1;game._start_move("cleave");game.move.stage="active"
    var reach:Rect2=game._royal_attack_rect("cleave",0)
    game.enemy.x=reach.end.x+17;game.enemy.y=game.FLOOR-reach.get_center().y-34;game._active_hit()
    check(game.enemy.hp<1000,"A sword edge that clips one pixel of the visitor core registers contact.")
    fixture(0);game.enemy.hp=1000;game.enemy.max=1000;game.boss.facing=1;game._start_move("cleave");game.move.stage="active";reach=game._royal_attack_rect("cleave",0)
    game.enemy.x=reach.end.x+19;game.enemy.y=game.FLOOR-reach.get_center().y-34;game._active_hit()
    check(game.enemy.hp==1000,"A body outside the sword's horizontal edge cannot take a phantom hit.")
    fixture(0);game.enemy.hp=1000;game.enemy.max=1000;game.boss.facing=1;game._start_move("cleave");game.move.stage="active";reach=game._royal_attack_rect("cleave",0)
    game.enemy.x=reach.get_center().x;game.enemy.y=game.FLOOR-reach.position.y+1;game._active_hit()
    check(game.enemy.hp==1000,"A body above the entire visible attack volume cannot be hit by a foot-distance shortcut.")
func seated_contact_case()->void:
    fixture()
    game.king.who="king";game.king.position=game.THRONE
    for frame in range(6):
        game.king.pose("rest",frame,-1,148)
        var hip:Vector2=game.king.position+game.Actor.seated_hip_offset()*game.king.scale
        check(absf(hip.y-348.0)<=2.0 and absf(hip.x-885.0)<=24.0,"The actual seated pelvis meets the painted cushion at world348, not an old seat-height flag.")
        var atlas:AtlasTexture=game.king.sprite.texture as AtlasTexture
        check(atlas!=null and atlas.atlas.resource_path.contains("weary-throne-v12"),"The seated contact uses the redesigned actual rest pixels.")
        if atlas==null:continue
        var image:Image=atlas.atlas.get_image()
        if image.is_compressed():image.decompress()
        var at:Vector2i=Vector2i(atlas.region.position)+Vector2i(game.king.foot_origin+game.Actor.seated_hip_offset())
        var solid=false
        for dy in range(-5,3):
            for dx in range(-10,11):
                var pixel:Vector2i=at+Vector2i(dx,dy)
                if pixel.x>=0 and pixel.y>=0 and pixel.x<image.get_width() and pixel.y<image.get_height() and image.get_pixelv(pixel).a>0.5:solid=true
        check(solid,"The measured hip contact is actual nontransparent body artwork in every seated frame.")
func final_cases()->void:
    fixture(8)
    var prior:Dictionary=game.Rules.stats(7)
    check(game.enemy.max>=float(prior.hp)*1.5 and game.enemy.damage>=float(prior.damage)*1.25,"The last visitor has a substantial authored health/damage step rather than an unchanged final label.")
    check(game.powers.cast(false),"Final phase one begins a real ordinary power.")
    var first:Dictionary=game.powers.debug_state()
    check(first.final_phase==1 and first.hazards.size()==3,"Phase one has three committed duties.")
    game.powers.dispel();game.enemy.hp=game.enemy.max*0.5
    check(game.powers.cast(false),"The weakened final visitor can begin its second ordinary pattern.")
    var second:Dictionary=game.powers.debug_state();var high=false
    for h in second.hazards:
        if float(h.y)>=180:high=true
    check(second.final_phase==2 and second.hazards.size()==4 and high,"Phase two adds a genuinely new anti-hover duty and fourth contact.")
    game.powers.dispel();game.enemy.hp=game.enemy.max*0.8;game.combat_clock=0
    check(not game.powers.can_ultimate(),"An ultimate cannot be spent above its earned health threshold.")
    var fractions=[0.74,0.44,0.19]
    for i in range(3):
        game.enemy.hp=game.enemy.max*fractions[i];game.combat_clock=float(i)*8.0
        check(game.powers.can_ultimate() and game.powers.cast(true),"Each distinct final ultimate threshold can be earned exactly once.")
        var state:Dictionary=game.powers.debug_state();var identities={}
        for h in state.hazards:identities[h.memory_actor]=true
        check(state.hazards.size()==9 and identities.size()==9,"The final burst summons nine real distinct past-life bodies.")
        var locked_x:float=state.hazards[0].x;game.boss.x+=100
        check(game.powers.debug_state().hazards[0].x==locked_x,"Final danger marks lock before contact instead of tracking unseen input.")
        game.powers.dispel()
        check(not game.powers.can_ultimate(),"An interrupted burst consumes its threshold and cannot immediately repeat.")
    game.enemy.hp=game.enemy.max*0.1;game.combat_clock=100
    check(not game.powers.can_ultimate() and game.powers.debug_state().final_bursts==3,"The final encounter has three bounded bursts, not infinite ultimate spam.")
func run()->void:
    game=load("res://game.gd").new();root.add_child(game);await process_frame;game.set_physics_process(false)
    geometry_cases();melee_cases();royal_attack_cases();seated_contact_case();final_cases()
    game.powers.dispel();game.entrances.clear();game._clear_effects();game.ui.reset();game.audio.stop_all();game.Actor._cache.clear();game.Actor._images.clear()
    await create_timer(0.25).timeout;game.queue_free();await process_frame;await process_frame;await create_timer(0.15).timeout
    print(JSON.stringify({"ok":failures.is_empty(),"checks":checks,"failures":failures}));quit(0 if failures.is_empty() else 1)
