Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882984;
	b=zeexCkLtH96ceUk4pW6ceuQhqefT+rzMjDhd6+4+0jGlw+VkAYmhwkde3g7SRTaR+HEw
	 7VWlB93ECNU0YamEDdsayY8VGMhNNaz/c2pQp/OHWiam5RIgIsUROLOwL25+6e7MlhGUg
	 hKqsGNu5JMcQxwUQrVCfB2zrz9G7HUOWSAhqVhceUjdh4B6WCo0BLY21qHf8bDON/gRdv
	 qjtqcIRdfPamvxe1F9gLCZcmYRNrlkHT/cxGDJRBZ3R7vcRRGPSKxpR703dlQLVdBa2FS
	 RTbVfdeZ8dtObfZ4ouCVzZFiOwH/ADl3Jrx65TlcvzwIylsl1RA5CV6YjrLKZw6R66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
	b=o+5nYrHaAI5y9QtbETgk5/SD7GmSvHcKCjcffbE50mbiTiBnv++CJm/KScDNBS3swkTt
	 Vq1Gl6vGEoDbEA79WYp+vptgA7Zz/l+qLjDVGTzrQxzFNOpLM05D9RgLxV2z+//PYdfgp
	 t4yiVELsiPat5Sq6JhDv3paZ8CNgk7mTSRF0zyUCYEKU6Ewr+DwmSLmPpbZMG4O6+Q8+M
	 lYD0hWUNTV5F1FqJ7V3ZrLeEfPIRFc79Cr8hU1gzg0347FkiTNdo/Q33/HpMietuWbeLU
	 o2V9O1gtEEve3FhK2YW+joGh3I/VJeHTeMT87DQjQQCx0ZHYSSYKgCQCNzSsisStmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSrAaWdm;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C8F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSrAaWdm
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1897021easo45639a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882983; x=1797487783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=WSrAaWdmoul1SsQWHgRfz8vLEvlh4Sgv8HEcil4ilR3GTv0aqzJg232YSe4+LC7xCl
         Lk5hGmgPlf9WZiBEHR/Op2/8B/7skkX3S//w4RAQKftVuyfIoz4a7ZckcQGWEce+2fNB
         AXfyIJBeeKh/C0g7tdeUgvgBPju41nIszMP39deLiOJ0xF8hir6ha7BPrHSV3tgNMMqP
         LF39aXpruvvVhiqC9C0dexWlRF5ygLjAq/6VrnIJ/AZX4ibfUQeehfwBkyRmQoKTwsnF
         vGlDJNQhogfAOvb0SFHig9piVS3lDSczzZwpebaklN1vzmrVsKcZr5XT3liZihOKeYYW
         k+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882983; x=1797487783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=BTGxrTpNQVfI64y8sGvtg/x/lURdOLvAehW4/6dnaupolmifRDMiUmJTulPDjbWd6j
         +NkOe1FaFOk/L4pQ0T12c81vEoVNaSFYdyG2RC+KF8pJ6hoXrxuSYdi6lQ5okXkVQI6K
         ssGh7R79CXGb7Q2awTcYb9Chu2ZJeAjfWv/kuDrbMgsLDfuQILLPok609cuYEF4w8L9q
         gzeOVvcCBiSW9ipW/Ju3nrWKMPjvy7E/k/KnUT1laQlZGisNla1VcA9icr+VuIlbDyQM
         QUE6U/zkom1j2i3tfgQ+KowcI2tSwdPRe66FAR1xdeHNCXT/H7/YGNJhlo91YjpztG2t
         7SRw==
X-Forwarded-Encrypted: i=1; AL+hErFjx25Qy/s5bzOiKRpUERrD0Ow9L6Zj4ue6yh+F7Ii7L/vy5UcmCzseVhmnprSzDesRPO81VGpiXaMN5/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdAX2Y3mm3XmHr0SHo/knjTRx6CXm4a+w/iqE2nOjWff1581vk
	6xGYk6aNo9qshZQrrXX5b7N4EPYR4h8nit8K/eoFxhj6iVv3bWmVL6Ix
X-Gm-Gg: AZFdTZd5eH9xgNMg1qvyHbUNGZ1fXiViD47hB5U9rZPkGNpXHfqqJqyRLTn9/aWFmGB
	gNAyGREYDcV1UlYK7RVq2UHfqsyog9oaPPxNZT071162zrI7Jmb8gZsueSbIl4smvwy+25jtDSK
	Z8+TzrBBKwqdz2jbQDfIMyTnG9EQA1OQogNjxAYao7mb4YAsKfeZYDE1j+JjELImNCcnyHffgZk
	KybZKZA1JjM4+UVdmZJ8JHw3yiuT7Nv51IpHA7mBEbwdomM56hI5o8XsksSyzJpg5EdeSMEU3/f
	922k1PCsL3SmTZQjUQZ/lwUmHf7JwY4QjNOobRtcg6pZwxwkGL675NMx16ZTluPeH/G/BYqrAZC
	QKzDhONN/CYeNPwPb7SfKvhEtd5yS4ACSB8YtMZn42lknPTnDiYtH+eeyBWs8VnyY53CscztaK6
	CyAw+L1Upo39DRVa5f9gKpzWnIWchVbiqe4wNkeWJN45/tTRZ7Z/JZf+rWH1tDVG9PMrE1sN2hP
	nenPULHJsp0ex3dfD5tcyhI3Q2vwzTk6ecWiGgJYnYMQXTtKJuSRVylkVWvR6vA3FXfpYx9dKXl
	aOoZjpMaJ2nyhaDrOrzvxYWbohphdQ2eqqYp55YOjgiBOvG4wZEH+gtlIC2NAnz/ZkofF7gxqB0
	7jMHo2qGQgCW1T8w49eF7YW16Zc9t2N50C7S8A/5sejHmfiI=
X-Received: by 2002:a17:90a:757:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b86f35a66emr3937844a91.14.1796882983217;
        Wed, 09 Dec 2026 22:09:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:42 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Thu, 10 Dec 2026 14:09:33 +0800
Message-Id: <20261210060936.3482778-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver,
disarms FEC_TCSR before gating clk_ptp to prevent level-triggered PPS
IRQ storms and soft-reset state mismatches, and preserves an active
PEROUT reload_period when a competing PPS request is rejected.

How these issues were discovered:
- The missing clock-off guards in fec_ptp_adjfine(), fec_ptp_enable_pps(),
  and fec_ptp_pps_disable(), as well as the reload_period overwrite, were
  found by source-code inspection with AI-assisted analysis.
- Wei Fang pointed out the same clock-off issue in fec_pps_interrupt()
  and fec_ptp_pps_perout() during v1 review, and confirmed during v2
  review that clearing FEC_TCSR before gating clk_ptp is preferred over
  managing PPS IRQ enable/disable depth.
- Sashiko AI reviews pointed out the level-triggered PPS IRQ storm case,
  the delayed perout_timer race across clock-off, and disabling PPS while
  the PTP clock is gated.

Overview:
- Patch 1/3 replaces fep->ptp_clk_mutex with fep->tmreg_lock so atomic
  paths (hardirq and hrtimer) can synchronize against PTP clock gating
  while keeping clk_prepare_enable()/clk_disable_unprepare() outside the
  spinlock.
- Patch 2/3 adds fec_ptp_clock_off() to W1C-clear TF and disarm
  TIE/TMODE/TDRE in FEC_TCSR before clearing fep->perout_enable and
  fep->ptp_clk_on and canceling any pending fep->perout_timer outside
  fep->tmreg_lock (preserving fep->pps_enable for fec_ptp_restore_state()
  on reopen/resume while keeping PEROUT software state consistent with
  the disarmed hardware channel since PEROUT is not restored across
  close/reopen), starts fep->perout_timer under fep->tmreg_lock in
  fec_ptp_enable(), clears fep->ptp_clock in fec_ptp_stop() so
  fec_probe() error unwind after clk_ipg disable never touches MMIO, and
  checks fep->ptp_clk_on across fec_ptp_adjfine(), fec_ptp_enable_pps()
  (honoring disable while clock-off by clearing saved software state
  without MMIO), fec_ptp_pps_perout(), fec_ptp_pps_disable(), and
  fec_pps_interrupt().
- Patch 3/3 moves the fep->reload_period update inside
  fec_ptp_enable_pps() after the clock-on and perout_enable checks.

Stable backport note:
Patch 2/3 depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

Scope boundary:
Clearing fep->ptp_clock in fec_ptp_stop() only prevents probe error
unwind after clk_ipg disable from touching MMIO; PHC teardown
synchronization between fec_pps_interrupt() and ptp_clock_unregister()
in fec_ptp_stop() and PTP-core sysfs/ioctl pincfg_mux serialization
remain out of scope for this series.

Changes in v3:
- Patch 1/3: Use the existing unlock label in fec_ptp_enable() per Wei
  Fang's review; set fep->ptp_clk_on = true only after all clocks in
  fec_enet_clk_enable(ndev, true) succeed, and gate clk_ptp before
  clk_enet_out/clk_ref/clk_2x_txclk on disable.
- Patch 2/3:
  * Add fec_ptp_clock_off() to clear FEC_TCSR (W1C TF plus
    TIE/TMODE/TDRE clear + readback flush), clear fep->perout_enable and
    fep->ptp_clk_on under tmreg_lock, and cancel fep->perout_timer
    outside tmreg_lock before gating clk_ptp (preserving fep->pps_enable
    for restore on reopen/resume), and clear fep->ptp_clock in
    fec_ptp_stop() for probe error unwind safety.
  * Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() so
    a delayed PEROUT timer cannot be armed after clock-off cancels it,
    and check !fep->ptp_clk_on || !fep->perout_enable in
    fec_ptp_pps_perout().
  * Allow PPS disable while the PTP clock is gated in
    fec_ptp_enable_pps() by clearing fep->pps_enable and
    fep->ptp_saved_state.pps_enable without accessing MMIO (returning 0),
    while continuing to return -EOPNOTSUPP for PPS enable.
  * Remove the duplicate pre-cancel check in fec_ptp_pps_disable() and
    always return 0 (checking fep->perout_enable and fep->ptp_clk_on
    under tmreg_lock) per Wei Fang's review.
  * Switch fec_pps_interrupt() to spin_lock()/spin_unlock() with a
    single unlock label per Wei Fang's review.
- Patch 3/3: Unchanged from v2.
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Testing:
Each patch was compile-tested with W=1 on x86_64 and arm64 (0 warnings)
and the series applies cleanly to netdev/net and netdev/net-next.
The QEMU tests (x86_64, KASAN + PROVE_LOCKING) link the FEC PTP
implementation (fec_ptp.c) against simulated MMIO, W1C FEC_TCSR,
clock-gating, dual-FEC shared clk_ptp, and persistent level-triggered
IRQ models across S1-S22 (including direct/deferred PEROUT close/reopen,
hrtimer_start under tmreg_lock lockdep full-cycle verification, PPS
disable while clock-off, probe unwind with clk_ipg off, suspend/resume,
and concurrent stress): all S1-S22 pass with 0 illegal MMIO, 0 storm
IRQs, 0 leaked timers, and 0 KASAN/lockdep/WARN diagnostics.  The full
FEC MAC clock-management path in fec_main.c has been source-reviewed and
compile-tested, but not exercised on physical i.MX hardware.

Assisted by AI (Claude/Gemini); all code and test results were reviewed
by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   2 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++---
 drivers/net/ethernet/freescale/fec_ptp.c  | 146 +++++++++++++++-------
 3 files changed, 111 insertions(+), 66 deletions(-)

-- 
2.34.1

