Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414826;
	b=btVVJfs/B6acm3GEVIZCKf2Z0NRzkTgaGgHz2AipkINf8KxXvTKM/v7pb9TBxvSGo3DB
	 abKKNkXFPTz41g4XOCq2gFUKWwliXycFr0EgnU/zI1U8xlVYrrDBsxQ6FHX5mEntnNIMz
	 7Gh8/a2gbXkkK6UtNvAuxtKKGJp11G+w9f7BQaY7BXbiUXMLteLopnqqYoPKAtsn7YeKs
	 1pzFifzqHwErCsbaAsX+Ngy7LrUFbL54VVeBKqgPeY+6+o9jSh68urVNhAt4NdsoSw/6o
	 LtZo/h1sO28RGdXi/m2HdQkp8hs4En5w/yS9a5mZxgKrr/byFWsRwiNswJDutKH+jBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
	b=uO9oJj0q/SnJN8UtJFZ+HmzFWvebxaEd75w8JeuYQFephyimqELNYAHvtzGlUGZ588rz
	 XDiQX14agAGztsNeLYcoOmEWjH0O0+oLXHyFwcpg8zJBMSMD0eLwvfLbcEObNEt94BKVC
	 qF1OKDovLF/8ZLZvjdWfLKbrOgvMmMEXWHp/p5o6ZIwH/xItAY2MY8iqimgF9mNgOPvU4
	 0qOMr5Pa/G7cxfjkV2dG0wkLbOzTaJSHrwXoWPtT5Up3v6L4p0GOYbAzbs7HIchUALUcO
	 bPMFBTQz+8u834a8KLmnW0oHORePazbgckGlijgP7uj7IOpglELvbzHzlQcmD9Ozn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Yf2pxd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1FE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Yf2pxd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so15652035e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414824; x=1798019624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=u9Yf2pxdaUxBpxJLdQU74ITXi9A0nag9i/DDwESbaBIihpeM/Mz1NY+HKXIUwNDsuZ
         MshrTaMOe8DyIjh9G7YyBbX4bXnF1to2vnGstjMmEtYmb/Wb1uOijdTSsuxLGfCJ4awm
         QSTw3QZ5l6pBwdJQ3VDGIA1TlTp/wOuL1AOj+N3qENQFtf8E9r8T7i7TiM0xzfHktutB
         z73l14PYNtCwKPICDAIKxn8hkJFUK1MHlNicUmruSxxFimGbAu7y4W4IEh4XyxfIM/o9
         8+a70QnnqkgJQOqlIyLzlgjvAVfkj/jBF4BweKylCZBLgsOAQICXjmPIRNdsACjhlsuZ
         9w9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414824; x=1798019624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=itXBN7LIFrs1iRsKp0hY5a8/dSXRmiUSbFPFjRiSeT34NEd0GwkwV/T7Btf8Tah5tX
         KF3/rjEnilIGq8ywkkm7mZKIja6yhjB0Y3mXNxfm+rn7KgdSnGTPQvpiEKCUpS2+q4po
         3V6DmoQhSb81sWKUlY4gQQHyoQMuyrfavXfZbpbO942ttmvWBZterlrDB9Xqj93hX+KI
         0ytwctt9z1kei3S+ojRJ1uu3YeauJ+B+1N1HGDWvSXsUexnnbBsMY5Qo34wACbD/FR27
         96Arepa7I/ztXvr3C+L7QArtPkgeL1RqUMUwO0gOI7J5vWcs6Is4msDr7E+9Xu1ljr/p
         N0HQ==
X-Gm-Message-State: AB4q+uE1lGg4D5Z3lqHhnKu4CG4qZpcl7O0XbC0x6JzUlFO4FzplUmtl
	w7HROdMwxNj3p4Plb7njIINOrS5zr1w3vNX89AA5e8kve3dGCdYi8bevSdOJM9m4
X-Gm-Gg: AZFdTZedC+XS1jYiCLhQdecLDq6cYx3NBhB7BH3AdHLUrK+39NdBnwg/KjAOJ63QX8O
	D82ngdrEGkBo3yNBW79YbnhZFvhI22kqfFGTTTU45DMc7l2b4hdMef3zMEW2YpNWqnD5yetUG5p
	9yqRZazr2LLp0GnD+7LCQ3lGKQHL+FZB8hT7xVYNoUYWd0SrthYyjakZBAmewnYcEcp65xNxqmK
	ejOlybA3ZnEv7aAFSmhV87AVIAxQtPDwN9QD9YAcYJ7ScWWMZV9ww3iUmjuKHU05Qlt3cELDkBs
	WxF1MkfOl+wGXRMPqccABwyc9PwNG726O6OZ8wgy6Bn4xKYqURvYXCD7V/90a/Z2W9oSydFd8V7
	P9tr/aaThb6gTka9CZvxsZPScbFxshRtDUTN0ArONZGBbwqPnDaBBL72EYxSHrVAGHi3XeaoCFS
	EJCwCA/1Q3kVoGqAI3hl/f7ZzClP0sFvzN8DzDy0IrQ1ihBTEoepwFbvzao+uXRlalgGi2u/8uK
	l2CPukrhCgYraJZzROc5vIp9ufC9/rwqDqBacAyYs9/rBpGlOHfI0RUyN53OwBsZay0ymcaooO2
	ycmnrIP8e5TIWKflqaSPnOn5E5S2KE5m2Lor8EuXzlPhnQ4cWTvr8ULr6JM0YXP6v6LFMPeQql5
	ruPmtUz2+GtFR1fmdJIxn
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd936bde9bmr31410385e9.20.1797414824202;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v7)
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-Id: <20261216095343.2504526-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v6, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

- 01: single if/then/else with "sram-supply: false" in the else branch
  instead of a second if + "not: required:".
- 03: regulator-enable-ramp-delay is an enable time in microseconds, not
  a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
  ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
  synchronous latency on every PD_NPU power-on.  NPU phandle overrides
  moved into alphabetical order; trailing blank line at EOF removed.
- 08: rocket_core_reset() now runs with a runtime PM reference held, so
  autosuspend cannot gate the clocks while the reset lines are asserted,
  and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
  pending on any core, so a concurrent iommu_map_sgtable() cannot issue
  IOMMU MMIO while the AHB/AXI reset is asserted.
- 09: all detach sites go through the new rocket_core_detach_vm();
  rocket_core_fini() stops the scheduler first, then resumes the device
  (which also resumes the IOMMU through the device link), masks and
  synchronizes the IRQ and resets the core before detaching, so no DMA or
  IRQ can race the detach.  rocket_postclose() detaches the closing fd's
  VM from any core still holding it, so its page tables are not pinned
  until the next job on that core.  (The remaining sashiko notes on this
  patch -- the stall handshake now only happening on VM switch, and
  TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
  keeping the domain attached and are left as-is.)
- 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
  otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
  fail with -ENOMEM when the kernel has no low-memory zone at all.
- 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
  -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
  DRM core does not restart the ioctl with unchanged parameters and
  replay the jobs already queued in the batch.
- 13: ops selection moved from a probe-time of_device_is_compatible()
  override to the match table: "rockchip,rk3576-iommu" and
  "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
  "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
  RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
  compatible and would otherwise have been downgraded too.  The RK3568
  DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
  themselves can still carry a 40-bit PA (rk_mk_pte_v2).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with this
series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 maxdiff=1
(computes), MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%,
122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock is the
DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

*** BLURB HERE ***
