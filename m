Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443819;
	b=enUbHt1hBQiAr7k1JWFErzKmBeKHrGDiLA2evS58zf59rAj+2YfaYqR66N2ffIKRZRUK
	 Aqq14n7O8BYj6dmhAP9EXgUxyzU8O0L2sY3w0tyRcnZOQFUpfrgYO0QgGMR5rpD64tXB9
	 R2vLMvfEzVCotuzNhAY94f+rVTdhJm+T7j1KSDdKR4/CJMVa4UtPHTekFcPi7uAC7SKx8
	 Ru8QyQbeOie26gQ32+4vcsXprack1yWRlWYcmrD7mSXyPuic23cFxURB9LaNp9eMkn5xj
	 AWa9iqWN6yvjjqCNAhOCu2+RnsS3297LcXQ1UCwhdnpZxjj/l8Zd5s9UoOkbuJwQ7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
	b=3he/VYWqVcBsEU4HWGRZAznhfp2KUQG67De4Wllw9q7uWTXJnMda0uVyv6EN5KC3ZKMW
	 RlIi4BENia6Z7UqDM8Hr/ONPulFC7EOd7Ot56LZGiANCRerOan//q6ZjOcZHkVfJryr78
	 yCy4bu1YoUuY/KnVZKfr5YX/oD2Ti0HMetzFotSr51UzxKxCjpMLOSrsWF3Tj40d3c3ZP
	 HmruJ699yIqDVMsL4pM4hVjb6y42tgOdENux67t5fec5I1OI6neYig3HLXXP7tw/1VCx/
	 AJzdTgkSRJB1Q2wWGZtkVyOfkf5FjpOkOf2gIomtcJZEpSbTOBHJJq+gNrHd+33n//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u90+xmNX;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BD1606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BD1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u90+xmNX
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7badcc59so203380385a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797443817; x=1798048617; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=u90+xmNX52R6I4LS6FNsF+DPVPkqk5d5N/coEWQzJOF57rHV4Ip9fTFZ7cRWp3C+FG
         kTe9OT9J8bFCRN37z673ybJrJBFbnhnQ4hC9oKG6cL5arpsIsrW+9INMJtx0bq/xEJJ1
         oxMJtE8V+QLm2k6KVUuo5sk3HByO2JgrHK4PrUhfVxBESJu/81H1U87jLqWuKPUFj09f
         f7BDkGDl1UupdG0Ac+FqCk5Hc88rrLD0deconjlWhsUUmDIyY6lb6iNRgRfP2UJ8I9wT
         4Ptk459qAsaTSxDIRs+EFwvJinXt0lhU0GVXfO10d+sMkZvIGEaMRryslS0qq7TEmC75
         q5vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443817; x=1798048617;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=ZWkGYWwD8j+vf+M4jIa89W8dzZ5TjUt5iNktfY6FAE7iqm9nt5yj/CwM+syCLX0cWm
         tV4r5E3h3Ku4k8QKRgThOOTxrvkaa3HSETT3KivYYwmofbv1FJg7dtceG4KwQ0rvQI0J
         w4uUp6LdUfueMvApuBSJn4R1z077u1XPjmWDcfBj8wjIKy7kF0u1+yVXTKvoSFGRJ1kk
         EE8kadPAKPqkBBWFFH39cxDT2KFT80bspqFpY4ZJTyFr4D5C4WZoKELSC0QOpIX/ildR
         bAYueDcKiDiDn0pIOZH/N8pdea5h/JE/wFX14G03A9lw3Ma2mHVdoeisq70JFZRBGDvA
         6D7A==
X-Forwarded-Encrypted: i=1; AL+hErHTwJfDw31I5BMmnMdzfw2S8ScmUftIdH0WX040n/ZSgGUOyX4Buf2hXUIaTtTW05y+Wfd9rFTRp2wozVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmqX4JNRIxGDQVxWKiuyx3Yldfhd9k6Nm7/ZgY8ViQPDMXqHYT
	Rj4+zAtJEtkoS0UtWnauAs01QD2RJfSF22G+1GlRKTXokVntymwVa7Oy4f+LUzKAXNA=
X-Gm-Gg: AZFdTZeWf0gY7YRuLPyEZuYrzAB32geWNvDTmO9ohx1QDw9M+7mQHTHxH2cjOu0lRN1
	4YcLWTcyRUcx07zNZ1pCZ+QZuzvl4yLaTf75hL9uEstvyzKkSNca7F6XCtIkzPoToft/a9UvS4a
	uz/Rv0mdb7y6L4VblPFlpRw/h3XoSfBnOukHISsf+sR3Uqs4VoTMmbQZVbmTPxrFcLbSVNEWT2g
	wRtcr1/Wrt71RYrcacETD/r+nuD39u4J9SqiYmC5MN3G0DczkCqU8BEpQxXtmNAxy9F+Fu+qX3X
	q6RMcGlwT+f5PUh+oaCXdka5GPOpn4vCZSJZc/0le5vojL2lx2+Cy0jRRvVvKwa0fqwu0cKiRCC
	N5GposA/OLNNlFViAMYYRKiMEg8Hzz4SZ0jhPOPk6+zs2aWjxXmejYcR0mlYO4+1YaZn/T5Y17U
	tMP5ov7fsSw3rrGHimIsNbwT+SYxbj/sZD7varO5/SF4OBlg6/Kp8gJaajSBMcxmxvCz90giqTM
	v3fHWJL3snTN7EElWPCuR5xUhRY8kbI/wXA8Mhx7BSPD5DurMVfs9dncJv2EuUhg3fPoejIPmWr
	fEMGYxekuEXCcu+a8vryluyz5euPxokHZpdPSOY+Xfhb9z7To2gYwLkSh7dCeHitVeaQfaBA9uJ
	kjDss7TfROwReZ6BbomX4mKF09HI=
X-Received: by 2002:a05:620a:408c:b0:94b:5b51:c346 with SMTP id af79cd13be357-94d487a122cmr652929985a.24.1797443817397;
        Wed, 16 Dec 2026 09:56:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm226176385a.41.2026.12.16.09.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:56:56 -0800 (PST)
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
Subject: Re: [RFC PATCH 1/2] mm/migrate: allow migration target allocation
 to be capped at a zone
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
 peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
 mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
 linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
 gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
 brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
In-Reply-To: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:56:55 -0500
Message-Id: <179744381594.1830275.737200575510357968.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 03:37 -0800, Georgi Djakov wrote:
> diff --git a/mm/migrate.c b/mm/migrate.c
> index ba7732389a84..64f515bcc00c 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
>  		gfp_mask |= GFP_TRANSHUGE;
>  		order = folio_order(src);
>  	}
> -	zidx = folio_zonenum(src);
> -	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> -		gfp_mask |= __GFP_HIGHMEM;
> +
> +	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
> +		/*
> +		 * The caller requested a specific destination zone ceiling.
> +		 * Reselect the gfp zone bits so that gfp_zone() yields that
> +		 * zone; the allocator still falls back to lower zones if the
> +		 * ceiling zone is full.
> +		 */
> +		gfp_mask &= ~GFP_ZONEMASK;
> +		if (mtc->zone_idx >= ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
> +#ifdef CONFIG_HIGHMEM
> +		else if (mtc->zone_idx == ZONE_HIGHMEM)
> +			gfp_mask |= __GFP_HIGHMEM;
> +#endif
> +#ifdef CONFIG_ZONE_DMA32
> +		else if (mtc->zone_idx == ZONE_DMA32)
> +			gfp_mask |= __GFP_DMA32;
> +#endif
> +#ifdef CONFIG_ZONE_DMA
> +		else if (mtc->zone_idx == ZONE_DMA)
> +			gfp_mask |= __GFP_DMA;
> +#endif
> +		/* else: ZONE_NORMAL ceiling, no zone bits needed */
> +	} else {
> +		zidx = folio_zonenum(src);
> +		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM;
> +	}
>  
>  	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
>  }

Maybe i'm missing something, but i fail to see how this isn't solved by
the caller just passing these gfp flags directly in the mtc rather than
having the extra field which then just selects these gfp flags anyway.

If the issue is that core migration overrides certain values
unexpectedly, we should fix that shouldn't we?

-- 
Gregory Price (Meta) <gourry@gourry.net>
