Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214648;
	b=airuDmoovaS1zFSw1B1sSy2CU70ZPLXDep5EUDigzuEM2zkmaIepA9VmyzaqfIHmS7pw
	 CpY6mkDWcOUzKFGwiLS6WgUngxTuPNsQ1Gz2pfmxPSxzPTCLPanJvLPjnCpJ15oX46vxs
	 PtkV91d26wtZkcZ88w2JUHQXJlbIRohbQZ2EQGtLOqdOIHC6f3D8vWCKLtWKQbJgd6d9D
	 ngo58w8KsV8eDZ/ALBXfefiklc7C7VLGWJo32JViEkCwVFA5UHGAJeg8Ge1LFNkghLtLv
	 QO2u8IvVS35o/2X4iN/914uZu83A1gNQUqDwLKuD2qvLRQPFsrVTEHOhrQyQipcFi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
	b=t5HfIFL4v73NpcBsW6gQY4JtTFPd5QXxPnGdDA7M8Iq1dT5crBvN9LcXHZzjt1Of0oet
	 J0OlDdFPAmeDLM+jY0YM9OMpjRS7pPSeTBARpORxccqMgBqBq9PY0MPrN6sGdfkU8oJvM
	 lE6nRoW56KvsZryjPAAvpEH+pVal1kX+iowxTHyYKfHUeegdxj01Wp8tcwTQCPj2l69/q
	 Ml+leHVkOZuswq+Vj4oSTVuf9Q9f8bLpzpyt4fUv7Y7REXoLcul3Gg014N7VKJoAYvuTn
	 fu/49HQvg4XWVk3kAyFYE1EegzHqEb1y1rSHZpjCmUhr98st+6zd0ftP8+fPBTqbOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX7rw03J;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78076606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78076606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX7rw03J
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4a77761ff8aso1864130fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214646; x=1797819446; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=fX7rw03JdSm3XKR0OhF31H/LvFv6OiOlFzQ8PFXF9001ERoBo08vVxYtged4GgMjCQ
         EiOOrnL5uIAV7l9LEOezp/3o2Lr0GN6NAVpcXCdm6yLs1g2+wMxFoke+5xw1F9x8Y98T
         Buea4+/sga5KQGBkA4Rq4u7Y9C165Pr4plvzKHBtVeWcxnqQE6wzguVWX8bsyPb0i46C
         AC8h64obMiw9fhYyy5nVRS60uGhwXo1OdRhhghLGnCKQBVn6kH6PaLv1wv04JTvPzUhl
         Iy3yatRZp1rRoiQzos/aLQ5/b9ks9TJOMJQACo8t3p/z9h/jtqlPaJIU02LP5M881Syc
         xdnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214646; x=1797819446;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=begWmI5DxSb1qittpP1MGFRVNLHi63KOghF5BVy37tB8WYtshWkF1DmxYafRhvmenl
         8tDajoH5PW0YbVr1/BjFBmBnC19jnXZxptphcRAhdYS+pdTsjFZIKqrFw/nLJtuhNju3
         T8MpGXCMw0lPh4YjGjXehHeJOAmmOXOL4+jRw64jiMCb4zrGVx2QKGU+5JO24hDzr1+9
         KtCSVyDAUFH2Qc67D2d66D0s+/rAd9ZZituEj5kV8OHQjSIBv2igeEXbQLMrg3gA1LRD
         OF82SYnieuVjeBuTngDUV7G7c8wY9mVyajogQhX/kOXpD0f5W4B4Ekv8jFtZGgdefgp5
         2J6w==
X-Forwarded-Encrypted: i=1; AL+hErEl+lF50E/wSo4sMumylRI6+I+IX22CJ19x2W0h2VbbRoX/71FrwVPlIBtPamjGvfQbHhqevb3iVq8EJLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ijr3p9v4tX+AoovMtRX0Su8nlEDZ9j+OoFO7n9YMJ1PwifNNv
	LeN0c/bTfsWoa40cvmajEmfgi6O/0UZa2aOhuJYiq4LFe4rZQ5Vns3IC
X-Gm-Gg: AZFdTZfbM5c/HS3/6r1z1/lfSSeUY+6keyaMK2atDo45AHGbft+hlJIa3p6pB6MRjXA
	d9i7oCQ8+Gdwx6Kkrhv78xBZ6kqXQs1FL7rJuUnJ/3g5evB7eCcXyCUpD4WnHy04pkrY/9aCpPE
	YKJl+4e6N096Qa1XVg/jA6jllbmyNZjY0fBQHGlEbCO9WRnUKnrb0AWzMBy5lwPgC5SEVixIpTF
	UxM2akh+9gQ9r5yi2IONsOmdnXH2f+6kTAVmKY8e3P2J5VMuKL9HgOj3whcopeCdx5Z0YqH5fWC
	CdJds83alNIPIy04LDNEv4Wsbkf4hW8nrBPi9g9S8tO49+WhRBNBqjm0okZjYQHHbu1+mpsUX/Q
	BL3Mg73fw6xbaxNvHoSPU3Uw//90dxacYpprhqDuwHTwsb1Krh7cP5ASJvaJVi6j20qZEtq1Ce6
	eMbjljuAO9xn0wsOFQD89k3RAex5c4f/+cLAu1m1Lzu/32YbJ1Po4mC3+tsifl2YWdoYWrDkhCc
	usF1sMkuAmfYh1mGBvvSi8ZWg6gOWq5WJaE8P8Gt4WBjQ5/pOOQl0+4eRjJVjeTq9CzY3ES662X
	tWsDPYOM+1chfoW9gE475Td+tnmiDqNND/pSoS9now7wEfi25+4JeGIz56LwxF5xq97dZ6qY3JF
	ujcfCZQ25vfJV603EnaY/4LU1Ji7X0sOkGzteOxwrg43swJo0BTr4787c1OU+oHGS2U/n62Hhc/
	sNwYLXzrduil3mSh19zD7QyOktyCvR/YRN5L2gZ8VQzxXI11DQ7eu1iSXZ0LJCCh2BSJmiVTmEr
	zo=
X-Received: by 2002:a05:6870:c0e:b0:4ad:6c6d:ce63 with SMTP id 586e51a60fabf-4fef2f62153mr5050780fac.31.1797214646423;
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 00/19] clk: send abort notifications when a parent
 change is vetoed
Date: Sun, 13 Dec 2026 19:16:59 -0700
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwQ7CIAwG4FcxnK3STpfNk+9hPADrHOqYAVw0Z
 u8u6EFPxoTLT9sv/0ME9paD2MwewvNogx1cCsV8Jkyn3IHBNikLklSiJIRw1b2NYM4nuCjPLoL
 Sg48wIuiaClKmKpoGRQIunlt7e+G7/Tun6yObmMW8oVVg0F450+WvhC4z7PgW87izIQ7+/io3Y
 mb+6pEeAtVFiRVWRK3ZHnplzwsz9CL3GOlDEcqfFIGEdUtcyRJX9Qq/qWmanlwo1UVAAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Peter De Schrijver <pdeschrijver@nvidia.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (19):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                       | 322 ++++++++++++++-----
 drivers/clk/clk_test.c                  | 539 ++++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c          |  23 +-
 drivers/clk/mediatek/clk-mux.h          |   2 +
 drivers/clk/tegra/clk-device.c          |  28 +-
 drivers/clocksource/arm_global_timer.c  |  12 +-
 drivers/clocksource/timer-cadence-ttc.c |  36 +--
 drivers/hsi/controllers/omap_ssi.h      |   3 +
 drivers/hsi/controllers/omap_ssi_core.c |  32 +-
 drivers/i2c/busses/i2c-cadence.c        |  38 ++-
 drivers/i2c/busses/i2c-rk3x.c           |  17 +-
 drivers/memory/tegra/tegra20-emc.c      |  21 +-
 drivers/memory/tegra/tegra30-emc.c      |  20 +-
 drivers/soc/tegra/pmc.c                 |  14 +-
 drivers/tty/serial/xilinx_uartps.c      |  16 +
 include/linux/clk.h                     |  81 ++++-
 include/linux/notifier.h                |   2 +
 kernel/notifier.c                       |  38 ++-
 18 files changed, 999 insertions(+), 245 deletions(-)
---
base-commit: c36cf83b2e77757f40d2d15a37f93629c0c61971
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

