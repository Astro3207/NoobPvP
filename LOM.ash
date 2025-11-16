int itNum;
int[slot] highest_letter;
int[slot,item] item_list;
string LOM = user_prompt("Letter of the moment");

void execute(){
    if (!can_interact())   
        visit_url("inv_equip.php?action=unequipall");
    repeat {
        item current = to_item(itNum);
        slot it_slot = to_slot(current);
        if (can_equip(current) && ((!can_interact() && (item_amount(current) > 0 || is_npc_item(current))) || (can_interact() && (item_amount(current) > 0 || is_tradeable(current))))){
            matcher LOM_matcher = create_matcher("("+LOM+")",to_string(current));
            int LOM_count = 0;
            while (LOM_matcher.find()){
                LOM_count += 1;
            }
            if (LOM_count > highest_letter[it_slot]){
                highest_letter[it_slot] = LOM_count;
                clear(item_list[it_slot]);
                item_list[it_slot,current] = 0;
            } else if (LOM_count == highest_letter[it_slot]){
                item_list[it_slot,current] = count(item_list[it_slot]);
            }
        }
        itNum += 1;
    }  until (itNum == 12099);
    foreach sl in item_list{
        equip(to_item(user_prompt("To equip in " + sl + " slot?",item_list[sl])),sl);
    }
}

void main(){
    execute()
}
