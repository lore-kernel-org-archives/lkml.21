Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620723;
	b=P5Q9ILzd7aeOhi0Z2oMzG5HD9uYlYrgnWrfRnqx2Asw8jczDV0NkWqJ+2F7pk1Eyb0Fc
	 9gPUBsTdwD5tDRQvnLIa4kTuBkATGbbKU5fTM68OxRtU9j84V4jYtDIwHnhS8SSpSsb65
	 GBd/AAcC4MhTncFBZaTVAwvxy7NPeYWu/HcULrslGv/0zlt9lKWScJlznKosTB7IfTwff
	 1OR6gAiM1RkABFC3ikKWIbokZiZiY+n1rau78Kpc9wbAEpEgknlC9a8tkQtMnTfysmtv8
	 kFHiOZ7CvfLg15RoAe2msFTwyJBSogRfabzE70431XYpkXfuDKaoDk0zmBK+1+mtwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=;
	b=1VgU7Fghy5KT3D4oFdSfgSuY0GCicYFrDlYL2N8aAJXWtA8RX+KsIrxEUvBBCpuJSd3Z
	 TXl9LGAg7nIsLKYe5jHDDfMeTwZ++wvfsYgbZ63aBh4MXgyKKc1GmsvdVLicsTmzE/D6N
	 lo0c2QmQLq5ljH++svp27UsuRFaQuMX6f7q0DBATpM4M3vmxNJpATXr+8INP9KEEnnN87
	 d/7T0Tq+RXJWsDf0UpkVzcP+E/4RZjyk32X31SVK8DIzyMGDxExT/eD6e77B2MEHn8PzZ
	 boEbndkkYZZguirpoHtVD2rkQGWic3vLycl+Ot2LT65CCa+BlMNfcfADIbUGf9Ahwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VWlyn6nu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCE2606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCE2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VWlyn6nu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1407118f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620720; x=1798225520; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=;
        b=VWlyn6nuPf9p+vYkEThAJ/C5E9zN4awYy19A9KMrne6aFalVKU4HvYV9VPOc7aD2QB
         Sjgt9Sliq7fkxKphfuAw82zVvfY14hdwWcSgvpPpuLRsZc/hPVG7JMHBb/jNacxn081N
         tIDnXCDz5qOnHFPac3aoBbzPoejg+jYxEm2QATewdfVee5g4Tx/ORmVda2yvKYl8MzeI
         oXjhq6KWiPd41G9snhcwNuAvzCd+S4/zkYCe2cpCzjhb58NnAMZdd0v4ZvekQTOcu3Az
         CJJ2mgio5/KCm1WvedT74Hcbp7ZPJOI23+Tt4cacuikOiGkXmuc33ao5XywXlVUf7Qnd
         OQzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620720; x=1798225520;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=;
        b=WwMXX1NwsAYfiszUotVEKF579B/NzrAR+QcnpMGabxy9NYJwVjB6VQ0o2XLGYuOn0s
         Ki8NufeRHoAydDRlNoGddO3+HEIdvSoWMu26KhW3GXJQhFdeCG6PaE/iL9jzatVIVpQO
         7ht22FDLnyFAtSFZL7+YBo4/0vOXWNPI++a7u1X27b6eC4egQ7+EcRWMH3HP0e1eHWOB
         6XLOjMbdgmG38hz5u/K+jrgX2rLiNiZCx0d1LflOMBKCqI34PI3PhPRIwkDjVPaYl82d
         dMjNdARJr62TkqYle8+EyZfvE2vA9i0ywLko5cCq2gAWfZykG9mELw/Kfaz/ezs1XQUe
         lP8g==
X-Forwarded-Encrypted: i=1; AL+hErHT0n5EbMx06pbjx00DV9PzrvXeeyC+WKtGrDy9U8QNh0PJEKfYvt6i5gWB3Bv9mO1+fCiB8dVpSzxlqGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX88JqY/NIKShxH4pP625+M4GBMaxa6y0R15cCf95dLdWzZc73
	g3e2/miIioH4ucpWnIDRKj6nPfsN4Mcw4ICwysFfL7Qw4RHtp5Ex+8MmWk0nQZ2oz7Q=
X-Gm-Gg: AZFdTZeKyyWnCDpVAo4I5t5q7OherC65FgznBbIZCjdCOwS68LOd/Zbue27cXS7KsHJ
	Ck8YDlXX0ek0k0NmOc5pUZYoB4t0jWYnPeog9+Gl4E4YlPzmEop8L1L5yf5z9Cme5GmiWlFLo14
	nvKyrYK9nJXHJJZ7CCgmCpGP+naq/IekcR4Cfs/zp+L9l3BNbBmTF1G9yD1fZ9AcT+nelg8OWsN
	rMjuRaNDmXx1bSEgJSLxyagmp6/XPO/sYRKAZzhgeNT5F5x9XRAPitD12IITcKAWw1FXU70gA82
	y269QbEVheDmBatsqzaUlOVJl8Bv31rjlRO6IQar6hgfDgi1LtCQy9wNyx6lIsRRvpyWnu4Yh5R
	VbQBo8QQjPcmJnvSFw4G/1IuHS5qo2Obsc+OqHgaeQDHajly4PMpFogiVlaphif1rvmcIecQHGW
	2WnSJfmLgfMXrLiPQwuDsTN33vC0ZTCb65kH+tHY9VP6CKBs1NHK4gyx3ojL6ncJyMixObw7HWp
	43VaAjJBGdy3gWFlAAlDTrebPsHnDJhN4YwghAYZdbKmPBirqHXd3CnT3P001WQC1Z/EjRZKoI7
	4o1nFJPhpc8zjiDJVYSJcktMbQ7oJYpTAgv3DajbJ6wandB0C4/QoqQCIXlji8BskXXKWg==
X-Received: by 2002:a05:6000:1ac5:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ec1d6a63cfmr12195897f8f.43.1797620719628;
        Fri, 18 Dec 2026 11:05:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm11135025f8f.6.2026.12.18.11.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:18 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/9] clk: core rate propagation fixes
Date: Fri, 18 Dec 2026 20:05:06 +0100
Message-Id: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAwAvyI5G+hGEPUrpQc3ZjW1WNmoCOLf3
 drjMMwcYBJVDJrsgCibmn6nBC7PgId26gW1Swz0oNKRq5A/IzIHjLcMuq+zYS1Uhbogz8SQ0jl
 KMvf2+fqzrf4tvPxecJ4X71r6sngAAAA=
X-Change-ID: 20261218-clk-ccf-range-fixups-9e28f932bc2c
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3771; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gqJv9fddY4wNsooxOtdOthuK2Htf1XC/QcTVlGwANE8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqzc8kHpuxeXXOEMpZufGNGGc/U+zTDkYGof2l0/yiK
 rLbU8o6SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJEWLUaGaR/WrNvRGLDsn94b
 jeCC5Pze+WWO7wT5Gc8p3osJmla6h+F/+Urj/3d4Wl74Mz4Wt1nw8PfXR4b9gvPyjl/X335/mdl
 tJgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

This series fixes problems in the clk core that I found while working
on the rate propagation topic discussed in [1], [2] and [3]. It does not
change how rates propagate. The fixes stand on their own, and the core
has to behave correctly here before more can be built on it.

Patches 1 to 5 are the core fixes:
- The range of a pass-through clock is ignored by clk_set_rate(), while
  clk_round_rate() applies it.
- req_rate does not always hold a rate that a consumer requested, so a
  range change can move a clock to a stale rate.
- clk_change_rate() has its own copy of the parent switch, with no
  error handling.
- A parent switch that the hardware refuses during a rate change is not
  reported, and the notifiers get POST_RATE_CHANGE for it.
- The rate protection of a clock does not follow it when
  clk_hw_reparent() or orphan adoption moves it.

Patch 1 relies on the framework handling a clock without
determine_rate() as one that runs at the rate of its parent. A clock
with recalc_rate() does not guarantee this. Patch 9 adds a warning for
such a clock when it also has CLK_SET_RATE_PARENT, and documents the
rule. Patches 6 to 8 first fix the clocks I found in that situation:
mtmips, the Rockchip cpu clock and the Amlogic vid_pll_div.

Behaviour changes to be aware of:
- clk_set_rate() and clk_set_rate_range() can now return -EINVAL on a
  pass-through clock when the clock that rounds the rate cannot stay in
  the range. Before, the range was silently violated.
- clk_set_rate() now returns the error of a refused parent switch. The
  rest of the rate change is still applied.
- The search for clocks that trigger the new warning was done on the
  sources. Other platforms may still show it.

Patches 3, 4 and 5 have a Fixes tag. Patches 1 and 2 have none: the
problems come from several changes over time, and the fixes depend on
recent code, so a backport would be difficult.

Tests:
- KUnits and actual run on Libre Computer AML-S905X-CC V2 and Khadas VIM3.
- The mtmips and Rockchip patches are compile tested only. Tests on
  these platforms are welcome.

[1]: https://lore.kernel.org/r/20260327-clk-scaling-v8-0-86cd0aba3c5f@redhat.com
[2]: https://lore.kernel.org/r/20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com
[3]: https://lore.kernel.org/r/1jtsmch5id.fsf@starbuckisacylon.baylibre.com

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (9):
      clk: apply the range of pass-through clocks in clk_set_rate()
      clk: only set req_rate when a consumer asks for a rate
      clk: use __clk_set_parent() to switch parents in clk_change_rate()
      clk: report a refused parent switch from clk_set_rate()
      clk: move the protection a clock carries when it is reparented
      clk: ralink: mtmips: drop the recalc_rate() of peripheral clocks
      clk: rockchip: cpu: add determine_rate() to the cpu clock
      clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
      clk: warn about pass-through clocks with recalc_rate()

 Documentation/driver-api/clk.rst   |   7 +
 drivers/clk/clk.c                  | 256 ++++++++++++++++++++------------
 drivers/clk/clk_test.c             | 289 +++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/g12a.c           |   2 +-
 drivers/clk/meson/gxbb.c           |   2 +-
 drivers/clk/meson/s4-peripherals.c |   1 -
 drivers/clk/ralink/clk-mtmips.c    |  10 +-
 drivers/clk/rockchip/clk-cpu.c     |   6 +
 8 files changed, 471 insertions(+), 102 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261218-clk-ccf-range-fixups-9e28f932bc2c

Best regards,
--  
Jerome

