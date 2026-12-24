Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118700;
	b=g5XtWsPjxyTZqgUoJADOLSeRiYJunijzYDkvD61YrSejXxJ7xwgvlND3p0w1ovcztNoV
	 Hs6EpdkdNJlqc9VAT3dCcor74PXTZhEscSZUHwewN33vIbNudFmVOwmk0SLRy25vez+NZ
	 bjf26BfMSPXzSUvpDamaKihSJlCUOglHK23mPvUp7TKNkJMC+AdU31VWkNt42PcVCvf2m
	 EEdKDO1f5ki4PSJTqBt/f8FGk2VwT0OiYiYsdQW/7VAefI4kIIzw0DTLaL9OVmelsQjg5
	 v2Y4kSdlk17Wrc0NXs7qzTRem+xFcnnZpSGHehwFBmShVW9Qdzp6Al3EZ420mySQH9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
	b=JksPbX2dcuRGpgCNSkJZDRbZ3WGclfE+W8w+9gLjsskjlXiM82Es+g4pHFuEzEbcHwaG
	 btetqdOgMmkT8Mv1qBU2HCcrQ5vV6x1h2aoRsGO8xEHopYypa54aAJPBLDcAQrDFcBEgA
	 y22wdxc6lTi1BHppIy3nuMgFX50krPSI8RYNcE0wOw2+HvljqluFQtEz634e79zWYBaNo
	 ngdZhql40xRklZDJvfTmyBpwvKo6wEdCWoog7uDK6rDHyBf3mW/k2mCLtsKO4R0pkSgE6
	 y9je9pc0+xaWu30k5jsEB8I5iU/+kgfvZJzy41WqJnrAMJ2xebd9K+X/wQeIi6li8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtwX2aAd;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB4F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtwX2aAd
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1828514b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118700; x=1798723500; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
        b=jtwX2aAdrLDM/Q0PwpkXjCyv3oSc33bKYHHhcZhQ6QTnT/G8hfwBgeB40mlAjq9kq6
         k9tsKCeb0JVh2sGK+IoYXuw7CObmbAoDzLypX9aN3zCYNW90HMwfhdN8Pe1P41WqUEPM
         vpGnOPYwZ1J4OvoCmDbZ2gJcv2nRifIh9efWVIvD7Gga0O/IsigQlCmVPARaNI2XfMZ/
         MwfMC9KZKmi9xhKXGWkt2lk/L4CoRpmSZhL/4Y8fJ1BbFir7rf/B51QnTuy9kfHQyvag
         5nID7SYTv4VR5yz3l9uK+7nMNz2KnMK3PzUXI7cb0lqd8Z6T6hiVRucSCU4auIyw+3gk
         e5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118700; x=1798723500;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
        b=jFWJzMX2PnHb3kTOx3QkQsdyKfKupf5j0mYLYbSFYsQ6er/IgxVd3VsXMrMxDykoI0
         XSt/7gKnzAR5xgusjD3DBwPiV16OYOQdClv7+1lwAsyZDBwBSZpTF/W0NijyoiaXFkN5
         UH4tFZ3wJ1yOUmXCVXJcmKbCpm+8sEWylJVJhAy2IMaLviEKN93XRkqkdzWF1g66p5AH
         T6tQo4lnJ91MeK5IkW9prrcPv8o+elqtNnKNi/eqXGe2v77+cfNOFJARv7bQi9jtBcby
         PYrpL6CjerCzB4BDfsxjc1jk3iNjswJEK0IEI9R3tk9xUDiomHkGQFY88DCwtKb+I42h
         CCtw==
X-Forwarded-Encrypted: i=1; AL+hErHGg9THLwSz93g/+VilTgaSUyOnrH/IqbGklHljmx0A8K7D/+Z0wI9ri4ICWkdivtcr9SE1aWgQmPihUt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwELASX/l/MkonajVfRdnq4CPsuO/I0GzBTUIEgpOz0Yn3arp0
	NVD+r4htqP7Rz02DG2ePSc1R4UMFQSzDWp38g1aiHDr+RWWAoLw6XPgh
X-Gm-Gg: AZFdTZfiNCEm77aIq9blKwoWN9J86fqw2rodbV627QzB2O55hfuEzVlX/8Zj8kYC566
	5/+uYs7YMLdNazsjF9lH2h672yd5QTDXWEqIJ3d94gapj0S3igWGKWZRpVW7S5tLIctb3yhNsfl
	plW5z5XivFBT+72nq+Mg/pzPDIvWwzt0h2OxZEmob+XyxqGSLlx1YFoDV1JrO7ng3jnWGOpyhvA
	9AvFaJ4655+H6yQSit2o5P1rmPwiNdM35WLiCH6yA18iLCOrmcNBW2n5sr0H3Gv5GlNHefhieSt
	uSOkW/n1vRCChGMbO4GTYSiAOgn+S7tYyfHpK/vPUYFp9xEgF20+iqD3YUSw251yq34ttZKxXHS
	AzMYD+b1oFdBK4ZZXIq8oSJNodk5xSfA+YS1yhIi1qd/0g1Zou/DAi0q9b6ujWBfA7vSh9Zp97g
	iG6sx4KddZUhwTYL5iP/LhDN7baVHLRNJZ83V42vKklmycQ187SQUNS4NlPERoO6Z1YKKX1Uolx
	ksBwIG97jmOhqxCsbvi5UXJdL+UMBnQ3BCgx1Y2KqNbwUNU7YZRaIViYwmk4LV9tazGjq2LJhYn
	YlbpivVrxwV2Lvs4E39IAVlfQDlRH+FaUz+vK12Lr/s3t6mjwBGR4iIvxkQ=
X-Received: by 2002:a05:6a00:1f0e:b0:8f2:32aa:2bdf with SMTP id d2e1a72fcca58-8f274c0ebe3mr7214626b3a.4.1798118699662;
        Thu, 24 Dec 2026 05:24:59 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm13216374b3a.13.2026.12.24.05.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:24:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] scsi: be2iscsi: Fix NULL pointer dereference in memory
 cleanup
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: ketan.mukadam@broadcom.com, James.Bottomley@HansenPartnership.com, 
 mkp@kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179484870918.18018.12288622784632288336.b4-reply@b4>
References: <20261107093611.42311-1-mdshahid03@gmail.com>
 <179484870918.18018.12288622784632288336.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:54:43 +0530
Message-Id: <179811868359.11890.1629482583997994074.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi

can i get some review comment on it.

Thanks
Shahid.
On 2026-11-16 22:35 +0530, mdshahid03@gmail.com wrote:
> Hi ,
> 
> could you please review and give your feedback, when time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-07 15:06 +0530, mdshahid03@gmail.com wrote:
> > From: Mohammad Shahid <mdshahid03@gmail.com>
> > 
> > During memory allocation ,DMA memory may be allocated successfully
> > before the descriptor array allocation fails.
> > 
> > In this case ,mem_descr->mem_array is NULL,but cleanup path tries
> > to access it.
> > 
> > Use mem_arr_orig to free the DMA allocation of the current
> > descriptor and handle previously allocated descriptors separately.
> > 
> > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > ---
> >  drivers/scsi/be2iscsi/be_main.c | 34 ++++++++++++++++++++-------------
> >  1 file changed, 21 insertions(+), 13 deletions(-)
> > 
> > diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
> > index fd18d4d3d219..95706b5db7be 100644
> > --- a/drivers/scsi/be2iscsi/be_main.c
> > +++ b/drivers/scsi/be2iscsi/be_main.c
> > @@ -2549,22 +2549,30 @@ static int beiscsi_alloc_mem(struct beiscsi_hba *phba)
> >  	kfree(mem_arr_orig);
> >  	return 0;
> >  free_mem:
> > -	mem_descr->num_elements = j;
> > -	while ((i) || (j)) {
> > +	/* Free DMA allocations of the current descriptor */
> > +	for (; j > 0; j--) {
> > +		dma_free_coherent(&phba->pcidev->dev,
> > +			mem_arr_orig[j - 1].size,
> > +			mem_arr_orig[j - 1].virtual_address,
> > +			(unsigned long)
> > +			mem_arr_orig[j - 1].bus_address.u.a64.address);
> > +	}
> > +
> > +	/* Free previously completed descriptors */
> > +	while (i > 0) {
> > +		i--;
> > +		mem_descr--;
> > +
> >  		for (j = mem_descr->num_elements; j > 0; j--) {
> >  			dma_free_coherent(&phba->pcidev->dev,
> > -					    mem_descr->mem_array[j - 1].size,
> > -					    mem_descr->mem_array[j - 1].
> > -					    virtual_address,
> > -					    (unsigned long)mem_descr->
> > -					    mem_array[j - 1].
> > -					    bus_address.u.a64.address);
> > -		}
> > -		if (i) {
> > -			i--;
> > -			kfree(mem_descr->mem_array);
> > -			mem_descr--;
> > +				mem_descr->mem_array[j - 1].size,
> > +				mem_descr->mem_array[j - 1].virtual_address,
> > +				(unsigned long)
> > +				mem_descr->mem_array[j - 1].bus_address.u.a64.address);
> >  		}
> > +
> > +		kfree(mem_descr->mem_array);
> > +
> >  	}
> >  	kfree(mem_arr_orig);
> >  	kfree(phba->init_mem);
> > -- 
> > 2.43.0
> > 
> > 
> 
> 
> 
> 


