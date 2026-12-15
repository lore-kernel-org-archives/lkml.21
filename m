Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310838;
	b=VoN6ddR1QQ0not22sUGclViy3N95H0jk8LNkFh1cQcxN+K8uzVB/DB7Q7FEXUBiRt37N
	 2fpn8mbVq5INNhCZtQDsVUhXHz1OQdmTpR8wut6DBgV/UFtz69DU9ZuFBNWFXJKT3ZAPu
	 cO9Ryy3W/PsWti/rQs0jpPbGsxb+9ho5weYFXgQgXfh4sQK05ohToAg5dY631rH1TX+7X
	 AnArxZGBDl8uPAxwU1dOxV1gjlpLn1IxtVW0Trd8faed2/EvB7GxcZehIXmAJkQBzzUFL
	 UU1rJz6cDKgIVNHmMejG/SxO2tfkNg+vyGlNLtBTLIjjlYkgd9TZ2TNcOyxy9uTggMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
	b=ehHgL6RwDMPL8jD/zSwETosiFe78Ew3RnZcTdqY7fxPevJ3+5bB0p82ZcHkQR9hEScwG
	 zf+q9RCzsTa8w3Lwy4FUc8ptlT02Q2Ur/L2OMSOSs9yyvrHijUs/JeG3vSZqq8JKQU2OC
	 2IIV0nrRYzaI2eNfzOI6aQ6OSzLoeJujYpU73jEIpSnT24DY75n+UX8d89YKC0CozsxLy
	 bidwxE+5ca45WaYtUldG4EeA9E498YCTsmQkx71lIvLZh6mHTA3r//1kjVmrObJnhzWf8
	 SglIU+f0ltDWal12+VPZY+zEO8vLhTJSLnX8WoTKe0EFzYb7ewiw0NR/Ay3+DtrP+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzY9ws8f;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7B7606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7B7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzY9ws8f
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso2320355ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310837; x=1797915637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=GzY9ws8fJXJf9AXVrw5kM63aD7ozkrRzfOJXU/8MKxH1WXM8On1PVLnLcsqJwPhYdW
         q3SxkhMiIyIp/IQqH6kMUop2pfuRsn3avXEqCjjJ8lF9b7AfbG6BeNkhOuMnENqIgwm/
         97ATaifMlDzILIpNpejZM5aQlHaiZOKtBLJeV3PV2qmou+QH4Z/qgY9GIrd0alXov9Ye
         YBU8hIqq5a3KSLUeDzzdMz/J6U+iLiHGEbclzKV4lMAHKTzLxXAgCqEyV2hhb2C+cVnK
         N6p0MjtnP5rAD6xzkwgCoVwdeSedqxyFhJKc0PEXvIn6pjsSUEF1JEU5m3ZpV6sxAJD/
         Ae5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310837; x=1797915637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=lLeagAgT69/nvKICUTYUsRJEhuCd2MV3ZsVtTJW/x5gCQQVMhBAgqqbQcZS5RP9CHD
         zVi+9AiIfDZRiMOo5YJbhIHmYvoJhBu8Ly9iq8HHFc0tOXHs01117Eu4OArAO2+Jfof4
         KXUBjRs8ldJ+UcB66KddXGLgL9lhuezXw8RJNQ7F+LQG27P9mz39qnkeeOvSG1wAQ7T+
         gLSixMPve+zqWgdFiXqIAjT5G8mAXCtg3ShzFPwsWXOnAjvsMaeiC+I2K8AZtxQkJh6a
         Ou+uuJdAB2acVYk4cLuJFY7nT9TP2FR1oC21aJjPpqzQEd3OlVDAAbwEu1wc8SW22/4W
         D+lQ==
X-Forwarded-Encrypted: i=1; AL+hErGNCkLNYxio0f8IMmarApeL7Cgb6GplRxYNhMp3dyH41/TzIDBJDjmSUsi9NVx3ebueA4YYBt+fNHdQlcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUB/yLCyivOdK6irl1G0mgh6PEn0aVfTdaPcXoAK3fSoVAOWAn
	9yYIP//DPOw8m15BqPCGiqDuKuJkoGr5lrqPz7wrqJgeE/XKhP6LZXIIDWwW2A==
X-Gm-Gg: AZFdTZdByzPmMNv/D7VpljEAAMplbU6bInqcFs46XnMkLPcN+9JA9mJVD2442BY6uU6
	YMTCt8RYSY9djVPwLGFzGXGe2ZN0jUcNxtHgayHPBEZGdWVrveNQgYcqAIAAP65QLspAs5HMS8W
	juMsiCTkI2OADubwf+6/G1+LcjUbN30zPzSMy6ZWHO9XvlTfPFG+7qTmEN2O8n2jpYjQJwCmcMj
	Q2tmobHgGGQM9Z/G4VG8GHdWEn6rqt6tAse5i9Yhrk7jrQyKB7Zm8ZXhLJtg1jTRiErmwE3fXAZ
	MNszP8AXegTm8kN5yIhVDkuQOlSenLNwrMRdE4i5kcCxRFyTb5407ixt3mgyt115QpRqdbZAlqX
	YJSNR8IeeHs1kNrM/f1mMLf7Go5SpAg3BOufGyi4fREemcIF6BfyI2GILhCrX1v/UHBCELNdonk
	84hsDvA9lTpk3sj1lAZzSfQEney1Xxs0ZJZwc4r2+8GLvk1jJUdlnNIqbaIAMEAspYVm107Dm2O
	UfhfBiIY9fJv5amBASoXLajPArYCXwDilvvPNaSIoMzIjKQKwhX9/2Kd9vejc++uV3obkqpR+Oo
	ZqMEhGZi8PboHtMAiMye7w0nJ+ESlvya7K7Yd8jXyu4q1fFzdGKYLn4rKWUOhrVcot4UVo4UVE+
	psy3k0qq7XXj5u7cJrRxONmcUHfmQT7ws9r6/eXtIY3EBz/uGlpD6/r8W96omC7x2dW4S
X-Received: by 2002:a17:90b:3b85:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b9313ebbcfmr1074485a91.0.1797310837350;
        Mon, 14 Dec 2026 21:00:37 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:36 -0800 (PST)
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
Subject: [PATCH net v4 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Tue, 15 Dec 2026 13:00:27 +0800
Message-Id: <20261215050030.1809001-1-shunsheng1218@gmail.com>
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

This series replaces fep->ptp_clk_mutex with fep->tmreg_lock, guards the
remaining PTP register accesses when clk_ptp is disabled, disarms
FEC_TCSR before gating clk_ptp, and avoids overwriting an active PEROUT
reload_period when a PPS request fails.

The initial clock-off register access and reload_period issues were
found by source inspection with AI-assisted analysis.  During review,
Wei Fang pointed out the atomic IRQ and hrtimer paths and clarified the
i.MX WoL stop-mode and FEC_TCSR hardware behavior, and Sashiko flagged
the shared-clk_ptp level-IRQ, delayed perout_timer, clock-off PPS
disable, and driver-removal PEROUT cleanup cases.

Changes in v4:
- Patch 1/3: Add Cc: stable@vger.kernel.org for the prerequisite
  tmreg_lock conversion (no Fixes: tag).
- Patch 2/3:
  * Keep fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) with no
    fec_suspend() changes.
  * Keep fep->ptp_clock non-NULL in fec_ptp_stop(), and use
    fep->ptp_present under fep->tmreg_lock to track whether local PTP
    state is initialized for channel use and clock-off/stop cleanup.
  * Follow the existing FEC_TCSR readback convention until TF, TIE, and
    TMODE clear on clock-off and teardown, leaving normal PPS/PEROUT
    disable writes unchanged.
  * Cancel fep->perout_timer and disarm FEC_TCSR after
    ptp_clock_unregister() in fec_ptp_stop(), and note the patch 1/3
    prerequisite in the commit message.
- Patch 3/3: No code changes from v3; update stable metadata.
- Link to v3: https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Notes on scope and testing:
Pre-existing PHC teardown ordering in fec_drv_remove()
(ptp_clock_unregister() vs the devm-managed PPS IRQ and ethtool tsinfo)
and PTP-core pincfg_mux serialization are left out of this series.

Build-tested after each commit on x86_64 and arm64 with W=1.  fec_ptp.c
was tested in QEMU x86_64 (KASAN + PROVE_LOCKING) using a simulated
MMIO, clock-gating, shared-clk_ptp, and level-IRQ harness; fec_main.c
was only compile-tested and reviewed by inspection, and the series has
not been tested on i.MX hardware.

Assisted by AI (Claude/Gemini); reviewed by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   4 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++--
 drivers/net/ethernet/freescale/fec_ptp.c  | 170 +++++++++++++++-------
 3 files changed, 135 insertions(+), 68 deletions(-)

-- 
2.34.1

