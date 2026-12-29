import { LightningElement,track } from 'lwc';
export default class TestChildCompo extends LightningElement {
getSearchKey;
@track sendResponse= [];
async handlesearchMeal(event)
{
    
   this.getSearchKey = event.detail;
    console.log('getSearchKey : ',this.getSearchKey);

    let data = await fetch(`https://www.themealdb.com/api/json/v1/1/search.php?s=${this.getSearchKey}`);
     let responseMap = await data.json();
    // console.log('responseMap : ',responseMap);
    // console.log('OUTresponseMapPUT : ',JSON.stringify(responseMap));
     console.log('responseMap : ',responseMap.meals);
     this.sendResponse  = responseMap.meals;
}
}