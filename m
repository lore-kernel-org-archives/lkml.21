Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085275;
	b=cLcDPTFP/Z05+Casm/Ar1cusm5YF3rgVpLUY3qiFSE+uXl2q7tLy8gQLOscQWIq4gh0t
	 SuwesftY9bksXnwkSwHCUyJ0YZkUvAkm7pmAru5tPV9NG60sc0jlOJHeagkgf26e+iPxw
	 VMWuZ3CelCEjfav44mUsl6qp9m8C3r9u0jNZYH1D/xFh+pOiIttMJhL0f1mZ0vOCh3xII
	 miGnF1K7ASSbetAj9bPkD7/UyXUg59DO9Cw2Yo4lPJZ/i01A99NmbEejuf0m7p5zti+pT
	 2IrZ5WIimYihsH8562KCycdX97YSa44jdbkMyMwjq4IoQCuFSbpkyiIDpOYp7oUxogw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
	b=yWmc98SSRWNd0GCbWkTbMUP6r8XJ61SRWQuwq3s+Qj8TLEaDwah98BP+ZOm3QoVBDHRq
	 Om0R1hzI3Ja9O0pslCqgKY+Q2C549/o9MsGzmphjk66Pl5hgSg5QVQeKTKg3MR0TDdO9b
	 sut2A6VARFgqoevL6pHXTe5P1JJ7jhunxzHmSXCbYpno28DruGAlcgCf5WO0mlOptHEtK
	 0cLRQ8+8rKFGJZRRIoa3X3Uf3rUemt1/PTRJgnN9zeBdbW2fuV/RCqTXqzYsdBcoX3Ed1
	 ibNoFd7Hg/G2QMCYR+a/Lu3HjE/ylgFmDCfFtSQItU/ZYA38P5Atg0kfYhj1VhwbSiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE5606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FE5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681edb86d64so1922829d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:07:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798085274; cv=none;
        d=google.com; s=arc-20260327;
        b=cm8vlSeiemO9fssd4MpNwVwamLiRwMd5UD7tg2F2YHfiybbRbuHfvCpbm2UL89f+Kd
         /NgJzL4bd27wMStw9BmSaiVLm6XNuAZhXUPUdgE0NXUWSyQxJyF3rgT9T7rkHfVtzLoa
         wUzuGpqszLO9JCRH/gxNFSNlGPzacaZ7VksWdDHIww0nDwAfDfMDETDuniJWdV5U2+fW
         /5fFxgI0YrTEHan9TO0ltDz9GCrLkloFnPAJOutKHhwR1b11zQJA48cCfGUrjpk6GAxr
         V9c6OjKz1Z1a5MPl+n5Hp7aTPF1/3EiU3rCNfIj8xZzZO9iqfAyjo4scGx3GJQtvrZVa
         xPQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        fh=gNRoRMm7sEqocnJ6VKwGaDLZtkoK6mgEBibLrblKLF8=;
        b=VIqK4xNyzHw4VGsmMiWrIgljg+4wMnzIGFRFRGAe9L+Vx4t5jSuea1po1KZRfjOg1h
         YpY4Y2SmJ4HfCRmxsL3tMddyTzRdLPcNqWAqJ7RzYojGFl05KvpV6BjU2g00qJLZSBij
         dr5Py/7zd5kXfkv81zv1d03nraS7qsbr0JORsQy8fseLKppXuqD4TVOyqOC28o8Q4i7M
         kQ+K1d4VT4RXQOlQH5CV+HvdJVd6reXj78rSG+YMklh80wVSavfhtIkQZrfrjMQWXrpW
         gX3tGI0PJ5it8R75sBBuD9X5/nm9PXXGIpqKjVvCofJrGorIy1kvvCnobZS2LumIVVyW
         jUow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798085274; x=1798690074; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=HyNUSUr0NUw3dpkMuFnezIg+TiBNmQGlA1X+o/X3WUe3Rc4fo703mMMBMmbRqaCIhO
         Edc3lOh0Hq3HGrRiy87XxDKFVsyQnOT5zBuAsEEHIDC+om9+34SnWs+kWDiEdeU8gIjs
         kzyn9p86jt9E9/6TVG47qUSl//ovlaIUjF1/ADgO48eccXbW3PlrRXCOcMfzBSMBDKIU
         K/93rKBw7mRo/rbvmwO8G3Sp0pa4GmZSw83mCmKGStybM81/4sfSn7/6sZXjV80Z5R+E
         VxnYdVuwdxjqaoJkG2BFynt+RqWVKzuKPGxSZFltwZZTe2kHBDO+E160S8ocMKcnRI95
         jzvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085274; x=1798690074;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=Xuac2ADz5rRDalwBQBrJOXMC2MWEUqO7we/NOL4imSeXgdBJYXosS19RRSbhCu2X2K
         I2/8opGgvRm67WETPBVCn1KFKH1ecZ/yq43IDlvJlj3A0ytTnd3S5IMx1JzMKxzHZNuM
         HnfDlEEW6zIS/wq1NmdUVEPW98aNHbT6tXxMGdwQsQs3Xwe9sC6ir5zSx+81fXTTbOVq
         1NMDiMKdZ76NOTPRfxJL+fhOQlGBwGbi9SHDQD6dl9KdfKQGdvzC++jBZ3jZa2I5+3ur
         i+oU4Hv6xHULhZW912S4LUYqahEpXKTabRIp8YKqFBpjpqhH3lN3MJ/W6XOQvd7/eOg0
         h4Yw==
X-Forwarded-Encrypted: i=1; AL+hErE5qmB5ca2EIffF01q/vimfRF4pAxEIV+dbSTHEf44p3rZcUwNCpy2qle3ZBi0CD+2zX3jfbNt72TLm3JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0K8zIV1QoCYqlLJ3l/5mmufCxcnzR2DTo0UBAyViO3X4aNYCK
	5J95iHRgSqZsm/qBcWRg04eNYtS8eyQ6b+2f0td8WpE/IbEESuEiGpg0vd4LviKdZpYkDPYUhi2
	DeVfE7Wy2SLu/Pvmnw/iC0UydS3xDeak=
X-Gm-Gg: AZFdTZdcSEQaH0zo0Ds9kZd3aYdi4T+yajKGGwO+zJg4bXFHEQfFriNCnjhvh+NDZ0g
	WITydD74mfVKB/ZyngOCEcBB8rGNDx61B+ezH68QQ1ywi9m0JcZ8gIj5RbaX270gEpLUbxmCDxB
	cVrhMcWKehhaToZMsukeELkkVHR634GLvtUoqm0hKO1j0B48A9t5OTax/nmc6SU1nSI4khly72j
	urhT5hdPJTG5TdjpZ9B4aOodLGA/W0mOx5xWDQoUMqTQoblZtULEmMSadKlYVz9jPvAVr6qgLF9
	Wag92zcCCJxf00qHEHNI+9sZj5sXN9n8EVJz4R1LYG+/+l8iZjgzPucd4tc0IFZK1pvfqb9CPB1
	hhFGy6rzng28g5+MGY1aP67zqd16czXfUI87P6wRX6KgPpbu6Ec9WNIFNEMD4fKVWOm3cEXi7R+
	ABPswvDIxgPaXkteYQxsb7W1uFVmyoZCpbq6gkXE7w+xsBTpUo3AM2u2RR/TU4hD2HnTWFUBSQM
	dPq1o6YZ5NATIBiYPHNH16fyfJwHTSCNV4zRADZVD0=
X-Received: by 2002:a05:690e:4106:b0:682:15c7:8e4a with SMTP id
 956f58d0204a3-68215c79296mr2105883d50.100.1798085274049; Wed, 23 Dec 2026
 20:07:54 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 20:07:53 -0800
In-Reply-To: <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
References: <20261218062521.515-1-luob87709@gmail.com> <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 23 Dec 2026 20:07:53 -0800
X-Gm-Features: Aa3M54qg9rX5giehAas-pcM-tYF1Yq_CBpKf6aPhXFdShxS97xSqkYwJKXff-II
Message-ID: <CALa7h7F=PGcmfoPiKt7Ws7ER7Si5MU2rXxbkPL8cb35UizCUNg@mail.gmail.com>
Subject: RE: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map bidirectionally
To: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>, "luob87709@gmail.com" <luob87709@gmail.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, 
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Vivek,

On Thu, Dec 24, 2026 at 12:48:34AM +0000, Kasireddy, Vivek wrote:
> >  	if (!ubuf->sg) {
> > -		ubuf->sg = get_sg_table(dev, buf, direction);
> > -		if (IS_ERR(ubuf->sg)) {
> > -			int ret;
> > -
> > -			ret = PTR_ERR(ubuf->sg);
> > -			ubuf->sg = NULL;
> > -			return ret;
> > -		} else {
> > -			ubuf->sg_dir = direction;
> > +		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> You are ignoring the direction and unconditionally mapping it DMA_BIDIRECTIONAL here.
> It is not clear to me if this is problematic given the mismatch between the direction in
> dma_map_sgtable() and dma_sync_sgtable_for_cpu() below. Can you check how
> other dmabuf exporters handle this situation?

I checked both DMA-API and other dma-buf exporters in the tree:

1. Mapping with DMA_BIDIRECTIONAL and syncing with a specific direction
   (DMA_FROM_DEVICE / DMA_TO_DEVICE / DMA_BIDIRECTIONAL) is valid under
   the DMA-API. In kernel/dma/debug.c:check_sync(), a DMA_BIDIRECTIONAL
   mapping explicitly permits any sync direction (`if (entry->direction
   == DMA_BIDIRECTIONAL) goto out;`), while a unidirectional mapping
   triggers a direction-mismatch warning if a later sync uses a
   different direction. On the execution side, dma_direct, dma-iommu,
   and swiotlb all apply the sync call's `direction` directly, and since
   get_sg_table()/put_sg_table() pass DMA_ATTR_SKIP_CPU_SYNC, mapping
   and unmapping with DMA_BIDIRECTIONAL does not perform extra cache
   maintenance.

2. Other dma-buf exporters that maintain a single cached exporter-side
   sg_table follow the same pattern:
   - drivers/gpu/drm/drm_gem_shmem_helper.c (drm_gem_shmem_get_pages_sgt_locked)
     maps shmem->sgt with DMA_BIDIRECTIONAL, and
     drivers/gpu/drm/panfrost/panfrost_gem.c
     (panfrost_gem_prime_{begin,end}_cpu_access) syncs that sg_table
     with the caller's `dir`.
   - drivers/gpu/drm/panthor/panthor_gem.c does the same:
     panthor_gem_dev_map_get_sgt_locked() maps bo->dmap.sgt with
     DMA_BIDIRECTIONAL, and panthor_gem_prime_{begin,end}_cpu_access()
     syncs it with the caller's `dir`.
   (By contrast, dma-buf heaps like system_heap and cma_heap don't keep
   a cached exporter sg_table; they only sync each importer's already
   mapped attachment.)

Because udmabuf caches a single buffer-wide ubuf->sg on
ubuf->device->this_device across arbitrary read/write DMA_BUF_IOCTL_SYNC
calls, mapping it with DMA_BIDIRECTIONAL avoids direction mismatches
when callers alternate between DMA_FROM_DEVICE, DMA_TO_DEVICE, and
DMA_BIDIRECTIONAL.

Thanks,
Bin
