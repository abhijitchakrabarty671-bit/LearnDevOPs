/**
* @File Name : AccountCsvController.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : November 26, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | November 26, 2025 |   | Initial Version
**/

public class AccountCsvController {
@AuraEnabled(cacheable=true)
	public static List<Account>   getAllAccounts(){
		List<Account> accList = [select Id,Name,Type,Phone from Account];
		return accList;
	}
	@AuraEnabled(cacheable=true)
	public static List<Account> getAccWithCon(){

		List<Account> accList = [Select id, Name, Phone,(SELECT id,Name, Phone from Contacts) from Account limit 50];
		return accList;
	}

}