Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691301;
	b=RF6xV1NAB/rcqJxPcwySZPb2VYavoYsZDKllEA2mpsq/PhxKec7OMea2hXlgaKEDVaGU
	 9NSbhDw++KyShWduYdovfqMwl5zPOEx3aNsrAzZAQndTN36X4cLa6J2ByKT1KNh6PFE+n
	 p0LJGGzSrF7b7De4tvBY+RpV57OwWGIamqU8M+ayuQu8VkY/PhhucIvhm5ID9h7jMZtmL
	 vPK40LJKvCWxgVaX0E0kzX7VxiCb5dfk8PJRGTpIH2fWtpi+xfTjxVmuFuw2f6lnWe/QF
	 uKZGxaZp8458Lp3jR1R8Wy0e7kSLfu2DuHkZWW89LS215cYTyOR5tyeuwuh91qE0V2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
	b=4Lx/HfbzeU8NID6M++INjDodjwohRTtOjBT4Bm7IjVjVmAqwWk5h84WEgiar708G+IGY
	 jFC7S1f/WlyG/14O74P3k0+y4f6ou3qz/YtzVkrLHJISCuGaPKrJ/9Ny1+FszL6cTM5+6
	 hdZs6uV3+yyLgdSqOupOUq3CYMqikeMBzcYFu5MCd0yjogvWYjlVBxwLXXfc6T2zEvLvY
	 s5ArYhk3Y/RiPMkNy/zhrf1ntPz5WpyREsXf5myIVAEmUB6FFOunhdTmGNfD8aU7DHATd
	 waudJ7BCYBNQ2eyix7ryXcH3k0b0zr1SYFcqJadTNZYKZ9c9utJVOPRqRRSn6JZ4+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="Y7f/X/KW";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C106606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C106606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Y7f/X/KW
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495d543b91so249149285a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691299; x=1797296099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=Y7f/X/KWrcZsI6ioAH0wk187j44Xpb7UQ0T/hMGw9anHbZC291d/ucb9nsO3qfotVg
         /uf6gDsUB7ISQkt3RmeFY6MyjONsS8YyR1NSvEmX8SejiHhaPMQERg8E0LGFJVTR4SwE
         5yyf5PFPwu7XIrAjraO2oCzOeG7JL8WHSzuz7C0RT+TlmFnFZUfkXoMrzxYlqnpXUG31
         qniRts4QAT6gRtvPYSxZ/ll0Nzi9TPy3y+j030PMmbDhVU8eppWBa70zX/y1miMupRRc
         ZF6dV5xRNnlZdxqpLpEs68pio3WZQ0YZxjdFHJy9gZbiSYnvs/Qn6Ar/vVe0wLTi6b6R
         c+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691299; x=1797296099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=sDuSLGalQ9epOvi7KzJ6sc7eBZ7CRfEpv5MceaYSnk/JF3Co97LISklxiNNFwkPRMd
         v5qyy8wxhrKbOL+Ro1NMa3h13SW0OkngGnJ8NG16i3w2t1RI3cumPox8xyh0D4XwVsdw
         vAAQE4oKE0j4yTaE75ga3LOv35Xui5AC8+xI3G73gbEoRtMJ16IznyjRY0G2yTiZG7B+
         wGw8RupatbFKqFSdD9jMA185f1V+AsMoTAj521mop2oI8MqpWqTXegfsBTOkAXzW0GaI
         2K7AIYq5ouREJomkjJP3FFbBugUSjZ7pPuh7ZQDz5KRjMhkb16Ex+7kuQO7Mlnhc63yU
         YocQ==
X-Forwarded-Encrypted: i=1; AL+hErEePOWsk1e8aazdy62FeoYmY2ZSsYpFSx69UeAt1hv0RaAcC7bFh9oz0+FjL7XLFSFmdTO7md91hL/S484=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6i0Kcd3zmXHk8cekCd7GwNIEh63fGG1bQKJGJ7vWGlBPFsQFV
	Rmddqfx1VHfiDvUhUulaVrsObdxTIpRyC5YR3wwn21i4y4eahA0Dd4HzYxFeHnnEX1g=
X-Gm-Gg: AZFdTZfG4kC6r/l2H+PKTL7DXjIm4AzkjpXRvw3GO4Awt0KgeVcIlNAKeBtykO/ePv3
	+8DPkfMKOaAit9iPvB8UN1hdY2FFyAjxCZqBK0EQlIKQLxi3I4WOGP8csdyap27g+zslpGVXeck
	mvJFs0CXILFw5mkBKgOpjFpVAgndKvC/wftrPL93Iyx3MxvSVRPBFjDYf2IfwzRU91a/AXuiPkk
	FKv+W99Hymm0UDWhQ0M41BtvVT+0sM8vP8qSKoUPbDY64sb7UvQmTbAo//eb4NrjNVT96dA5isz
	UMG/HD8vu1/KX/X+vXq/TLr5h1jk67Egzz2tLG3xUCLuXvAom4CrnmY5mb0Ehek3CjQJVVQra9Z
	sDpPRgB6E4FQxrVz9U+i4Vi97XEk0Ksbm6rXSpRbs2hjmgMuwjnG2kBiw7jSa8Ck9zkgFdvJBfy
	pHHhvrPHSp7Q1oVY14PlwT0XHj6RV3FrByDWf+P9No/5UaRgyIFmU1D8DxjwhEdxdGoH9uCvI4X
	mFQw2Usz+dugv2yXnGHs1M/3d0VzyFal8T9JfuYUIsRcNXkVWyJgW2Q4ITvcEazkfi1KEN4NIA7
	kQyn5iB0A2A8aM2m6sm0e7RtrXCKq33sGWYMpXXjiIBI5ATlJuPUTYBhqkYZ77Pno/tibesaNlb
	s2kRDCd8Ykm3AN0nbMCK17YeJI2hs6Q==
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1883846685a.20.1796691299324;
        Mon, 07 Dec 2026 16:54:59 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm1048143485a.31.2026.12.07.16.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:54:58 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajTu-00000001k64-0Baw;
	Mon, 07 Dec 2026 20:54:58 -0400
Date: Mon, 7 Dec 2026 20:54:58 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261208005458.GR1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca>
 <yq5aqzfuzjn6.fsf@kernel.org>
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
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>

On Sun, Dec 06, 2026 at 05:49:25PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
> > On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> >> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> >> and ctlv_publish()? TSM drivers may call attestation_register() while
> >> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> >> taking registration_lock here introduces this dependency:
> >> 
> >>     pci_tsm_rwsem -> ctlv->registration_lock
> >> 
> >> CTLV operations hold registration_lock while invoking callbacks, and
> >> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> >> dependency.
> >> 
> >> I think we should preserve this lock ordering:
> >> 
> >>     ctlv->registration_lock -> pci_tsm_rwsem
> >> 
> >> and avoid taking registration_lock during ctlv_publish() and
> >> ctlv_device_add().
> >
> > That doesn't seem like tsm is using its locks right. Lets not create
> > another rtnl_lock :\
> >
> 
> 
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
> 
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
> 
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
> 
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
> 
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
> 
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
> 
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
> 
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.

This seems like it is duplicating the attestation_dev lock? Why do you
need another lock?

The SPDM session is owned by attestation, not by tsm.

If you disconnect, eg remove the tsm then you remove attestation and
its locks will ensure it is done right.

If you want to defer creating, or destroy the RMM's pdev then that
should be alock inside armm_rmm_pdev's memory which is only allocated
once when creating the attestation driver.

Jason
