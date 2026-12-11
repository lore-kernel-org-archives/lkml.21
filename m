Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951112;
	b=ek/F2+jM8aU2LXk0G6c1mbHzR/s+CQcgLHu5zHmvdksyTHLvtszG5BMFJwlE6fbuE2Mq
	 2LtBXbYvc2SxLEHb3i1llRVzS/rspMEUr69iLxyTdngRsHcipZb/r4HS2pcomMtrW0Fvk
	 vqox0fKOs0HbOSccCVdcQhKMn0H4+t2u2IE0Qc+3KI1zEwmJ6lEvfhkF815zrbCKOKCfR
	 afEpSlOgQhElvlGI4lUBeJPfyLaqyzV7rObDUTThosHlJ76OXP1Zo+MPPC223DFBzvlT5
	 8qdxHVldwm4tMkaCrOku30MzbliYrukvDhhUEhibSoml7XRmeT9Fn5iPQDd9f5k0sQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
	b=yWqR7PbYHVSkvgvFIpkccZYeubPeg84fIQUH9J4bTnLJtwBQbB6UOYz7ewUzl7nTj2th
	 iiPahge3tTWtPN4WtnkyWmNmvLFLCP/bp/puGUwQlugMGlY2z0LsihXR+VgzsZrSi3UzE
	 QlFUp1UgJbGQb+HmSjnZXOtHwTVaRQJOCZQMKnPMBqwv6JSODRx2vM89drXHTkQJaOtra
	 23OHtkEOUiIWNsXPcNtwWwkhy/UO3ioyqilscZpbg8HIA7Ht2PJYDdkTkqvfQ3L+8t2dG
	 fVQ5O8uvPNVgeYhJ07nqqvhjQ6MarTmsBeBY59+n0/Z9054If5udVV0KVvIYlFpht8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQ5nxcXs;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF44606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQ5nxcXs
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so39364a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951111; x=1797555911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=SQ5nxcXsyFLxbciMNtH1+vf3IgBjbq4UuCTaA0tlIge3Lit/7tgQo/W57MvjqN91aI
         ivw4E34Swz3ffp2El5fo+SWlL/0DIaJKoHhcgLZ9ysJfMONPIlWJFiHXZ5JkJRNBED5Y
         Iumhyzn8Hwn5yL4KLwIfyk25QtViBYFLEHu8MJROuKIEp5AiUoEbP7+ownC+QR3vkVPq
         pDK/XeQfE+JLRJYwUWCi8kx44HlYhu9VCLDbZKRCRK5JeShPGk2lRKuajw734Lhmsw9l
         suV10hbJR4nyY21/jUv7nGH/h8XpRnu3Y2GZwMTggBNz2Mff8Fd0oNmqqPODisjoLHB2
         rduA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951111; x=1797555911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=0Q0gxuX80DHOBT9IMCmOeM0LNdUqWWkoQhYbVX5YY8iTQi4VjLnJS+q2tCLiRGlgu4
         6DulyV0jrV73lwxvvR8Y1wDby7W3xeZbqjw1WklOvvVIH2WNXSbnViBWOqMu1XnBvHuN
         GnVEIb6EjkmfNE/7UWtzxoTc0UA5XGUgrTSj5h+iAasnFuANOsIIc9KXX9j2XpbHRgyc
         YSxBgihwESgq/PIHSi79bfd1e0Je2qb+hYlwRuHDPggp6LJJ/nzUZMIUfbyYb7kWclsl
         QJ2lOd1d3TkG4RgbQ/n+ZvPc/5O+Dazj1Rg5vQUqL9ra+cFYnluJN4QyTjX4LzEA94OG
         dPQw==
X-Forwarded-Encrypted: i=1; AL+hErGBvtzZA5iCjz0VjCdvpRV4cmpGhsjEuX4FnezFnxj05VLSuogYqnHkDZ+n8ZTm1ffGCI8/sRTKse8fIvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+7fCZeOruVhE9Qx/POvrNPI2asJD+nH941iZgMU/f/SEg8FUz
	XPU3kKQUn5HB9s+le/D5mpshy3P8Nrx7PiZv54yFW9Bt5EetcQ/QwtNs
X-Gm-Gg: AZFdTZeS0rVsXe7z/LnkFySrqUfBiPsseGCLKGed3Z1xdlRZYQfA/JnnpfOdJUR0HXn
	bi82GjDp0ekqpRzyai/nuKhnnzj54Kb+4WVuSA3WkYWhXE1TQsCtSvk1VtyEAjnW+wwbZ1Gtk6s
	h+E7taMjpbi3Xphe1Y00/5aMqwidhEMMkcgI58VD3rHOhfO/jN/G2HCZpwP2CKUvcYpBE91WYPl
	Pq4UmE6COgb+eSgGGMpZkDL9zRKd7omuDEQhX3tJCrBJEsqBD5XgSIRtUUDBf482TK7aSLWNqJ4
	9IcQcAsxfYeZrZX1uEyfJ3KXZWriXgL3xQ/LBYc7F0OzdPAeDubSUaXH4j3oe4NFMfeHgsHLySc
	LoI60X/Sg4GpgNm9mU3PqXD2dgBz2coFSMRw6uGCIa3FjlRV66Il7v67KbCgnw1Xi/mBEWZThmB
	1HrlDX2oVgv0MbuLak+8aRA8e38DrPB9/Y1UDYVqr0ytgjBKg6GSCivCIC5wXxJpagDkdRkMgPL
	SrB87yL3f/FUXvg0x02pX23aKODThfZ4KEWFHZ5keEqWT7CWIn52awIMnwNJR6d13bUedsOCwM/
	n3KUF6z3grY4ZvP2yvivwrS07msRy3NrBW7+DH1I3zh695StFKaRTFI3DPRWF++6UGc47Hmst7Z
	16LlXZUubX0P2bS1One2LQlKF2ootJ0E18/s9XCLcPQxBB6xv4oL3a/tFsTFHKlaxHW8Jo/LVQL
	1OwXqxlTA455j7BE5X2Bt6ZdFqrD/bdjuwL1pzRw==
X-Received: by 2002:a05:6a20:7348:b0:41d:6ec4:cfdd with SMTP id adf61e73a8af0-41f2ec85839mr907492637.7.1796951111139;
        Thu, 10 Dec 2026 17:05:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:10 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 0/8] wifi: mt76: mt76x02 fixes
Date: Thu, 10 Dec 2026 17:04:57 -0800
Message-ID: <20261211010505.625785-1-rosenp@gmail.com>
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

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other. The
series is based on mt76-fixes: patch 3 and the A-MSDU fix already in
mt76-fixes touch the same part of mt76x2/usb.c.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with a station's
     stale hardware group keys cleared so that they can't cause false
     MIC failures.
3:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
4-6: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
7:   a failed resume no longer leaves freed USB queues behind (oops).
8:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 3 was tested with an injected
timeout and 7 with an injected init failure, 8 is build-tested only,
and the mt76x0u and PCIe parts are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

v1: https://lore.kernel.org/linux-wireless/20261210001619.110708-1-rosenp@gmail.com/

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

Rosen Penev (8):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 14 ++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 27 +++++-
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 86 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 10 +++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 14 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   |  8 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 33 +++++--
 12 files changed, 196 insertions(+), 21 deletions(-)


base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
-- 
2.56.1

