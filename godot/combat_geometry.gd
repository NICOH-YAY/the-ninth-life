# AI-use disclosure: Codex authored shared screen-space body and attack geometry for visible royal combat.
class_name CombatGeometry
extends RefCounted
const FLOOR:float=464.0
const BASE_CORE:Rect2=Rect2(-26,-142,52,138)
const AIR_CORE:Rect2=Rect2(-28,-166,56,154)
const HEIGHTS:Dictionary={"kitten":74.0,"alley":80.0,"sailor":71.0,"acrobat":69.0,"witch":76.0,"knight":79.0,"thief":71.0,"quiet":76.0,"patchwork":85.0}

static func profile(actor:String)->Rect2:
    if actor in ["ascended","king_aoe","immortal-ascended"]:return AIR_CORE
    if actor in ["king","player","immortal-base","rest","previous"]:return BASE_CORE
    var height:float=float(HEIGHTS.get(actor,76.0))
    return Rect2(-18,-height+6,36,height-6)

static func body(state:Dictionary,actor:String)->Rect2:
    var p:Rect2=profile(actor)
    return Rect2(Vector2(float(state.x),FLOOR-float(state.y))+p.position,p.size)

static func zone(center_x:float,width:float,low:float,high:float)->Rect2:
    return Rect2(center_x-width*0.5,FLOOR-high,width,maxf(0.0,high-low))

static func hazard(item:Dictionary)->Rect2:
    var bottom:float=float(item.get("y",0.0))
    return zone(float(item.x),float(item.width),bottom,bottom+float(item.height))

static func overlaps(a:Rect2,b:Rect2)->bool:
    return a.has_area() and b.has_area() and a.intersects(b)

static func circle_overlaps(center:Vector2,radius:float,rect:Rect2)->bool:
    var nearest:Vector2=Vector2(clampf(center.x,rect.position.x,rect.end.x),clampf(center.y,rect.position.y,rect.end.y))
    return center.distance_squared_to(nearest)<=radius*radius

static func forward(state:Dictionary,direction:float,reach:float,low:float,high:float,back:float=16.0)->Rect2:
    var left:float=float(state.x)-back if direction>=0 else float(state.x)-reach
    return Rect2(left,FLOOR-float(state.y)-high,reach+back,maxf(0.0,high-low))

static func enemy_attack(state:Dictionary,spec:Dictionary,direction:float)->Rect2:
    return forward(state,direction,float(spec.reach)+44.0,8.0,float(spec.height),12.0)

static func royal_attack(state:Dictionary,phase:int,id:String,combo:int)->Rect2:
    if id=="throw":return forward(state,float(state.facing),230.0,48.0,112.0,20.0)
    var ranges:Array=[212.0,248.0,290.0] if phase==2 else [166.0,185.0,218.0]
    var lows:Array=[-32.0,-16.0,-36.0] if phase==2 else [4.0,18.0,0.0]
    var highs:Array=[130.0,205.0,210.0] if phase==2 else [130.0,210.0,180.0]
    return forward(state,float(state.facing),ranges[combo],lows[combo],highs[combo],24.0)
