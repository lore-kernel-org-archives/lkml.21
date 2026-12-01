Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128298;
	b=vbXY66Lu/vgiGZ80kCDZufmoxHDY8Novo7TwHMjNmN7EhWWELwXcJEMVdRgo4u6q/NRi
	 c3dZzV3g8TGyjMDSYYQoFcB/5yFcxlJFEbFA/s5l/lDC5JxlOTkzKshGcZHNQKHhgUMOr
	 jqsJiSluODqjoihXQmOEYRGhvqPktCsN9y0iHljU+1LPIXa8wRsEoQYeD4A0BV+4+amo7
	 6ueY2Z8ZPzpPSLYhkHLTqf/QxQ18op65LDaJV7SgSVDKTCR2WrEsI7/1SDvgmWYFKPtaj
	 UcozlgXJw6yO5xZnUsMnDPIGE60xTz2XIWMtGI2OEhhAKuj3NfJXpIhAuyyhbYBQZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
	b=F0kCZIpFy5Bw8GTsRD8SAFElKrzBrfyIIyVpLKDI2vDt2kCb7oVS0JHYETkvtZ7eHhOf
	 W/jPe0bwRA6DBvf24xgVY9vu61i70F6KS+v1VlGL1A0fx6Cvw82ZHY0jv7mMH5eJ9cMWL
	 JzeDubYI2QNvEeX+gAco7lt75PduTYqVrgVJYoODNwcKbz7Bci/5NPc/Wp6ki7BbxcrR5
	 +qoj88iJeh32h2++ndsg21Q2zK9ASG9+aTo1Cr0gGuErqTZcbFWtelDG0RP0zPd10kgqv
	 qDxex91aXRgmIDoajjz/H2KkQ+jqCpxsrJzNDk+3yBagGt2nPnsLCXHwqX+EgMHr3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEGOGyTw;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1514C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1514C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEGOGyTw
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04f61282dso55353645ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128297; x=1796733097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=aEGOGyTwJVHUQTnAWlqSLUWTkHqs0idGS62N0W0+KQlevBjn7kCLpk8JeYb9Fmdckc
         JvDZXFHpItmkW6AABJXT+MidWMuFfNVXUr4/7YBM40mtdSUDxZaFnbb/Owqw/MJBz88A
         Oh3Z+5rYujvAqVyowKGrSVd9P/NnyA1X5mfJ+O+rAYmshvQLCwj+UFHT1rXWON5WB0nq
         C/YVW73uZDMmveLsbrCnuwFW2vvwgXjwJqFVxLmLE+Xl+JSJ3tXsyNk/zsooAnvTrgoA
         jQJ8MqKi4QCcTUnDmH/4Tx8sp7wS82/TpAxMp0vOruyZWD9RsfyrbEtQjvn4q0hB/IGY
         Jk5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128297; x=1796733097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=Vi9lVYXDkfQwZKA6TT5tXqa7QzhMft25aho8vVFgClusZlY+KNbuC39xizRW5RSb4G
         7wragtdsM1Zr6xKCtj6V6Bf5P4SNTvy+E7+ce6m8dRLnKI2PbDw/OBNYz3S4Il6ZjXJK
         19lA6oFgIQ/i4y4I8O2LZEkldOgoUqPlg7RwpssqbSl8xItWWvM4HShzpkB9A+vll80R
         leRaPEmIe7n4DA9IIq0eKLXj0xyJsbhUzrjFRWT1gFxyOaumbC3/7a/eGyhFQ/XZQpFX
         bObhXy+AdDm4k0A1wKS+IZ0yFG+/c8Dz8pkrW4TpnZ3QruDV6ulb3Tl3UIS7mnEZA2jl
         mXXg==
X-Forwarded-Encrypted: i=1; AL+hErEClMrVBYg06pyuu/fYQMx/WxgvTv2LzhEmbY7jM4cvwzW1MJc2lsKJv+BXX2Uu6PCHx0ajDYBMqEkFmK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OmCnWo+mYuXEMlypYTH8nnlIIwxb1Zli1n5NSgf2xjsT/C4gF
	UGhqyur72VPQFHEXsbqk5gI66yAlWPKgcl0yrP1+lHomRMc3lWtmwrJJ
X-Gm-Gg: AZFdTZfNd+x1HfBe7mQLEhtEQUdK5I9xTdbej1P86Kp/osjk6RJt1TvZwCEHNNWHUwp
	QAKBvKCaxYx8s87OUxGDwBaC/n9G3HasibocQPDGDZXayjSQ9yBu1W/mHt46jj5XjIOKCaUbiYQ
	jTUkkwWeZpdwyG/0/iRdEev8bqd4DiDX/I2Y+mzemhv7oTMhJzS+9UKwqazeOpKLZJFJ5q27opp
	eX1Vqgh6OF43e9WDOsi04MD9lB/Ah7ceWyu39kDreGrn6G3l2zAnPHGyRxh8cdEWRS53xopHUk5
	s1+yXFPLjg24JlMzY3AzSlTaZYJ2JUG6HejnuaiYDGeJP+yGM7bjnZlHqFylIqy0FTX6fY9E0Uw
	I9BkjMQxLoMchtHzB4LTjOV8kZLbUO/EV8oGh3Y9l1oB2t8Clb6of+hChV+0m+dzHvD5n04rwfT
	aOP5BaJ3edkmyDg+nZS5hTiMvezUDkIyRFpEHgZHpC2b8hMg/GwYDqjERSOR7l8SNlzAE2DuQiR
	y0sM0Us5diY2TMB8VDbE0KnpO1hTRvcGvEN/t7/503DvL0LVmyNzjiSO3DNrvb9mHBEiqP4WFqP
	JbgPjBlEtTtZau5QH7dwzZStcKXGHLF7OZw8cv1lnzkPdytcv6G39F7EMw2mwQLU7uoMGMSS
X-Received: by 2002:a17:903:19cb:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f03f1c08c5mr383945065ad.40.1796128297057;
        Tue, 01 Dec 2026 04:31:37 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:36 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
Date: Tue,  1 Dec 2026 20:31:28 +0800
Message-ID: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

Hi Ulf, Martin, and all,

First, please accept my apologies for the long delay in following up on
this thread -- some personal matters kept me from getting back to this
sooner.

This v2 series follows up on the RFC discussion [1] and addresses all
the issues raised there, including Ulf's request to see an updated patch
[2] and the critical bug flagged during RFC review [3]:

1. Fix DMA completion, error reporting, and retry handling (Patch 1/2)

   During RFC review, Sashiko flagged [3] that
   meson_mx_sdhc_irq_thread() only checked !data->error without checking
   !cmd->error before accounting bytes_xfered (and, in the RFC, copying
   from the bounce buffer). That same bug exists in the upstream driver
   since its introduction: a command error can report a full transfer
   length, and a data error can skip dma_unmap_sg().

   Patch 1/2 separates this into a standalone fix ahead of the bounce
   buffer change so it can be applied and backported independently. It
   clears bytes_xfered on each attempt, checks controller readiness
   before programming a command and propagates poll failures, unmaps DMA
   for every data request, accounts bytes_xfered only when both cmd and
   data succeed, and keeps DMA mapping errors local to the request.

2. Add 128 KiB multi-segment DMA bounce buffer (Patch 2/2)

   In response to Martin's question in [1], the comparison reported in
   [4] confirmed that MMC_CAP2_MERGE_CAPABLE alone does not help on
   Meson8b (Xunlei OneCloud): dma_get_merge_boundary() returns 0,
   host->can_dma_map_merge remains 0, and max_segments stays at 1
   (13.05 MiB/s vs 13.11 MiB/s baseline, compared to 69.43 MiB/s with
   the 128 KiB bounce buffer for 1 MiB sequential reads).

   Patch 2/2 updates the bounce buffer implementation since the RFC:
   - Selects direct DMA vs bounce buffering based on data->sg_len == 1.
   - Allocates the 128 KiB bounce buffer via devm_get_free_pages() and
     falls back to single-segment requests if allocation fails.
   - Keeps the tested 128 KiB transfer size and bounds
     mmc->max_blk_count so block-mode SDIO requests fit as well.

Disclosure and testing status:
- Codex assisted with refactoring the v2 patches and changelogs.
- The OneCloud throughput numbers were measured on the earlier RFC
  bounce-buffer prototype. This rebased v2 series against mmc/next
  (7aa13b7bc3a4) has not yet been compiled or tested on hardware.

[1] https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t
[2] https://lore.kernel.org/r/CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com
[3] https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
[4] https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com

ZHENPENG YUAN (2):
  mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
  mmc: meson-mx-sdhc: bounce multi-segment DMA requests

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 155 ++++++++++++++++++---------
 1 file changed, 107 insertions(+), 48 deletions(-)


base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
-- 
2.54.0.windows.1

