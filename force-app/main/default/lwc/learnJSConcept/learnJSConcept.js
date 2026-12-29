import { LightningElement } from 'lwc';
export default class LearnJSConcept extends LightningElement {
    // learn map
 
connectedCallback() {
    let varList =[1,2,3,'abhi'];
    let testMap = new Map();
testMap.set('Abhi', 66);
testMap.set('LWC','good');
testMap.set(8,9);
testMap.set('LWCList',varList);
console.log(testMap.get('Abhi')); // Output: 66
console.log(testMap.get(8));

console.log(testMap.get('LWCList'));
console.log(testMap.keys());
console.log(testMap.values());
}
 

}