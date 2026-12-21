Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844542;
	b=ig4vOxrkxQV9MqxlXlAXEsjsPHQx5EnzpaoIUzNVr+KA7U9eUCE90iO73sIxelIJT6eM
	 SdcapipS/VDIx/IJlYsRU8hphTHduSVanfoXFhlqn3jB9RbzXIHNpHeJQOp3Fm2qDjKz2
	 9A2EjF2Bo5jMQ3BpzU1E2V/wpZ6cCCExnuNQXK343VNzoFP57pSVbV3F/OXxKagN84nyS
	 b9doJdrv7k2LzyGNW7BFRzFlymCugqUZ4jKWkWNCpvJFdVEW2UG1y887KseSHsH3irg9i
	 bogPHUJvBmgL/w2VyldRpOr8MEY8/L3c386H71VmSqPNNlyTs8AKlPZbgh4/i+IClyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
	b=OgHMcpLpGBilaADgSXsoNftt7XhfK3ATTWyp4gIX903CInA7FVKK7x2uGFjFEtlM+VVQ
	 MBsuSKPxt4XgIWOUEhvzoua2WLX6iEdB2CjRzLJzjJSmN3rB/IFuIJqQWQDyqgHYtEfPE
	 TBfi+TMt1vwd2CcJbvVfb1L1YkedM6f212SPF2iwZT3OR3+Emhhoo4S2Ft70g6NtSvqR8
	 jzO/WzP47MMQLz5D2TqccSQaVBcCqtzpy/W+ssKheCXUiFv1OKAJKvB09JOF82ZDvgtkj
	 TIsN+Gp4dgBnEElfTr5epPE4R9Yqi6MCnlHAEoxtkbCglfTO3lsRpcCHC7omc3/t6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mGV+eBG;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB259606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB259606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mGV+eBG
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so7034775e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=0mGV+eBG+u5ug7V7KrSwHKKNRyGAJ6ukJwW99omBENi5/Wt/jXPWvgOq8bAS+3BLBY
         rjwopW9ue9YyZA+beQYnzY0eUgL5Ro+Xtkr6iDsQSa5RuuCK/x8268Y3OcwBJOoNfdGy
         JxS23zsBbzQkdP9p7WI/SGRQzpOynNslRqnBZpKCYp6U7jjr4P5lHiXgLz8c0Eyi4jQo
         dOKnkNWULFeiLimrcXWLi4+2gJnberNHmkOaLaKKJPazKqF1ZSgmfMHWK4qdzoWRcWpp
         ozEg/vBusqBBCoQ9zmUCdLI38YlAB47T6I2hvlmeiYODFv+UvatKZ1FZ/nH+2ety2V4B
         XZ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844540; x=1798449340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=ea0amdFtHndA044JzDkH4oxqHpsw58XZCw8Bu/tKCsH9r4Tb2WywpS1iwz2eoxHB8+
         aTcOxxAMHdGeUps9C5/Bd49sfr4GtYkK1ach3oqeB5vT404NZyyWMjTzOJyTHfKbhHks
         2QMXlSY1YtWhsFpzWgKsWApoE2CsnhDmZpjEkjqpyfwcpKXDeap0x6KWRBpqjxfQswQo
         Btc0O6QMO0bmvpfdzVpMExVZz3nTeG0hB5y6a7rnlxM9qjcgXdxCFdfOeXxjOSK/XrvT
         LWZWbJU24f2aFMPGZtFJio5tI4BjflSl2CbAzrMaqx3KbeEGhHG0Eg2eCWpWSnuOy9SG
         TXOw==
X-Gm-Message-State: AB4q+uFNlOH0y9pT47YNV2Wo2gR4TdtVve3xi+UPx07plMO5wxIfqW4H
	W+Kn0v53kchoqfJOqnx/HY7JdHVJg0Ni6NVP86G4pKmcK731dlMNqtF83w2cVrVP
X-Gm-Gg: AZFdTZf+Q4r4F3AgqkP+uiPD2AzoRGngpJReOl6nOxu0yMz0LVJB8KEZpSPQMyiuA2e
	/IzNQ8Ko8wk6yRXWaH0TJY4ZaYMbZpJY5d/nfniVUGtUJ6oOpct+9w8pXuPWo3CJCLU+v/v2hwF
	hKm93lYuNKcuzThKm/Xf4up0+/VVDqrccteSwEYW7ou6iU2dUZllCytsT3lxEzGXyblQ0i+oYSV
	RFsj2pKZbOXM3daTV/Lcf2CU/rKNifFV63KoS7jqnedpq1gbPhnClLF4tMoIz6a557BItAalbmo
	OcTsRLmBA4300mpWFEyVtrELA+x7E7SByq0btJ+VXLitR9FdypYYURNiHicuU2Cglj7im/y207l
	50KEMRFC+kKpzucaTKjoobL4TLf8FJnjCiWD+SxiDjOVgdlwaPSpfmwJ4YI4dOGqz38TWPdFyLN
	4z6AG+E8zoGC1DUPw1F1H7RrGtMRwc+qgDk9cgs6GGrlVP3f3/jgv5J5b5xraJDhF8pUzqJBjzd
	/sBwh5vQABs0O8W7ABW4LWstiU5ifzVOQxfQGlhrd0+DgwQsnGpSbmztf+GLRPaK8QrzQ8wdEpU
	FDiun5ihfdNYOS+Mh+tZ5f2+yQJ8tx0/A7v2Nby1KOSlfJisAEFzdwoNZL0Vx5i5YQnMRFLfDF6
	6ehFyWPtN6R4lBLXAC1QYeepZ2B9BwtKBJejSwY8XVA==
X-Received: by 2002:a05:600c:800c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdb2569bb7mr100553235e9.21.1797844539288;
        Mon, 21 Dec 2026 01:15:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:38 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/09] RK3568 NPU support for the rocket accelerator (driver series)
Date: Mon, 21 Dec 2026 10:15:29 +0100
Message-Id: <20261221091538.17135-1-midgy971@gmail.com>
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

v10 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v10 00/05] RK3568 NPU device tree
support", sent to devicetree@ / linux-rockchip), which this series
does not depend on: the driver matches rockchip,rk3568-rknn-core from
its own OF match table and simply does not probe until the DT nodes
land.

Other v9 review items addressed here:

- checkpatch: the whole series was run through scripts/checkpatch.pl
  and scripts/checkpatch.pl --strict; all reported warnings are fixed
  (the "DT binding docs and includes should be a separate patch"
  warning went away with the DT split; a "fall through" comment in
  05/09 was reworded).  The remaining "Unknown commit id" notes on
  Fixes: tags refer to commits not in every tree and are ignorable.
- No functional changes vs v9: the patches are byte-identical to
  v9 05-13 except for the commit-message rewording in 05/09.

Same base as v9 (v7.4; the series also applies cleanly on v7.4 final,
released 2026-12-20).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical code):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (v9 05-12) on an RK3588
(YourLand CodeBook): patch "Keep the IOMMU domain attached across
jobs" (05/09 here) saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 ->
37.6 ms), same correctness, clean open/close; Tested-by on that patch.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   | 68 +++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   | 26 ++++++
 drivers/accel/rocket/rocket_device.c | 29 +++---
 drivers/accel/rocket/rocket_device.h |  5 +-
 drivers/accel/rocket/rocket_drv.c    | 73 +++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |  6 ++
 drivers/accel/rocket/rocket_gem.c    | 88 ++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_job.c    | 80 ++++++++++++++++++++++++----
 drivers/iommu/rockchip-iommu.c       | 34 ++++++++++++
 9 files changed, 393 insertions(+), 50 deletions(-)

-- 
2.39.5

