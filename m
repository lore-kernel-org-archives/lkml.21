Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051336;
	b=rk6cTHXPIo15tqIGGfGKRD779hVgJVKbbdlXhHGLUXK4VrSZ8dx2POo4yXQj0DZaGveO
	 +xTUMOmdH4+LhmwCKEy/GGcJSaM/ahuNEdO5lGqsC53v08OBuFtJ+Cs/5Up9N8opkQy1O
	 eCpbQosYzIZVWJOsPoBon15KaATTa/MzTcpBxZNHDtpa8DecbJl6a5BqyhYSxW0pSo0zN
	 eqmRSJDzUgaWg0CC49Uk2E4bnYlK/8TeIeHSbUPYfNulYowDJUD4wOw8fX+weKr9ovJvK
	 zjScH+yUC3qRnqSMr27DipCBhB9InXsRdYl6yqZeotjOzcu4eUw4eXV2TCLee6BZtMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=;
	b=H2dT7u90uLJPHIrakN1elHB4CfghH4wL2/t6g1FVv86Is4RnvKwWp9Q8stC40+vFCzQ3
	 /Yjyt9cXsVHK66zEYLnHnY0NdhPoK9xStVC53yUcChxq5/bRDc+KQnGvVgOusRFEEl/um
	 F8XVm8bv7/o9ewMqHpqkGUFA56WHmPU51HaCSyj+5h58+74Yc3h+Y7z45S3xAvPHTCnOd
	 +gLW4hPcA4oSFLP2G4U/18JeQxgoTKkPd0kEAps7+0ykHwmI7fDiVhoYBqMh0pQ/QCdRy
	 CW/kv2dInYBZGfKBTN8lcc7yQ8ZOEgRjD8DINNhJya23HIlyPPZagyna2iHSUu4QaBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6nPkXoV;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB85606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6nPkXoV
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso667319a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051336; x=1797656136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=;
        b=e6nPkXoVOA/B140gDodR2CTaxvq5v7UmXI2RE6STjhMzHacbBA0/4H1AslVyF+gm4y
         v7hJkJk2nsMzEu5vpgskjVU8/2RjuDpC/epmnoAPzU8Z8LV3hLUZszwAcD5KgmK0WC7b
         cUtOaahuu/NC3W8I9ayYkF6z389i9ym7CjrywsNZjFPHuBOtsQxy/r5QUO7JP7JgI7jI
         azzmETcmSAL9iRCbcBvX1IjkLmPmnRrnBGO7DSzAR6Pe9YElIVsxFke57ryAGso5L899
         x3wK7Vzt5DBvSg8UHRJ1HPjMji5pfeJ1zN3ixbBg9UW1DhrFQpM1fwl62oFJuacOk5hp
         jiGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051336; x=1797656136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=;
        b=ey844Pok0+DiaPNHPhUCxw5EzfJJL5Ca51JRHcVrN3uwljT2FofsOEpsk+W24y/lkY
         HoN2RQ58dYCJF83ztiOXSkJlzbbqBg0Bd0KmcLqtPJq68i+hRKao/Ei0oqb4+Uz4tvAa
         VOr4eNDvE9GrQ+y1EFXGovkO6ewSfwlyn6j55EzHNfQRL0RrDTNK5Re9XYJunHegF4Cb
         fFi7exhAHS8HpVOtmzFUJIB4MTTm8tos5yYqhNdntPUxdL7N0XlTuvamS6HUua6Ig1tb
         6IAhQo3F1zO0ldsu6Z3r3u6RKBiLjwAwD4CEJ3mF+6OlBhyTsfrY7em6FLzHZvBFg+qI
         B07Q==
X-Forwarded-Encrypted: i=1; AL+hErE6y+pcOHh0yc25LG24x3uQPPzBWN0ZFu5kUKCd/Jkym8DOhXf7BEyxyAwk9LKf4MPp2eV6EuYUyLZZ1mM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEHy2vc52lYp9FhruXNF7Q5btpZ0oVW96bowlVgBOdrrtLQHkJ
	5CmBHKn/Q3WD7EmG7V3QLhl9dYp0FzRGvNqeWFPSN2r0CrOOjK0INmRe
X-Gm-Gg: AZFdTZfyWhAw8Vz8kbbkBtRQd1Ff0p5hUNQJBgSwA+PplF9VXEuEDqGH+V6XKNn6Eyt
	p2DBDOshf+fRLdQpxW91fINFpk4mmjaMLszicIoucnhplxFrSOioo/UeD0YXJrihQxh3RuJRQqp
	atE5yohC3rO/z0NzFykaf8sOc3WyZNapXlTm3ldByIm+XPsbP+L4MeqxCB2eqpug55R/FjJBJNJ
	soOALL2ZUgI1s8WUIEZexE30ySGz6uJJaLrm1MV8gA1kv8Oso8UTeVMqBulFaHyh+SuFQh1uFsG
	1v3P06tYBDAeSuWGtqO5C8G3VlEjrXp+9dJvRQyYtfXWs4bxrnxaJBJoliSLRYtV237EYJQp2ll
	m4ap9OQYsr8sHtH5XGiA2OkAg1ESadz7tWDzGEqxmVhMsiI1O5aW9xdA/L4sUesqEheJgkg/J8O
	SNlQgckweysoWmI0+L9WPNqvd1/k4INJj5AFktN7r1OkT/g5EGasrK1rApqlEtIcF4rgLGdwN8G
	CTl0BzASiY10uwPZPfZ9Hy5PsjhoqkwiJfzrjTUvDSAgPyq++LVWcTrFGcZSF+Wi/OfJMOu0ESY
	Aov7RBcIcILivipebXgLjP0NDQswGvTxL9/DjnnA8nm8ErlltbpU77s6LuWiDYvxhJQCZ9IrFsr
	5fYZEs9g+1uyHFzJsthj+hP2g9Ruqv9G/vN9OQ+qH0hBRBgI3Db/xPBp0B6UMSfuAA4sRN/5CGr
	pB2UDtwdnvLEQwSih7fy0JLf4cE10/CeS1TKSUyMRjbHWc0VEUhFGDyQ1LX8E=
X-Received: by 2002:a17:903:4b28:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f49a932963mr8727845ad.37.1797051335662;
        Fri, 11 Dec 2026 20:55:35 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 00/10] wifi: mt76: mt76x02 fixes
Date: Fri, 11 Dec 2026 20:55:17 -0800
Message-ID: <20261212045527.1437149-1-rosenp@gmail.com>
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

Fixes for mt76x02 (mostly the MT7612U), plus two for the mt76 core,
for mt76-fixes. They are independent of each other. The series is based
on mt76-fixes: patch 4 and the A-MSDU fix already in mt76-fixes touch
the same part of mt76x2/usb.c.

1-3:  bad-FCS frames no longer go through the station's block ack
      reordering or update station state, and TKIP MIC failures are
      reported, with a station's stale hardware group keys cleared so
      that they can't cause false MIC failures.
4:    reset an MT76x2U/MT76x0U whose control requests time out, instead
      of hanging the wiphy.
5-7:  off-channel scans no longer stall TX for seconds: skipped txqs
      stay scheduled, mac_stop no longer waits on TX pages, and the
      calibration work leaves the scan channel alone.
8:    a failed resume no longer leaves freed USB queues behind (oops).
9:    the MT7632U ROM patch semaphore is released on every exit, so warm
      reboots no longer break the probe.
10:   the first frame encrypted in hardware with a new key no longer
      carries CCMP PN 0, which receivers drop as a replay.

Each patch says how it was tested. 4 was tested with an injected
timeout and 8 with an injected init failure and an injected timeout,
9 is build-tested only, and the mt76x0u and PCIe parts are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

v2: https://lore.kernel.org/linux-wireless/20261211010505.625785-1-rosenp@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261210001619.110708-1-rosenp@gmail.com/

Changes in v3:
- New 2/10: mt76_check_sta() returns early for frames with a bad FCS,
  which could otherwise update a station's RSSI and inactivity, count as
  BSS airtime and, as a corrupted PS-Poll, release a buffered frame.
- 3/10: keep a station's WEP group keys in the hardware, as a station
  transmits with them; clear an interface's shared key slots when it is
  removed; don't report MIC failures for unicast frames with a group key
  index, which any station knowing the group key could otherwise send to
  start TKIP countermeasures on the AP.
- 5/10: keep the skipped txqs in an array on the stack instead of on a
  list through the txq: the reset paths of mt7615, mt7915 and mt7996 can
  run a scheduling round alongside the tx worker's.
- 7/10: also cancel the calibration work when a scan starts, waiting for
  a run already in progress, so that a run pending from before the scan
  can't delay the calibration of the operating channel.
- 8/10: the control request timeout handler no longer queues a USB reset
  during resume, which could race with the wiphy resume or reset the
  newly probed instance.
- New 10/10: don't send CCMP PN 0.

Changes in v2, mostly from the review of v1:
- Dropped "wifi: mt76: mt76x02: don't send rate probes ahead of the
  queued frames". Air captures showed that on the EDCA queue, most rate
  probes still go out inside the A-MPDU before them, at its rate, even
  with a block ack window of 0, and clearing their A-MPDU flag instead
  breaks up aggregation. It needs a different approach and will be
  sent separately.
- 1/8: also clear status->wcid for bad-FCS frames: on PCIe, skb->cb
  still holds the DMA descriptor info there. Fixes: tag corrected.
- 2/8: no longer clear hardware keys when a key falls back to software
  crypto, which could send queued frames unencrypted and could clear
  the group key of an AP interface sharing the WCID. Instead, clear a
  station interface's shared key slot when its group key is removed:
  a station never transmits with it. Fixes: tag corrected.
- 3/8: also switch the register accesses to ones that read 0 and write
  nothing once the bus is hung, like mt792x, so the tx status worker
  can't spin on a FIFO that reads as ~0; set the timeout handler under
  usb_ctrl_mtx.
- 4/8: return the skipped txqs once the scheduling round is over, so
  that one put back at the head of the airtime schedule can't end the
  round before the txqs of other radios.
- 6/8: don't queue the calibration work again while scanning, so the
  run queued at scan completion isn't delayed. Fixes: tag corrected.
- 7/8: set needs_binding instead of queuing a USB reset from the
  resume callback, which could deadlock against the resume of the
  wiphy device. Fixes: tags corrected; subject changed from "reset the
  device when resume fails".

Rosen Penev (10):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: don't let frames with a bad FCS update station state
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
  wifi: mt76: mt76x02: do not send a CCMP PN of 0

 drivers/net/wireless/mediatek/mt76/mac80211.c |  8 ++
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 20 +++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 38 +++++++-
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 92 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 +
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 24 +++++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 20 +++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 +-
 .../wireless/mediatek/mt76/mt76x2/usb_main.c  | 18 +++-
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 10 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 37 ++++++--
 13 files changed, 269 insertions(+), 22 deletions(-)


base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
-- 
2.56.1

