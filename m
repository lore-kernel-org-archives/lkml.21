Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630633;
	b=ThbSUAal/BAg/2dpz5AaTTs7oju0jimWcTEL098GnDx9twNL9pYOSvbq9NpDCEfl586R
	 TvjY2oFgZOCPnAZewODyx9ZIM5COvv4dtKkl9rVeZZ06DfTzChjWsxdTGfFMID7kgD7TC
	 3ZO3u+ImzdcLoj/im8AOg055lNZnzvZxOniWyBcOO5Vo3xHjjvTmNuwPVL9qSo/Ih0PIo
	 KsPEjU15Qnpxz0RfbSrdicc19X1pxWSOGG630Az31pW74OhEjhqTjNkh8vqgrC2NaQvVA
	 FLcxq/CYVLe8071MS/FVl3Rn7iE1jH2xZrb1BtP4uDWW80XeG0ajlrIdyTqWwCnDEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
	b=MOkRBHpJH0XiM1P+xPM1HUDCdk1b+bAZ3HRSvj4hEGk8hjpfFFVp/A+yK4eQmvP9RrPu
	 msqtSbGCQ+xzlP+ltyy6LzrM6z9TcBYhUMZoiJnzyeS8aitY9NoWRDc1BH7RH53ly5LC3
	 c28jmxXCTGcNh2By8A/VadwRioJHJ6o46Hnhj0LoV75wIFseSjbkqi5WZYgDfrj/pkjVd
	 Y8jj4nIlZ7wHJzxR2YAw7hfVc8scI2aiCJBZBskqrwXhRStUlV3TXVenhU758SBpJcI0m
	 6JfQhpmmmY930/8lflfwVoSOuCkf16Or7ufnJz34YIVH/bV6ZOMw3LPh9vFbhU5EZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9BxvCm2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07D060A3835
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07D060A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9BxvCm2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so51643785e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630631; x=1799235431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=q9BxvCm2E6WSUhwJZDJyeuY9IAPDzdJClczHH8tNTAGGUC6kBwk15oM/GCZFvkK+er
         8NNIw3kv932XEft1wiMsJXCFlQBguiU3zDkbVLWRwATC8VT9rvvEmyIcTXYA32NBBT6W
         O1I7V0/KjFwww2BIoVXh/5Fa+eLII0gWtcMNtO8A+OBcz0v04jkZ1TzFewuWdHna2qQk
         HNKNyjyc4mNMlSc5F0URNt5poRVI1UEkwIXUGPxoMjBHo1CgMDkFkhtKA8aYgd7qUjGZ
         kf3crOCfxXXg3MoX+xcbH5kbXeFIpO9uyPk16hhclf/sYVNVPkhAVW8D/RWL2C7eLChT
         gz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630631; x=1799235431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=Ec/QM4pJtjy35nYwGb7r+HYjbQ3eeIwWt/i7NS/N1LxM5rNsMVyP+yxyIbt0/zNLS+
         dLau2f1WrhgRkehv+Zt6ORvrl/RatPV6KlJicnSBX/lgUpVBn0dKg5PzaY8WtOVdS+Nu
         PIq1Ca9J+sKbHrNXX9l80EKS6fpd/TgcaN2FuYz3HxH53sHMK2njqkYW0r2BWKvHWYjc
         M4UDt5G1JGnGLb8B9morULX9zA3/e+k9yRvcMe+VtPztJhjzGWS3ikJSjXr65yyEfTE9
         yQ7GEYwfizxzJ77EoOvonUBnoknbbKLA0NCAsMfw4Kme/Zqd+20dBZ8xLsn3MeK32UIz
         yPjQ==
X-Forwarded-Encrypted: i=1; AL+hErFO23BRcwzaXw150/j6wIg/foHwG8UT6zns0idGt+7B7nLBh4JNi6KfoQwQ2pH+tFB+T16mjcdrBSLGV4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxA8naHQzb3BK15nL7v+rxIrn0DOrluWIfEAxIo5/p8V9n9wkt
	LLqqXyC/5Us/e6GnF0d0X9cyiSTWbE635oQV1RSZxDro+y0/0OtelD91
X-Gm-Gg: AZFdTZeLTt53RtsNM0V+qecBm3bX4+IWBHoGYYdazZ6KunHhmR9QlauJvT93/CeIzST
	jWxTgq5jHXG4DdjWMIqEDgkUgwBZr5PuyTLue1bRDsGgKoo0xudcMXtI35otSBcT0uSPAqYmBjo
	wqj0mSbG6jDNsPdu8+UxOcfJA+rYUMO5WjLo9lRR8+BCPfFscg2j4kSx2kAtcEU3J39pFn+uaes
	HCJ7hldHodS39TpZ3wk/Tay2mo5dRRO0qMBiOzASVPq9FrTkhjrATuKYTofqXlXjEp8HHk5Tdte
	uxvpMQbBjBQCWmkg1aYrOZHRk+pPY4xTEmm7NTivEKBXY8QuDzUmDp2tyEuvKkgsK+lOVMlxOz7
	sxTcF0whLcMTzPZNzfEge6TV+6bqSe7w+JPxrxc61w71Dp5GqItmI3ZCy2UF+h/EkRZvYSA+xlI
	hCcOFgtU9rkrmIXN1Wk8OOsytxt8qdhigZlDMc66/7LRhR3sBK2GiNXkEk4tqNE+UNBB/fdQwrK
	CHl2SU7J7sKysnzM+0XMwDpGmdSu6dzJ482tlwjMRZ+CFkCBW7cGN/Pb4TmssN2t1fn5e/ytGjV
	UQj5HOPnkqf5SKT4pE9F2wsHFNpSxMwp091cMAoEBscBSmbmFy8nVIUr2CsjwQBYmMkeCwz5t6t
	6qTiZ0+YFMewWEu+GDgUWZtIwW8ZsTjKFLh4SK2pMEzAz8tTUskk=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr417416625e9.16.1798630631034;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:10 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rockchip: rkcif: Fix RGB888 geometry and byte order
Date: Wed, 30 Dec 2026 12:37:07 +0100
Message-ID: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Michael, Mehdi,

With a TC358743 HDMI bridge feeding the RK3566 VICAP at 1280x720p60,
the last nonzero column in an RGB888 test pattern was 426. In addition,
the driver advertised RGB24 for a stream that arrived in BGR byte order.

Patch 1 converts the width and horizontal crop offset to bytes on the
RK3568 capture path shared by the RK3566. Patch 2 fixes the CSI-2 format
mapping. Applications that already compensate for the byte order can
still request the old format. The driver warns once and leaves the bytes
unchanged.

This series applies to media-next independently of the packed YUV422
fix. Both touch the horizontal geometry in rkcif-capture-mipi.c.

I tested on a BigTreeTech CB2 (RK3566) with a Geekworm X630 and two
CSI-2 lanes. I built rkcif against the board's Linux 7.4 kernel with
local TC358743 and CSI-2 receiver fixes.

For capture tests I used a local version of the runtime suspend fix
proposed by Mehdi Djait [1]. It skips the CIF reset shared with the
VICAP IOMMU. Full-frame capture, cropping and three 100-frame runs at
60 fps completed. I repeated these tests successfully with just a
different workaround in rkcif_isr(): use pm_runtime_get_if_active()
to guard register access on the shared IRQ.

Without either change the board hung during the first full-frame
capture. Both changes are confined to rkcif-dev.c and are separate
from this series.

On the board kernel with its local line resynchronization code adjusted
to preserve the horizontal offset, the 640x720 crop at (160,0) matched
the corresponding part of the full frame byte for byte. I checked the
component order with colour bars on RGB888_1X24. For BGR888_1X24 I
checked enumeration only.

I also tested the horizontal geometry with the alignment checks
temporarily disabled. The crop origin needs four-pixel alignment,
while the packed line width needs eight-pixel alignment. Patch 1
describes the measurements for each constraint.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (2):
  media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
  media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2

 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 47 ++++++++++++++++++++--
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 15 +++++++
 2 files changed, 58 insertions(+), 4 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1
