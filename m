Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909926;
	b=kIlD8QhyLGUJ1weI7EoSDKyHyHjv6o8KNVw2dKW/rVeWUCiDtkki+N+tZEevJAhsAgjn
	 NHs9YqHNOSfISlJyxCWyi371Kdab1jDL7JWJVs+77sz4M+yb1VRyu6IwU04cYgzoHY7u2
	 dWz4OhRQ4nKpAaerLHwVUcbd34TNhmstsgIddQfqZkVirCOPr1psP3SlaWSI/HwLpONWv
	 DpiBSQ8wWKpHO/t3VRIXcLAM3ZPCg8XTV4hyHzY+syfPjPTVWaJus9FxKpX0iyvur+cHo
	 U4tAR/Hr/DzIgSWrS6krXiSdeaxwueFxi53xWH78/O2mKy6YJPV8L80Q+ETWoXvcxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
	b=hOwnsNDr/kPdmiNfLFTLZEC0i5+4DSQVlZpRabuSuakjzZB3AqNSOoUQGTmCJX1euvED
	 KVbRQkOPpK50cW20pmsA8ZrtBEXKJBBDwuetgahaiKpZu16+Pm7PIH8rKDtP0qofAjnjh
	 a4cpCYKz9BGB6s4qafWxCLV5H7NGc/uVMWlUQK92ZYRHv3uLlEw+RY/xppEfJh8xR4bmY
	 7uK6r0SGCfbw6fm6ASGlheF9fIV/ocFHi0oGSZBIK9RsWjG6WVPAaC2i9ebQtkeJgbuxH
	 DMZFyKHBSN3PGuob5e3yRllAcpnicgbpdH6zGsDeQCHaCozk2oCxxWI0OVjohs9cONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF61606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF61606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so16768155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796909924; x=1797514724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=I7Uh+08hbm2uYYxgCjp8ISuB2J+SLYoREAOKocCuhfAwzrCRLw7B/jBISV4jBTO04G
         d0vDGT6UTyYkBIu2D6A8HvrOpmbekLOfD1DVu++8m5mJn0QUygjnWjpVMa0saD5IoplP
         3mgtuQBb8caMzl7PuN4nffFnlepCR1PhU1/DwnhnigzUUcdAMpGTDL5iHiHWI7jbE6oT
         jgdw950I5slqxPilH8j9z9JQIz7J3abSnBI5NvnOyWHgVM4386jUjEH7flrZc2cLcBSk
         absZFQougmbWw9YneQeDhwjxniYq4JDw/sK19SVph5+yFNXqSLyqomMjT0Yxxm2rp5zm
         ABRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909924; x=1797514724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=bltwMJQnj0Y618dcb+h2Qv6xXxc07P18dexRf7Jy1yZRFJqLRKwtkFtzxbbrGa1Tat
         zJfEQcqWVXHjO5I76LpLGl418PGt6yCSHVWzg0J/8DQI5u5NK0blWT1k0T4QbWblpdIE
         MzCvrJCQd3ksNM+IXqZA5rO98J+XLKl6fiXmOI7dmWRah9LC4W0oSGiB1OKQPYG+U0Rl
         +7gYhD4OhPgf4v4TnuyXXnSGZAFGTdpiMDeKhsU0ObNwHWGbiYv5kYDI/khpgPDMGnca
         Y/tOxZP9JTGVPIeRFDG8ChcrhpxKNp+al2LgjyxIjEqntYHI1bHY1YMe/Q5X9zV7i3jq
         DX6A==
X-Forwarded-Encrypted: i=1; AL+hErGKL5mWUhZNNwUta18sBXBBUfVm1O8QMEKhbjfx/Cu8odBecTgAa2An1eXyCVzPxDy7JQMOkuBKnqevQhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Onb5QdWY95Sb6lznwM4EwG11Esw68ILK3M9gN+YbJ8+wbe+qs
	9qvSfUW4gEZk2meHqzpCbgnmbJces74ipDciHGSGjuh+LE6eRbxnJDgPqHNyn2LuWhw=
X-Gm-Gg: AZFdTZfitH7c2Ibw1zSYpbxa1v+x4OKCYM3FTNhhikKw+LJG7PBqFZIXQddcdVCyqdi
	kdiORuYq6zjmeQpYWVG4a+wfV09NZu6K7fvIwm/vCDD4UwBUZnN8+MiX46zbsea7y3zboStkG72
	UZHg2qJ9Oz6dRXZCkHd2DhJcdX9jlyMj1EuCt1RuV1SESlBvdqCiSW7pundDViF54LiClwSRSV2
	0DWaIurEw7YBMvcPfi5ZHfJF59HGu9PrweiI4XWoNh1xmilBCQU6ikX3UycVCUIUtdFV7rjibPG
	ZA3o32M+osNE3ZhPgzQ1wUVc1YZGB7Gi9cylf86dMUK7QZLiZ9KwZeQXYKGsV7iXyQZZRSS70gM
	Nz9kJNCX0tRmhujNcCbEsD40kuCnVWoHJQp9zqBI9j52WY7B+ILguj/0p/zAb8SrAfRLhS3v1UI
	1s3UNXNO0FOTAPe7iWkwMnHOHYbSlzf8GWlgKCK93OEZp56b6FocXt9iPJvq9gIAicphkF5Ugr/
	fWx/pNxzGVRIvuP2fWJ9nZgYHRvEaoP8UcGsQ2+tsWrHYFRLVJNba4FyeJwYqHVqODMC3tHrva1
	KMZMJiRTYagRK/9HWHYvZoWRb5bYaetipiWvvA==
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr37631945e9.22.1796909923946;
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm43809945e9.0.2026.12.10.05.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Date: Thu, 10 Dec 2026 14:38:39 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, aik@amd.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axqq-zZT0WAZGpCa@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
 <20261208171629.GC139675@nvidia.com>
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
In-Reply-To: <20261208171629.GC139675@nvidia.com>

Tue, Dec 08, 2026 at 06:16:29PM +0100, jgg@nvidia.com wrote:
>On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
>> >If the tpm-ek isn't signed I wonder why it should come out here?
>> 
>> It is what the report signs, one step removed. REPORT_DATA of the
>> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
>> service the manifest is the EK's public area. The verifier cannot
>> recompute REPORT_DATA without those bytes, so the report does not
>> verify without them. They are also the point of that report: it
>> tells the verifier which EK the attested SVSM stands behind.
>> configfs-tsm hands them out as manifestblob for the same reason.
>
>manifestblob is terribly misnamed, manifest should be a *list* of
>things.
>
>Just cramming a raw ek public in TPM format in there is weird.
>
>We will have to make a yaml schema for AMD to see how all of this
>looks..

Any volunteer from AMD perhaps, Alexey?


>
>It is tricky because the ROT is issuing several kinds of signed
>evidence and then the additional data helps to understand different
>kinds..
>
>There will be a signed pTPM EK as well..
>
>Jason
