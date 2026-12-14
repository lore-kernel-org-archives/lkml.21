Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273469;
	b=TZaDbuw8UeuS8nd7ExQZI2Lrmur5p7GPlwqp0BfFY6HdakgJ06TQag/ExZvx0kpZNPpI
	 UYMUkYyj1g1DyVvx3ewBM9J5KNPNnegHaSlTCoFUdrdXXbx1wWVbHFkqa8xOh+/U/32wy
	 l9DTWF8FdciRqPI2WyPNDqzZj/chpl2eBtMlO3tA1HXare5WsOd0IyTqvVnVfS71peN33
	 SaufbO8fQgoJIOSW4j1WsxSAOXZVeOgspf2BsA7R6ByoSnCXVDPd39A2ZLQGhyg8FxXFg
	 AwpILmEMMT35ovdGwBw0CE3AvjHdvQJv5DKr7cn7XsuQqxPbs5UWad/mt+f4MzcO1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
	b=kkGR8XIVPnSx9UXJXWdf2Am8KfesYU+GSeSrSRpReEtf0lfTeTxuXSLTKthJlQqwbc7N
	 IE5sYOhcnbWRHW/FhbKBeGqFyHvVOsaz9E/H7NQiPoYF1FAcEGxZb+CWV5av3b/DseI0F
	 IchCWow7Eah40T03IB2QLOq5NV9gMmw2EP7BEcz8Y33ElTWpiPYr47UEEh1Y+qUeC2DEF
	 jUzGmYOSVhtDe7cWdb8fWm+l7Z7mkON7tWzgpKQcvU+fwxLC9pEruAJGdfjukBInoNvqZ
	 qHq9KoAq6vhMOvtJ15WBhPx3BIfMqZITam0yrXHo2tcpcYUzX+8c6Ip/v7q/xp74J6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHJxqSaw;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4255606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4255606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHJxqSaw
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1703089b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273468; x=1797878268; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
        b=tHJxqSawhLRhpBed/0Wfhs5kR5zAUqFniBbh738AW0OGOrL0Fh8owH8WMDLSy5381q
         YLtBfT1or5FPggHYCjyYexI/Bo3ejlSan+khlrRHqK0mwlBUvjtpWp+/GlJnHwkZjSiV
         p9adDqtJtSmkaUiLTZ3m+lskLpXolu13HgncrrV1snngjm76Qf/RbBQptJftc+m1wNeC
         4AL18+WsBjYDSMscPaeuOf70Ph7bX8brKC1gozKFxvTQqPwInMfjjFwvtlWH9Pv0znDh
         N8CcRvXmEbqHr0uuSCtleMu1xSq6qeii+WTU2G6RVDVQOmYE8QXEjguCqkJM7QybKoM4
         GL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273468; x=1797878268;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
        b=AtXkwwKJEWjn9zjx37FboZLyjsrJLyIyWk7FYjrjcpSTPua/Kecs5vOAXKKaOMofSS
         fjFCVXfHfawWRdQaXcj6jzzZhZu329SdcpwNT5F1ttRHHugzc2Sw4kQ8WulsEvvNnvz9
         I8HoVteSZPrq451MpxKREPaOQTG8xlQkTyB1lhmx07aC5cw0dIl3dt7yDimmQ+9M+tSf
         tCogJSFlmLF+nK/UVaQT8DVSknFG7YrupRHMraTlTsG/4vFt9As9dm+VWQSJsU8XaWrn
         sY2srAz8X9lVNJWZm/YF3OzRkk8ves8PH5dwGrYVC4XH2Cu+L+JISTAa+LjWJzQjrLKt
         iDcA==
X-Forwarded-Encrypted: i=1; AL+hErHjZsGUtlTrCN7T2eOE97+ew6d/60UiraWRll2L56MDaX3EAPS13efg6DDBhGtgBkqutoADOhdlbdcWR8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi14QciZQt4hmLsdwhI6+jjgWm5+sUeM1YPZOsqtR5Deat/1oK
	IJRWChnx9SYLYiqR54Jf090Zw1JoaV5jC71Nt4g3AG1mU7NE9xRcP9d0
X-Gm-Gg: AZFdTZd9XbZoTVps88tdhFiAPU6mn72G3UZ1052IdF/dsR0qpBAivJaJ0mttz8SZF4H
	PTbI/EAOGkUAJ7H+zrSHTcMo1A8ISxiyTQOjHQxMKArMziD6Jaakt+TdySPTkLJvVP0w37qP5Ww
	Sc8zwvPiQV/IDqEry+hBAsi/f6O2Ds7f7WlzYTRdZpF/UM6WKp58Enm1h9GHfWD3In03tJhMSYV
	fz/A0UCf3rlzOcxbx+7RVxIql/iUZnVco+n/K+Sl8Qigt/b3F2tI4F8KpEIeLf1K/yZGbwVuPCP
	kgWG/+szezJ/v5iphNA+vF2WdjNVJwHb3jZZW+k6fVzuGHPgIYwAo+t7CmIPhyzdXJ68cfH3DKb
	vsuaE8RxAfP/4hOBYwLkXOA+9mJoY3TcuM4yYvmf5tJcbQi6FPqYUp6yRrdK8q423nA6+coF10r
	WnE7rvJj4clbUkT3D+gsY30GWNjSaxLavjr0yRCSvapqRhoKnZckQ3oJfaEuJiV6SRMDFUwof/2
	6BuhCp1prKfRT3S0jcop379QMIeRZjI4yTPri+b2LL4ycpN4Y6cWQVzH5QCbgw2xP4FucX3OAtO
	vnfuXNKz3ZdSswM9461mSWEpW5kaYkPx+2x9In1h1vNRXt3K5NjtlfuwIMLkuz5G+4Ju0bvS7dF
	xd4+6
X-Received: by 2002:a17:90b:394c:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b8e0680827mr6051637a91.32.1797273467961;
        Mon, 14 Dec 2026 10:37:47 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e4fasm4299169b3a.23.2026.12.14.10.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:37:47 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:39:24 +0900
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
Subject: Re: [PATCH v1 09/14] cxl/mem: Enforce tag-group semantics
Message-ID: <ayA33Ed1-nmjuWnC@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-10-anisa.su@samsung.com>
 <aw3gc1ObD_K05Rn0@aschofie-mobl2.lan>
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
In-Reply-To: <aw3gc1ObD_K05Rn0@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 12:45:39PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:33AM +0900, Anisa Su wrote:
> > The previous commits added validation for individual extents.  Add
> > two group-level checks to cxl_validate_group():
> 
> 
> "The previous commits" depends on the series order.
> How about something like this "Individual extents are validated as
> they are added, but some rules apply to a tag group as a whole."
> 
Reworded to your suggestion.

> 
> > 
> >   - Sequence integrity (cxl_check_group_seq): sharability is taken from
> >     the group's DC partition attribute (cxl_group_is_shareable).
> > 
> >     For a sharable partition, extents have a shared_extn_seq number,
> >     which must be 0..n-1 for a tag. Any gaps or duplicate values are an
> >     error.
> > 
> >     The field is reserved for non-sharable extents, and
> >     cxl_validate_extent() rejects a non-zero value there when the group
> >     is realized.  Therefore, cxl_check_group_seq only applies to
> >     sharable groups.
> 
> 
> Table 8-30 says field shall be 0, not reserved.
> 
Reworded to say shared_extn_seq is 0, not reserved.

> > 
> >   - cxl_check_group_partition: verify tagged allocations
> >     don't span DC partitions.
> 
> 
> Func names in changelog read better w parens.
> Use parens, or describe the checks without naming the helpers.
> 
Added parens

> 
> > 
> > Each check drops the whole group on violation.
> > 
> > Tag uniqueness checks land in a subsequent commit.
> 
> 
> This depends on the series order too. Perhaps drop or say
> "Tag uniqueness is enforced separately."
> 
Reworded to your suggestion

> snip
> >  drivers/cxl/core/mbox.c | 138 ++++++++++++++++++++++++++++++++++++++--
> snip
> 
> 
> > +/*
> > + * For tagged groups, reject allocations that span DC partitions.  A tag
> > + * is an allocation identity; the partition's CDAT DSMAS entry is what
> > + * tells the host which attributes (sharable, writable, coherency)
> > + * apply.  Untagged groups are skipped — the spec does not define a
> > + * cross-chain identity for them.
> > + */
> > +static int cxl_check_group_partition(struct cxl_memdev_state *mds,
> > +				     const uuid_t *tag,
> > +				     const struct list_head *group)
> > +{
> > +	struct device *dev = mds->cxlds.dev;
> > +	const struct cxl_dpa_partition *first_part = NULL;
> > +	u64 first_dpa = 0;
> > +	struct cxl_extent_list_node *pos;
> 
> 
> Reverse fir tree order please.
> 
See below
> 
> > +
> > +	if (uuid_is_null(tag) || list_empty(group))
> > +		return 0;
> > +
> > +	list_for_each_entry(pos, group, list) {
> > +		struct cxl_extent *extent = pos->extent;
> > +		struct range ext_range = (struct range) {
> > +			.start = le64_to_cpu(extent->start_dpa),
> > +			.end = le64_to_cpu(extent->start_dpa) +
> > +				le64_to_cpu(extent->length) - 1,
> > +		};
> > +		const struct cxl_dpa_partition *part;
> > +
> > +		part = cxl_extent_dc_partition(mds, extent, &ext_range);
> > +		if (!part)
> > +			return -ENXIO;
> 
> 
> Maybe the partition can be looked up once per extent?
> With cxl_group_is_shareable() and cxl_validate_extent() this is up to
> three lookups, and an extent outside every DC partition is logged twice.
> 
See below
> 
> > +
> > +		if (!first_part) {
> > +			first_part = part;
> > +			first_dpa = ext_range.start;
> > +			continue;
> > +		}
> > +
> > +		if (part != first_part) {
> > +			dev_warn_ratelimited(dev,
> > +					     "Tag %pUb: extents span DC partitions (DPA:%#llx and DPA:%#llx), firmware bug\n",
> > +					     tag, first_dpa, ext_range.start);
> > +			return -EINVAL;
> > +		}
> > +	}
> > +	return 0;
> > +}
> 
> 
> Should this also catch the 2 region case raised in patch 6?
> 
The current function, cxl_checkk_group_seq(), and
cxl_group_is_shareable() were consolidated to cxl_validate_extent(),
since the partition is known from the decoder and cxl_validate_extent()
does the decoder lookup.

> 
> 
> > +
> >  /*
> >   * Realize a tag @group: assign each extent its dax-side @seq_num and add it
> >   * via cxl_add_extent(), then online the resulting tag group.  Returns the
> > @@ -1460,7 +1573,7 @@ static void extract_tag_group(struct list_head *pending,
> >   * the caller to drop.
> >   */
> >  static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> > -			     struct list_head *group)
> > +			     struct list_head *group, bool shareable)
> >  {
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> > @@ -1475,7 +1588,12 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
> >  	seq_num = -1;
> >  	list_for_each_entry(pos, group, list) {
> > -		seq_num++;
> > +		/* Sharable: device-assigned dense 0..n-1; otherwise by arrival */
> > +		if (shareable)
> > +			seq_num = le16_to_cpu(pos->extent->shared_extn_seq);
> > +		else
> > +			seq_num++;
> > +
> >  		rc = cxl_add_extent(mds, pos->extent, seq_num);
> 
> 
> Is shareable branch above needed? The group is already sorted by
> shared_extn_seq and checked to be 0..n-1, so seq_num++ gives each
> extent its shared_extn_seq anyway.
> 
Dropped. This function is renamed to cxl_build_tag_group(), which only
validates and stages the group before the Add Response. Onlining is done
in cxl_online_group() once the mailbox response is sent.

Thanks,
Anisa
> 
> >  		if (rc < 0) {
> >  			dev_dbg(dev,
> > @@ -1517,11 +1635,19 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >   * added, or a negative errno if it must be dropped.
> >   */
> >  static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> > -			      struct list_head *group)
> > +			      struct list_head *group, bool shareable)
> >  {
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/* Sequence-number integrity */
> > +	if (cxl_check_group_seq(dev, tag, group, shareable))
> > +		return -EINVAL;
> > +
> > +	/* Partition equality (skipped for null UUID) */
> > +	if (cxl_check_group_partition(mds, tag, group))
> > +		return -EINVAL;
> > +
> >  	/* Alignment gate — drop the group if any member fails */
> >  	list_for_each_entry(pos, group, list) {
> >  		if (!cxl_extent_dcd_aligned(pos->extent)) {
> > @@ -1559,6 +1685,7 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  	while (!list_empty(pending)) {
> >  		struct cxl_extent_list_node *first;
> >  		LIST_HEAD(group);
> > +		bool shareable;
> >  		uuid_t tag;
> >  		int cnt;
> >  
> > @@ -1581,13 +1708,14 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  		 * the stable sort maintains arrival order.
> >  		 */
> >  		list_sort(NULL, &group, extent_seq_compare);
> > +		shareable = cxl_group_is_shareable(mds, &group);
> >  
> > -		if (cxl_validate_group(mds, &tag, &group)) {
> > +		if (cxl_validate_group(mds, &tag, &group, shareable)) {
> >  			drop_extent_group(&group);
> >  			continue;
> >  		}
> >  
> > -		cnt = cxl_realize_group(mds, &tag, &group);
> > +		cnt = cxl_realize_group(mds, &tag, &group, shareable);
> >  		if (cnt < 0) {
> >  			drop_extent_group(&group);
> >  			continue;
> > -- 
> > 2.43.0
> > 
