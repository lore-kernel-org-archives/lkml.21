Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797637201;
	b=e/7h4NnOBf5KivF90tQ1y5QtbN7CLYDBYMiEArjuP/ODRTnd5rnU9mq3/MamnV+sAY4a
	 cWTbgBHXsJPFDRhcoWa5FbDUBdNVJkdaeODw1kwM1kCiMSqR138MIxsxq/b15W4COSlzh
	 3NrNRry5fv4t/m+Z1ZDkuwQpnotxjeU/1KN+bcZodwT6dG2mew+Ec1gX9CzBP/9rAcxe/
	 9xo71fAej6VSdI/jqp09HT3sJXlMIwIG+4N821Pn9p77IrIWfhXH+Vtgj1o6/u7AK16Rw
	 pNEjVmQYFykd09n6uUA95sWeo1L30YJVfR9fTfqKCGpP+09sDQ7YCtNM3i6oHF2le5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ko5JiZvDjzjUGYEJD5tjkNbmymBEuKl8I3GejKo6qDM=;
	b=GU/ovYjVl+AnNqAtqXfDQ/8emj7g+0sEJynmcIQWijWenuh+gaKSmguACAnrRE/5Xkr8
	 i9vMwFVP0ZX5JWDDVuw/sWfXkrvLDzBO28I4ZIihesiQyC/kReLEbEEaoIA/ixor3N6bF
	 MBBphQtdoMSZb1GiXPoLrW9bYETYry41OqpwqKeq/6/0TecCcRuMwJnZing2mrgQfTRbO
	 Gmt07+J6PEqUdgAm0SdaibRUwNsmZZoIieYJn4v8BgtL5kegX0quQZJCMeqXggzdNFCif
	 kPc4hA5uvZFLMsdzhKTJ3+wSKuC6R1Cvu1/7Shi1yEWVNU0iq115eOdtqC8pDnH6GuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bagus.my.id;
	spf=pass smtp.mailfrom=bagus.my.id;
	dkim=pass header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=H9u6+fpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC67606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=H9u6+fpI
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so23943061fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797637199; cv=none;
        d=google.com; s=arc-20260327;
        b=Fv0jDREIyXU+qN+YOmFBBcTnc7QKsAG0tIpXvlZvcoK9mDt882FCGbxuIHqc/rnTsW
         8AbpvBgpy815jwoZlXm63ZLF9tBdWkdror+0SyfsaT+TfBI/Ic2JPeA1UxyU8KeaswQv
         OFYIscQCAk5Su/nYOMIymKWoDL5Iwj63l7GaT0JTNWUVctIkEyLIETm8lYH01UquWGCI
         tTeFEmxckMJXZMrmVlNXdGSOdabHPaseH9f4VAIX8y4x/piPHyg430zBs5U0bZGbraf0
         0KCsYFpvZdmTWEcK9U6X21bZ65RYc/dtdo5ziQnoljZS1dwSxny+S1W3xZMYqeOLOyR0
         VDTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ko5JiZvDjzjUGYEJD5tjkNbmymBEuKl8I3GejKo6qDM=;
        fh=+Ot2dXp2BeZiFeeztshzefRoz77Ia4906P/3JFyTVis=;
        b=Yzz5Rx0J6JDIb6Tx+90Q+8R4TRHwIAaRtwHhpDpD4/XnlawLMHcebTfRBhouQf0hRX
         05mdSOk18aqwU6C6LWBB5bxalz1aM3PV5AquEZKQBIsRAJiDD+uVMAdAvmcObzWGC7Pd
         7pa/8XBMZ6S6Tz45ibwap9ZryXIAhdRkFETeiLRxfcml9Zk/XeHqLTTu2Y8rXwXbXb6z
         cp3/oKabPzl/zMLNI02TyNWCHDWP3X44rfvotsAXgUQky+10KB9CxboNGb9KUed8fawO
         dkHb9Lk2zifAAdnBVk5dayfrSzjER2taUG8YVymhEoYuDSeq1gIkTM/49nqQSLamYc5f
         p5mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bagus.my.id; s=google; t=1797637199; x=1798241999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ko5JiZvDjzjUGYEJD5tjkNbmymBEuKl8I3GejKo6qDM=;
        b=H9u6+fpIQEPd4GdrCBj7BaFjUg90zNBgOGGQwywXsI6wKjlxf5pvxYglBo22CQ30Iz
         C6h/B8dY4cupDw652HpMMmQYPyakpUccOmnN+43Ag1gWn3FybmXRmnHTI//AwxLE2p+G
         N/NH29p1Sl14qb6ThO7gQ87q703FH8ne4y/OY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637199; x=1798241999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ko5JiZvDjzjUGYEJD5tjkNbmymBEuKl8I3GejKo6qDM=;
        b=xk4ECqOuOUgHnhCUL7S9yVGEtJYtCk+d4kblTBOh+rp25yE+BI/H/yb7rI8O+jcnpA
         vjJO1LXfn6HQ1Mk9zcduDZ3vy+MPFubIDCgCADnWelar54I8zfsdhI9aswOHpDw4iiAG
         M97igjJCfUXwZXfNGJTK4tcujDIAcRJ4acpWCE3y2ivNHkFJK5nI0RvvyWY4YMTJuiqC
         TzJ3jzL5k5svZ1/EF/1DrHHyiWNGCLrK0J/vHO468KDs0Lgjo4oonorgvjvdJiwfbupG
         kgaRAh+PByk42VBx3GjBQXya4fSvUShwZ2EaBDkz7eqJE1ELdbnv3mrS280Vhxo1Nr2G
         0vsA==
X-Forwarded-Encrypted: i=1; AL+hErHiMG4g0Oau4t99XxuOEAhV+ku2lmpAr2bXzvVljFtuP1nTzSlz4ItBcjTf7UU4ZJGkT/JU/zPVKsld9BY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR96at/Ia2YoY+Bu9kmJ512h+WEf3kkWqlnmPgfQ3QWzGDjEdY
	t6sqbyv1IRVJF42fVdQxSC5uQv83epMmEXJbSQ/jqvqzucHEn/aj0pGS3xQc7a7gkNSgp0cRKcI
	ZATx9hU4qt8oKqx9lltjfE6mnqnm+lA+VW6VhYLmCjQ==
X-Gm-Gg: AZFdTZf3CIJCIWO0wu/l5WQs4P+62sne1mWbPVPO8WCs5wJw6xC4NVamgqFwT3M5Xl6
	nbEBJLlt6gewDg/plJuchy1LIL3jU68C7aQJgXq87wHV/a3+DY5VD6zBHXJ9OfySDxrDqncsdDl
	LvAMFIIIXMOe0Snn7GCFP1NZrTXn1rdAuMhDY/I+rFUps8X0SHeETQjYMl1g5VT1o3kYLWTIqMV
	D4uDhgF7XJv7AG7+ZqIIjIFrHZMV7u+RQU4FRQtsuOOLI+4s5QXms37bBD+/4XDZa63Up8kA3qI
	PYD89VsmyROL/bn4Zk207z9zLN6+AQqJZp1STqCH0bqKA5dmL59ta/4hGOmcGb0L7AXZB0lE/u1
	Ui/n1nv18Nvr2Xyi9HUHXujorujr7Zr2/WV1Lbl7iGGsAKSWZO8BwuBYnBg==
X-Received: by 2002:a2e:be0b:0:b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3bce0c2dce5mr9174281fa.26.1797637198554; Fri, 18 Dec 2026
 15:39:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com> <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
 <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com> <f94d9af4-bb61-4867-a6a3-07fff3fa129f@arm.com>
 <760fee64-d35a-4447-a7a5-25f4cef98b21@amd.com> <CAPAXV5m=uBJznY013BW6=7_H653qZJ6dh3Y7AgLEdnXDBMZj1A@mail.gmail.com>
 <e84412da-0051-4de2-91ad-c06789fbe0de@amd.com>
In-Reply-To: <e84412da-0051-4de2-91ad-c06789fbe0de@amd.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Fri, 18 Dec 2026 17:39:22 -0600
X-Gm-Features: Aa3M54qLcVfyUy7og7FI31q7lUHPXjA9f4JzAiVfTvevLOBLvyloN57TiQzOjAk
Message-ID: <CAPAXV5=rwQsFjmt8GkYeN_zg2r86Gg+WwnrtVf-m3=+-NuvL6w@mail.gmail.com>
Subject: Re: [PATCH] drm/prime: Respect the max segment size in drm_prime_pages_to_sg()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Robin Murphy <robin.murphy@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/17/26 14:42, Christian K=C3=B6nig wrote:
> It does for me, just add a comment that this is just another hack for
> the sg_table abuse.

Will do. One correction before I send v2: exactly 2 GiB does not work,
it has to be 2 GiB - 4 KiB.

With a 2 GiB limit, the second B70 crashed in VM_BIND on the first
import above 4 GiB: xe ran off the end of the mapped sg table (WARN in
xe_res_cursor.h, then a NULL pointer dereference). The cause is the
merge check in __finalise_sg():

if (cur_len && !s_iova_off && (dma_addr & seg_mask) &&
   (max_len - cur_len >=3D s_length)) {

max_len and cur_len are unsigned int, and xe sets max_seg_size to
2 GiB - 4 KiB. After a 2 GiB segment, max_len - cur_len wraps around,
the next 2 GiB segment is merged into it, and cur_len wraps to 0. With
a limit of 2 GiB - 4 KiB the same test passes five times in a row
(imports of 1 GiB, 4 GiB + 4 MiB, 8 GiB and 12 GiB, data checked).

Robin, so a segment longer than the importer's max_seg_size does more
than trip dma-debug, it can corrupt the mapping. The 4 GiB - 4 KiB
segments that drm_prime_pages_to_sg() builds today can do the same
with any importer behind an IOMMU that has a smaller max_seg_size.
Would a guard in __finalise_sg() make sense, for example only merging
when cur_len <=3D max_len?

v2 will use SZ_2G - PAGE_SIZE, the same limit xe sets for itself.

Thanks,
Bagus

On Thu, Dec 17, 2026 at 7:42=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 14:22, Bagus Hanindhito wrote:
> > On 12/17/26 13:57, Christian K=C3=B6nig wrote:
> >> So trying to make the sg_tables the DRM subsystem produces work for
> >> anybody else is probably fruitless, that stuff is in the process of
> >> being removed anyway.
> >
> > Thanks both. One more thing I noticed while going through this: the
> > table built by drm_prime_pages_to_sg() is limited with the exporter's
> > device, drm_dev_dma_dev(obj->dev), but drm_gem_map_dma_buf() then maps
> > it with dma_map_sgtable(attach->dev, ...), i.e. with the importer. So
> > my v1 used the max_seg_size of the wrong device in general; it only
> > helped in my case because exporter and importer were both xe.
>
> Yeah one of the reasons why this doesn't work correctly :)
>
> We also stumbled over the USB problem before as well.
>
> >
> > That leaves a static limit in drm_prime_pages_to_sg(), as Christian
> > suggested, but it has to be 2 GiB rather than UINT_MAX. The UINT_MAX
> > limit is effectively there already: sg_alloc_table_from_pages_segment()
> > takes max_segment as an unsigned int, so SIZE_MAX becomes UINT_MAX,
> > aligned down to 4 GiB - 4 KiB. When the importer sits behind an IOMMU,
> > iommu_dma_map_sg() adds the padding for the 4 GiB segment boundary to
> > the previous segment, which can pass 4 GiB and now fails the mapping
> > with -EOVERFLOW. With segments of at most 2 GiB it fits.
> >
> > So v2 would be: cap the segments at min(dma_max_mapping_size(), SZ_2G),
> > with a comment about the padding, and no use of max_seg_size. Does
> > that work for both of you?
>
> It does for me, just add a comment that this is just another hack for the=
 sg_table abuse.
>
> Regards,
> Christian.
>
> >
> > Thanks,
> > Bagus
> >
> > On Thu, Dec 17, 2026 at 6:57=E2=80=AFAM Christian K=C3=B6nig
> > <christian.koenig@amd.com> wrote:
> >>
> >> On 12/17/26 12:36, Robin Murphy wrote:
> >>> On 2026-12-17 9:02 am, Christian K=C3=B6nig wrote:
> >>>>
> >>>>
> >>>> On 12/16/26 21:27, Bagus Hanindhito wrote:
> >>>>> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
> >>>>>> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> >>>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >>>>> [...]
> >>>>>>>> Drivers that do not call dma_set_max_seg_size() get the default =
limit
> >>>>>>>> of 64 KiB, which is also the PCI default, so their exported sg t=
ables
> >>>>>>>> can have more and smaller segments than before.
> >>>>>>>
> >>>>>>> Yeah that is clearly a no-go.
> >>>>>> TBH, for the regularity with which this seems to come up, if we do=
n't
> >>>>>> anticipate any real DRM device having the DMA limitations of a 199=
0s ATA
> >>>>>> controller, I wonder whether we shouldn't just do something like t=
he
> >>>>>> below...
> >>>>>
> >>>>> Thanks, that would solve the 64 KiB problem. For PCI devices the
> >>>>> default boundary of 0xffffffff gives 2 GiB, which also keeps a segm=
ent
> >>>>> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() c=
ould
> >>>>> then use dma_get_max_seg_size() without hurting drivers that never =
set
> >>>>> it.
> >>>>
> >>>> I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_siz=
e() in the first place.
> >>>>
> >>>> As far as I understand it that function is really only for >20 year =
old HW and affects how the sg table should be used and *not* how it should =
be constructed. See arch/x86/kernel/amd_gart_64.c for an example.
> >>>
> >>> How it is constructed is an inherent part of how it is used. If you'r=
e building a scatterlist for a DMA operation, you have to take the constrai=
nts of that DMA operation into account.
> >>
> >> Nope, that is a bug I have pointed out many times :) See DMA-buf is ab=
using the sg_table as container for DMA addresses and that is what drm_prim=
e_pages_to_sg() is good for.
> >>
> >> How those addresses need to be spitted is irrelevant for this use of t=
he container.
> >>
> >> You only need to take that into account when iterating over the addres=
ses inside the container again, and that is an intentional and very importa=
nt optimization.
> >>
> >>> Yes, the dma_map_sg() implementation may merge multiple physical segm=
ents into a single DMA segment within the given device's segment size/bound=
ary limits, but it cannot do the opposite. If you pass a scatterlist of a s=
ingle 128KB segment while also saying that no DMA segment may be more than =
64KB long or cross a 64KB boundary, there is nothing that any dma_map_sg() =
implementation can do to correctly satisfy that impossible request, and thi=
s is why dma-debug warns about it.
> >>>
> >>> See how max_segment_size is used all through the block layer when con=
structing requests, e.g. bvec_split_segs() - yes it uses its own internal q=
ueue_limits representation of the value, but that is synced to dma_parms in=
 scsi_init_limits().
> >>
> >> Yeah, I know. It's just that DRM/DMA-buf is using (abusing) sg_tables =
in a completely different way which is incompatible with the block layer fo=
r example.
> >>
> >>> Sure you can say "oh but that doesn't matter for DRM because no suppo=
rted DRM device would have such limitations", but for as long as DRM contin=
ues to use dma_map_sg(), the way to communicate that to the DMA layer is by=
 setting the limits to large-enough-to-not-really-matter values, either in =
every individual driver, and/or as some centralised policy.
> >>>
> >>> Note that in practice it's only IOMMU-based DMA API implementations w=
hich bother with segment merging, so yes, at a glance the 20-year-old "lega=
cy" architectures might appear overrepresented in this respect, but only be=
cause all the modern ones have now converged on iommu-dma.
> >>
> >> Well it's actually documented that you *can't* use the sg_tables the D=
RM subsystem and DMA-buf produce with the iommu API, it's just that some dr=
ivers did it anyway before anybody had a chance to stop them.
> >>
> >> We now have debug code to bail out and prevent iommu_map_sg() from wor=
king and are in the process of deprecating all that abuse of sg_tables, but=
 that will take more time.
> >>
> >> So trying to make the sg_tables the DRM subsystem produces work for an=
ybody else is probably fruitless, that stuff is in the process of being rem=
oved anyway.
> >>
> >> Regards,
> >> Christian.
> >>
> >>>> We should either have a static limit which prevents sg->length from =
overflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pr=
etty much all other drivers do.
> >>>>
> >>>> See function i915_sg_segment_size() as example: size_t max =3D min_t=
(size_t, UINT_MAX, dma_max_mapping_size(dev));
> >>>>
> >>>> As an alternative we could change dma_max_mapping_size() to not retu=
rn SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should=
 most likely be UINT_MAX instead.
> >>>
> >>> It's not really about overflow in one particular DMA API implementati=
on, this is a fundamental aspect of the scatterlist design. Sure it's a bit=
 of a pain, and certainly one of the many reasons why nobody likes scatterl=
ists much any more, but it is what it is.
> >>>
> >>> Thanks,
> >>> Robin.
> >>>
> >>>>
> >>>> Regards,
> >>>> Christian.
> >>>>
> >>>>>
> >>>>> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), whic=
h is
> >>>>> dev->dma_dev for drivers like udl and gud, so the check would need =
to
> >>>>> look at that device rather than dev->dev.
> >>>>>
> >>>>> Christian, thanks for the swiotlb note. I will drop that comment.
> >>>>>
> >>>>> If you are both fine with this direction, I can send a v2 as a seri=
es
> >>>>> with Robin's change first and the drm_prime change on top, and test=
 it
> >>>>> on the B70 setup again. Robin, would you rather send your patch
> >>>>> yourself, or may I include it with your Signed-off-by?
> >>>>>
> >>>>> Thanks,
> >>>>> Bagus
> >>>>>
> >>>>> On Wed, Dec 16, 2026 at 11:08=E2=80=AFAM Robin Murphy <robin.murphy=
@arm.com> wrote:
> >>>>>>
> >>>>>> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> >>>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >>>>>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >>>>>>>>
> >>>>>>>> drm_prime_pages_to_sg() limits the segments of the sg table it b=
uilds
> >>>>>>>> with dma_max_mapping_size(). That is the largest mapping the DMA=
 backend
> >>>>>>>> can handle, and the direct and IOMMU backends return SIZE_MAX fo=
r it
> >>>>>>>> unless swiotlb bounce buffering is used. The segment size limit =
that
> >>>>>>>> drivers set with dma_set_max_seg_size() is not used, so physical=
ly
> >>>>>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB=
.
> >>>>>>>>
> >>>>>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segment=
s the
> >>>>>>>> padding that iommu_dma_map_sg() adds for the segment boundary ca=
n
> >>>>>>>> overflow the 32-bit sg->length. Its dma-buf exports of system me=
mory
> >>>>>>>> BOs did not get the limit, and a second GPU behind an IOMMU fail=
ed to
> >>>>>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg ta=
ble
> >>>>>>>> itself [1].
> >>>>>>>>
> >>>>>>>> Use the smaller of the two limits, min_not_zero() of
> >>>>>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested =
for
> >>>>>>>> the same code in videobuf2 [2].
> >>>>>>>>
> >>>>>>>> Drivers that do not call dma_set_max_seg_size() get the default =
limit
> >>>>>>>> of 64 KiB, which is also the PCI default, so their exported sg t=
ables
> >>>>>>>> can have more and smaller segments than before.
> >>>>>>>
> >>>>>>> Yeah that is clearly a no-go.
> >>>>>> TBH, for the regularity with which this seems to come up, if we do=
n't
> >>>>>> anticipate any real DRM device having the DMA limitations of a 199=
0s ATA
> >>>>>> controller, I wonder whether we shouldn't just do something like t=
he
> >>>>>> below...
> >>>>>>
> >>>>>> Cheers,
> >>>>>> Robin.
> >>>>>>
> >>>>>>
> >>>>>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> >>>>>> index 0cdc606af8d1..d52be252fc31 100644
> >>>>>> --- a/drivers/gpu/drm/drm_drv.c
> >>>>>> +++ b/drivers/gpu/drm/drm_drv.c
> >>>>>> @@ -29,6 +29,7 @@
> >>>>>>    #include <linux/bitops.h>
> >>>>>>    #include <linux/cgroup_dmem.h>
> >>>>>>    #include <linux/debugfs.h>
> >>>>>> +#include <linux/dma-mapping.h>
> >>>>>>    #include <linux/export.h>
> >>>>>>    #include <linux/fs.h>
> >>>>>>    #include <linux/module.h>
> >>>>>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(stru=
ct drm_device *dev)
> >>>>>>          kfree(name);
> >>>>>>    }
> >>>>>>
> >>>>>> +/* Drivers forgetting to set max_seg_size is a common issue */
> >>>>>> +static void drm_dev_check_dma_parms(struct device *dev)
> >>>>>> +{
> >>>>>> +       size_t sz;
> >>>>>> +
> >>>>>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) !=3D SZ_6=
4K)
> >>>>>> +               return;
> >>>>>> +
> >>>>>> +       sz =3D rounddown_pow_of_two(dma_get_seg_boundary(dev));
> >>>>>> +       if (sz =3D=3D SZ_64K)
> >>>>>> +               return;
> >>>>>> +
> >>>>>> +       dma_set_max_seg_size(dev, sz);
> >>>>>> +       dev_warn(dev, "max_seg_size apparently not set by driver; =
adjusted to %zu\n", sz);
> >>>>>> +}
> >>>>>> +
> >>>>>>    /**
> >>>>>>     * drm_dev_register - Register DRM device
> >>>>>>     * @dev: Device to register
> >>>>>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev,=
 unsigned long flags)
> >>>>>>          drm_panic_register(dev);
> >>>>>>          drm_client_sysrq_register(dev);
> >>>>>>
> >>>>>> +       drm_dev_check_dma_parms(dev->dev);
> >>>>>> +
> >>>>>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
> >>>>>>                   driver->name, driver->major, driver->minor,
> >>>>>>                   driver->patchlevel,
> >>>>>>
> >>>>>
> >>>>> Bagus sent from smartphone; Apologize for brevity.
> >>>>
> >>>
> >>
> >
> >
>


--=20
Bagus sent from smartphone; Apologize for brevity.
