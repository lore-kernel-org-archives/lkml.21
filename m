Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095206;
	b=vsLpxD5/+fZcAJa92SyHZeM3ZFSv7/ZVK87DqB51TGM2xIGyOPMgTXpz/UjmG9QZqAsv
	 hQ04URgw1Q8U9sBPd5bYmgQ+Nd96moIuV0e2hUEHzqpJsfGLvPmI07ZA0eEOPgraBsMdx
	 7dlxTMVDyjc5w7bzWrs//q/7u0rdHvxfVoilas7K85jbhbfuj9DHd3kLspyWqilcXirat
	 xEifAv777D1OQmWh+TB1saIgs1c2wUk3ENzAiLqJUYmVGucr/ssIA0UN9U29C2cGfcmzc
	 jU87cZTj057bkIDbSuOHhp/7sKY/fsCIw7vn9xx+i6k/Wao3EFPoHzom8lsOd9ghVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095206;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=hnp/y+y9KEw0F4P65jLQbVtua2VR/ildLtuGBPGxf04=;
	b=ZPWAf00PxD9e0bcqjLzvxKCu5tL3dBGaWM0JtMuv90pfvRYCZycfqkJ8m1oT3DrM+WrU
	 nwFgP1Lm3LYzCS+g0LXqXj1vBjLDLUuWdmN5hTtnWZvKM8aGNTNPtBVZgGeivL6g6siS1
	 uxOkyw3R20YHgIn47o+Cb0WQ02gNm1kvSulzqWF3F6ZulHhAEXLzBwaVUIwcT/aYl7eto
	 iRvTgGSs6dnIAzSnUcJUP/1KTDorU9sH5d7zTVn5vfb02TSnAPa3K8Dp74KSFd2My582J
	 xzt6Vo681Veo8hEpLAncTWLKl99S3avB7FEEjANRbi7LFk0Gcz0fT0MKhO09tGohCmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e7WS/AAx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBD8606A31A;
	Thu, 24 Dec 2026 06:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7WS/AAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3419A1F000D9;
	Thu, 24 Dec 2026 06:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095206;
	bh=hnp/y+y9KEw0F4P65jLQbVtua2VR/ildLtuGBPGxf04=;
	h=From:Subject:Date:To:Cc;
	b=e7WS/AAxoP4E2RFzCHaygExjLRGlfWICBJOUmTzh7yyQf1a7HWD5/gl5tUZUhomRF
	 5yWnfykz8Aa01DxFUWaCF8rnA6MUWt2tLnyA0DxZ0TSq8ZTJhdRS4p/ztl8DBYnze3
	 yIDUi+QLNXoPmuYtA0yG5+u+lM23wk5JtxPH+1EQ9eILFt8OhH/rJkREAmu002V/tk
	 UeDarfFYtDQ5RHydxb3O3kkTKHWAP3SGdN6IaL6um0Wz5fZwaRx91f/nhe7xzZ5k6A
	 ZE4V7vwIx9PmVUVGjU/Gl18rhNEMrh4JGuuLsImAiBmAeWwatn2BKacCLNYBaTy+Zs
	 PkLqdqS2N7p9g==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH v2 0/3] clocksource/drivers: Start timers early on three
 Renesas ARM SoCs
Date: Thu, 24 Dec 2026 07:53:13 +0100
Message-Id: <20261224-arm-lazy-preempt-v2-0-7bb3620396e0@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NSwqDMBCA4auEWTvFPDDoqvcoLgY7aqgvJhJqJ
 Xcv9QDd/ovvPyGyBI7QqBOEU4hhXaBRplDQjbQMjOEJjQJTmkob45Bkxok+B27CPG87auet83X
 fOVtBoWAT7sP7Ih9toWAMcV/luA5J/+ofLGnUWPuaqKSSPNv7i2Xh6bbKAG3O+Qtt+dAbsQAAA
 A==
X-Change-ID: 20261224-arm-lazy-preempt-1473479fc436
To: Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

Merry Christmas!

Geert discovered the R-Mobile A1 boot hang in linux-next after commit
f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY"). As of this writing,
the commit is not yet upstream but is queued for mainline in
arm/for-next.

The boot hangs exposed by this change appear to be confined to
32-bit ARM platforms from Renesas.

Geert, could you test patch 1 on R-Mobile A1 with PROVE_LOCKING
enabled? CMT1 is in the always-on C5 domain and can provide the
tick before the TMU platform driver probes.

Bock-W and KZM9D also rely on timers that probe after the RCU
Tasks self-test. Patches 2 and 3 start those timers early. Tests
on both boards would be welcome.

Assisted by an LLM.

---
Changes in v2:
- Keep the R-Mobile A1 CMT1 fix unchanged.
- Start TMU0 early on R-Car M1A (Bock-W).
- Start the STI early on EMMA Mobile EV2 (KZM9D).
- Link to v1: https://patch.msgid.link/20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org

---
Linus Walleij (3):
      clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
      clocksource/drivers/sh_tmu: Start TMU0 early on R-Car M1A
      clocksource/drivers/em_sti: Start the system timer early on EMMA Mobile EV2

 drivers/clocksource/Kconfig  |   3 +-
 drivers/clocksource/em_sti.c | 140 ++++++++++++++------------------------
 drivers/clocksource/sh_cmt.c | 157 ++++++++++++++++++++++++++++++++-----------
 drivers/clocksource/sh_tmu.c | 151 ++++++++++++++++++++++++++++++++---------
 4 files changed, 288 insertions(+), 163 deletions(-)
---
base-commit: f9cff208a8a7337d5627f14b907f30e76a845aef
change-id: 20261224-arm-lazy-preempt-1473479fc436

Best regards,
--  
Linus Walleij <linusw@kernel.org>

