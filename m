Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295427;
	b=RqYvWbQDj06x4Xz5iX2QhzgbXw1rM47QSRS62it3fSnL64AWT4fEEut+UhlPzGm23uoK
	 A9Pw/sOnQLXhkdomLM3nVep8LS7Dh2F6OqKldnr7cJhsGm0uXlbdOTKpQd3Mw0JSOtquV
	 iU6yjQm8pf4nFS2jcPesaaI6Ul9F/Cg2UK1R0/IINpc/A6JcMSTK1Kb6LT7SQPcG4kelj
	 J7CPS0LqZz72d2Ou45EhhT0hNcDQWQvP+Nkb7qzsGvfHPfpNbWLPKL1fPLvkOx7zDI/zT
	 70bCUjAgiOiUMRCxRi6yxw2xpGwDw6QIcBZoH7rqGKUNYVdeJTGBz9oP6QVwoq2GUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
	b=kmU942ZJnB/5EV62TgQbcFjPGspcoz5hkSmbwhHLJxSyUgsyzsdiM6ffLydWlZhzhGZh
	 rhW+HS1DUfNFW1dWQG1eelPSPHeNyp9eJdrm4C3M7LRGKgWpU0B7sCPR4YyLPMCNnBTrr
	 Yj8W5KL5mYMP19P2ekHIAlkWVUw7JcLhGcsmOAL62Vbz3yEkPBS/BOvwlaMWWPqNGhBMd
	 osZ1XX71Ilcn2B4hQidqs0hel06yHjQoNX6pp7cCMM+c7X37fADI0vsMLxqgtijhQvqEu
	 3sQ6oqKiOw0RG5xQtvFu+PaDaTGuzgTanCDCCLfFfashq/YRJdNzz/0daCddlccukTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+NpPl4i;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0639E606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0639E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+NpPl4i
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so407890eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295426; x=1797900226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=X+NpPl4ioV8giRyDzUhGSKW2yVhvrLAZKp9NUSBVXG9IG5dGDRIfBaGgsJhK/vVaJS
         +PWD7skLOw2mXmnhy4NiwAltHnOOUUyxAN34keu3ebOVEXq4sYxvyGVPaXNjUglpLFLY
         HZ+M9pAFIfyKp2Vyqk523itGGIr9BmZ1Y3EV6eDn51WtERlraQTBK7UlrwNHoyBe0mT+
         wZlz9UlJwL0aBNpZ10ISumknu3x3RqVQplPyPCjqo8+BaMFLDKS6mtZHQEuEsE4wBWXd
         FsgXjBkzuoRtkgIRfjq0IKuwcHauKKdFkSMOV2sGGCyY3CPi2pWS4D5E7qScO4OZ6PJk
         XLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295426; x=1797900226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=qkws8j7+JRL9FqiwPJcCEuDe8l3eefdxWGRGReawE9bGLEbn6X8dAp0QIUpePkoKMC
         JmJNsZoqo7O88SfkJUn1Tm9eQ7nh7P3IOamuoZrjOisMO0L7WddrNtaUCaWDiFNYbEOI
         KW5mK+xgc1KusPb/0mgnx4xfJzfa7H2quvU+0Rtp9bR9oVAPOPHwiulFL7bwl42QVGg4
         4bs7S46LWyEJ6KIFFrZOuME6rquSJDf2vUtH66P1dHW/a6wPEC+EXJgIJkSLBrVMed+8
         N/1wOdxh7pP8VtCuw0atN/a71NNgSZ8UfgC00VlwDFuR0MlG3Z4tstSv9JeismobC6Qi
         HM2g==
X-Forwarded-Encrypted: i=1; AL+hErE6B2pN8lwhQ2kFAfg4X7C8UVrVQeUn9Ig29b6+ROPTtDZ2UHvou7bCqaJSXzcU1fZtxZMlJ+aN8+AfOA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyYhkJlHDO+SpDl71JGt8TTJBXidaFoWVoDAZKx4fLWetidbkX
	BedD/OQiIgl9mX/HM4Vme7GKjYBZf2MJpUxI/jWpYhuBfNV/3oLD2AQo
X-Gm-Gg: AZFdTZfUV0L/5kOK40Fq0CV5IkyFTqvkEZAl+julK8fi99UxP/lFp1JCvD1k0iF509r
	wSH0OrKTBUl8HDVDZ23oPEGvRQALx7GxylYTFz+95pUSrssQ2+ZBfDHaFzIuOxHGm6dyR04wXXz
	HtG8YvcePKgDhxjQFJJu1NBxSCflfYuM0IQSppY44eXwgIvHldRrcd6RYuaWXxBhW9RY1Je6Vx8
	AbECl6Fjq02WuPMOFsqD0B83qFTPbTfzF8F7hXXoFF8EOMabzUCk/hB5+7EOT9MrwduYdO6ZqCZ
	PvmqnMh9pLThbenazAmU2QH7t/YCM2mWHx3VQzPNRKPVlqcYAdZ89cKTnCoKXoOc8bleINsp5/o
	zcRvHstWtQ8UZFZfJVweycgZCxTFPotgMv64l9gaKmzCsCCR+Swm2PFWNZWqsSRW051mHPcUpwY
	mairY5sTe+htqkH/q9VXEDVmjjSPRy7LaeZVMZqEPgVbHlC1JlBndQnsoxcphsMHXKNhp0EJe4E
	u+Tll819VWJEzeSEfEZvDwQul7ftIakx3ibHLYqpEHoygS1AKIyUJxzurzVMmv/OmElMyd/8uVX
	BWHFinhicJvbzKKu9oq61UOuds0xf8TFBcCDbMcbCQRpYsva2k0xqHHhLp0=
X-Received: by 2002:a05:7300:8193:b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-38a40b54f37mr496000eec.32.1797295425861;
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm613779eec.7.2026.12.14.16.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:45:21 +0900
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
Subject: Re: [PATCH v1 14/14] Documentation/cxl: Document DCD extent handling
Message-ID: <ayCNoed9weUh-rZN@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-15-anisa.su@samsung.com>
 <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>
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
In-Reply-To: <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:59:14PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:38AM +0900, Anisa Su wrote:
> > Add a "Dynamic Capacity Extents" section to cxl-driver.rst, describing
> > when CXL core accepts an offered extent and when a release request
> > is acknowledged.
> > 
> > Update maturity-map.rst to reflect initial support for "Extent add /
> > release event handling".  Overall DCD Support stays at [0] until the
> > DAX layer plumbing lands and extents become usable.
> > 
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > ---
> >  .../driver-api/cxl/linux/cxl-driver.rst       | 181 ++++++++++++++++++
> >  Documentation/driver-api/cxl/maturity-map.rst |   2 +-
> >  2 files changed, 182 insertions(+), 1 deletion(-)
> > 
> > diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > index 212df4fb8d63..28f6c0530c8a 100644
> > --- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > +++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > @@ -654,6 +654,187 @@ from HPA to DPA.  This is why they must be aware of the entire interleave set.
> >  Linux does not support unbalanced interleave configurations.  As a result, all
> >  endpoints in an interleave set must have the same ways and granularity.
> >  
> > +Dynamic Capacity Extents
> > +========================
> > +
> > +A `Dynamic Capacity Device (DCD)` advertises capacity in `DC Regions`
> > +and surfaces individual chunks of that capacity to the host as
> > +`extents` (CXL r4.0 Section 9.13.3 "Dynamic Capacity Device (DCD)").
> > +Linux calls a DC Region a `DC partition` (see "DPA Partitions" above)
> > +so that "region" keeps its software meaning: a :code:`cxl_region` is
> > +the host-side object that maps DPA into a host physical address range,
> > +whereas a DC Region is a device-defined slice of DPA space.
> > +
> > +Accepting Extents
> > +-----------------
> > +Extents are made available to the host through DC Add events: the
> > +device sends one or more Dynamic Capacity Event Records (CXL r4.0
> > +Section 8.2.10.2.1.6, Table 8-229) to the host.  Each record carries
> > +one extent, which the host may accept or reject.  A device offering
> > +several extents sends one record per extent, chained with `More`: each
> > +record has the `More` flag set to announce another incoming record,
> > +until the last record, which carries `More=0` to mark the end of the
> > +chain.
> > +
> > +For each record received, the host stages the offered extent on a
> > +pending list.  When the chain closes the host knows that every extent
> > +of this add event has arrived, and the whole pending list is validated
> > +before anything is accepted.  A chain whose closing record does not
> 
> 
> The code validates and onlines one tag group at a time. Only the Add
> response waits for the whole list. Should the doc say that?
> 
v2 describes that validation is done per tag group. The 20 second
timeout is also dropped from documentation since its patch is dropped.

> > +arrive within 20 seconds is refused as a whole: the watchdog answers
> > +with an empty Add Dynamic Capacity Response so the device can reclaim
> > +the offer, and the staged extents are discarded.
> > +
> > +From the pending list, extents that share a (non-null) tag are
> > +extracted into a tag group so that each group can be validated as a
> > +unit; a group that is accepted becomes a :code:`struct
> > +cxl_dc_tag_group`.  A tag group is one logical allocation.  An untagged
> > +extent is an allocation of its own and becomes a single-member group.
> > +
> > +Group-level validation (:code:`cxl_validate_group()`,
> > +:code:`drivers/cxl/core/mbox.c`) drops the whole group if any check
> > +fails:
> > +
> > +* `Host-wide tag uniqueness`: a non-null tag must not already
> > +  correspond to a live :code:`cxl_dc_tag_group` anywhere on this host.
> > +  The orchestrator / Fabric Manager owns tag assignment (CXL r4.0
> > +  Section 9.13.3.1 "DCD Management by FM" and Section 7.6.7.6 "DCD
> > +  Management Command Set for LD-FAM"); the list in
> > +  :code:`drivers/cxl/core/extent.c` (:code:`cxl_tag_register()` /
> > +  :code:`cxl_tag_already_committed()`) catches firmware bugs and
> 
> 
> The section names a lot of static helpers and file paths that can go
> stale. The rules themselves stay valid. Maybe describe the rules and
> keep only the user-visible names, such as tag_groupX.Y, extentX.Y and
> untagged?
> 
Removed references to static helper names and file paths. Kept generic
terms and user-visible names (cxl_region, dax_region, tag_groupX.Y,
etc.)

> 
> snip
> > +* The extent's DPA range must lie within a DC partition of the memdev
> > +  (:code:`cxl_extent_dc_partition()`).  On a sharable partition the
> > +  extent must carry a tag; on a non-sharable one its shared extent
> > +  sequence must be 0.
> > +* The extent's DPA range must resolve to a CXL region via
> > +  :code:`cxl_dpa_to_region()`.  An extent with no owning region is
> > +  dropped, as is one whose :code:`dax_region` has not finished its
> > +  probe-time scan or has no driver bound (see Recovery below).
> 
> 
> There isn't a 'Recovery' section.
> 
Oopsie. Added "Recovery" section to v2 to describe the extent scan from
cxl_dax_region_probe()

> 
> snip
> > +Releasing Extents
> > +-----------------
> > +
> > +A release may be initiated by the device (a Release Capacity event) or
> > +by the host, for example when tearing down a region.  A host may also
> > +issue a Release Dynamic Capacity Response not associated with any
> > +event, an "unsolicited release", at any time (CXL r4.0 Section 9.13.3).
> 
> 
> The spec calls opcode 4803h "Release Dynamic Capacity" (8.2.10.9.9.4).
> This section says "Release Dynamic Capacity Response" four times.
> Suggest using the spec name.
> 
Now uses spec name

> 
> > +The host-initiated path runs :code:`dc_tag_group_teardown()` for each
> > +tag group of the region: it invalidates the region's cached lines,
> > +returns the group with its own Release Dynamic Capacity Response and
> > +unregisters its extents.  The device-initiated path goes through the
> > +release chain in :code:`drivers/cxl/core/mbox.c`.
> 
> 
> This says teardown always invalidates, but teardown releases even when
> the invalidation fails (raised on patch 6), while the device-initiated
> path below keeps the group when it fails (patch 11). Whichever policy
> is chosen, update the doc to state it for both paths.
> 
Docs updated for device-initiated release and host-initiated (region
teardown).

> snip
> 
> > +
> > +* The extent is resolved by :code:`cxl_resolve_extent()` to its CXL
> > +  region and :code:`cxl_dc_tag_group`.
> > +* An extent the host does not own is acknowledged so the device knows
> > +  the host is not using it: its DPA range resolves to no region, to a
> > +  region whose :code:`cxlr_dax` is not set up, or to a range that
> > +  overlaps nothing the host owns (for example, an extent left over
> > +  from a host crash that has not yet been re-claimed, or a duplicate
> 
> 
> s/re-claimed/reclaimed
> 
Applied.

Thanks,
Anisa
