Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037578;
	b=muvajIj11sweCk6IEXZyjm+XKFg6l0630hNPDDR2tmHmgGNoanAbPSV6JAMmygmo33Y3
	 D9g7Abf287d7mOjaqvLuoImXhckQ1mE1WMY3KiojcBJmulGv3AbjUJBcCWU5uNcZEu8GF
	 A1FAXx42vwrdBY+8nJaH100V8FSNmJlmJruT9RXwvR82R6vamzmFoPbhXmY9Z4EWqUm2A
	 zjAC8qwiQks2AFkvevg/xnfj2DI+TGSHdkurDYeqSahKxik04i2C3Ww/GHBEkndKZjhU/
	 hxVlA9euU2Wu/xlY2TQE3UkykvP9etEUw9Mi3ZSH6eeBh7UQlBrdzJB0yPcjI93YChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
	b=Jm6RJex41VlA9Q8veRnjCdHfz21U5FWrYaz9YPUfFJ3Pdqd4gWpeCRqv/X5JygA87imQ
	 RdneY+Lhs+0i6cSKR4TKCx/4bqH/08BYRGq/I6ug8dfaF9v90VRyXpSPPVQEdBzNWhhUk
	 cnjKa+22bCincVbk6GdIrieMyS6UiOaBR9JAUEA6OplPdwlS8SpwNj1eHpeSLasvddpYB
	 UvKYMuG9weM5tjCo9mzBWdyOqmqw/Vs8B+p3WncyPGxg2cIuHfWQV5r0pvDLvPbsyBz18
	 21ofQHXsiNYmp+C8SymqrrKWqdALwgZg5Q2ofLgJfsadzUfMz+5bajRPkydVQzqj4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfjvGbD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA41E606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA41E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfjvGbD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so3509268eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037577; x=1797642377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=VQfjvGbDqppEd9KMTC+z3+cVWB49dPOE1HL3HQBxfDCRrA+1a+bzEVvQLTeKSQSvpd
         Bt6OPiMj8cgoQ/mrp5nKhPUl7F9BEIlaJ/rURV7+nptoohbB0ZVfxvCQJhlsPW+iOMwC
         0mgiRDmMgybcBOGNJCJ5rLPzmZAy35vm5VG9gFhyg1i8hDSMDF3zLXOje7oAaaXBIPuh
         8gpbbE0ZhJLvA5sOVlMN0TGDHWINrPqJAMtaZOWwE2xG+XFLH9EHZGIMpCG71fSl2Uhe
         9kKX2ZJJNHiQdJc5hFJF4mpe2LN5FB7VejvpW31f1HKwZdHT7D+0hyLTm5ynnyatH119
         G7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037577; x=1797642377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=jzx6TmqSTvXxgRqRv/wLqjlMGp5o3euWrWRNFCihcb5tDl/yasuGeyOHltStMwXiIT
         irHIW7L+9ngVJ3CSkgEH1sXk4gNr3LVEHNRP3H7yrOBQW7HCjf06YkxdHEt28bVaohr9
         a/VitlTcggkQnc15+uDGvDcLK8TaZ3wGLWGFVt4L7zx5zpC3YewhUCgXFhYxdV4tsrI1
         qMG3U9pKh6hejINFFv/JAhIevS5iHJsKncC2hzrX3o8+wtI9JqmgwmTSDJFSYR+5UUcZ
         m5wIMA8OgdMO0LM+7k7FF+Z9qePF7LZxXFATsX+NxeeRZp8ZcirH7DsKHZxwlxm3FIjk
         Oe7A==
X-Forwarded-Encrypted: i=1; AL+hErHavrpcIhL6NYUZouoGJfZuNHzN0SBexsSbDQs/9ZqbfNHlr+JXUlzOjtEi3+17GQCNI/vaXl9KnbYb5XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh++bqnVVNKbwgZQTH/cTMOvVDUBrm3O0Woup3ehK+qZ3Dm5/G
	NGAy6SriExRwZ9BGoWxDBxOya+lsF1Ax6ocwpCidAGU4rryNPRHRShN7
X-Gm-Gg: AZFdTZf+pREoiPw2DeX64HnjxpxoyZGbVQEFnw1kz4RiGr32J6Gps3dtsi102eMxXMx
	xg2j595suAqAo94O8u5afyAHycqARxvutJRpz/wZSw57Rxm0m7UdySoHQ4qKw1lFEc70WXDnY9A
	6nChmGOZBhnB2MZubaAM/wkPh50K7OpWfZvK+W3+LpnC/ZkL1E9qNLYAVriteRlIVKtp4B341zk
	nGlYF9luW6XvUYaftie39QZYunEqEGWZdEAi+H7Bg/CyKzz2v8nJUfzxsOiPCPh5UGNSu5ysgDo
	MJWr+S/HVUqdNGX4h6uR3EBYD8DW4BNQyagLDtxBXTJN70/lSi/UYTP4XQsDvE6GxjvrHAyjIhG
	gkS0VY9XeeUE8k1X5Lj1VThOa7SkVvxcwPF6pbhqWzFvD1UhfzCK/AAmuMjFW7hFk7wfwPZVwgj
	3MfwcRQ9GxIohHxVnEkXsY2q5IUZKXhW6YwYxHxkfOViZmQ3ILstamIjpf5tN/WuK6YNYj13u76
	lAYfF5x8UG636BYm/u1ENpUXGbZNBBuK7Cx3Uk57AOUrgh6TuLJY6IND5/5f5VVFBDTNi9hQWdd
	TAxvwvgJBY8eCl7M7dAz5EMVFxcnZuaDrSM8ACbE0PWN3a0bwgnGRBEVJHI=
X-Received: by 2002:a05:7300:3b28:b0:377:678:2309 with SMTP id 5a478bee46e88-389e35ee342mr4616155eec.15.1797037576576;
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm1794023eec.14.2026.12.11.17.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 12 Dec 2026 10:07:56 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 07/14] cxl/mem: Drop misaligned DCD extent groups
Message-ID: <axyebG7JRqs6bqk-@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-8-anisa.su@samsung.com>
 <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>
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
In-Reply-To: <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 11:58:37AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:31AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Add an alignment gate, cxl_validate_group(), that cxl_add_pending() runs
> > before realizing a tag group: every extent in the group must have its
> > start_dpa and length aligned to the dax region's mapping granularity.
> > A misaligned extent makes the resulting dax device unusable, so drop
> > the whole group rather than accept a partial allocation that would
> > surface a broken dax_resource.
> > 
> > Based on patches by John Groves.
> 
> With one tiny cleanup below,
> 
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
> 
Sorry, dropped your rb because v2 uses HPA to check alignment with the
dax region. The check is moved into cxl_validate_extent(), where the
endpoint decoder for the extent is resolved, so we can get the HPA.

Thanks,

Anisa
> 
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: John Groves <John@Groves.net>
> > Signed-off-by: John Groves <John@Groves.net>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  drivers/cxl/core/mbox.c | 46 +++++++++++++++++++++++++++++++++++++++++
> 
> snip
> 
> > @@ -1395,6 +1397,19 @@ static int stage_pending_extent(struct list_head *pending,
> >  	return 0;
> >  }
> >  
> > +/*
> > + * Extents need to be aligned to dax region's mapping granularity.
> > + * Use PMD_SIZE, since cxl_dax_region_probe() calls alloc_dax_region with
> 
> s/alloc_dax_region with/alloc_dax_region()
> 
