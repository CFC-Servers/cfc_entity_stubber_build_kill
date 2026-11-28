return function()
    local attachment = cfcEntityStubber.getAttachment( "bg_hk416_railcover" )
    if not attachment then return end

    attachment.statModifiers = {
        RecoilMult = -0.15,
        OverallMouseSensMult = -0.10
    }

    cfcEntityStubber.applyAttachmentChange( attachment )
end
