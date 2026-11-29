Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975663;
	b=3nOOya0ODi2iNRtJ2B7b/NrGYFhVvaNeGrXp6W9qcuRhleu6rxpd4JZJh0NyQwzASZZY
	 Tybo9Z4a9WG9KX2Nzw9ZMERbJRplt/3sGtGmeUeWqnbWYIQiArkNXkPmwwxypR9nq2fgI
	 BdW3+G9FUix1tqcvUT4XAFZNaKFcl6yEVZ7RTiZ8AXEOHEZH1LDHT8L7O5vCO7Pp/I1q9
	 D2PmToE2YWzE9Rya9p6zTVxL2YyjEzJtvtOnNeUAq18E/aCB5INdWghr9DKaJU6U34O3H
	 FowC1t0+HrNEpieXXdcmqznti7h7BaKvtrcIHLb1iKA8J4GAjYorF6u/+daZKVYaX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
	b=cHykCFXpoL427mGseuss32y4HyTIDLgtXDj4AkgofsCaYJDVL21rgANZJVkHCCeAlnRz
	 ABcx2soGvyKa99qzbNWudaJgtIuAKSaee8E0fKC7rUB/ooaDclpwcs1ormykP3Fw6XOGQ
	 x4XG6672zrirs2xKOKKh1HHDjAZEgcPxRhaERX1ketP+bVs+3NUzzTZlFnEdcQ+gLc3tm
	 z8uBtX9cTwIrq2JiFul5xrbptf1Te7CGf+6UKHHuIO2LLDKdPaz+UcGHPWjuLD1W33LLY
	 gMZrSAaLEuzdeyIHMmZ1xGMarBYiu6BxYBf2CrJpdGzhmHj8paPfUUVUHrg3/dtJQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqFP3BHP;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC56606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqFP3BHP
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so1081623866b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975661; x=1796580461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=VqFP3BHPIcnuCKAMJJeSJgNGRtcl58zdvJ/3ddGFAD5cPO47OEgCXdle4QBnJPyrty
         s3y1lGlwzU60aj2CgXWyGnP88mYTR1X+tDcwtUIS2I+AggCoYKXRCe3V1mJbBamNzDY2
         zMh+fdiIyYTDIytJwSzOa8Rmp7vuT1vjitzkLPM1aNfpsF/zJJGmLjRNeR4gNuz/nQKV
         gsn5ZIjuGrTmsT5HCEj9D+mq/hzo3UBDrpkDspC50pKcHgxBmPKKLllhdVyOr7g8pmiL
         bOOoSI7MY/cY2zUDmIRfH93tvfV6Jp4NR1CrYPjn5xSAWsya3pAFEgRwzeLFQUkpHhIT
         o9Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975661; x=1796580461;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=iXec3iD0GNEl7GsbXkCKKcqNRn/Qa/+Evg2lrQ5Okra0xS7E6/Cn0zEbowBjGVpILS
         zfZD3/5e3TOHPylJeykuE21FBPHU1eWK8/RNfULoOX3F5sqyfzW64OxPcg7HSoSGcmrc
         oB6dfg3fJYv/2SMuFxtLOXADOLNGCBO5MLp/wtHEAE5vN2pzptSANcWwxHS+U8iWxuiQ
         1bN34DadGL1w0/PU17RrjXsgaUmyCW4L9Zi4VeJS8z2QTJ6YFYa2rkHLSbfYgzh0J6Is
         m5E/z3feeDfl+EwF70tAgPyTZXuccLgU+tk+XYW4qhksLpNy8OOO74BxbIcIPKJstFvc
         XAnQ==
X-Gm-Message-State: APuU4Z+KH5Ybz2Igc4Y+QbKfIdDdpNhHDZ+zbnZuZ11wOtU+AC7DFotu
	ZrT3kJns2bS0ZHTp30GmsgHCSwdSZAr3bUkqi5lw444NXjV5nfKLsSZE
X-Gm-Gg: AZFdTZdRVCPuQcqaKmamNgrNjI5iEglgFbF1LB/fg+5kMQxPR0LwXI7KSacIukM8E3h
	oAxR1/EYO+l+Q8u1Ibe4rgy1u7tVPvOIUNTyeA5nOxxWIdcnbD2H8xXjCMYvmqg2WDVKof8zNZ/
	KEVgqOtBrSF377bGZ1lleZjXUHh306qc/xiJ+zJBTyPmc9AvL9pSttTP58zCv/AMnYyR5bJk9Sx
	BQr4t83c7UGqj+AOExr2qIrKfZvOVpmlp05gNDV1Xg5z8fByUaOys9v6z86uJsh1JHMO4oNExCG
	9XEPSXYzHuEZDmDswCHJL2BO/AMjKpJVXQ64wTQlU5MlHvCbYiN9r3K3yT0rjrGk025/WG8wq/N
	ts7L9zf1tYXLovnuSfOuVDFN4fnXygbSBChmvAR6aNc5RqcdEdiywZ/7y02IIP1u5PNhVWo0c4f
	oSdygKtKoVI6qLhMlUj0wmdA8EOUW+hC5D5aRNQvujUX/5WRsV9GsIu19bE8vuVihY8V2K+UuEU
	rk5BL3RgwsEZb1IM5gok9eSekGbhI+wQp1/b2JGfj52E4Ato5vtuXQgEtiuq3/9pSbyuAP4Xgff
	f0YxPa6vlwcAmqUpyV0IFYxi/3QhSwlISvsSQW6KVipqPTJPFrBu6IUeTjIdpRw/5SOqVqmfLY/
	f2XExiVmQ6Q==
X-Received: by 2002:a17:907:6e90:b0:c2d:fade:e089 with SMTP id a640c23a62f3a-c513a1e6bcemr2458268166b.0.1795975660783;
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 00/15] tegra-video: Convert to media-centric pipe
Date: Sun, 29 Nov 2026 20:07:07 +0200
Message-ID: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal set of changes required to convert video-centric pipe into
media-centric. I know that moving to /media should be last commit,
but it may be beneficial to keep this history in the /media subsystem,
instead of leaving it in staging.

All changes were tested on:

LG Optimus Vu (P895) Tegra30 device:
 - MT9M114 front sensor with complex topology and irregular pad mapping
 - IMX111 rear sensor which has simple pixel array and a single pad

ASUS Transformer TF701T Tegra114 device:
 - same MT9M114 front sensor
 - OV5693 rear sensor which has simple pixel array and a single pad

Nvidia Tegra Note 7 (P1988) Tegra114 device:
 - OV5693 rear sensor

They all work and produce images.

---
Changes in v2:

- added VIDEO_V4L2_SUBDEV_API selection
- fixed video device and tpg channels remaining if
  v4l2_device_register_subdev_nodes() fails
- restore vidioc_enum_input(), vidioc_g_input(), vidioc_s_input()
- dropping bitmap entirely was switched to using it to sync
  VI and CSI/VIP bridge formats
- tegra_channel_update_gangports() moved from
  tegra_channel_set_subdev_active_fmt() into tegra_channel_init()
- switch to defining v4l2_frmsize_stepwise as part of VI SoC
  instead of filling it via vi_fmt_align()
- restored and fixed tegra_get_format_by_fourcc() logic, it
  matched only first instance of pixelformat, though it may not be
  supported
- updated tegra_channel_enum_framesizes() to use v4l2_frmsize_stepwise
  from VI SoC
- upgraded __tegra_channel_try_format() to accept and fill
  tegra_video_format struct
- changed to tegra_channel_enum_format() dropped
- updated tegra_channel_link_validate() logic to use active format from
  tegra_vi_channel struct
- in tegra_v4l2_dev_notify() use parsing of media tree to get video
  device instead of blindly v4l2_get_subdev_hostdata() from subdev
- in tegra_channel_get_remote_csi_subdev() added tegra_csi_tpg_ops check
- updated tegra_csi_enum_bus_code() and tegra_vip_enum_bus_code() logic
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (14):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough and input ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Report stepwise frame sizes instead of
    querying subdev
  media: tegra-video: vi: Configure capture format locally without
    subdev calls
  media: tegra-video: vi: Implement link_validate for video entity
  media: tegra-video: video: Resolve video device via media graph on
    notifications
  media: tegra-video: Remove remote source subdev helper
  media: tegra-video: csi: Scope pad and state ops to TPG mode
  media: tegra-video: csi: Add pad and media operations for own CSI
    channels
  media: tegra-video: vip: Add pad and media operations for VIP

 MAINTAINERS                                   |   2 +-
 drivers/media/platform/nvidia/Kconfig         |   2 +
 drivers/media/platform/nvidia/Makefile        |   1 +
 .../platform/nvidia}/tegra-video/Kconfig      |   1 +
 .../platform/nvidia}/tegra-video/Makefile     |   0
 .../platform/nvidia}/tegra-video/csi.c        | 299 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 548 +++---------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        |  94 ++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 495 insertions(+), 558 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (94%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (75%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (74%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (78%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (72%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

