Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891893;
	b=mk6k8OZLxSW7xM2UT0kAEDpehGo+f4F0cBpyyHHhdmHJ6gDo3iE2q1PUGMaHvwABxyZa
	 GX9qhCNjLJg/GUEeHbmDik91M1McVYZ6hPXGAK+nK10M/UolmPUnlP2xA0Fa0Mh7M5qmJ
	 RFSs5Fb16j2tl0n0dggOaFYcabglC1YxaeBQApM6OM8rTigNmW29nkaShpkpcNRNvjjx6
	 d6KZFER4+1HKfyJL9LumKtQ94Umaa/OnLsPYf2YZ4oqubSCDCqNVoShTjnm/Moy+TndG4
	 HzFUk/+Whf2i12aMDoYgshNUiCpxAeMSopd/eq2ln89eXE/quQC/7vpKxNhYRtmybYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
	b=UibVkPj2N840ZDYAyHu3S2FZa9MQgTvFPsZUxfl7XIWRU4R6PjVoRE3809KJr47xSzd9
	 GKbgszALR3+duTK0NckHWSOqLkNFEXKm8kFaThgw0DsUCZljieMoM/4N/xT8JiNjVBI9c
	 9PYo+01a/FEkUa2CqvjwZndHHE0G8TENHq6wdKeYQvUb3iBI8p7JCvu4Znk7ZPRWWZ4tG
	 rJEvA8Eh3wcurimZ7qw0uPB+iUl5pYhdbJNYOdGkuUIbYJqb/T6TeMU2T54ZVg6RuZNUR
	 6OlUJaj079mtqdcuI7028/ODBsMLGw1tuXRBEs1sxszZ2EPwJ1QOTms+33sPq7g4z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=PkMwqcMb;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B298606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B298606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=PkMwqcMb
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ace304021eso18456561fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796891890; x=1797496690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=PkMwqcMbKntgVbFrxPxT+eFRyZKrfWsDChUZReaXWVVqAbTM4wOaQoK3Fe7GXjYwRZ
         ghlXCmP+PxoOrgtTl0YbsQWsaXrW6Rih0NemOU0E0VXWGJ9JdXJj/mawAKZPujP6Y70M
         QP6TYwas5TTxAhfkUgqgOVzaouqQBL1uN6XMNYaamTLtnrIT4zU4cOqqaVvEpRfluNtK
         Vk/paPKiFHDckDFHuNflhiNlqVfR6NevXBc4YAHKUBnTQ5BsVR5Zxktg2aQb4RLBqZiB
         UW0s5gSFpVfXTTj0CF45R/DL37WfTE7D41nsIgjHb0rWRqEj+osUZMOa8b2+CagyF8I6
         ERjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891890; x=1797496690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=F7ijVQWYrHjt3wBskJKpoSdSk32NYX/L2dlFuBMo+u5L4J9Bx4/j49ZAxj0J+DvqBt
         Y5FWSqpGA7GxIk2lTD27tqhD/R7Vm9lrYrTkR4bZN5a9kvhYGilGAbYLysLiAnbBmMCh
         SMbbxMckuxNUrnodSM+vZk4mCEKtBc7dpSGQ8vStUguD92KtVFTy+uVcJuX+rezWZxjf
         rNdgskit/BS4ZBv3WRKJ0Hf+cYGW0cv0ztT/M9nBIsf55o0XL5OOEel7dnFVVUXXUSkw
         jUWERGI7uXy1C2K+2ggtJQP/9RECGbLrzqol1IrNSx8xu0XoUDGB/c93pTByyJpKmwJ8
         9QJA==
X-Forwarded-Encrypted: i=1; AL+hErFJBnFQEYpWOuXpq/8dLSYEpoxUyU9kl7L2AVH6B7/GlXNdPl/RDNoAtc4YU7o0m0HOT9s2YjcN4Auyw04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyaFsc2w4KQnt+Ui3Sd7qPxPQVW8p/mRoHnpPw3aQ91Qs+jxTg
	QVT2qdI+MFriGkpM5xi5QbC3H8O+mI9Xvhuzhm/invkBUDe65zTQQwoaSe0MMn/8m1E=
X-Gm-Gg: AZFdTZeL7L/1tAW/vwLMd6opJUt98SthfZ2tHUU52HkR7OuUSs0VO2zhJZ+vaujN3HT
	UkuoFt1MXoPkbe6Cges0GTQbeV4dOaQFclNqlOuH4x/aEOVymtFiQXeqxzqIVmT9KGeJmT/X7w+
	DoaZONe245pdChLJoPrw4uRVy24T+av7lkCz1LxBg1Mu1NncZeYpaYCmNmFnVhJW6itUQaFq3P3
	Y+YqGd/MD/A4uC4uL7Q7c4KQxpR7UwfBybxhGGPBnbewiXxTeiQ69FWWJ5fIa75wsIJ+cRQ2zm/
	jPm7Jid00nskRXZvIwoXeT9H9F0j6iH8mgQq3sErb9Wmlt/mlAmI8HvTLo/6hwNeDBCJIFqV02N
	6opwfFkOuUj5G/CnP/7sRtXp7rvkthdhMAah84x2l6XV0vf/aSTszY0aMWHHGAXiiQb2EO+1ShN
	hXbhoG9hkQCEnmstwuYtsBZ0r+fl7MPdoCvZvv0Ogn6neJfRhmVpmhoOcZhCICBWoCF5sF1nLW2
	SSAyy9Wd1zxLVjNQNQ1IMHbhhYx6m7U8/1dcSlsZduehpWYBsmha1lReBOwY9zWsXGZs5GbEPeu
	Neg7dQuTRHDIj4m73w5r13xpsqFLTs78DDvOOVM=
X-Received: by 2002:a05:6512:3b92:b0:5c3:b41c:dbdc with SMTP id 2adb3069b0e04-5c3b4c322aamr1426685e87.17.1796891890290;
        Thu, 10 Dec 2026 00:38:10 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4596317sm1053320e87.28.2026.12.10.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:09 -0800 (PST)
Date: Thu, 10 Dec 2026 09:38:05 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, peter.fang@intel.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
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
In-Reply-To: <20261209151122.GS139675@nvidia.com>

Wed, Dec 09, 2026 at 04:11:22PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 03:54:54PM +0100, Jiri Pirko wrote:
>> Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>> >On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >> >In all three cases the values are reported in the signed evidence, not
>> >> >sure the use case of exposing them separately to userspace..
>> >> 
>> >> Exactly. What's the reason for exposing them in parallel? If userspace
>> >> is interestested in them, it can collect the evidence and parse it out,
>> >> no? Why kernel does need to do this job?
>> >> 
>> >> I'm inclining into just don't expose this "personalization" evidence
>> >> part.
>> >
>> >Well, AFAICT the use case of the personalization is to allow the VMM
>> >to inject configuration into the boot process of the VM.
>> >
>> >So, logically we'd want things along the systemd path to inspect the
>> >value and take different actions. Parsing 3 different incompatible
>> >token types to extract it is not reasonable. It is why all three
>> >arches gave a way to retrieve with a direct call.
>> >
>> >It should be made easy and uniform so personalization can be useful.
>> >
>> >I just don't know if we need a sysfs file or if a ctlv is good enough
>> >because I can't guess how people even intend to use this in Linux...
>> >
>> >But at a minimum there should be a uniform ctlv, I think.
>> 
>> Fair. I looked researched who reads these values today::
>> 
>> - Confidential Containers and Kata put the digest of their "initdata"
>>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>>   the agent in the guest compares what it was handed against it.
>> - Azure does the same with the container policy hash in HOST_DATA.
>> 
>> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> practice a digest of a document the host passes in.
>> 
>> The other two TDX values are different. All three are set by the VMM
>> at launch, 48 bytes each, but I found no reader in the guest for
>> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> ID block fields.
>
>Yeah, not sure about SNPs other stuff myself..
>
>> So I would do this:
>> 
>> - device-get of the base family gets
>> 
>>     # What the host set at launch, immutable since.
>>     personalization?: binary(1..64)
>> 
>>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>>   providers.
>
>That seems a reasonable place to start.
>> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>>   them in the quote.
>
>It looks to me like the two owner IDs are also intended as
>personalization information as well (and nobody used them). Why they
>split them formally is mysterious.
>
>I think Intel should decide here if we concatinate all their values
>into a giant field or we expose owner as say personalization_owner
>with the two concatenated?
>
>Though given there doesn't seem to be use of it already maybe it was
>just an idea that didn't work out and we can ignore it.
>
>We need to document the mappings for some of this stuff so admins can
>figure out how to use it..

Peter, could you please provide feedback?
