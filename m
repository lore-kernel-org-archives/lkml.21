Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278062;
	b=v1wPfwq2ZImsZvFvSf0gSVNl36M3xDIVOMmY5EnJM8LACuGsB/9fcXz8DV3w78Xm51O3
	 J1VherLQOvjIegW4OMw1flRFeZKlQT0y/UY+gBooQ/a9GP9YCCqMdTOpeaK+5ZRPEVdEM
	 gsDVC8CukmFE6mC1bPPb2cBts/JCJAvqcO8vzWDVSMwapjBSqA5H2PPI33U2jtqBvqYhE
	 uU+5CRKtQ61jDkFq+v/3Lghd5pQMYkuFC3/lYXcAjmzoOsjtl/GCfgJWYlTPRt70Mxb7k
	 ViHqe/OjiEMIioy3Jj6skVTkuYo2PDPLomaJV7QeYFMpZlDGg7sxi6yzKKwO39K1itw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=q4RzknerSwqphqtLpuyJU1aEoQi7DYBMJJp1AmrFgNTpVrUd4ADWVc/zEVfsJFRnsK6F
	 TnlxzeL/gg6BsadknfdtaAOnzZgqC7T2W5EEXzOMdTNb2Usnus7NQnWVykG2SzNocZt8f
	 ioO22aVtRLVhopHz5hLSdK4l8s01wUYLk5bAZfilSoF5/iA0DsvfolXOqXr/P4S6yY283
	 17Ejg0oQL9ACZoV19zatJgqRnahoFCQr4sHDgvyg8/BNXpTfxX9yoZ7mtkeTzmArAGjdi
	 cjUGSFAKw5ozJ/ZRI8abjQE3PKi4+lhtjaQPLOjTHQJy6MeoVx54+4gVmdV/0D9y88w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F5D606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F5D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-46556b9e02cso341205fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=KZ7T0cV5sTkLFw0IuZjs29c5+EJ8LC5ABgIAnXpQhKX44ej1+lRvg8w3XHcAsQJqRC
         //FAbctloWbrtaaXQTB7NU6WMdRQUw8cjXFcp2R0WICLzWxGicKgS6kHvxsUKNd6LtYB
         47k4RnFc4uwdyeeERyxI2824zlJGefLoFWYXyzLItJlYwXi6X0Gr3qYRJFk3UypEfHKF
         L1FX4vr5GocTl22GBL3Qbf7mjH1GLSlDvtFACJFTLCjSy/i30I5CPvTqzHjv8LMv41xg
         ml6zk9QoIn3yC90kyyN431jfirPIbAYCyNS0NG16B8Q4rlVp92i2DuYABSFlVDQhQyt4
         qR6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=nCaQzPS4KoyXNpqGHUmSMiJSmJjZwMpywmQp1YJLOyA=;
        b=BYTEutLLyLm6zBK8MDp4cUqqbwYRnaUiBGdBJ/q6Kx7kCMgqIA2uUfgdw+m/qXUpPE
         nSxs14HcBjyCoZqHkKl8A3tvOMnCcQYRl7OODn7CVucs2MhiLSMgagNp+MrBJKOfrFcK
         5NcnpiuGpIlJsWdELYEJQwO8jJVdqA4+5JgwqQRYXf0JPr/aHVG54loNSQm2d8FxVWRY
         YoRdo1gAqF0c14vdw2rdlE9MCWIbxqutmK+3jv7Rmww6S+jonU0aPcKhcTrO6KXGqjgt
         X675Y4uJIPYl+lkSbv0ycaFBhyDdFIGSE7+VV2S6dK3ZovxVVMqBNBdjhSQ4y9MoUlep
         Sx2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=CGzkVjqkaNcnRgx0GU+9D3pNHm0NxY+C0zY2qf3YoUC4KDPox5lVkmd+6B0MnqGSFp
         fP0fn+fkgkqWUMiH/kYu2ZlqGdzpuYg1ncnfe0kORB7qE9fxSl5ajfi810nB6LOVJHwA
         yIZlDquLnrtDM8Y777rJHwJhrEJNV5SWrTKl42cRIgAq074Jh8KdfBB+eYZAyniwyK+W
         NjzXgJffRgVZ0Lp35LkigcGL5kBDXakcaYZkPrbpIZ48L3XeILtSxTuKkSllCoJYILPY
         5Mx4xfK79273gKF0JRG5OJuQABL1ZHn6QYiKqCkHcX1ttjx+4YcDgpaGtQHWPucaBEfF
         5SAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=lPOeyb1Fr9PiLcUJqlQSztA6iNmBGtRWRAxmPrW4ysUAvlwxZohMcdxupVpj5sFiC+
         Im5/hyt40m/pw72IHkCsQ6XLyh5rXTu7Unr2IUKUi/wgCq46CToNCMQP7au3SNXegy1S
         0KAaHFgWGzrmrmS4/k/BkLsR7Sdn/yFTxgf6XB2IkjHDx6WkbOrA5L1nefxfA5hPrsRb
         gZ5PgZ7kleNVV7vfwXaZsUIk1ldMu0CDOTzrmcQpArxSxr66OwYHeADlP1zvKxtnDXF7
         xFeJ1M4UEvAnVpcs/m/2GyaCbfkajDvr2I8dPrAjE3WVl1T5xXmU5xqQseKfUPrag4YG
         G4gg==
X-Forwarded-Encrypted: i=1; AL+hErG93Re4u4g2qye5bqo+yVHiT+SoQdFnFDNo6SFGrC3SfqxemH7YGFFHUL9jQXDXnF1yTxfkMWhwWTYd3dA=@vger.kernel.org
X-Gm-Message-State: AB4q+uECh74uJFvzLCNxw/Bz/pmdwAVYnwbqUFfp/HVRB7Kjwfb/ePEH
	kFhfUFRKRTl3Zb+nwzFhWH/2Kh/92UjiwQCN23zVBkquBM8iUtRMs0ymCVzzE8xB4/QWjF19Rkp
	8fsTzVSBOOe5u+TqnkDfuOTj/u85pmq4=
X-Gm-Gg: AZFdTZdRj3JBsuZ+fE9cNkXZPGIzi5kfnixrcIXhLsx/AJPzO49WVQw7wJ6RXuj76/7
	x1fIjNoKvNfBSBiUFZHvKAoCvvr7jq+ukUN/Jfq1OL5Xc6WVW/spbNgl2435dDBmxp4LCYqdvPD
	qMtE6fAoQvElpbT46Xpk0BhqbdIMl6HdEI+RRSKpwEU1MG6jVQIhbzT5ztb6pPtzJwWjypNqodb
	UfIypBvECFEPS9jupC4TISs7/LEBpE52vC8KcvG8XG5rRTwG+oZjBWo93AvsyTjn7DSwGCL8+Vv
	FDCsWXtu9UTB4/rtYUi39ENpm7D8uL9jIhOc1yhvH99qW/j5TvXFTF8azrBJ5AhuERHzvojDBxO
	jmxkCQNB5jLYioTxVQXGLVwj+CVwCBxyatB+nepTY
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
