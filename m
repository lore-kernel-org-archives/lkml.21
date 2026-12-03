Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332490;
	b=KsmP90L+lsE39XSx9zNam55MeQrlbStBdfqmYZWe7CEl8+Cn1ZSG1aTkAz+Jq0am2eiv
	 hUV/Xouz6HSv+BXZdL34eX3IIrbVVbYhdWFOh/FEzZcBcXcB1D3xpPQ5nazWt7xZAqoEf
	 DwwWfbeebLspcMEZkXwRETJY4XNZggAhbjNmE4AjU5T/uPcl7jJXYiHCbWYafXzpZz2i9
	 DNnMI07938aJ3FgWdufwylt5c2sGTaR9O9koGotp1vvE6G2pmVni4vmJung1olsSUcohJ
	 +3h657TKcum9SIWAcDuO/meRTFb4WO/v2IyCMw0SguSTPHVsozfxTh/wOrku5rcoYmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
	b=py3mDSYdjJfhzSDN0uLq8xKnWwIJKt4I5mY0WfUA88S3q6+dlET5BKOYQt6Kfr8HcxwA
	 JNttZHJ8DsjMNyEJiRdZRC2ogFR/97jWfTvyPfKzK9EdhQ+2QcsN/nJxFPyHRMXzpwcC6
	 dHn0qmB2WiDbu/C+WY//V+rklnN6CkGleGNs3OGIt6XqoLWU37DP+fLGpHs8hE1DjX4UO
	 ZqQFT0+lwycZLvaaAePxuoueYhfEQ2fYPhgi7CFNitvu1gWFntQVh3D86g3bmZheFOXZ1
	 MRnfbvtqlBsb8M0t2Jx4XpcznjJNCLE0bkceZ30QySTAFd0WMsga1Da42YYwYqf2EsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsJzFVtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93593606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93593606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsJzFVtl
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c7445cf85so11081cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:14:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332488; cv=none;
        d=google.com; s=arc-20260327;
        b=h3770KH+Yskh4vwOB9JZ3kqicL+ogzkxAFs/JYdxdHWNcEc+D8hKVbi8j0ADtdlMpl
         Avt3XHt8DXb5v6osNoFvlnloKU16lHpcnrmp1yYHdQF07dJnw71v4GjZIn2hUcjzUFV4
         +UOz+V0FPiwENdr3a2Nn5MV/zPa2PZWIydpV9WUky6qvACJ5hGFgGlq7uQfunOaGIVxE
         Qp/qzFcGxbfQlN4A7TE31UP3MxPdkCgcvWDayPu+Qe/XrCarTFhM1DA7Qo2tUNhUyJHf
         zQgSNj3yOkvDAxYscDtlTPCy6phLOKCORPKLaH8PCimnNuyCVhkWA2iHG7CXPMpYIIS3
         Vk7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        fh=utr6bmG9j5yCEKxcYD3iuZmboS3O8EXyhcIBSg7MA64=;
        b=j/EiIfFCtAh5JgBNA5mNwbMuK68pIvrUaSKSQlm7QFIRJV97cSYrRv32GV2zfgA6gP
         dBBNbc+dhuD7ovehbOc0PClR9sYPRbGxheHhHqzhLPHyBerGJJUFBRA+KBCBYWhRWzs0
         pKjfBGhY/Xs4IlQInz64GZSEmUQWBU8+LrqbpVGF48bT+9HebWkgZwl8NefiMKFTZ0MG
         H723nakEzxXOlmrL3gUQalGxDQVE6KmuE2c0eLBPS+M46G3yFcPjLNXlOe7Lr8h5+vbr
         buQBcfF4O8xc331MHQ6hd9QyqTY5XKy1tcfrNjyY6/hD3QsM8A0sahzyqEsZb++3Qrzu
         q6KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332488; x=1796937288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=QsJzFVtlOuBuGBDWTHg/BN/8XRyQh2YCcbznXGn+FDBDUceb5Iy8JitlSUN+Kk2ULP
         nVdinxhms4r666IHuJGCUVu30aDM3+r9BQppXnRJZ4Yvs36CQeFSLQUl+rg000noaPs4
         KCthvDmPf4c/alBPK2PCu4ZlzJpSXsYL3WgWk72hU4L3P5WGR9qS4BRWBGdQILWJYJse
         qr8eOLkyafHiqszuF2koSFlNSQOIP6xdNurybNienDKVDtUu/j2ql0PG5d1y6q8NeKut
         PwrgZbQX3ZIArq+UwbqLtgTim8QtbDFKWjCv197wlqSVYm4scp9DviTKzDsUPHqbvarM
         WWWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332488; x=1796937288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=KcgjtabE7JRPd+pqBKKT2xdVK8x7hO246MBC2bvzBN7+Nwa1K0H6Vr91dUDdYIqYYH
         uLVDCglXnbTQ8Iq11R17qOteC2tm1jR//laTcalQP1ILjOQNWrQZCKh6qIUXbfjwAQN/
         0+0g78RqynfSUbMexqoyOSMJlygTkTtZfTSxRc0WLas/LduZPaPriFtuSnaaezsexsyc
         26On8zrbKWdFpk2MLvFNvKTJaINLn6JSB2ez+lwTye5XBx8INtKMg/HSZtknZw9rBwwD
         1LW3RmbA9LQez3c2YK1llsWsnhAK/hKp1qRQbLJ0TqJ9XhbZsNE+apjbafRZMHmG+epo
         Q9hg==
X-Forwarded-Encrypted: i=1; AL+hErEJ59eAk0/r5LzgLgQmfqtZHfszPUbovl7Q1iBJC7p0/AilGl/bTqtd32va8v9qIlK7LauVeTE1bop/p60=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hmCaGcKBTDG3wq8oDaluSYZHymkj1jqujaly6Cic2vu6lzGSb
	OpzpTxN8Dv02lymaRXZoW5hei4zMwWpWIfGA8xLYqoc/8FpYcijh1xwBaPpE22qmL/9FxEB02DI
	pu5XKiZL1x8lloAPa9WKbtE+q5MeXyb5GP61RF4iW
X-Gm-Gg: AZFdTZfXo8lXngj1Rltnj6uE2Sdkh3azRAbVqKtejKmpOSETl8ZT2DpgSwWDypZ9+DK
	lnAhyYILyJT1uwb3bVaD3fIy1cJo+GXxJ8xNLCJxbGttD3v+y+S4/xgbMjKStttwLvzBLaSmUtq
	v0ltFwvT4AGrWDjc75tdj+QVopFFO3ZPyQqGYb0nM1tW3LCfS1hTTw59P+JE2op3ewZ+q88NVdt
	+eyqMDO51RzDFoUNBUrtudOY4T2r84qpmpuGeYRbGWyQ8vh/5CcVWaTjKOYYbd5lqQADfIcVVAe
	gxq52R6asifrVD2vZSZa4g5ZL2yuB1vqru5oAurj4KqC5zyiNG3sBrMrobcu/H1kNlneQFrWNYe
	e3l7hy9rqjzSPi2bfFQuoA5QRIpUOKyqyx+5wOk/J9iu/jGGBP12JAyLGlJE3Xr5RyWa3IkBduM
	//mNquRWxgd2WfmMAUOHXMXPmHdYndFHMRbw==
X-Received: by 2002:a05:622a:2487:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e36fa283bmr112611cf.31.1796332487908; Thu, 03 Dec 2026
 13:14:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
In-Reply-To: <aw2Gvmpwj90pM5Rm@google.com>
From: Danny Gonzalez <digonzal@google.com>
Date: Thu, 3 Dec 2026 13:14:37 -0800
X-Gm-Features: Aa3M54oYaoWIPf3ALja6ujm5RZNljFI3h-PeEJI-9M_b-pIkxl8iWh5ucc6627A
Message-ID: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Pranjal Shrivastava <praan@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jason Gunthorpe <jgg@nvidia.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Kevin Tian <kevin.tian@intel.com>, decot@google.com, 
	sheenamo@google.com, linux-pci@vger.kernel.org, iommu@lists.linux.dev, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:23=E2=80=AFAM Pranjal Shrivastava <praan@google.c=
om> wrote:
>
> On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
>
> Hi Danny,
>
> > Enabling ATS allows an endpoint to cache translations and initiate DMA
> > requests with Translated addresses, which an upstream bridge with ACS
> > Translation Blocking (PCI_ACS_TB) set will block as ACS Violations.
> > Because pci_enable_acs() preserves existing PCI_ACS_CTRL bits (e.g., fr=
om
> > firmware, a kexec kernel, or "pci=3Dconfig_acs=3D") without relaxing th=
em,
> > PCI_ACS_TB may remain set on upstream bridges.
> >
> > Update pci_ats_supported() to walk upstream bridges and return false if
> > any bridge has PCI_ACS_TB set, leaving the endpoint to use Untranslated
> > addresses. Ignore bridges whose config read fails or returns an error
> > response (PCI_POSSIBLE_ERROR()) so inaccessible bridges are not treated
> > as having PCI_ACS_TB set.
>
> As for this approach, could this be a one-time decision instead of a
> config read on every call? E.g. evaluate the upstream TB state once the
> endpoint is set up for DMA (after its bridges' ACS has been configured)
> and record it in a separate pci_dev flag, like the no_ats bit in David's
> quirk patch [1], rather than touching ats_cap, which is still needed to
> disable and save/restore ATS.
>
> I realize that's close to what v2 did from pci_dma_configure(), but
> callers already assume pci_ats_supported() doesn't change:
>
>  - arm-smmu-v3 sizes master->build_invs from it at probe but re-checks
>    it on every attach, so a false -> true flip (which ignoring read
>    errors now allows) makes arm_smmu_master_build_invs() hit
>    WARN_ON(num_invs >=3D max_invs) and the attach fails.
>
>  - vt-d, AMD and arm-smmu-v3 decide to use ATS before they enable it,
>    and WARN_ON(pci_enable_ats()) on the assumption that it can't fail.
>    pci_enable_ats() re-checks pci_ats_supported(), so a true -> false
>    flip in between trips those WARNs. My WARN_ON in pci_prepare_ats()
>    makes the same assumption [2]
>

Hello,

Yes, I think that would be similar to the v2 patch I sent out earlier.
I moved the check into pci_ats_supported() in v3 because of v2
feedback that adding a separate hook in pci_dma_configure() made the
control flow harder to understand for pci_ats_supported(). I do think
adding a separate pci_dev flag could help make the control flow easier
to understand instead of clearing ats_cap as I was doing before. I can
look at adding the flag as it does seem to simplify things overall.


> > Tested by booting a machine with an endpoint advertising the ATS Capabi=
lity
> > behind a Root Port with PCI_ACS_TB set; verified ATS is disabled and th=
e
> > system boots cleanly.
> >
> > Signed-off-by: Danny Gonzalez <digonzal@google.com>
> > ---
> >
> > v3:
> >  - Move the upstream ACS TB check back into pci_ats_supported(),
> >    dropping pci_ats_check_acs() and changes to pci-driver.c and pci.h
> >  - Read PCI_ACS_CTRL directly and check the return value and
> >    PCI_POSSIBLE_ERROR() so inaccessible bridges are not treated as
> >    having PCI_ACS_TB set
> >  - Remove the pci_warn_once() logging and separate helper function
> >
> > v2 (based on sashiko review):
> >  - Move the upstream ACS TB check from pci_ats_supported() into
> >    pci_ats_check_acs() called after pci_enable_acs()
> >  - Use pci_acs_enabled() instead of reading PCI_ACS_CTRL directly
> >
> >  drivers/pci/ats.c | 19 +++++++++++++++++++
> >  1 file changed, 19 insertions(+)
> >
> > diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
> > index 9cb23780093d..e3c78a575800 100644
> > --- a/drivers/pci/ats.c
> > +++ b/drivers/pci/ats.c
> > @@ -40,12 +40,31 @@ void pci_ats_init(struct pci_dev *dev)
> >   */
> >  bool pci_ats_supported(struct pci_dev *dev)
> >  {
> > +     struct pci_dev *bridge;
> > +
> >       if (!dev->ats_cap || dev->untrusted)
> >               return false;
> >
> >       if (dev->is_virtfn)
> >               return pci_ats_supported(pci_physfn(dev));
> >
> > +     /* Do not allow ATS if any upstream bridge blocks translation */
> > +     for (bridge =3D pci_upstream_bridge(dev); bridge;
> > +          bridge =3D pci_upstream_bridge(bridge)) {
>
> IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> SPT/UPT root ports' nonstandard ACS Control that a plain
> acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> logic and use it at both places?
>

Makes sense, I can work on adding a shared helper that also handles
the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
has been merged into mainline yet so I don't think it is possible yet
for me to update the logic in pci_p2pdma_path_blocks_translation()
though.

Thanks,
Danny




> > +             u16 ctrl;
> > +             int ret;
> > +
> > +             if (!bridge->acs_cap)
> > +                     continue;
> > +             ret =3D pci_read_config_word(bridge,
> > +                                        bridge->acs_cap + PCI_ACS_CTRL=
,
> > +                                        &ctrl);
> > +             if (ret || PCI_POSSIBLE_ERROR(ctrl))
> > +                     continue;
> > +             if (ctrl & PCI_ACS_TB)
> > +                     return false;
> > +     }
> > +
> >       return true;
> >  }
> >  EXPORT_SYMBOL_GPL(pci_ats_supported);
> > --
> > 2.56.1.708.g77570a6a1d-goog
> >
>
> Thanks,
> Praan
>
> [1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.=
com/
> [2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=
=3Dnext&id=3D9469bccaa3526dc3896cd59d4f25093fa1ae9a65
