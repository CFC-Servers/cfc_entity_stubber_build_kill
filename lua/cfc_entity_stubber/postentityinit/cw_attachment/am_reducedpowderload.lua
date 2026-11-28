return function()
    local attachment = cfcEntityStubber.getAttachment( "am_reducedpowderload" )
    if not attachment then return end

    function attachment:attachFunc() end
    function attachment:detachFunc() end
    cfcEntityStubber.applyAttachmentChange( attachment )
end
