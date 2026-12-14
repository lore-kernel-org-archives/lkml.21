Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272737;
	b=ZxBW3GAcKS0wQ5igicWsHWyAdvVBFxQiLexyacE5huvhGCsJEgGJnVkVd15tWIlX0THv
	 1CDZ2LCRK23te4Vg1ANA+xcPBtm9QZfMZNFmdo3FOxG3XIe26C1l+9stljS0/TIa9QOyM
	 VGNW7zQH8b0Ne4yLXWtlVUdQPuXhDAlxSdnABO8+Mrw2bm22mxOwUNQk28U3aY4/7HqRc
	 OduhgWBHV73eYF3mqdTXbCqjUTOlwrqyJ+plY655+U9k2Dyg1agB4hXgcxbsLoC12Zec3
	 0BEOIxiTtYa+XUE5SQiIMAfikjlUREy0EtMq6If2j1koWUqBo0toieGbEoUGxnhqHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
	b=r+9MrMF7TZOgsYV0jHcdk0Kp+S4yyBITHG7gwj/XpSWpgMzTr0ke7e7k2QKsgaTCwVAQ
	 QQk7ODXeCGdJqjcw3Gb9B6vKXZqYAoIGQvGIbDoTJVkAj2cK4OTGxlMkQcLor36eM6Aiw
	 tWjpOZOyJxl17t0dthqfh5rNHtLqo7j1hm0+crKaDnONM0rw/LQJb8247pE0yFNGszi0y
	 CF4PN24KKXaWjQqtQ7tz5305ESKL+SHfA0ZJ6eStNOo8Q8w1WMBemkRyq4oa8jeiuTU0/
	 CgExNCtEKJiT/10SaRYEjxXMeffO59e+qkTHx0KJN+mXaGkhx9IMw7zbIt3w79Xldeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sVd/OKqg";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DE5606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DE5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVd/OKqg
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso21336615ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272737; x=1797877537; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=sVd/OKqgl0GjNX3chKPU8v7+U80+yRY2Eg2q6W6+/X9lSu4bveHLvqL1OANGYqCxib
         7AUcOtTrDVFDVU8G21Yf/5CxQim1tvsW7CrjBs3Q0G1YKqs35Jf2IpbbJemxrc92Vry6
         izIt//8cexASjxxya8lIOPhrmNyPC6AL3WDi/Cd0tSgIitwzHv2SDpc5xWcyzuT/MJnN
         BD7Bifteh8miJAZfm370uOX+ZbBREDbMopenD9yNyuYNe929Bcgud9KaDxRHwFw1SI9h
         bbM+N+QXECxUzdn2vNxVqqfZaw6dfs/mV+zwpdRUJYo1w8Mtvm3P1XSwPTRX9GC8+0hW
         zk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272737; x=1797877537;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=NDXV4TTMyIIg7EtVVaoIWsDmewPZlCQLUlRBw0p+41eRisfRELjJ3T5zVL/6I8wPJO
         mMucM48fyza0di8FDE/cT1ZSMslfPepG0Ff236PewWVRriHOG6er8jM8VY5ILgqJU7pG
         p6bC674QYbGp0fm7bkn2hjSr0vPqgJwq9FPjZaLYsHbpDECQNxin/zL4DlKCkhBxJc8s
         OIA/y5B8p6YJauujGijzJKfPwdNIRe9RLP8bFWnLYiU0DiLfoA4BMSKzewVugslnrpTU
         OWsBCnMlzAgb7lh38QzvNMVsR042gfIqrHtRXfJ/V/tXXsBUFNrVv5TNQ2RK28KmKX7m
         SNEw==
X-Forwarded-Encrypted: i=1; AL+hErFbzcuMJDW9AI9veO5tj3I3bpvUGgkGOBLc8oLJRzqrvo+hBOPwgi+qTzDv7iWG0btbG+pZXt1r2jbaKTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbHWp7WTy7mg/fHvxFz51r3xDw7YLVpNEZKmPhZ8bOiuoXi4L4
	Pl0s8joI6tRAiIrw8/g8IzRbolZPFSk4dNMIyq5ySQFC9ku0uubtiXLr
X-Gm-Gg: AZFdTZftKXfXmkmCm+mEZxnV3/C/1azLNFWr3UKrsEdcESCPz0x6JTnkCZMD/u6acrx
	WdAaCGHG9D5wE6wyzEiSS2t6OmI0DFJ8Inc3VVdD74jCbyvIQAD3cnMp6iSGfqb8KcFEICXbkCI
	313PwqAQuMQWhmhj0r8LfrrQF6G6G/0uwsGYoEZakPIBuhOYx4CI2b+s+kq6eqNzvJPtH87My9r
	PRyaPkNhgtz21zwPyaOGxyXdcN/BpcYgML9nbNTfQyNqzTCep03Jdgb2mndRZRqD8vsCIvqIcs6
	rJu82Y/u3BsWC7nDTxK6VO8paJGTyiaZshufSnoKIZ5w/lSXowVd2Sdzj/cY3ekXwdBKP0Kb572
	iutAn+bfUOrevY0QaNaaJOHjI8Aod/t5MZjMpJIjCjUJLp/ay9o91/4kDzWJZi3oEb9uTrJV7fL
	iwRfIw0V+qH1/KSlpuJeEtX9FvCwuc8lFANEuyjCqqb1l+qjoTlAJda+eSYYNdksUOQ5nmi21MY
	p6dWKFX6TM3i4g8yY69b/EACWojqM+Il4hQ7AycS7Q6oBiu3on5nx2UCEoZczp3WNj3K7vRv8FH
	Yvgat46iKFXSiAZsiHdQhbzb/6Uvr1OcaPNWGkrPQRusCkTpWPvCPQVUucM=
X-Received: by 2002:a17:902:db09:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f4a93df0d9mr57072615ad.48.1797272736636;
        Mon, 14 Dec 2026 10:25:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f501c5c546sm1693015ad.76.2026.12.14.10.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:27:12 +0900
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
Subject: Re: [PATCH v1 08/14] cxl/extent: Validate DC extent partition
Message-ID: <ayA1APN-FIxUohMr@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-9-anisa.su@samsung.com>
 <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 12:13:11PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:32AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Extend cxl_validate_extent() — the per-extent check of the add pipeline
> > to check partition membership.
> > 
> > Resolves an extent's DPA to its containing DC partition.  Sharability is
> > a property of the partition (part->shareable), taken from its CDAT DSMAS
> > entry.
> > 
> > An extent from a sharable partition must carry a non-null tag, since hosts
> > sharing the allocation key on that tag.  A null tag there is a device
> > firmware bug; reject the extent.
> > 
> > A non-sharable extent must carry 0 in shared_extn_seq (CXL r4.0 Table
> > 8-230); a non-zero value is rejected the same way.  The dense 0..n-1
> > check for sharable groups follows in the next commit, once the whole
> > tag group is collected.
> 
> "follows in the next commit" loses meaning after merged. Maybe: "The
> dense 0..n-1 check for shareable groups needs the whole tag group, so it
> is done at the group level."
> 
Reworded to your suggestion.

> > 
> > Based on patches by John Groves.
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
> >  drivers/cxl/core/core.h   | 12 +++++++
> >  drivers/cxl/core/extent.c | 70 +++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 82 insertions(+)
> > 
> 
> snip
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> snip
> 
> > +const struct cxl_dpa_partition *
> > +cxl_extent_dc_partition(struct cxl_memdev_state *mds,
> > +			struct cxl_extent *extent,
> > +			struct range *ext_range)
> > +{
> > +	struct cxl_dev_state *cxlds = &mds->cxlds;
> > +	struct device *dev = mds->cxlds.dev;
> 
> 
> Since cxlds is right above, perhaps "struct device *dev = cxlds->dev;"
> 
cxl_extent_dc_partition() was consolidated to cxl_validate_extent(), so
this no longer applies :(

> 
> > +
> > +	/*
> > +	 * A device-side error could cause end < start, which range_contains()
> > +	 * would treat as contained in any partition.
> > +	 */
> > +	if (ext_range->end < ext_range->start) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> > +				    ext_range, extent->uuid);
> > +		return NULL;
> 
> 
> start_dpa of 0 survives above length check and is rejected below.
> Should it be rejected above as not a valid length?
> 
Yes, since this function is consolidated to cxl_validate_extent(), the 0
length/wraparound checks live there.

> 
> > +	}
> > +
> > +	for (int i = 0; i < cxlds->nr_partitions; i++) {
> > +		struct cxl_dpa_partition *part = &cxlds->part[i];
> > +		struct range partition_range = {
> > +			.start = part->res.start,
> > +			.end = part->res.end,
> > +		};
> > +
> > +		if (part->mode != CXL_PARTMODE_DYNAMIC_RAM)
> > +			continue;
> > +
> > +		if (range_contains(&partition_range, ext_range))
> > +			return part;
> > +	}
> > +
> > +	dev_err_ratelimited(dev,
> > +			    "DC extent DPA %pra (%pU) is not in a valid DC partition\n",
> > +			    ext_range, extent->uuid);
> > +	return NULL;
> > +}
> > +
> >  /*
> >   * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
> >   * to its region/endpoint decoder and ext_range, and verify the range
> > @@ -133,6 +178,8 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  {
> >  	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> >  	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct device *dev = mds->cxlds.dev;
> > +	const struct cxl_dpa_partition *part;
> >  	struct cxl_endpoint_decoder *cxled;
> >  	struct cxl_region *cxlr;
> >  	struct range ext_range = (struct range) {
> > @@ -140,6 +187,29 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> >  	};
> >  	struct range ed_range;
> > +	uuid_t uuid;
> > +
> > +	import_uuid(&uuid, extent->uuid);
> > +
> > +	part = cxl_extent_dc_partition(mds, extent, &ext_range);
> > +	if (!part)
> > +		return -ENXIO;
> > +	dev_dbg(dev, "DC extent DPA %pra (DCR:%pR)(%pU)\n", &ext_range,
> > +		&part->res, &uuid);
> > +
> > +	if (part->shareable) {
> > +		if (uuid_is_null(&uuid)) {
> 
> 
> Is the partition lookup needed here?  The decoder containment check
> below already implies it, since a region's decoder sits inside its
> partition, and cxlds->part[cxled->part] gives the same part.
> 
Yeah the extra partition lookup isn't needed. v2 drops
cxl_extent_dc_partition() and uses cxlds->part[cxled->part] directly.

Thanks,
Anisa
> 
> > +			dev_err_ratelimited(dev,
> > +					    "DC extent DPA %pra: sharable-partition extent has null tag (firmware bug)\n",
> > +					    &ext_range);
> > +			return -ENXIO;
> > +		}
> > +	} else if (le16_to_cpu(extent->shared_extn_seq)) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU): non-sharable partition but shared_extn_seq=%u (firmware bug)\n",
> > +				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
> > +		return -ENXIO;
> > +	}
> >  
> >  	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> >  	if (!cxlr || !cxlr->cxlr_dax)
> > -- 
> > 2.43.0
> > 
