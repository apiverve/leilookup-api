declare module '@apiverve/leilookup' {
  export interface leilookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface leilookupResponse {
    status: string;
    error: string | null;
    data: LEILookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface LEILookupData {
      lei:                   null | string;
      legalName:             null | string;
      legalNameLanguage:     null | string;
      otherNames:            any[];
      transliteratedNames:   any[];
      entityStatus:          null | string;
      entityCategory:        null | string;
      entitySubCategory:     null;
      legalForm:             LegalForm;
      jurisdiction:          null | string;
      creationDate:          Date | null;
      expiration:            null;
      successor:             null;
      legalAddress:          Address;
      headquartersAddress:   Address;
      registrationAuthority: RegistrationAuthority;
      registration:          Registration;
      directParent:          Parent;
      ultimateParent:        Parent;
      fundManager:           null;
      umbrellaFund:          null;
      masterFund:            null;
      headOffice:            null;
      childCounts:           ChildCounts;
      dataAsOf:              Date | null;
  }
  
  interface ChildCounts {
      directChildren:   number | null;
      ultimateChildren: number | null;
      managedFunds:     number | null;
      subFunds:         number | null;
      feederFunds:      number | null;
      branches:         number | null;
  }
  
  interface Parent {
      lei:                null | string;
      legalName:          null | string;
      country:            null | string;
      relationshipStatus: null | string;
      startDate:          Date | null;
  }
  
  interface Address {
      addressLines:                (null | string)[];
      addressNumber:               null;
      addressNumberWithinBuilding: null;
      mailRouting:                 null;
      city:                        null | string;
      region:                      null | string;
      postalCode:                  null | string;
      country:                     null | string;
  }
  
  interface LegalForm {
      code:  null | string;
      other: null;
  }
  
  interface Registration {
      status:                  null | string;
      initialRegistrationDate: Date | null;
      lastUpdateDate:          Date | null;
      nextRenewalDate:         Date | null;
      managingLou:             null | string;
      validationSources:       null | string;
      conformityFlag:          null | string;
  }
  
  interface RegistrationAuthority {
      id:       null | string;
      otherID:  null;
      entityID: null | string;
  }

  export default class leilookupWrapper {
    constructor(options: leilookupOptions);

    execute(callback: (error: any, data: leilookupResponse | null) => void): Promise<leilookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: leilookupResponse | null) => void): Promise<leilookupResponse>;
    execute(query?: Record<string, any>): Promise<leilookupResponse>;
  }
}
