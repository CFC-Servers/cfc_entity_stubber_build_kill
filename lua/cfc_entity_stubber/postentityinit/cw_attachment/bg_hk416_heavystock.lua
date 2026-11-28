return function()
    local attachment = cfcEntityStubber.getAttachment( "bg_hk416_heavystock" )
    if not attachment then return end

    attachment.statModifiers = {
        RecoilMult = -0.1,
        OverallMouseSensMult = -0.1
    }

    cfcEntityStubber.applyAttachmentChange( attachment )
end
