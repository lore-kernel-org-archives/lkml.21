Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378463;
	b=4R72Uys8YAdXgHlrHCqLxH1JFii+nF0sObY9I7b8U+LvMA0Cg/HivXrWG+7wGoh3+22Y
	 kz0sO9oa+NvqODjR+kGVcUklONZnAiKMBTf3zmAo9ZcEHG/TmJD5ROj52wCZJ1lPYU+qW
	 YcGULCenlmQaalxs/qkvm4Xf4zkwIfVvfsSIwaGVc8l3nGhElL5udSSlg5P/pSGvbDrDC
	 /o07xZb6lKIku0VnQW2t1nkXEOz+HdJnTMiysDEaDeykF1xKxxAcFootsLwVOHFdPvy4E
	 S5/OYKpArDMNXz+x9HvZAM4bfBTMjd2+dFmT950jv0nz4x4xZymU5ypkyWrUlVF6NgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
	b=mcR77+vFJfZhn/wxxHgy8T9ROTG3G+lmI/w6j01Wj7Th5siDUA6Nany7iuXlSXbOjUcb
	 9GN4yG6eKvQPK9iLUzQbqzAl4lx9TgDHr70W+IfNolQYdLfhmni3iaj7NWFHp2Lan5uvt
	 kVgZXjLvvvoMizX6a0gfJkcwTk5c4aP2J+IWKWfZxM09ixA8zzdWjhka8SJaGi/L+KlUn
	 r8TUXOW+J/gFXL4eUJhR00atOp49sXytcYZTrSAIBO7Mav1DKcHIRlj8a35hcA5jmlLrv
	 BaxsarFNqQWw7eXU6+OKhjbLD2a+bDHc9BvEt63qrYt29suPJlcjVfmyeEahAAYq9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mW5uiUMw;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEF5606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mW5uiUMw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so574050f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796378462; x=1796983262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=mW5uiUMwekW1Cgcaj4YeW+i93fXkdQljeRvLrfseAhvaVaFCaASi41ljasu1eSYzov
         e3J5/nUq+XXez3BNv5bV/yVjKYLWegHsjDIM8TV25e5BnhnuOvYZ05lDAgqNrF2ukSlV
         pg2sYFBujpQdVNrc+EQGHRO3SsgXBX1cE5kdf7al4CY521t187ne1d/e6xYMVsVxHht3
         w93dF8yQDdLJw12H8kSS5bqWNb8lpjuJWlOtZtuyGu/KKFIzfylS1eCgvoHFgumkPxCe
         x2ATsQro/XFhQozExeIVW+XoFCkI/hN6iGAzH/QHCCwNvzveS/xPDtA3O7ZLk+d3XSUp
         SEcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378462; x=1796983262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=u4aHFSSpOsFZa6dtAXmeD2Kx/6xS/VEl6+NiHXdLCZXP1liKF12DGT8hOB8aNuswOh
         FUSlE+zO8OjpacyTibVABXS2luU6VUlctk8S3KRKuXQZ/4CY6Z06LSB1nJqL1kPSHF8N
         4wtOtxXbUb7nbUKIfwgiBJmwOgnFsnVLbEMj4aRb5SucvshCopsA/oxUuIpTGSYe6pws
         V4ageKEt+h1vUHOPfDZ1j9++iHGSEpaUIn6BZARqzFPDX9PdgG4fLc73o+RSbo8UNCWu
         h5KWXeeq4YEl6rzuALqgao/0LwOjaZYkJg+Tf4Glg+6BfpYb2XK7Xq+96f81w8YODwki
         MDaQ==
X-Forwarded-Encrypted: i=1; AL+hErEnS22/Y4aWibt4CW8K16g/l8c4UpAlf5lU/qWshJVHUKF6ccp+aB8iDOY54iig8077hx9to3ZejfY/7dc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dfwUfcEPqxrzpj2E0boD21ZhnnfD8HPuL/P0HQEVzLhgFu4wY
	Wmsl77VaufkLS/NKrvtYSL5Q+bvpOLFybuFH7sdm88SwCDlOZvZ1RSpBrlHDNBx2wao=
X-Gm-Gg: AZFdTZeYTDoyd8W2D7qfqLpRAC+xfXN5lvJXeJoFvvIuZT5TsjzYo+kjhlj6YSEbfIC
	aznJFhsk7Xi0LGc2os0CVPoscobHEQO2s7+W6ByDQ0m8c5tlfAOS5rKkCr+GoR5xYiezBXZPR98
	u3NBPeC9j+eC3VIjt3fHFBg0uEj3Z2hKXoy9pfR8Hy4ZaNNHEe5eVVeme5WpUFu/TiMQBiUJPz1
	KqI/tYv5B90okl436uN5OQxT+yZZ42d/lxwEux/s4aXB7i9W413TeTBzYkLoI2XpgCDfDCyenfD
	bVjsXWLyjv7Oc50YrlPOJECl5eMDBwYX3CTUlPCeT3lTsMhooDTsTWD4LNL/yRsDCcBtePbZQQl
	WJ1BUUg9krsPj9KMtNTP+ni1lQuxzwrTzafZdbalyraJV0gVBc/5IY2lTSwZEhqjB6+KPqtD/lk
	Ho5T7h6mGjcD3L5Q1rAZDPc1xrZVzu4KWlNbTIxvxihVRjgRBfID/jBekWGJNUWcaFVwFGaL5hv
	JQ/sP0zNaKw2Ib2PIrwf2vw5WVBwsAQW5STIRs0eEK3OCyw26dnhFQAUC+IyGN5z0536uiFnLD5
	kcs/0vRcfcmgxsAt/gSG7HwZgv6WIHpR10kkx0U=
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr2696600f8f.42.1796378456449;
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm4503366f8f.24.2026.12.04.02.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Date: Fri, 4 Dec 2026 11:00:51 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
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
Message-ID: <axKOsolwxcVp0oxE@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:

[..]

>>> >The comment should be improved to define what consitutes a 'format'. I
>>> >was advocating that the format should define enough to check the
>>> >signature and the challenge universally.
>>> >
>>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>>> >
>>> >Poking at the IETF RFCs with AI a bit I think it should be described
>>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>>> >challenge and uses the CWT packaging which defines how the signature
>>> >is placed.
>>> >
>>> >I think ARM uses this format too, IDK what AMD uses.
>>> >
>>> >The EAT itself should have information inside that describes the
>>> >"tdx-quote-1.0" idea, so we don't need it externally.
>>> 
>>> Perhaps we need 2 attributes, "evidence-packaging" and
>>> "evidence-format"? This is a bit unclear to me to be honest.
>>
>>I think for now we can just have the packaging, the "CWT EAT". It is
>>supposed to be self describing so userspace should be able to
>>understand what it is after looking inside it.
>
>Okay.

Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
find this anywhere. Could someone from Intel jump in and point me to
where this is claimed? Peter?


[..]
