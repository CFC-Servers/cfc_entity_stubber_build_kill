return function()
    local attachment = cfcEntityStubber.getAttachment( "am_flechetterounds" )
    if not attachment then return end

    function attachment:attachFunc()
        self.Shots = 20
    end

    function attachment:detachFunc()
        self.Shots = self.Shots_Orig
    end

    cfcEntityStubber.applyAttachmentChange( attachment )
end
