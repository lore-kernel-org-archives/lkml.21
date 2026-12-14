Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246756;
	b=xo7ldt4ZMC2X0vOm/E6jMMHuWQNXyoNytBkvZY/Ya3Hrm0+ewZ9tG6fusLVyBxHMlMfL
	 /e8KKycGKoATQ3UrsvdZrr9Iq9sI0O8xIacz27ggqynlsq3RHocHFwW2eKEh1Qq8vf7pY
	 8Hg+K2Ks+yuzJr+eLGmsPstEc3flH6uJy+v/Cl6+4GKEZsXBy/EqTvqJxhQzNXrOHGkHL
	 exaGbi3kHK+RM+MGLPVJVtutuRB/Xi4bFvGjNe1Q2McUgZULLKsmpAJAU1heMjyu6WcnO
	 58+d1MgbkgBMlxfRo2hzRgXZQ+RHxEXXDOEQZM8gHONcnaHT5npa4UvmCIFm0dCn8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=I2pHkfhF2syMFbPHkho5VuWKFIoxGZx+1PPzBplhm08p1ny+46dGwgz2+d0h8HZGKiMD
	 NZBt2Je67uSABnS9zq/Ed3bQwXsEYnbYyhcBbJvanHfsAgplLuyeCkfqHt1U/p6vAeJQu
	 a7xdWf+/iQCuFw8nuEupJZdoc6k5Mn7y7UxJudyrzd7fuBpmuhh4zMPP08bl9iIRwa9gC
	 6/K4ldD9BmM8kJW0d1eKXq8B2T8QoX1yY9Adaxm5jy9qMKBbJUyHzPTFtuMnPNEWqghe4
	 V0TlwfSIIiuZBOnljUtadl/Qy5x4IRVLEd+6PIBf1g1XBDtXm5s07XxslCdOflYuJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB55606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB55606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=eRyO5p5Qk/evYs2zrDuNVhdI8r9VqBDKPBAsRVnIu2EWgJgwZLWdH8XxmnmBS444QOJF9z
	2kUf+G8E4OstbZ5aZ0YF18G2VwyRDRGrx9MLsycGm6aObtxhQFIIrjMlSlG3VXNVZvn64H
	hwNhq/Uy999fJaKHfTiJXGk9ipr0gkM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-365-SVVkQ7_tOFSc_SJn59HFhg-1; Mon, 14 Dec 2026 11:12:28 +0000
X-MC-Unique: SVVkQ7_tOFSc_SJn59HFhg-1
X-Mimecast-MFC-AGG-ID: SVVkQ7_tOFSc_SJn59HFhg_1797246747
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso28639535e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246747; x=1797851547; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=WFWSasFtdYN04E9bHZVlqYYZgfhwkFjhXmI4PiE0+GLzg5D9nbT4zPWD+xYF8FR729
         Kotoh8uvFGGwhCIexE8/+FamI/dOzM7gsVcUaNNaBIv6L7zzR4LD/yif9XP6YNtrL81D
         2PEO0rAKfmCg9lbFY3HxW7V56F7DE7QEPBUxIWsdDQ1FJ/FK3mT3KozPV0QSs2Pxp2pb
         HGCQRV9JxVw8haklhEC4Z87OSZHcPnE0gCRqE5ZKDI++JouoOK+2FxB7ggvDm6ntXElJ
         oLgARMshIHA9XPSwlNyjgG6wexRNwaWMkCmzCKRP5xI/a0B9lw0Q9A8yFkCFOJ8yj+sf
         2mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246747; x=1797851547;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=A8h+se2If2TE9VH18Vp2LEk9l/ukgHvjhybGDmTfgObrTHBqRuqjC5608YCrbaviko
         spHD99MRJTR2gRKwPRZSSqJu8OtZ5te9PJ/qC8dC54iEhQJmDVyUB9Y4FUQvofB0SgKb
         MpvLzITurh2Q9xtUxXwo1Ds0gm8wcVu9tfzQpQYEx2EWyPRINcljaK7oXwrmcf31G5VT
         7jweUjdR/kV+Tg48PH/6yjkl8bobLM5p6WkgiRi8pqu/3ptW/vF8rpKolHQ7A/bBQneV
         AXRyKQSWCs1DKeox9V100VkkyF7zFrcISCetShskKJgZISj9sSqV+bpMHYmTDWmRN+gX
         317Q==
X-Forwarded-Encrypted: i=1; AL+hErGfmXnvHsndPRIMOD2IrA35AGPcKQot3Xj5SJlIwk+ZUPdKNAP1ckSe2xvNliavGR4e3KBGW5vvq75AL9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z98iPIY262U4zr72nvLFXI7AK3+n1tHBCKq6eO2A/BNkBsArwWT
	6jeR2NJKJppN9O1YUsWvDQqrfeKNH6b9CPLRFiXNwE/sFzV8M4PZH0Ha346ygCr2ZIkYy7hXD/a
	Z6H6L6DJlD9sedtFMGw7k6RmkXPFjZnXMG8CWxVlRwc5OFFzBnO5uqKZKW66gBMSU3A==
X-Gm-Gg: AZFdTZcx7AKPtwC6COn3VCm2q6ugKOG1NIxDgIxLyreGv+ZEUrsNcCJ1WBMM2Y908rk
	fIwmc2xF/z/kio8OLv21vIs9P6221IoOWXslYa2djO+Ma8dVFlqbgnoWAZcHjqFVX41FOXmvaW2
	m/QValFMAQUGLX5Ag694fMXVMY1aDeyeYxRDrWNOZ8iIzfga4RuomCQHR4QaJhgwL8Ivv67T+tN
	niY3kjA/moVZhU9Hw126r/ZNsmS/fDNVpGKM8UTCoK8XZ0Vq/kL7p89956W2uQCBMEujS+edTQT
	dWVaNrErl77yI4hdI3EHzUwUgJCQCfFtFsmFzup0GKHwxkcqS7zI5rRMcqo54hgVA9XHYixCc8W
	/4/4amioyr1PEgCXTjEPFEAfUdPJEHaSMRyETOl9wow==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112516495e9.34.1797246746795;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112515995e9.34.1797246746239;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm250420455e9.6.2026.12.14.03.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 06:12:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com,
	eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com,
	ljs@kernel.org, longpareto@gmail.com, mst@redhat.com,
	ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com,
	raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh,
	xiongweimin@kylinos.cn
Subject: [GIT PULL] vhost,vdpa,virtio: fixes
Message-ID: <20261214061223-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

The following changes since commit 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 4d74498026f88e542cee8d8f95d6dacd8815e03c:

  nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails (2026-12-04 10:41:36 -0500)

----------------------------------------------------------------
vhost,vdpa,virtio: fixes

A bunch of vdpa fixes, in particular for a regression that made it in
-rc. Pls a couple of fixes for very old vhost/virtio bugs, but
the fixes themselves seem rather obvious.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Nikolai Dokutovich (1):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Yuho Choi (1):
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

 drivers/nvdimm/virtio_pmem.c         |   1 +
 drivers/vdpa/mlx5/core/mlx5_vdpa.h   |   2 +-
 drivers/vdpa/mlx5/core/mr.c          |  23 ++++++-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    |  18 +++--
 drivers/vdpa/vdpa_user/iova_domain.c |   4 +-
 drivers/vhost/net.c                  |   2 +-
 drivers/vhost/vdpa.c                 |   5 +-
 drivers/virtio/virtio_balloon.c      |  59 ++++++++++++----
 drivers/virtio/virtio_ring.c         | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h               |   2 +
 include/uapi/linux/vduse.h           |   6 +-
 11 files changed, 222 insertions(+), 27 deletions(-)
