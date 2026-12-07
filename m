Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644155;
	b=ADhkDQRdxybrmEbEPxx+P7v568aCxOttelEBf6eVjeyuruibl2utRJe4WJeKwhDqdyOt
	 5wWtX1uQZmCLrC/UYZHm+fkp9ymEcBhKpMxWTCQkhRuqwhBxveliErjWI7ZuFDDS0Ud6Z
	 LMZnwIxunnJlgZR9OTNDMZtPm6tUrKTTcKUAjzqznrNO1DVV0P7HJr/uZrgwtIOiBdGfL
	 BCuwVAv8Ddkaabdm59cLVCag7H6wt8YPmx9KUj1bjU79eK/5JZ1gdjOxC6ZgGqjXy6hK/
	 UDmFVB9izqMSjXpsJzKAtGbPk/99rANIL5YKrIdMGGzkG5vx8m0eGdUje5lR+wjNFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
	b=WlUPDWWE9FL27fjqHvzgGbRn8F83fDpNMsXA5J61rAMJhzRaF9cSeW3OgSBK1Vz0aUMO
	 Ay0xE6nyxzH3S/GeFfZOS8zJDoZpeOdyOYga3lCCIN2wc5+M6p2DuRKpLcgju9JfTUzDE
	 YX2rtDqJ7koO7C4p3xaWpPJXNPsQSjhSrLD6p7bINFac6b+aKaE/RyFjycQRV9c47uxJN
	 Q2Bircb78nrVXf5YuxUqeyiqTxV0d2YcQZvvyFuZa3m6esKA1RaBVXvyLG7EeiBI5WNW0
	 YBzERw+YGd4337LeiwYAgPJqQbgGZtPgtB0b2Wu7Ew587VLkOfMd7rp41fUYum+Tdlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POHCtesN;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A7E606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POHCtesN
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1253414b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644154; x=1797248954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
        b=POHCtesNcO58pRFfJP7HN7nrcxgHoO10AuId9I1zTOmNubFlHBnZUNyNmDsVN/69Fa
         grlSnkg/Nv4rbWyrpuDWf8DkLBdsmRWAhz03ESoK2nPTgYbnc0hLyAMKbPuZTGtGwqpm
         /sTz2Cm4zqWqXQCtIBY/qYWs9c6RzeILiiijtCGXkeAIUJZmxyDNTkIyS+47hLSq+4fi
         oh+jMu/i28QRvhG8G26pCrlVKtt6v5vY2dOZz9YrmNtLTrUK19TDvCnTnyyPApRRbAdO
         KFbOreY8dWsdSUiTE0kwvtN0pIN67aQbqaB3OKDGbgCJjkmyOuITR3JPgQZBt5vDEVxQ
         1GZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644154; x=1797248954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
        b=ASbwPv+1Cf0cQnfsWPJ6ySWy9ANHP03ABaB2/MF+tjZLigtvfG1+mcj6K+FS3hDEzQ
         DOFH9QkkOQxfdsoNczoVVheHyEryZfJVD+e844iO2TsYCojtzL2p5bM4E4Sa27aaY/PQ
         E9RqnMuSv6w1OX2K3M6pN4QyQ7j1h8oxcPx4Z7kDwYt0b2fHvJwbxft86zb3ZX5pAz3S
         pvjRqXx9fCbHl7Qb2lCcd+o/hGvz4KQybsVzLYXJlLUQ2TDFS8Xb9Jm9Ks/NUdRwLSlR
         YCO/qUGHI7l02655qz1tHMPQNKFr7zQVoig0HmiEfAuT1cXAPGgsEa3ph1UeZY4jLXx6
         qW8g==
X-Forwarded-Encrypted: i=1; AL+hErFIvb7/u07YL/9mZYRdJv/7NYykQNEdLa3jjJ/hws6JrjO6fp1uKSlBvytyuhBFbS9T0uGq6bd9JtEUKPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h91vwUj3SHMLNctUqZKNOK9QEZG4thxBtbBnwADdZ7kI9O7q1
	g9OYsiX52G+Cr4TnYAfKcYwl527eWdnyDJCvVpM1DGbSKUTDMhjHK0dG
X-Gm-Gg: AZFdTZcE9n409qz4lyttoc9ZhcGol8aO7YYCfGz5UQyJj1dPszGtUGlxaNS6JPj+D0F
	PNqE2OIYUAWjpr5+0Gxu4IUvzd9V/+TiX/MF1mOV11w3mPaXVImSZVywfw7dB1DaD5S+3/ojOkl
	f4aqREmtSts92rUZGIsqauFR8Gz6b6bhLjxUUvVF65PY+dIvJ2IkipS9fS5nzmQFZq1TWoETGiK
	UBvA19WPnA5TyVwf+r+7dRfnJ6uxYFOwZczchw8laxaZbKRk0uTmmvt8cZ/BiCm9/jz3o43HQD8
	1b6o3TkTgy/FANT10W8I70LxeMX+2l3lHMO/LSyMqbEAst0e7Ayc152u5EbTvqu0iuCsX0peLeU
	O/5GrdSMMtqDI6yKJG3PFZeGiEOE4E1mCaxD2UXTWzjius5YeElVuTfKlbBJc1q8D+VZDgjeigt
	f13kyVwQvLXY2SQUfsI3GfMeEq7CeLFXWfWH0gw+hNJpPwMPb5W45MbT0NQczhE/9VBWlaRhcuD
	I/6E+Mj0QP6U+PbbCfZ3rsBnBYPWp7QEQ5FP/h95QcuSIqDi5/lzJ0uQM9Pnto4YC3C0ufHNlxK
	69wsCe5R0emxWSRZCx2XvQs7YBV2jkQlc1cRDRvn5QZMn/PCotFIpigAm8rMcjGP1/McWnbAykY
	fHMnCiMwvWjhqHK5+grUtMGcZccqBXpDoyoH9S/lhW7ka4CM=
X-Received: by 2002:a05:6a00:ac07:b0:8a0:5d8f:665d with SMTP id d2e1a72fcca58-8de2f19516cmr8199214b3a.58.1796644153643;
        Mon, 07 Dec 2026 03:49:13 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:13 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Mon,  7 Dec 2026 19:49:03 +0800
Message-Id: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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

This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver
and preserves an active PEROUT reload_period when a competing PPS
request is rejected.

1. Replace fep->ptp_clk_mutex with fep->tmreg_lock (initialized in
   fec_probe() before fec_enet_clk_enable(), keeping sleeping
   clk_prepare_enable()/clk_disable_unprepare() calls outside the
   spinlock) so atomic PTP paths can synchronize with fep->ptp_clk_on.
2. Check fep->ptp_clk_on under fep->tmreg_lock in fec_ptp_adjfine(),
   fec_ptp_enable_pps(), fec_ptp_pps_perout(), fec_ptp_pps_disable(),
   and fec_pps_interrupt(), and prevent fec_ptp_pps_disable() from
   clearing the shared FEC_TCSR channel while PPS is active.
3. Move fep->reload_period = PPS_OUPUT_RELOAD_PERIOD into
   fec_ptp_enable_pps() under fep->tmreg_lock after the clock and
   perout_enable checks.

Discovery, scope, and testing:
The fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_disable(), and
reload_period issues were found by source-code inspection with
AI-assisted analysis (not observed on production hardware).  Wei Fang
pointed out the same disabled-clock issue in fec_pps_interrupt() and
fec_ptp_pps_perout() during review of v1 and suggested replacing
ptp_clk_mutex with tmreg_lock.

This series only addresses clock-gated MMIO accesses, shared-channel PPS
protection in fec_ptp_pps_disable(), and reload_period preservation.
Separate fec_ptp_stop() teardown ordering, pre-existing PEROUT
enable/disable interleaving, and PTP core sysfs/ioctl serialization
(ptp_sysfs.c period_store()/pps_enable_store() not yet holding
ptp->pincfg_mux) are intentionally left out of scope.

Stable backport note:
Patch 2/3 depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

No physical i.MX FEC hardware is available; each patch was built
individually with W=1 (x86_64 and arm64) and applies cleanly to net and
net-next.  The series was tested in x86_64 QEMU (KASAN + lockdep) using
drivers/net/ethernet/freescale/fec_ptp.c with a mock MMIO clock-gate
detector, /dev/ptp0 ioctls, irq_work hardirq invocations of
fec_pps_interrupt(), delayed perout_timer hrtimer callbacks, a
multi-queue soft-reset model retaining FEC_TCSR/FEC_TCCR across
stop/open, deterministic mid-hrtimer_cancel() interleavings (clock-off and
PPS-enable), PPS-active PEROUT disable checks, and 200 iterations of
concurrent soft-reset stress (0 illegal MMIO accesses, 0 warnings).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

Changes in v2:
- Per Wei Fang's review, remove fep->ptp_clk_mutex and guard
  fep->ptp_clk_on with fep->tmreg_lock instead (patch 1/3), keeping
  clk_prepare_enable()/clk_disable_unprepare() outside the spinlock.
- Extend disabled-clock guards to fec_pps_interrupt(),
  fec_ptp_pps_perout() (clearing perout_enable when gated before the
  channel is armed), and fec_ptp_pps_disable() (returning -EOPNOTSUPP
  both before and after hrtimer_cancel() and propagating the error from
  fec_ptp_enable(), plus returning -EBUSY if fep->pps_enable is active
  so PEROUT disable does not clear an active PPS channel); release
  tmreg_lock before ptp_clock_event() in fec_pps_interrupt() (patch 2/3).
- Document how the issues were discovered in the cover letter and
  commit messages per netdev-bot feedback.
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/
- Link to Wei Fang's review: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 29 +++----
 drivers/net/ethernet/freescale/fec_ptp.c  | 95 +++++++++++++++--------
 3 files changed, 78 insertions(+), 47 deletions(-)

-- 
2.34.1

