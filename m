Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274727;
	b=ufT3z83NXHaGW76f4HKt7rUr6q68mC75c2zmnzVcg1AopjW1Z+zj8ZV/nKIJBCccN31G
	 kXtipTKnCtMWp/Pknm2ZR6anuC1LkHJzAY2bq8Htzqe3VCirRDP0i9+6ghLj5wd5sJLfd
	 IB0T9UBNui3QU/VKZoJoa53edGtTUaHkmDf4BFQ8suezsNywX51h5eAiV1MeRq38Yk9+g
	 ni2swUpCD4aRUADv4zEsKtXZJ45RJv5i+P1KhrZZ7qo/0m9rfa8vBTOxJ8rw3r2JQXNbg
	 QwSd1hL3pgS6JDYRHTLipgFkgbIPIG2b1197oQ2kudWsZR5Hzf3REI7WeQMcI5QXXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
	b=kpKI4KE2Lye5XTi/ndqW9KTMgDo234ADW8kt9qsY9OyYeDL4skTS2v2/bvbxoNgCn2aK
	 l0nwd7N45S3Slrmz08XxZQVlBK9pHv3LzD4qSn+g/TUnVwng6Wp+lTjgapoV7018XOVdo
	 STfFlJq7tyD/yeXhAVZcQTXXs+MH+tveM+LtVkilVdulD3k7ZFx1t86u1d6LectWYoC1h
	 5wJU96jue2ePfeyAPGiCpjQ7FYTID9RnosE/4sYg53XBTOBNMtgLXemqwznoP81EJb0S6
	 vucPvshmYgLGeplZ5kum3KvWeTxuz86bCyR9Y6WtxHpxlh4cUFTKJLPIYJ/JlGnO50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgoFJk+E;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EFF606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgoFJk+E
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2274769a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274726; x=1797879526; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
        b=lgoFJk+ECSa4H1vWYqaQ8fHL7q3X+mu9nULByvc6qzZ7IPe7xnq0wWvaF1QGL9vKIV
         idlSJcqyUpGOh0UcVbdS4gKgyI5k3txwycUG+bpThDnWWOYs1Niw3hLLFjoBZAetrWuX
         hIsk59fpDPoziMKDLVdm79XHhc9JhouZWJX9BMUC+/W8U+PdNjLFdlGe187rKF0jgSjD
         Qjwt6vzAJ17k4tZB1UySqSUfBGlP80q8vAMu7oGYxoGlMiU41hyVkGMHXNvAdGRm4DTM
         1S6FWqOvlB/8n5n32V1voKAihrD3cr/OUlKAP1MPCA729PNIBBp5wYg5bfh21YWMWlSV
         7xpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274726; x=1797879526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
        b=HG11EEYFq8ignwWLlWvpPwII0PCIgJjuGARh1cPk6aL61uovl8STv4U9DJLAsZFKqC
         Ozn7DoDvuFYCZco2xIGLhd7eVI7VKlV8UV9iTu3g6m94JuGln4e6POTpXy1EDLe3TA7I
         ADY9ZNh9/f+Efb4lMGSABR+heQhagsVGbPwBt/ApHEroBJ1mWSbMXHnxivCoYV9tUSgl
         YANwcwSTW4rJpEc/RaVY+6TDV+euQu93uL6FSKVHFOYNM5RH7JpzCBZCp+Li5DySNC8c
         JwNUtnHAKC6iEWl5QaCNlXnY8X/NSEVQNil1IJfvajdWWhcs5qIPJ6mcKfWhsrv8+pfT
         rgQQ==
X-Forwarded-Encrypted: i=1; AL+hErGlW5J2yaJ11yUsYrXJVOun/igO8jQn9f+rL6P+BRWrUYhpVPTOYvKSQRIbc49rKiAsq82xgqNZoKFOJyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFusIjsRhMzrqtd1g/lxHOJEEyXyMz75JDSP9vq4XDlfpFOSF+y
	YDf6Xclomq2CBFHFUPwiQwNTlu2QXAeDpkDrPIGqrqTjNJroapHRMKnf
X-Gm-Gg: AZFdTZcT810fLnKiYxKUM8Xi+ZT/SyTRvbaI29Qt68PDOn3EcfYOyj98mbjx7G0fj13
	Edw0wFv8EJoXTzo7tNJ9BVUg08tYwVZfCGarmoHp1uCpeQZrfIXWN42K747MwIrUI5Q0SGw6Gqh
	15Qncx+INNDB+d9zKSiFyX9BwF1XepbuUKFBHeI2Rt0cYCXdQ6M8GI37ZZO75K0ZAD7Yw7dfXmZ
	45SnRbOdsTaFV/O4Izjvofxb5r2Wnjs+9/tTfx1Ej1aFfTpbwmytqvWznEizkc0ltTnNAgG9OG6
	kU0YzzkHlR87aoYLgW6VxSnxkIYNkzzuLH365FZqR75TdjeeP2KlH18pu6qrrQ9isv1UpRd5U9x
	9PnIJ90ZlJkVqDd1j5txJQlEuoW0Ur1yQpxGtpL/d29oUzDJ1xESzAXYQPP3QCMkIzPlDZlnoXH
	LeAnTtijMB9sdyIieohuuOMJccxB448QLjQch8nt1h3meFhmv/bXwx4h6lB46As6d7ReGV7nOol
	uII7zB2d593XyvUdAJSqrsTr4naA8xK4ll4LH/v0VU/tqaBdb0YAzBIBXHsD8qLjs0JaMfI9rMV
	Mg/DC+8qmiEcIGbXNGBjUWDFlh5ATebKCPCBStpnRNyyJzS4lqIWhcxwnkg=
X-Received: by 2002:a17:90b:17c6:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b8e9fe1bbemr5024146a91.22.1797274725813;
        Mon, 14 Dec 2026 10:58:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5583c3sm1250755a91.1.2026.12.14.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:58:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 04:00:22 +0900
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
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <ayA8xn5WaNU5bka0@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
 <aw3kND2j37PJowuI@aschofie-mobl2.lan>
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
In-Reply-To: <aw3kND2j37PJowuI@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 01:01:40PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:34AM +0900, Anisa Su wrote:
> > A tag uuid identifies one allocation across all regions and memdevs,
> > but nothing checks a new group's tag against the allocations already
> > live on the host: cxlr_add_extent() only compares it with the chain
> > group being assembled.  The orchestrator owns tag allocation and is
> > responsible for global uniqueness, but if a firmware bug or other issue
> > causes a repeated tag, the kernel should also reject it.
> > 
> > Add a host-wide list of live tag groups with non-null uuids.  Null uuids
> > are skipped because untagged extents are not associated with a single
> > logical allocation.
> > 
> > Check the list during tag group validation and return -EEXIST if the tag
> > is already live on the host via cxl_tag_already_committed().  New tags
> > are inserted to the list via cxl_tag_register(), which inserts atomically
> > under cxl_tag_lock.
> 
> "is already live on the host via cxl_tag_already_committed()" reads as
> if the tag were live via that function.  Maybe better as ...
> 
>   Reject a group during validation if its tag is already live on the
>   host.  Register a tag when its group is allocated.
> 
> snip
> 
Reworded to your suggestion

> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > index 334a97ab583d..4a59db823af4 100644
> > --- a/drivers/cxl/core/extent.c
> > +++ b/drivers/cxl/core/extent.c
> > @@ -6,6 +6,54 @@
> >  
> >  #include "core.h"
> >  
> > +/*
> > + * Host-wide list of live tag groups with non-null uuids: a tag uuid
> > + * identifies exactly one allocation across all regions and memdevs.
> > + * The orchestrator owns tag allocation; this rejects a repeated tag
> > + * from a firmware bug or other issue.  Untagged (null uuid) extents are
> > + * not tracked: they are not associated with a single allocation.
> > + */
> > +static DEFINE_MUTEX(cxl_tag_lock);
> > +static LIST_HEAD(cxl_tag_groups);
> > +
> > +static int cxl_tag_register(struct cxl_dc_tag_group *grp)
> > +{
> > +	struct cxl_dc_tag_group *g;
> 
> Everywhere else in extent.c a struct cxl_dc_tag_group pointer is called
> @group. Can cxl_tag_register() and cxl_tag_unregister() use @group too?
> 
Yep, replaced @grp with @group
> 
> > +
> > +	if (uuid_is_null(&grp->uuid))
> > +		return 0;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> > +		if (uuid_equal(&g->uuid, &grp->uuid))
> > +			return -EBUSY;
> > +	list_add_tail(&grp->registry_node, &cxl_tag_groups);
> > +	return 0;
> > +}
> > +
> > +static void cxl_tag_unregister(struct cxl_dc_tag_group *grp)
> > +{
> > +	if (uuid_is_null(&grp->uuid))
> > +		return;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_del(&grp->registry_node);
> > +}
> > +
> > +bool cxl_tag_already_committed(const uuid_t *tag)
> > +{
> > +	struct cxl_dc_tag_group *g;
> > +
> > +	if (uuid_is_null(tag))
> > +		return false;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> > +		if (uuid_equal(&g->uuid, tag))
> > +			return true;
> > +	return false;
> > +}
> 
> 
> already_commited not really true. The list also holds groups still
> being assembled. Wondering if this check is needed, because 
> cxl_tag_register() arleady refuses dup tag under same lock.
> 
cxl_tag_already_committed() is dropped. v1 had a per-region xarray of
extents and a host-wide list of oneline tags, which could disagree. In
v2, that is replaced with a single list of online groups (no more
per-region xarray).
> 
> > +
> >  static struct cxl_dc_tag_group *to_dc_tag_group(struct device *dev)
> >  {
> >  	return container_of(dev, struct cxl_dc_tag_group, dev);
> > @@ -15,6 +63,7 @@ static void dc_tag_group_release(struct device *dev)
> >  {
> >  	struct cxl_dc_tag_group *group = to_dc_tag_group(dev);
> >  
> > +	cxl_tag_unregister(group);
> >  	xa_destroy(&group->dc_extents);
> 
> 
> Should the tag be unregistered when the group is torn down, rather than
> when its memory is freed? Thinking about deferred release in Patch 6.
> 
Yes, tags are now unregistered at teardown, rather than from the device
release.

> snip
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> snip
> 
> > @@ -1640,6 +1640,22 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/*
> > +	 * Cross-More-chain uniqueness.  A non-null tag seen in this group must
> > +	 * not already correspond to a committed tag group anywhere on this
> > +	 * host.  More=0 was supposed to close that allocation, and tag uuids
> > +	 * must be unique across all regions and memdevs (the orchestrator owns
> > +	 * assignment per spec).  Either constraint failing — same chain
> > +	 * redelivered, or two distinct allocations colliding on the same uuid —
> > +	 * is a firmware/orchestrator bug; reject the whole group.
> > +	 */
> > +	if (cxl_tag_already_committed(tag)) {
> > +		dev_warn_ratelimited(dev,
> > +				     "Tag %pUb: dropping group, tag already committed (firmware/orchestrator bug)\n",
> > +				     tag);
> > +		return -EEXIST;
> > +	}
> 
> Does spec require a tag to be unique across all memdevs of a host?
> Where is that section? If it's not 'per spec', let's say so.
> 
There may or may not have been an ECN in a workgroup that clarifies
this. I'll fwd to you

Thanks,
Anisa
> 
> > +
> >  	/* Sequence-number integrity */
> >  	if (cxl_check_group_seq(dev, tag, group, shareable))
> >  		return -EINVAL;
> > diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
> > index f7d7749d704c..79f5773f8f81 100644
> > --- a/drivers/cxl/cxl.h
> > +++ b/drivers/cxl/cxl.h
> > @@ -642,6 +642,8 @@ struct cxl_dax_region {
> >   *		allocations.
> >   * @nr_extents: live count of dc_extents in the group; the group is freed
> >   *		when the last dc_extent device is released.
> > + * @registry_node: anchor in the host-wide non-null-tag registry that
> > + *		enforces tag uuid uniqueness across all regions and memdevs.
> >   */
> >  struct cxl_dc_tag_group {
> >  	struct device dev;
> > @@ -649,6 +651,7 @@ struct cxl_dc_tag_group {
> >  	uuid_t uuid;
> >  	struct xarray dc_extents;
> >  	unsigned int nr_extents;
> > +	struct list_head registry_node;
> >  };
> >  
> >  bool is_dc_extent(struct device *dev);
> > -- 
> > 2.43.0
> > 
