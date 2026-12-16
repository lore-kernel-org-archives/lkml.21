Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452889;
	b=ACf6vKBeijkfhkYHp6TjVIbGB63xAWbZHIcLmJTajYJ+qFl4RNep2/l2q6y2xyzNb1ea
	 h88VNr9E5E0fM7XVyJb+jIfJ/HchvFqh0l1whN8/VWFGKwn9JpJdOpeUmwHAoyK/iET4G
	 S+a+TK6rwq1B+jpsZqnGdnTPKwHbkJbtcSviWTdZU1hE83rDS1uS/QqbpPbuzSyAcl/ge
	 BkI5riXUr71vtZERr4tS4oKaCl7Ncq4T5odMq7gpUJY6Wv9aStHsXw9U18tm8B/9TQNqZ
	 T5jbjW8OOzRBpnB2DJsJhN+y/JICmbU0ISWL0Uaf6/bz0J0a3cJbb/zRpITWNmTF4OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
	b=CH73VbOpJnUB5IrBrtGg5lZcCc2VCJOll/b2NC3OZjGszXGR+O1TUsO6HLBj+4JxiEb9
	 RpHw9UGwF9IwHiQQwoSeIuzlxfQ7TVjJZIYKuFqpTnwEw6wy+H9adWIIS+EBxTIgoecCw
	 7S5uPVfNHqnwPTo1ZMDLkGMNbAM0rprl5H9V2KruMnaoHad4eu4ZoD1lPXCrraWr2CUkG
	 K9gSyocnzl+Vxi1GbLgPOTfwvzwU7L9GnKy76ySDMm7UUQgkgFI0dX/Q/pq4S9Rl7npl5
	 H/G6GRgkVXNFpTx9c+MqEkb/tmELTmSJY/dWEIXwkwvpcGs1tgoRaLPfmOhNosnJDFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bagus.my.id;
	spf=pass smtp.mailfrom=bagus.my.id;
	dkim=pass header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=bfLGVa0+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C5A606A691
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C5A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=bfLGVa0+
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03abeb440so505851fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:28:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452886; cv=none;
        d=google.com; s=arc-20260327;
        b=OHiKcUDuiJV7F+D3FQpkRxvUz/xU57fB5kTw/tEKyOPI732RI+cF5OVYYBjipxwoPm
         JHD+bLHY1FLcRzTccQHt413MutgS9ViWK4tBWe50YJx0yk3b624pjoOVidL2KtzIwdym
         uJaIrHBJWIQti+W3yj1E/VRNmABukAtQzjnKNgQ7tanZXyQ10JBwyuH+amQmy/2ZoRXS
         eTPjonRDiZtjK4HftYpHZV/wP4mtlnfuXrCdlT8kt4ooxopkCUIDo05X9vHCky5loDHN
         L7X7Hen/u/ANs4BvIcfY8H+aYjtlYz138N/OLTtCG4uaAi8fwYzKF0A24gOtCUCm5vyY
         wDoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
        fh=vHigwcZYRtmEeCad96rkCRxQVS5Nt5nlb4KRabBC3cg=;
        b=TMlvVYoxnNVtALh3hbkzSSM0OqZsz9gplxw+nKxTkPQ7ly2AVkKjPsKp6C6H1E5WW/
         8/3Xh+emoQ1NomhqZQe5WD06fGmJOpUKnL/gMUxawvl1PF687mjXUomhzYte2OF+bbDW
         ia85qlpd1SRt2FmG0srPfWrVOLh6b2NdV+itBRQKzC6lO6vrrganyU1VZy/Pz7NsrT4z
         ZlInvMPCSPK/FiBYB9Q9XM4lXGBC4CXp+XABe0nAObao4oN2uhgtUczkVOphrrQhHyQE
         Y3Y50HeszukQS+TXU6IRpKqYSLasp7uFjUtveBsSiN1hDFTWh9kE3ipFSEeMVvAdkaUE
         IHwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bagus.my.id; s=google; t=1797452886; x=1798057686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
        b=bfLGVa0+mLs0OvogSKTVOhXpoW1ooCVvGBnaYcxzi/3NgO578zSuVS+PFWdiKVx1Ev
         Qvz5WwzFHEs7H8aAZBApyxhzWedcj7zXTO5/Uj4Bgj6ynyGDmSLuodlV49fIYDgpY1W1
         HuQnfpF4VEqUjL4mrWueYB7ZGzVEaumOo2J/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452886; x=1798057686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
        b=VSNa1jLR2T1ogTTVPcREkeoVsgqo01Hx+6SMY+h9pNq6G2NTRxOa7bqBKoybnsb4dV
         DUe40LJt9gsEQcc8G5q0No4r1X2r1+sBu0aJGDbSWkwMSminLb4EZHJY02uX2VVX+Ar7
         H0tQW218mpEkvycn0BOcMMXJJCywHnj3MNGBQRZQkrVsyjOKu5RTBlZOt1MPECamRGA4
         cazbP5EY3laUcg41B1CqDY495YrGTsFPfCVpER/+f6nqnCYK6verFrUISe0KFsuFZyni
         bpwkR4Y0R95kc/s8ZQv4CABNP6lwpMN8BSmY2fr7bt2wz+SEV7KMHJfqO9WhTxNxvTBE
         sv6Q==
X-Forwarded-Encrypted: i=1; AL+hErHAdMl9TRf54JowHweJQEW2FAjoP5tViXYEP/ZwUhB+1c7cc0VgYbTLgLSjpeAZlsDiheVPpDC1cyxq4r0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhr4zD2ECjlJVKJfD2xDXlnn4SRr+4sk9bwiem1f3iNzYFgzfi
	HC2/DMFX0KrDYfc2qvnxZ0G2lf6YaiapHmtyhJiy5IVzJ87mK0xxIs7/rHbmLK6jrxTxHIZNcL8
	VGOEnlamsjBvUz/siL4RvmfsTdTyROOv0PVSXSHWojW9xaMAm49HOraQ=
X-Gm-Gg: AZFdTZcvqmNJaeLvYGWdtDk/RBNGdGPKwWOcwjdeCm9W+AHmgsNAPvfl1tQXNUpcUWj
	v3kFMxQDqYCWfhoVzhG6Au8jF26vTLt/ictY3QCuQ9XYscCw7wVpDyqqSocoJrgFyK5aSP/zc57
	YY+Nv8ez00euplTtPPnm3C0N3T4zHJdNbxHjaOIvGsZtm+WJA2psVBcgGPS2XwMMX5IXH1n4+4h
	yCUIhalyY9TiDyI8g3lRyNEVLy2u7Cf/SgNao5aH3URjtBZw7cBAqTd4WVmoL2KoI/EEBtbGYVz
	A9Wm+n1tiCRmgDUtqueAsqtzorOboToXsI3kHjzJu0Icz3Gm1Mt6fCzQKpccWhP5xtUXK2EytJk
	IpoyLpsyOYI9zNwpquvBOLeO9EL6gxVOGCqtir0YdFSz10UNEeX1dIV3W
X-Received: by 2002:a05:651c:2103:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3b9c9ee0b56mr12037811fa.24.1797452886009; Wed, 16 Dec 2026
 12:28:06 -0800 (PST)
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
In-Reply-To: <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Wed, 16 Dec 2026 14:27:30 -0600
X-Gm-Features: Aa3M54rekEPa0glZy4tFho9mpp70y1d8mhONtShVwamD2sKwZI7mvNkTTp6kIzU
Message-ID: <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
Subject: Re: [PATCH] drm/prime: Respect the max segment size in drm_prime_pages_to_sg()
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
[...]
> > > Drivers that do not call dma_set_max_seg_size() get the default limit
> > > of 64 KiB, which is also the PCI default, so their exported sg tables
> > > can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...

Thanks, that would solve the 64 KiB problem. For PCI devices the
default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
then use dma_get_max_seg_size() without hurting drivers that never set
it.

One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
dev->dma_dev for drivers like udl and gud, so the check would need to
look at that device rather than dev->dev.

Christian, thanks for the swiotlb note. I will drop that comment.

If you are both fine with this direction, I can send a v2 as a series
with Robin's change first and the drm_prime change on top, and test it
on the B70 setup again. Robin, would you rather send your patch
yourself, or may I include it with your Signed-off-by?

Thanks,
Bagus

On Wed, Dec 16, 2026 at 11:08=E2=80=AFAM Robin Murphy <robin.murphy@arm.com=
> wrote:
>
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >>
> >> drm_prime_pages_to_sg() limits the segments of the sg table it builds
> >> with dma_max_mapping_size(). That is the largest mapping the DMA backe=
nd
> >> can handle, and the direct and IOMMU backends return SIZE_MAX for it
> >> unless swiotlb bounce buffering is used. The segment size limit that
> >> drivers set with dma_set_max_seg_size() is not used, so physically
> >> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
> >>
> >> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
> >> padding that iommu_dma_map_sg() adds for the segment boundary can
> >> overflow the 32-bit sg->length. Its dma-buf exports of system memory
> >> BOs did not get the limit, and a second GPU behind an IOMMU failed to
> >> import BOs larger than 4 GiB. A pending xe fix builds that sg table
> >> itself [1].
> >>
> >> Use the smaller of the two limits, min_not_zero() of
> >> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
> >> the same code in videobuf2 [2].
> >>
> >> Drivers that do not call dma_set_max_seg_size() get the default limit
> >> of 64 KiB, which is also the PCI default, so their exported sg tables
> >> can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...
>
> Cheers,
> Robin.
>
>
> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> index 0cdc606af8d1..d52be252fc31 100644
> --- a/drivers/gpu/drm/drm_drv.c
> +++ b/drivers/gpu/drm/drm_drv.c
> @@ -29,6 +29,7 @@
>   #include <linux/bitops.h>
>   #include <linux/cgroup_dmem.h>
>   #include <linux/debugfs.h>
> +#include <linux/dma-mapping.h>
>   #include <linux/export.h>
>   #include <linux/fs.h>
>   #include <linux/module.h>
> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_=
device *dev)
>         kfree(name);
>   }
>
> +/* Drivers forgetting to set max_seg_size is a common issue */
> +static void drm_dev_check_dma_parms(struct device *dev)
> +{
> +       size_t sz;
> +
> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) !=3D SZ_64K)
> +               return;
> +
> +       sz =3D rounddown_pow_of_two(dma_get_seg_boundary(dev));
> +       if (sz =3D=3D SZ_64K)
> +               return;
> +
> +       dma_set_max_seg_size(dev, sz);
> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjuste=
d to %zu\n", sz);
> +}
> +
>   /**
>    * drm_dev_register - Register DRM device
>    * @dev: Device to register
> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsign=
ed long flags)
>         drm_panic_register(dev);
>         drm_client_sysrq_register(dev);
>
> +       drm_dev_check_dma_parms(dev->dev);
> +
>         DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>                  driver->name, driver->major, driver->minor,
>                  driver->patchlevel,
>

Bagus sent from smartphone; Apologize for brevity.
