Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758905;
	b=Cg1erqWLV4joKVfovMOcWXXjBmoUJ4bfZW7+Pu/g+h7OadoCr7mKbWUGh4X+Vm7QXLmQ
	 kKmrrnYDQiSoY6rSCw4AYLdqPtQTUPZSD8wIurhVqIYtlY7nc8BBzY5bj+/FZXyQtNspg
	 XT32TYnVASxoW1AOEaVLjU9PU4nwz9LVqpnc9Fxi1ORyGjsJbhmU42Mgn/Wp1drOHfsS0
	 EqPHRKKZ8JJvGc4dqwSWAYGayTm5Vq+VVKzg8iBLCm0WpB56V8E8ByA6LQifx1oU29zdq
	 5RIYmu7Iyph3ek/6Sf1pNSx1n9aIwHKP1VHj+j3pZfxUATD2R8PGBX+mXlLQWsJUoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
	b=GL+BqK9aE45/hM+JSx8LByHf4nRQGBJ+3hPw9gVK52TiqPQzbdp6dr0m8p/GPzU8bZjB
	 c1Pro1SOV/LRF9zjN148LZI86EiHLW83WaGU/pmszrSwJKBkYtJcmrllpbwEzzKUXDdgn
	 0RR7IWOcvthRoQCi6MElsIiL9nmeijXPfVz31qke6w51+u32+aPyOlNvu8ixz0Qvw9X+j
	 cGvl9G+DmUHdvGX/+JjqcSTkerxHYrg3jyUaBuiMRyX4qY0sRkzzo6oZ3IKPB0WNF6vgF
	 8mGd8/oKVrLFee1m3y86SQ/5JguIwBsw9vXPq9AXuvcTKoLIkLMFh69rfT9OOzgFUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31588606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31588606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1040455e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796758902; x=1797363702; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=RFlZBtJ4rHSRkdiPzqv5FkJE9aXqfBkKAFyKKkXSwAqiisr2tfeUHsY5mWOuL0IMSz
         +q/+w3zs3dr+ueI4tc/fO/0F0YuMHN2fqAEX2wp8jUAcU8n8ktug5AG7vDTS0pEJ2VNt
         XJEbDsZSbhz5HcidGpVP3y8UYFewrJPBbQpTPeffRHp3Ms4Zkto1kDMFU/6ibqr1DcZH
         gWE4ladHjj8IyxbgLmLpvQrlUMSyyR3lgzrVKzp/96hlih8nuuBkzY8VkzdTLuusHpis
         vc8fA+IQGb41bHazd2kCGKrsy72yyMaVGrxKOHph1feqEd2TVWw3Z1kNUtAkGYe345zS
         gelQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758902; x=1797363702;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=23vAZyWim81m3GX30xkCUIMAUFBP2cYTzr/lgytzyNYmt5dTOXIOgPlCNDtcaGmK89
         O3iloEUBgaF1irCoOn7lPN48GzT8gSi9E9n7xn1iVBb9R0m0oUv88R4Z/gyGpz9Dx9WJ
         6Iju9Nu7gJW/Q4tJDIaOiVy7K+AVcjlbSeVZuQ0yOz0fqhxv2qKcEI2yoWuglSm+7yrM
         M04CI/I4Mg+WoHwFVRqvQU82p/Zr4+yx4ZoENoO3ZlW6GJAhT3mPvtBBfxsx8hIOW9Y9
         Ra1Fc+oUxVtET22Qggq09Z3vRj1IX9OTypRh1Ip4xdp84ZBXRvb5oGT2ZitCPXya2tQV
         oRhg==
X-Forwarded-Encrypted: i=1; AL+hErFJZnD6Yr63ciOZoAOcJE4e9y5kbiWQmiH1v02WcwXbvzQstbeS+f3TlRnmcI2Zyt6gojuDb5AcB2eMh8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BFY+xkZv08TnjET+HASjjywVut48DknAE10PNCQggTbv3i4go
	JYidKboOyrOXgaTndnHiSrXAiwhVq4brZlMG3PYfIq3l8e7jyzocFoL79J+bgEJPDYU=
X-Gm-Gg: AZFdTZeeEH85WO8Bsm8zA8aMsQ/LzhbC0J/eWjugFm3KJQFJxaJc+b+00qX1sPus2eC
	UH/SB+nWsKVtpAlsjRsElxpHv15/f5zu6olcb0cCKgCx3YJFWEwegVFzhdLEuygKgKZGD2IBnAK
	XnfJTfjs9oMEUcByk6NpZwa2WLnsRlKh/N+Puf2Hq91y2bVco3xsg4hj+bmu1a0hvbEXiCjGq6b
	KTQ77tZTJAQ29HdRy/YVCgAsh22xw110JEoMbhT6LymXR79l1uma9CaLtv7Gw3aYh9cI8YDo39M
	RHNjIPxO80RDHTbF3W+2Wv9OYeqkJB1+pAKEwdKvqjAA0MkCai52GGzFsrCxcN6Hl6RW12FXxq5
	lL1KWywNZQCUh6QLkD7V+LFDaFO9jgxL/MOYs4rVJ/grq1CkQ/wI9Cgg72sgP+LN8+Uo+17xB/u
	dgQIpgI8FrnjmiDrOq7Z4/M7n/yWFu+Acdkk+qf0AjEfoiQDedcJnrto5ePTOF5LZKUc4GBaaLJ
	5QmmkEP5iHFGXJfxseyFUP7AEWf1DBn7lSN19NGuyYq4o4EGGpg/jrQ538e2ihgWrkvhR/wLs1/
	FYg3jEzl9tKEkQ41WyaJGWzwt8QtR4Bp3Rel
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr8073195e9.18.1796758901704;
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ec5dda6sm8849375e9.2.2026.12.08.11.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Date: Tue, 8 Dec 2026 20:41:37 +0100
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
Message-ID: <axhdAjPGvwVCrCd5@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axa9Zw07B2rlh06m@FV6GYCPJ69>
 <20261208172119.GD139675@nvidia.com>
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
In-Reply-To: <20261208172119.GD139675@nvidia.com>

Tue, Dec 08, 2026 at 06:21:19PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 03:17:33PM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >>> >> +  # A layout of an evidence object that one vendor defines, given by the
>> >>> >> +  # device's family.
>> >>> >> +  evidence-vendor-format: extension
>> >>> >
>> >>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>> >>> >artifact of the compilation process?
>> >>> >
>> >>> >This would be more usable if there was one enum but both this yaml and
>> >>> >the driver yaml can contribute values to it. If we made an 'extendable
>> >>> >enum' then the values could be full 64 bit ID numbers with the tree
>> >>> >coding so that the extension works the same way as a op and record?
>> >>> >
>> >>> >Though I'm a bit nervous about what happens if something in a driver
>> >>> >turns into a standard. It would be nice to be able to make the
>> >>> >driver's ID promoted to a global ID without changing the ID. That
>> >>> >sounds like something the generator could learn to do later I guess.
>> >>> 
>> >>> I see your point. Bit if we have 64bit enum value what included the
>> >>> family id, we still have per-family namespace of enum values. Hard to
>> >>> "promote to global id". We would have to have one range of enum values,
>> >>> some of which would be driver, some global. How exactly you see this
>> >>> happening?
>> >>
>> >>I would just do the dumb simple thing, if we put something in a driver
>> >>and realise later it was really global, then have some syntax like
>> >>
>> >>  xx:
>> >>    - new_global = 0x1212342345
>> >
>> >Ugh, hate this... Will try to figure something else up.
>> 
>> I was thinking about this:
>> 
>> Say we have extendable enum values, where child adds values prefixed by
>> it's family prefix. It is a bit confusing to see such in userspace, as
>> the parent values do not have any prefix. So should we add the family id
>> prefixes to *all* enum values according to where it is defined?
>
>I think if we have an "Extendable enum" I would follow the same ID
>generation scheme as ops and attributes. No need to differ, IMHO.
>
>Userspace should never look at the values of these generated IDs. The
>generation algorithm should be entirely opaque.

Okay. Makes sense. Will try.


>
>> Also, regarding promotion. How likely is that some vendor-specific thing
>> (format, etc) is going to get promoted to something "generic"? I would
>> rather think that instead something new will replace it.
>
>I don't know it is hard to predict. Hopefully not likely.
>
>> I think that 2 fields, evidence-format and evidence-vendor-format give
>> to the user very clear distinction about what it reads:
>> 1) evidence-format X -> generic format
>> 2) evidence-vendor-format A -> vendor/provider specific format
>
>I really dislike the vendor-format, an extendable enum is much better
>and easier for everything to use. It fits in more logically with the
>rest of the extension system.
>
>I want to make enum extensions for things like SPDM too, those should
>not go in a vendor bucket.
>
>My main ask here was to remove it.
>
>It seems trivial because it is just fully re-using the existing ops
>numerology..
>
>If it helps down the road for a promotion then that's a nice benifit.
>
>Jason
