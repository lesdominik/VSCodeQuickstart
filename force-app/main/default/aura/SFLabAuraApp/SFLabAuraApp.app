<aura:application implements="flexipage:availableForAllPageTypes,force:hasRecordId" controller="MyAccountController">
    <aura:attribute name="accRecord" type="Account" />
    <aura:attribute name="displayAdditionalText" type="Boolean" default="false" />

    <force:recordData aura:id="accRecordData"
                    recordId="{!v.recordId}"
                    targetFields="{!v.accRecord}"
                    layoutType="FULL"
                    recordUpdated="{!c.handleRecordUpdate}" />

    <lightning:card title="{!v.accRecord.Name}" >
        <p>{!v.accRecord.Id}</p>
        <p>{!v.accRecord.Phone}</p>
        <p>{!v.accRecord.Website}</p>
    </lightning:card>

    <lightning:button aura:id="myButton" label="Show more" onclick="{!c.showMore}" />

    <aura:if isTrue="{!v.displayAdditionalText}">
        <p>Some additional text.</p>
    </aura:if>
</aura:application>