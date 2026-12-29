/**
* @File Name : LeaveTrackerHelper.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : December 16, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | December 16, 2025 |   | Initial Version
**/

public class LeaveTrackerHelper {
	@AuraEnabled(cacheable=true)
	public static list<Leave_Request__c> getLeaveList(Id conId){
		List<Leave_Request__c> leaveList = [select Id,To_Date__c,Reason_for_leave__c,Name,From_Date__c,
		Leave_Requester_Name__c,Manager_Comment__c,Leave_Status__c from Leave_Request__c WHERE Leave_Requester_Name__c =:conid];

		return leaveList;
	}
	@AuraEnabled
	public static void createLeave(List<String> objBody, id conId)
	{
		List<Leave_Request__c> updateLeaveList =  new List<Leave_Request__c> (); 
	}
}