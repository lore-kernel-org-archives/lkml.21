Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883119;
	b=TTy+QATNkQ2UEu4AL0WKmgz8fVPS2ZyT+4CtQQKeJTeW6FoOYr45CMcdZxnS78BevnoK
	 55WMIoZY+iSZxAifqwk+81bZJOkw6n0Jhp4WKzi2HNBzRuTsqYvYtJEHH67vKxt8EIbl5
	 s/43cD6gTP5UseLmagfmELSSfC1iNwHL6/bsrFixR1MwPSw/rZnbd7cnb1fMTlAsFfKqK
	 2ZDPDMk6z1UztTLks3Q+3xU56LSqN0MZzvfP5VbUwdiCqhjJ1SWN5fpGHHRf8Q6kPBbzS
	 NDeKzcDz0WNf9TjZi1EIIYaFk4o8KuDnujLRkAj2vDkJ39gTof8I59+zD0XBz7Rc4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
	b=pN+7XvdVaNJ1cGjPdX0AaLQHf1gQ41pg9pfpzSAuqLy1qYkgbo3fpwDT0ETr7lkt2yxJ
	 C7uz04r2MxkumdQliRAG3aEWZjbjIofHZHLqq2EsyHNE+53KU5HmQ8vwq4gFyTst1HAS6
	 e+XKwHLeaMol4gyeT/B1LmO+IamLj2zDGWuKXstEqqHDAYaPmkMT10s6BjsYqTupo+pKX
	 l4/1kxuHWP0irGD4AALTix8wj4UxCdh4ogQMsxUy7KpP9dY5nOQH3+gzu9+LeG1FZfBqO
	 ojnKJ6sjwZTf15q32CTMgt0uOa/5MFkJ3fUfbmMCRD2JbCphL5WqsZBrZ1wmk0QP/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ltzHxrLI;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E468606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E468606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ltzHxrLI
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923e49b8d97so22726d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883118; x=1798487918; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=ltzHxrLIHPY3O0/6NjZVYob6swThUguzOpRJyMixKv0DYEuvShOdnmfcALIBFuVlSC
         ZB2jUZhO6zzGklmD23qNYq/LJwnnuj6+MQ9HvbAAhExUsGn1gYvDSGGT9ie9miFyzyU9
         beGOBBk3kGdWsFjn8JHW4yfLnIRiHp2vRYcv7uaUJmGRDwOamNhSqWMvst/1cvEOA5lV
         1gars4U8NZ2vrGB+q1VbuweOMCAgEpWk3/K54eTnv+Q4Y8ed1ZmOiqRggzJjziAfP3pb
         yZ36eU1cgSAyEtNQXwmxHidC8R0PF0yIx0bR0a9HARZee4rCxU3siO08fBKuNo3eNgnI
         x9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883118; x=1798487918;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=pb25cu9tkI/YMvMZWw4hcIy5cdeCDOxK81w1fV+w1QDN+iH363yzZtp+gm5SBrhls9
         UPwXwBCgg1mRN3yBMdFRTcF7Jv+C6guLo6kewx5rniAdxPKiy7/K9F2fRPwNX2PwMxHp
         FI8LktiTmL+/HVUBhf5cqHtDZ6HGIwdGOhhFCBINpPZGTAAZJU0JIeH2uAvl7HbiX8S0
         gmW/hVSrWCN+ZSwIhErYW4O8x0nFI1QkTQznS0MmlBjAxp6doze3i92IrGD7apuicjqF
         MMDBeGddUbPOJCDvPerX+dlyKga7JTbj+aDdsfH28nQTDPWFceDrvkWN9GG2vIsKT2KV
         N9kQ==
X-Forwarded-Encrypted: i=1; AL+hErEWyKjgIHNTMTTPTbtT5TAqIEyqLNx3mmGbkQO3Hw2dr0n/g+D+0EhxcHpvyYhgqi3Ha3qHLh38w4Doy1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw57UyFFe9NLdJrWGE/9kF/7ij7s8vnTI/EDUfzvE+nnYxg+hu
	Alu3sum+3Dr+0TUCYNsXdvTEzDOs0pOvXHdpZnq0uPXYcA+XTjPemqodWSS3cZhyhQY=
X-Gm-Gg: AZFdTZeO7e2JNPz6pRirdo1amxP8i73rSB+gwoHESmoc+dAnpqwskIzQH/cUArl1xs9
	aLWwPHoZI+ylw/e9lVvzw+8dn2eqChBOXMkc/9mjx3eatvwH8wFeVvB5fI5CCdXdZaEJmPhxpEd
	2+tQyVR+eOShg7oxDplUaOppOMvkNZN8WzMBoqwdojGz3TZbx2iMZg6HGALYMws3kZBJoXkq67M
	5mG3uHwSQmM7NECXrRcN/JssrWr1L1QcMzlmaz943plistxL7oawkAl5LSYUCwt/Cr9L7EC1W2N
	MT+wAflvKNDbZz/kxX3yWFMhcl6A0AwWJcP3kXlT78+01c9PqvY5FqROzy9d4PnGXSOARfLDarI
	lqyNKCciQ5UUBLmMDU2egrSj/jOtik8BCrqEqCwS5CueFET08VPn83HrROkgpjH36hEp0muSWKi
	bsAaOZGgXppcipnGIagKrItIwIakqtDwPoQV9nfDHPxfAjkWhN4QlI39w+YrvRN5rvMaERe0TOW
	579Z5qZQkJ7isCVZRFK7TfYb+TkVERrhnf/tl5KnPtlu3Q4aH7Fd6SAImftgQ2InuqmvEqKc7fu
	WESn/xilrRFXWySNYLOdVCj0d4k7uDXfv6OuX+noP4O9ZNy8xe3tsNtMNepIiGg7A3QceG6samV
	arr6rpADiLgDXYaRm1Mlf9t2i1ko2jXHWo0gRK92d1LVnv5l7jTvT
X-Received: by 2002:a05:6214:2507:b0:924:97ff:b26c with SMTP id 6a1803df08f44-92497ffb2e0mr46599386d6.50.1797883118414;
        Mon, 21 Dec 2026 11:58:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm19621256d6.26.2026.12.21.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:58:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjWn-00000001Ogz-1Pgd;
	Mon, 21 Dec 2026 15:58:37 -0400
Date: Mon, 21 Dec 2026 15:58:37 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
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
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com, linux-integrity@vger.kernel.org,
	GONG Ruiqi <gongruiqi1@huawei.com>
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261221195837.GG134039@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>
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
In-Reply-To: <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>

On Fri, Dec 18, 2026 at 03:05:09PM +0100, Roberto Sassu wrote:

> First, a RoT needs to be registered very early, before IMA starts or
> in general before the first measurement arrives. Requiring the core
> to be built-in is not enough: the providers must be guaranteed to be
> registered before IMA initializes too (tdx-guest can still be a
> module). Currently, if the selected RoT is not registered yet, IMA
> initialization fails.

Sure, I think if anyone wants to use this configuration they are going
to need to built-in alot of the attestation drivers. DRTM needs them
too, and it will need them even earlier than IMA.

I don't know if there is a need to further try to split them into
smaller non-modular portions, but that is an optimization we can
examine with data when we get an idea how much size we are talking
about here.

Maybe there is some merit in trying to split the uapi into its own
modules so less has to be built in but I don't know how complicated
that would make things. We did some of that in rdma, but I don't think
it was that useful in the end as we never split the drivers..

> Unmapped TPM algorithms (those without an enum hash_algo) must be
> handled as well: currently, the core accepts only enum hash_algo
> values, so such banks cannot be described.

How do you propose to handle them?

> The next step is the unified log. I understand the need to coordinate
> PCR extends on shared PCRs, so that the log can be verified. But
> coordination requires everyone to use the same interface, agree on the
> log format, etc. That removes a lot of the current flexibility, and
> every attestation solution probably already has its own mechanism to
> achieve the same goal.

I think we can push a shared log even further out, if at all. I think
it will be hard to fit everything into 4 MRs like TDX has, but perhaps
things will work out.

> I think only maintaining the ordered list of RoT/PCR #/digests extended
> should be in the kernel (along with an option to stage it to user
> space, like IMA does now), and the rest should be moved to user space.

This seems like it would work to me if need it.

But this series has dropped all the IMA bits and we are working on the
ROT framework, particularly the uapi side with an eye to having things
in a shape that can get to the above.

Jason
