Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006110;
	b=lG2NTqbEQh6Bq+ajn0rRyWAp1WXDD5lIrcLBSogDz3FxcmFGqu/XuFnjVkHzD2oTLigV
	 +RpWS34yTOe13169nim6Nrp7lLCKu+bi8Tts9Lk6f5VXgmR5ng29dzk+Q6BZwbrUG1Iby
	 Fq9Rdw/ZHwBbBC2JQXLJVBwgrtK7vbZFI22xxDX0QQtxE9g72z2wLTOa8UtPCuubBLizq
	 bfEi4mv6CjK8NNL7CkiwQVpSQOCG/qjputhHyr/vVNjxN+PTKobRG4eVsuC5IUAu5U13Z
	 re0AhlMrcsioK4BpOV2SCK74f4Fj9cmjG9C1EOPNk3silOXaFVoQbAIANOpjMnSa4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
	b=quSFHW/79/oX4EQoX/CeixceG+qs6IzHyi+4tnUITUegfKgjJr/RP0oenSMJaJ06x2t/
	 u+sXfYdkfdJgaJbADBFe/ZGCVg6WBWGP4V+TPgox1CWl4LtwUejnQReT/2jaZkRVEjFYY
	 qGGIOEkY4bJrgRtUrahTxhQArd9IPYCPHnji+SnWAcdQU0yP9XrCwWtp2XmmDv5O6z1y2
	 S7AUt3YDduhEpzbtGcHLS3RJZa3nYUVq5Iwvc/uRqUUBPdqZFnmvDiDMGzPTYyD0Emloa
	 8A+CL4cxlBGXDPF7dO74WK2RbPMZTlJ9dZRkMXsozKJIhw8/5KcXnp1qe3Z4ZaUYZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7UFRbCe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA837606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA837606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7UFRbCe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so2525e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797006108; x=1797610908; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=g7UFRbCev/8OYCLkYYD7eiPEWR+lEkeRx6329CTWtmmnznMkisVqDiJm+ZNTl1cJF9
         xnBpWLdRSjDTFRLELlKGYecW/3B9JxLa+P431vAj+kKN/jmAoHanYqzI897Z9/LDKeuc
         Vk/h+uXOrogcHdIEEEW+9pxLm/7HjX3lN9+3toVrpPkje9xNa4QBZVLyu5Xcq91C78ZD
         nD1TypIXItSRsgMo+nWBoSfXc6CEfQDyX0dHzdPJkT2HZGfvgsMHEQ1Eqsu1sM+K4xAA
         Hs1M6WuIU2Hdj3pes3XUlxmuHjY6qPpfgTT9X1LIHREOu5EMEuz3+FttIw3lMfNmPxxv
         laVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006108; x=1797610908;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=L70eEyLft6bzSQ13IXo2AHn2tSS3Zd/UI7PuFuViTc0zL85aPp/RUFnJf7W43O/v0b
         o0WxtU4+Y3HCN0Cz1sZZvJORyQS9EKGacd1yp80/Smtl0g33SfYtATLTLSSAhnhodIHB
         cU1ehbH7DLN622lHv138BMswf0pwl4VCow70xjRAUrXfjrBhcaR2f+GDQYflP7uxG0F6
         BJtAPX4wOrEQ4VrbNYIdN9ZECwbOYlr+JUPC3RbW8NBkAhhksk9VffEpDMW79CpY6dIJ
         VOahct7qNcawAfkdCx2LL1NgZrj2A+G1OANtM26lm/6IG4jJIc3m5nhfdgrdPZysup2I
         89Zg==
X-Forwarded-Encrypted: i=1; AL+hErGD1+aDRFk7id8uoZsnVQreWKr8h6AgsarbVKIwExcwvVNzSKAdfAPz7SOdV1UHu8gJhNRBS3u+Wrzaodc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d5RTMxGRikFIHiCVJfI1qsYOhpGWTVl8PWcT+ERdwQMlT+ADW
	kE79l8YfuL4+0gjh8Vo/op2pcjTxAlskFBscO/C3HSe/f1Sxm+AA0nDNwDeWuEH+lQ==
X-Gm-Gg: AZFdTZdt8BtXg/yDnFrjinY6C+EHP4Wp+xMpIILsukkTDCL/t0qplTN9pJm0StN4EQ6
	rK9mG38D5Qb6tiFRI3rVfYkN2pae7TzD7/ArEKOw7Vet6E37D85JQsSQ4GIVbKVgV3F82ea1UYu
	vDC4tpg+GYw6eGdoP0IAZYDHgh3Jj7eBdScj8Hqo+m8ei+mtCbEEhINoLCD3rn3NbGC/xTI8idp
	VJs4GSCDyMxcgtIDapgvVBtwzun2eIBbe+EUzKGrlGwXCOZBvueiOk+rHZ/h00xfpQ8rm4lrBAX
	ZOCkvQOW+KWMF5MnE9E7isRfmQmVXEay4+HVKCI6+nl+VOhjfenuJjV/CO+Z9OY9nCa4IVm+Z98
	RpyqAYJCBL8l1zsGHhv70GHBiLj/DaQLDfslx6rU+/HmKWduAe64zbQFiFPkxXXDw50+Z9+VjGY
	21zmON/Si2CDggtLxqQCJsjkevJXP2oYrDYxSXqxp3C/NBUJRmz61x80e9egEPsoBbTQkSFFQMa
	o0N/McBr6hDiYULKm6T08Ze1gYW2+nnw8OlsuMFdNnjdvj2wBA1aDvTh7rSu2S0k9+Os5jU1GAw
	HvVpmWUhyMgsdNFJjOcg6sBFsX+IJeiLmyT4nOBhG/NFH/oDB34lzq1FJ2UvYonhiOQmdmadWFw
	j5MGgEFhhJW9nzhCj
X-Received: by 2002:a05:600c:4012:b0:4bb:eafe:2c7b with SMTP id 5b1f17b1804b1-4bc2e1d32ccmr175725e9.33.1797006107750;
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bd69c2sm31178475e9.1.2026.12.11.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Date: Fri, 11 Dec 2026 16:21:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <axwjFu_nRV1CAh5K@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
 <20261208194411.GZ1074888@ziepe.ca>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:
> 
> > There's a further idea I had in mind but didn't mention, but chatting with
> > Mostafa earlier apparently he's been thinking about too, is that for
> > iommu_dma_unmap() and probably various other "do the thing for every PA we
> > want to unmap" cases we'd rather not have an extra walk at all, if only we
> > could give this same "walk" callback to iommu_unmap() itself, to call for
> > each PTE as it's removed. Plus that starts to look quite attractive for all
> > those partial-unmap-failure handling cases to be able to inherently know
> > that they have definitely done the thing for whatever was unmapped, and not
> > done it for what wasn't...
> 
> So Fred was working on this:
> 
> https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    
> 
> Should we try and focus on that instead?

Yes, that is very similar to what I was thinking of as I replied to
thread.
I think that would be the more suitable direction here also, the main
benefit of iommu_iova_to_phys_length() is that it can distinguish
phys 0 from a failure, but not sure if worth it.


Thanks,
Mostafa

> 
> Guanghui, I forget your motivation, does Fred's approach help you too?
> 
> I think the API design here is a useful one to offer from the core
> 
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> 
> But with Fred's version you wouldn't need this.
> 
> The upside here compared to Fred's series is that it is much easier to
> retrofit iommu_iova_to_phys_length() into older drivers and to provide a
> helper that uses existing drivers.
> 
> Jason
