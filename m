Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874203;
	b=t2xc4D/RGX9GyHKsJ/IExAdS4zOHdyDfBLDa6FF1xG+6JkuDI4q04I3rQvUVHFp2Hv2P
	 OfTQJJIC1kk8LJmnpc2b90A4pzXxO62F43mvQgRJjlVY5fUB5cPBtkDOtcieekxCAuDW7
	 QQMXwM/xSieUhkr+1KQu+2eVUnw46PLjFhZuJsPVnUcLT1GXdHgv7clPEzclB7ftFG3Yv
	 IKPfo/2hO5PlUQ+csSoYPYWwUzeO3CEmKwsjCftae7xN4D96O2DuOY22WFCCJOFL+TZRe
	 ikyQkxWKQx3xqBUi97qwhgklFQdaZFlRHtbcYx+N84cnwbpZE7efJ3jRWaxXvxOryxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
	b=qB7Kv/VlGhV2VdJFtcxz4hlxUiWjz7hUh0fgECdjT0QDH0nxfRgFBDmw25toy1HDgMmw
	 ZvHkq8OGuT5Wo2SsWJITp+0HRfpWqEsFj/rkEH4hXWVasKFzNovGCtnrOYt218El8Gchr
	 lm4lUnwIV/d8v5XTZd8oOhaaLCvWqKxRFge4X9s8ezfMgjNLF/xYYTKuLbttuIp/PmIpI
	 tNOuZynYr4FRlD5DRW8Hh1eHeWfqoO5vWET8v1LRs1PzFs31ZgBUxiENo4uoOY4S1f2J9
	 6rYy7CiWSt5DlzwdYHrnOPWI95SZiBNIMgIo1+HF5HMTYqBo0ODbJUH3T1e3J+ub36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="syNpam9/";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E504606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E504606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=syNpam9/
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b6fc6923f7so22454517b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874202; x=1797479002; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=syNpam9/cx3qVxt2ggSJ36OcYyfwL2IiLI7izNpCco80SULYH7q15eyXsZeQIB+Xn/
         /yuY05Tw4Y8OoXMQ+N5xHa5408gSDAFXYLbl2UKXU2bhhRnHNTr28vypHzNKv2RtWG0y
         kbLlVefFcEhV4P1kT8HcqWBaWAcUS5JiLvjEY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874202; x=1797479002;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=m20HXydHg82JIit7vuLgfoLmLbueUIP1w9AO++yVKf6fqeSEf79rJHEwy67UTyLIJM
         dhqymmeY3p2bs19CMeaZjVT/R/hAXc7mA1cyrM/bqKDIJ8CIry0PefotHn0+8zlSIx0K
         mnXNzeeU6A/8nx+YiIo5+Los5muJp70obQ5gmiEcIeFRmb6pZrlIJWWqjYfhIv7hCD1n
         Nk9v8DcSXs+biG4zSXps7raBoD+R/2DAj0t0HXpBY6V9iF6mjEMcPetvh9q40M/vVK7I
         TyYgu5h/GY118kmUoPsMtp/32pHPnA6oT1fkZ0kWCVYVhBRkjdn70heTMV9I2J3WAayl
         zeWw==
X-Forwarded-Encrypted: i=1; AL+hErGFYbhIDufVTTJOHGhdEVTp4uZZOc9HOOgqudgUd/jE5AAj6ceTHRbrbM8lsnMdCwdUr5kaAnUHiIzZO3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mGm37BE3EdeZcatjkyszTu9D0xWOlGqous9pjmMi1ZkUwFP5D
	dKbM6GZCgD2GO4DyhbynHGKd0z+3gaZLSjLosBuIEs5IjuOvHwGJlRAu6in5MCSJBB4=
X-Gm-Gg: AZFdTZeTN7CH5edZnK10XtMXcWKbGROKZ0kz4I3Ev6p3L4M8F5jRrVwC8ruR6xjuF6M
	cb6YAslgJrAl0ObUDmx/UqUr8P1ci6IX6S1U+kH7XZdUUgYg70as0nbgImGFM6v6YXWv3UQriMW
	rT1+xFoKzbmvJzPyszCJNXgvhPKsQt6Y/EUti2fGFL24yXV0lKpwYW5pzYyTdy5Zd2pfGvRhg5W
	n8t2O3pK2m4PW+YBLY6DUJaPM2ceUu/Ot0kHu1VSor43R8TVcOkRfkwF3/aLhXbBhlaF00bmXQF
	1RZHDh//ePEy6mNOtloFaVNLz/PDMxR+7ilpHNW58heMHgyHNM7bGs3moauuBEO4IaT0tzNrieT
	N393o6w84tC8oA6573UZtf+qL6CRYH0MvRPWvMTzGDaGYO21BeuiOZRm12WFeUHIbZWIhm6FK7L
	Q4kDDk0pyQqWVZEzBdEV0FaqWcXhnVICk/E5IyJ+E1fDT83oCgFnejAvw9tNZIm6byNx4m3MHKD
	RmR1z6iG+3fgqx6PMkXqQwXilTZHl15ptY5BaDXkYHMl4o8flL2HOqmHGfLiTXEgCOJ2vTlhAMX
	h5babucADXPNUmLomaoS9TOhyEUBiGLZtqlgQodhF/LnZ1w9GIKcTa9v7Bymlv0cVMKpp8l8ssu
	Oq58HkUdFCjpiHANR+vpr7J3p0xrCu7Mk4vvT6EqEPFwXgRKIzx5eDz359Ua+vHGR5ktCQhnglB
	l5PwGhXcveqEQEa7wQ9Jd5SWZ4olzKQzKgXzCb+peskGhWrPEsvuZ/bOgVADZnqgcliizg51eBv
	7BW9p14LUUfzpvcEdU=
X-Received: by 2002:a05:690c:c623:b0:8b4:c615:62fa with SMTP id 00721157ae682-8b735b8dbcdmr17000527b3.61.1796874200973;
        Wed, 09 Dec 2026 19:43:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm18831007b3.17.2026.12.09.19.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:43:19 -0800 (PST)
Date: Wed, 09 Dec 2026 22:43:16 -0500
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexei Starovoitov <ast@kernel.org>, kernel-team@meta.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Message-ID: <axof1Lx_GvDBM5IK@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>
