Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868940;
	b=3gLWmLPZ4fCJGFixj6L9B0hIoCMD30NVEtLz0m654sz+BUA61DKF394UqxrimUx3vLaq
	 nE3xJSbZ4TfHPBGxqnDEvJTZGMaST0RoWyh2Zk+eGayDaXfmuYAt4e64enm/JwFw3u3VX
	 4kgIYlmfrBe7tQhevIF1iphWhNerEW/TW88qa5TP5cslzyMtjBFuOaCsjlB1zxC/ePUOD
	 XJ+jK4/avOQ781iHW6Kuv/UXinwqtqR+VIEB4XCqXesAVXmiq5eBbApdB3kwU73EIO1sz
	 U/Brjnoa7qDt04p+K+LX7oTCCBAy41Ba9wFIQO0XaK86+a6J0VA2l1GFApfe2gBVZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868940;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=CCMZhrw8KV6hbFjtbkwep1QwNnek+WwJXUcDRnpif3c=;
	b=KOzNmK6EnSgocsULhrWz3yEAHSwoStrhaWJ6+x0DJYvdmyjCRut23fNrfDgu79bfhg4G
	 6jwaxV7ZOrpVw64vv2A4Q0cffen1KqJgn5bAMJrnaHFEMhskxn6cTEi+fGKji+Jt4knaC
	 z4C2PpRbgDbIyHgDqWt7tZCB6FqG88OiUEG5E9b4ojHiKVmZTUwUaNZYrhXVpUPrMtqFb
	 u4P+gH8UTdMcnOvbc88bZ8Cb/gZ+OTyU2qjedKoykYtYSWzC9jRkJmhisof3G+moIJATv
	 Bm5KZVQPxie8OVEXZFN1oA/0JXfXyD9J9532OLH4udSqLK5S3xbkTCiKxARgxJKzUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=uJbENtLQ;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747C9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=uJbENtLQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868419;
	bh=CCMZhrw8KV6hbFjtbkwep1QwNnek+WwJXUcDRnpif3c=;
	h=From:To:Subject:Date:Message-Id;
	b=uJbENtLQRBnge7jVnFBTJ8+IuxiU8aAaEdvhqQsw8yDP9+mE1OY7erP9LKgkxuInp
	 N70tMqg4dY35q3ijSD0uK0GaYSa4tmlgmmi0+36THoRvhNQndXVcykCkLYhEXc8Iid
	 mJOXKcQEbqFFtVPC3h1W1SG3/qAMoPPSAQ/9nzK4=
X-QQ-mid: zesmtpgz7t1796868417tbecee2e0
X-QQ-Originating-IP: P1mORb299IpdApxhNLk3BykiOepw5Sx16Rh23nXRTr8=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:06:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 929752949652369488
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Simon Xue <xxm@rock-chips.com>,
	Tim Surber <me@timsurber.de>,
	Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: [RFC PATCH 0/3] drm/rockchip: Move the VOPs to the IOMMU default domain
Date: Thu, 10 Dec 2026 10:06:48 +0800
Message-Id: <20261210020651.167-1-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MdoRYM9mYrydGMiwGgYOieyG60vgCYjWrCIuaKN4ZswQhS7RYjrzYDhI
	HaQvkPSvKAKHr+DWuDI1WTubpqTUSu4SMd6HRqMoRDPiwcyFMu2EaGy8QYPBl7kPsx/XEeB
	woKDO+VG0xg13MdZJSVxbgswZZx/W6jp2FPv8/6ixNGfuClX4wEr10vvwpwcfwcsxtsi+ox
	xIW05a3hzUt0Pjw+kC+sdTy62wVR6u8ncP+Q9LbIINKckRAlZPYNBHssydD5BEaDlGJsTbS
	bswMeAdLTh6OBpda91thz5r4lsokKrR9E5omVw+hYdga4RFIAFcD9FDuT+iSvKnQvWqHgmu
	QMNBfU0kHUI+Gh0iSOZr5lApWzKnZbQbh5oBWk18Fx+1Z5hPORsMwigKWIVFctSN2Lgc8C8
	55zNaQQXkMSGUr6wJ/wHQPzal3ipmR2wZqiNgr8oLslCWC/d3JlVE8VKmpNz4kwSzb+uzOI
	CLyFAGnv+vI7vJzC0WztO1/6Vmy24gEzCrVGFtRVLXMNpv0BN192iLSxKEDS84xfcymP/wx
	tLiXt3l+auKqyBoCIVxHesDjx3+1n22JV5uHngiEez2Ukn+RWLPdszJWbV+6lOt0yz4X+i5
	435zzjPXvydlwlMbjiV5jt0KRTb0AnStLe2LiXWKQsgQ780zt83Oax06SJyMupVsCvzqdha
	ed2RkHenzPHDlOQUHeX0hsfQ7mneEe95AJetVRNvVt2LcucHHCs1RSwnzab6cKB6LBx4APK
	fQNCFHrHTW8hdK0IqJpA+ffNbMaZESRjPvDQTRHUxiwsB9bNMu+PL5nIme06Xhw+zfxV4ba
	q1+cCOGMgn4gf6XCdmGJb9xnxZshsGvRg6nrt5wfIuiH7YILUklv3GsVQjv44RKgdhIsSeH
	5wAd2OQLW3pIEIlxaW5ZN22Ib0SWQDTYcZIZM08HvXD2BHi9/NpDTtcQ9zbfXvwFo+Amxcg
	vrxpnGRSP79Kx2G0B/eiCXNIcdObqOFH6FdM0b79I6CdPKhvQtk6WCdMvj+7KuQnkImKr1Z
	S3gm05qrvBwHQrGWW0
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

This series is based on a suggestion from Chen-Yu[1].

Its goal is to convert the private domain used by VOP to the IOMMU
default domain and to replace much of the custom GEM code with the
GEM DMA helper.

To achieve this, we have three patches: 

patch 1 follows the approach in drivers/gpu/drm/exynos/exynos_drm_dma.c:
keep the core-owned default domain on the first IOMMU-backed VOP via 
iommu_get_domain_for_dev(dev0), set drm_dev_set_dma_dev(drm, dev0) for
allocations, and attach any remaining VOPs to that same domain with
iommu_attach_device(domain, devN) (detaching on unbind). In addition, 
we drop a large amount of custom GEM code.

Since VOP always in the IOMMU default domain, 
rockchip_drm_dma_attach/detach_device() is no longer needed, so in
patch 2 we removed its calls from the VOP1 code.

One more thing was left unresolved in my discussion with Chen-Yu:
the VOP2 AXI reset also resets the MMU. Since the MMU is unaware
of the reset, we need some mechanism to ensure that
rk_iommu_enable/disable() is called at the appropriate time.

IOMMU does not expose a direct interface, so my idea is to adapt
rockchip_drm_dma_attach/detach_device() accordingly. The key point
is that iommu_attach/detach_device() indirectly invokes
rk_iommu_enable/disable() when switching domains.

This is what patch 3 is intended to do. It introduces an empty paging
domain, so basically the flow goes like this:

- rockchip_drm_dma_attach_device(): empty domain -> default domain
- rockchip_drm_dma_detach_device(): default domain -> empty domain

Therefore, we need to carefully insert these helper functions that
explicitly control IOMMU enable/disable around the AXI reset and
vop2_enable(). This looks a bit ugly, but I haven't come up with a 
better approach for now.

This series works well on arm64. If arm32 is used, some
additional patches are still needed[2].

[1]: https://lore.kernel.org/all/CAGXv+5FnL8HXNSmUSws6Lzzy0nMV8kj2Vs3yZ3EAh=ScmizCuQ@mail.gmail.com/
[2]: https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5561288e22@nvidia.com/

Test:

I performed the following tests on RK3588:

- bind/unbind() test
- enable/disable() stress test
- resume/suspend test

And basic GEM functionality, including:

- Panfrost GEM -> Rockchip GEM import
- Rockchip GEM export -> Panfrost GEM
- dumb-buffer dma-buf mmap/vmap, userspace mmap

Please let me know what you think.

Chaoyi

---

Chaoyi Chen (3):
  drm/rockchip: Use the IOMMU default domain and switch to GEM DMA
    helpers
  drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()
  drm/rockchip: vop2: Restore DMA domain after the AXI reset

 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 187 ++++++++----
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  13 +-
 drivers/gpu/drm/rockchip/rockchip_drm_gem.c  | 305 ++-----------------
 drivers/gpu/drm/rockchip/rockchip_drm_gem.h  |   4 -
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c  |  27 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c |  28 +-
 6 files changed, 181 insertions(+), 383 deletions(-)

-- 
2.53.0

