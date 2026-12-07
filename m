Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653061;
	b=nf3gF3TorOHQdsdKLpjGzw16rIjWbqKRxB9ZUoBaiRGoo376wYKFRfXxRq2Eh5i+ygHy
	 BOXSIDj4AHmb202OKf6b1qaPTqeSnLkMYg9iIMFNseADFcTlPUMYm8wrlpnBqgq2MsaJ6
	 Vj9CihWESLpSqvLnpp4hRBANw2/V1vZndb6YE4bnnTzZllxfCSW9HazVTii4W1np0eyfy
	 QnyxxAxFS83Hw5ak2Hqt5UdzDrT4e72stDvujpZM/I4ra/yBlptGSGN1FHQju4y1Zk8I/
	 QE8ztM+iPjq35OY9p345s9Q5WiMGGSpyzHAk/l9FM5YVcm8LXm2hC3wiSlXi55nKlng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
	b=DAcFmlu3plrU/syQfHKX61K5SoXta7PncCtJlFQ0Ax1C5aNvCqhs9kRr65CuwfQAole2
	 fYzOc09bnNeTDpF14m8IS/AjNZfJhNwlELVVEKZ7uUV+n5T8m48ifmuABI1nRqDGTR8rf
	 gjmuQ+eqfW0HL0DtkzjvSfnMK3Wbsp3FYg3uUAAPlBQqOAadtnuytC7NMI4IvSKwpfoCo
	 T90YM1kG4KntcHGGAd111i6bDyFsxQ3STFzEwWmQ9bfPlU1VV0nSJeqnL/JAzTQmDyXHY
	 kKiyPrtSXm+lVrivF0u36mKOPy8H9sKiRWLsimMxU/gUHWY1Pdfvga9cEWcIAJ3CPYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="qNH/r7Ba";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E8606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440E8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=qNH/r7Ba
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so721061e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796653059; x=1797257859; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=qNH/r7Ba+nYifHCcz3wVzxpRV7Dvvuwvw0ALm8XJ2k5j/H1h3tlfTVRDbgu0kOx693
         D3GxACvoeTO/w1N8m+mQlra4jo7T/I/0w5XPh7ReA8k8M7D/UlSLf29qDu9m6J5EfbQx
         wGoUnT0saRKONBbjAvCcGB8EhkfvcyoRutF9WjQTeOA7hMy7el+Zro/GWtB1qKs+kfu7
         cM2y80d4sdg/WBmZh1/NsMGZZteOwIYbkpn/2w379dttjJQ2DVwXdXS6cyCEXnwecIGz
         TOldyxM25L9+dDxz30hiATdxZ6lwLFj+p5PWAmM92ZFU9FelK/obv32eHtNkFfiz+dGC
         gZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653059; x=1797257859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=x+NSmeDmlz+biMpeMN5vb1FgcZp+BW47twmhSq0J/JmxroPlvYioN3Q+gMQyjGUnl4
         obpKhASXmDjMrXPNMKLr6IZhndCpFSmWRuEFHnCZG3LB8jHJVuDgQIQPMvwUQK7Tl8Wf
         SWD0Yo5j62Av1zpagOzRIpp9naRlEqB4lYQ5u22cd+Be0+TT8CBgdeYrCBqH83KHnXc4
         88q6qsICC3thk+m9og+7FkY90t25aDpPXMOCV0NCxwU4x6p4uZJ0M3BFesEI0sscr1Xd
         A9xRJHN/JOXymZMRS+1LLh/2Na4WB9ae648aOzyHz69qEx/SmxFqFz7++hirsu3za5sS
         jCWA==
X-Forwarded-Encrypted: i=1; AL+hErEwtrSWLeTDWApJov6mQJQwKTFAd2CNKdUZ2u+Q/2eGu/Hq8LeS3sfzwqGVYkcRnKC1KOXcNK2QwULo7b4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfE23XwyYa4LzJ4UncI1iIScKUWPec/xWLYvkgaFklDStXh/g
	RzexsTWIWczmY+o3jmLLhA7Yh62HxiNt4FuAarRkPOxm0CrhPKEHhnMJD6VhfBsxyUU=
X-Gm-Gg: AZFdTZdll82rTrHYcyDOG34n037FFNE34O85CthTwCDkmHMzl8rxjN5dlfHFDiOk87K
	onP4KD3VIPfhiPBJHvvASGmhMLudTITwL9DgghR8UDmIKSBpcxxFZSTiDQgGkqOizkCtIicim0f
	3YvmqownHUbCvgHlHHdfAUb4N/17MlLYI305uT5uARmW2EWCl7E+9xwC5yCsdbpJyHQCJrQhh4K
	2S2R+jsF6dIK00LSV5I+1KlU+eZFRxi+9vd/6V9THjil4ClDKgikkMK3oL/TlbiZUPqon6AOf+z
	qDsNrHjstezFJ+VOsQ/pSoay8HQfse2UnA1rwb44ismH3Ok8MYU8OcOaV71uOyWxjrJ6t1Gqo1u
	fF2fvi8oQ0Yzed1U4o233Hg5NReqMIGUdk+9WwZtKL8364HMa9EsLZJdE4xLIV3qFT0x3yhNvSL
	wvydQAM/lqlGhmz1iJd/t+aPqxbOmXydA4pRWBrls0fBczMdO00+Dx2ixOr650d/CrScju9atij
	cPdwb9S1n4gwnlOoZft+mj1C4v4Q2oqJc26ozStuSl8uQ/YAw4khKAKmjqe9xGR34zcXgYosfwc
	9K9Q3KEPddP+xkifoy8Q8WtoCAqSqBg7qlyi
X-Received: by 2002:ac2:4bc4:0:b0:5bf:f39f:cfc1 with SMTP id 2adb3069b0e04-5c386188d30mr2750844e87.31.1796653059255;
        Mon, 07 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb97sm37233281fa.35.2026.12.07.06.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:38 -0800 (PST)
Date: Mon, 7 Dec 2026 15:17:33 +0100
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
Message-ID: <axa9Zw07B2rlh06m@FV6GYCPJ69>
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
>>> >> +  # A layout of an evidence object that one vendor defines, given by the
>>> >> +  # device's family.
>>> >> +  evidence-vendor-format: extension
>>> >
>>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>>> >artifact of the compilation process?
>>> >
>>> >This would be more usable if there was one enum but both this yaml and
>>> >the driver yaml can contribute values to it. If we made an 'extendable
>>> >enum' then the values could be full 64 bit ID numbers with the tree
>>> >coding so that the extension works the same way as a op and record?
>>> >
>>> >Though I'm a bit nervous about what happens if something in a driver
>>> >turns into a standard. It would be nice to be able to make the
>>> >driver's ID promoted to a global ID without changing the ID. That
>>> >sounds like something the generator could learn to do later I guess.
>>> 
>>> I see your point. Bit if we have 64bit enum value what included the
>>> family id, we still have per-family namespace of enum values. Hard to
>>> "promote to global id". We would have to have one range of enum values,
>>> some of which would be driver, some global. How exactly you see this
>>> happening?
>>
>>I would just do the dumb simple thing, if we put something in a driver
>>and realise later it was really global, then have some syntax like
>>
>>  xx:
>>    - new_global = 0x1212342345
>
>Ugh, hate this... Will try to figure something else up.

I was thinking about this:

Say we have extendable enum values, where child adds values prefixed by
it's family prefix. It is a bit confusing to see such in userspace, as
the parent values do not have any prefix. So should we add the family id
prefixes to *all* enum values according to where it is defined?

Also, regarding promotion. How likely is that some vendor-specific thing
(format, etc) is going to get promoted to something "generic"? I would
rather think that instead something new will replace it.

I think that 2 fields, evidence-format and evidence-vendor-format give
to the user very clear distinction about what it reads:
1) evidence-format X -> generic format
2) evidence-vendor-format A -> vendor/provider specific format
In unlikely scenario that vendor format A is going to be promoted to
something generic, X is going to be introduced and both evidence-format
and evidence-vendor-format can be passed alongside each other? That
would maintain backwards compatibility.

I would rather like to avoid oddities like mixed enums and promotion.

Makes sense?

[..]
