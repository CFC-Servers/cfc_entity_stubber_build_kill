return function()
    local attachment = cfcEntityStubber.getAttachment( "md_eotech_xps_kk" )
    if not attachment then return end

    attachment.statModifiers = {
        OverallMouseSensMult = -0.05
    }

    cfcEntityStubber.applyAttachmentChange( attachment )
end
