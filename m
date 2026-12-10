Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906170;
	b=wLWMofxLgsSYHCtseCBVZTcHALfvHwmNBImc40HU5OqbxVYSKFVIJjcDWjtx1CIntncv
	 pyVOeW+75LpvMySjnPOg7oiiD3vdhNBZyjt4OotGXBluZaI/KW4c5mQDEb/QDmbvtLauH
	 1Te692oHlfhERn/OSs6nkkO4J/7B4wH42nHGK32ObkV7ADXr/2mJBDDZ1N5GolLlknPVK
	 2T+enzDnlb/gxMRY5W9t+BGP1/NNuVKry/OMU/IfN2Egy3aETblegGpsk2Cdv9iBS5x5o
	 7mHNLsqueWyXIBqjGPmz+pgSNVx/Zb0lxLVYCx89twnlvgEOOgDExxa7fgCK1u+VjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
	b=SIZka8l6A//v0x3NsHKQyi+xJVYHu8BRte6lXiUYcLWyv1FlyUZxKVUBWeTA5oTC0WbC
	 kKRZaQ2ALy+tatkRj0luNLhPCUuR2LhE/rpkVXz7GKJ+AxdCrBBKc2aqxaxcebwFkzC5Y
	 /eRTTYC38VJJR5/EtCB4/VxfP7daMhFEVIqGC+oKP8rJ/zIC4fdY3+0HZBfZpDbDNAJCl
	 VLQ4Jkj3lDwts+RLY/WgONlCMvqbbYV+N04hlVLuQG2Np5MRaa7gOpP0FREZW9vKqZUUB
	 px2l0kfQVHPBC4zTXeFZyXmM4VxQYYXqRFWUhScSYEiH0gb4731los9hHR/pLHWCVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IzWuW9SB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0FE606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IzWuW9SB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so471947f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796906168; x=1797510968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=IzWuW9SBGp+ZvXg8US6J020jXC8d83sLa5CPCTVVp16g99HUSb/UVjbNReLevDB4HM
         oQJkb8VAGmuSobwU3zGvAbtTVQV4L/XY0Qq6iULn0H6lXEW2zb7mvvrk6Ad/Xat2QstF
         BOsnVT16NP5ZoQTloPfUf8gJg9g4TRWu0btUaXywZ5eiMTla4IJ1kN9LeSakLMU9O90e
         uttjOtMI9zZFE/5wbApHFrkIEd0E1cZpIhBuGjgk7PxazkI9CgNNOfv9DLXWyREzSRBx
         2ExTYySY3yj+MkTQeoktkELh/Io4+rOPCdNDBeOspq0iHi0EKh/EZ268gFD1G0cXodxR
         exRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906168; x=1797510968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=AXuWwfwx4yHH7GWNY4hlK6VjYUl7YYoziXy4oKiOe2zuSiKcoJlMaXEZSASHQyIaaf
         q4EskDKT8+GUvmt4mlwQrW141GNpNG3L8/D3qx0hOIr50lgBqIVqAaQ7yJIBG0cBRZEW
         eVWEbc3IBjc47HA7ixSeJnsO/ZoVgOfqsCpLw/JPv/tAzI1eZyM8Q66HJYP5xtRolnT+
         s2+FijD4EafYeOVVfhyokS8DM8JkKUF71PKl53ecY0rFM/IMV3K05LOTz6WzmoqoD8si
         fIQYOxHiEIT5dU+Ocbhn5/DdyM2fjlR4R7HdabpTKNApIv8ngXrf0TYHiErJF3fkk/Ph
         ReXg==
X-Forwarded-Encrypted: i=1; AL+hErEXdes34DDEcoIjLOs6urrWyFDIF3GuMW1apvI7MfnMlQyiyjyJyqLCmZEipV46/tTHSX6uMn1iV8FF1bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDl6J977xl5vtSsEOXR3a/vcyijNqmITnFHo+Bk1WHsfvwPXcj
	G/cjrIizJDWFWFSF0CiCIuchiUcPaia2j2Dq5z7jliRvcekbD0woUPL20pjguzsCsA==
X-Gm-Gg: AZFdTZcyGjTJXvbVTBbHIPrGUrQDQhQsJnzaXZU+wWMNpRRRvm+znYriVw01D9E4X4h
	taR1CH7G2L2rX8847bklJGr6rohfEkw6DazWnI/mIv2sektrRwjp4uWbYOPv3ett2nh51V9M/5S
	iw0KN9rQyAP3BB2XglSkAnrXOQyGb3vg/HoQh44pxiLOAC6AfGjqAHdqeHHkgjfO9dCtEBiFcWZ
	YJK8LmMB9OIRPrc7waPIuIVHqnsc3GfvOGGXBBeWyX9UCtkcNr4Q5EfLPiCayt+pAvjn2njEtTg
	cDiZ88WW+S2Xz+diRL99QYdL5JAKfRSCMo8LCaQGHgWDoauIUdN3TgDnPzKFW9dVQpuAMSBa/Vk
	wo5vAJ8n3Pi1ssDqdUx7IzDLTf58ZKlPoQLDnSbabnG9FPlTlO8byc7hqEYTrvVlJAvGTU3O8BM
	jZlXO/bEGM2AGjf6x4eaujj/nv841RzZQbFu0N77xl+X1vLc65ekTyv+t6/G+mJhoWU4gIx25Lz
	LDPV5kbI36YKjM617YyKMpo8uwrwS/wCh2Dsr02GPtapzzH36YHfETx2VKYM0enXhj+O2gOYPXY
	ZweNGLdXwE4F2wWmYdo9KnOyuVU3C2huCgqRzZYbhihU0+4W+g07D4pxz5G9KG2DNcQNaHniBLN
	WJ31MWy8ruYT0cqenLiI4b/K7vae44vKJWm42dM3jiLQ=
X-Received: by 2002:a05:6000:2c05:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e03a35b41fmr11075736f8f.0.1796906167745;
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm13722289f8f.57.2026.12.10.04.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Date: Thu, 10 Dec 2026 12:36:04 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axqctLSQhiokrMU4@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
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
In-Reply-To: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:06:10AM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> [...]
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
> 
> Will do in v2.
> 
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
> 
> Returning to the guest fixes the race between vCPUs. However, GUP
> returns the same -ENOMEM when something other than a vCPU holds the
> reference and doesn't drop it, e.g. a page vmspliced into a pipe that
> isn't read. KVM_RUN fails there, with or without this patch. If KVM
> returned to the guest instead, the vCPU would keep taking the fault.

I see, and returning an error is probably better than looping the fault as this
state is probably not just transient.

> 
> Cheers,
> /fuad
