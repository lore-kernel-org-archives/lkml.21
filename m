Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669856;
	b=jJm8XaOIxPLf+k6sx8IQHuUpy4bNWELNh3JRrNDdTPpiBDtgUWpxHNkzksxndRjK7xYZ
	 Rs247NddYo9XM+K5eaBi1XoZeNvOKhFutYImuZW2Gpeg6+ZYjssmN2kI3WSjVudBZdmVP
	 bohC8tdTGq06wFq1Jk8PQGq9Qfzd0KyQqWrsYGuNOkTzB5+FM3PrA5fr3bfvt1WDgd0NR
	 lxgWCNvhwUqfWcIDoLp6rX+3HJdvINt93qVXTBrrX+idYVWDtrfVLUKDaDosaE7qoWGrR
	 +7EOpJjGRtM5NHQdCyWqEHSn+l06n5bLsV7mpfBXdHEqH7gWUrg2fafwvfuxTeJ5zDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
	b=XZTciqtId/FRTNE9uFkP+dy6R0KDCS62LSFsoKZ+k/ox+KYvIcZuv8S01sJbpyXTAJEV
	 zNkv4MT2pdmUY8o2aW+J0aMHA5jG2mmNZu0l/LsJeS14IIIOlUtyXzerPQU5AKxZBWCq/
	 70etEj222iiIi71shr5KICUcoOvAGIEbZ6MxEwd4uX578QVMgJg00eJVIrCKWR0fGWox+
	 8YrSBQlXs6Rq//MwtSgL8ccD3TDoXtzmEqy+WKnlKtjuF1BZmwuyXPuynv4IJjqSnrPZ3
	 M6rM725N15HUNKJTKnloCP2sj5nF4ZgZFLxQkSaV+9LIXyUSoHLjQdYQpYl9EDT2i7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQox7vfn;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E779B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E779B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQox7vfn
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4933614f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669853; x=1799274653; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=MQox7vfnIDn8/5QQYXO166BkyjWlEEZ7Uqw0pWUHNywNRK+MQySO0MwCC4LE/jHXGO
         odg6Fd6D1SYJQezAi8BjehOiyEcKWKIJd/CZ9d7lN3cPucc7w899ItVney8r75esDwWU
         NrWbhcAjefaqtZvEs9/nfXQCwJuDOYABNTJFgF57bBbC/J6l8yAaqg9DRNDS59I4wtnq
         GIn257Z1NvVzy70gdQi6kGXSNmK3mFyGld5JCnD4wiPFEMzd2eTlNqlkv+tKdLdRUOn3
         pyZ1V9ELNs7lkyko7Bbxycdq5YilBDqDt/FufNf92HUDhsVRWICGT98IyWiCkQZ7sEp9
         AgpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669853; x=1799274653;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=fpSo0QOhHeOFC+lo7rVOWVf9WDaSLBSdPzDYIaB0J4nNwx+ceNCeuLsJmGgXAN2Y52
         XxxAdyW02AEbH0rvPSXUh2yPSGVc4/NW9/HVWrf0IX+OxEM3pqLgTOOANsBCMi0a/2Ef
         9x4Eh+McAvGzQPmnBLcEJH8X/R8nWFXSK7IG13Gviirk3BwqOfUju1kXztDIg7JpjEg4
         pRZempaCiLjjZTw5jI7GBq08LD86guLMJjoqjXq3Qr2EmJ9flpjhmhkF9BNRr+UhNCmr
         XMxpS1BC8K+q442lhy7jfuGZMeXyUNTL023MJAwGlq4NZVVOxDRuQ7iH6m5FULYp1Ofr
         epTg==
X-Forwarded-Encrypted: i=1; AL+hErHDYgK0lxF39DS7H5BgE6tL9VoS6uluS+ZUs5/HIJazOLNVytu+5ifEn1fw74GvH/e07ahOMswUnUg673g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkwonzqDWdZ5XWaZiKmnYgX1ynyu7hOpqqBdMvX8t2FUZ8hjG7
	nxUNqMaXuV8eORaTicO5R59u5sVz4F/sYq+cDshJbnfVns4GX/GVyI+VY7w5DxxeYlQ=
X-Gm-Gg: AZFdTZcs7b7vauPQ+b+VnPAhYCnPDRHHHi9weuvYfcdewXsDz7Qf3NeQI1P+rQO5byQ
	errIOqh1lLbpGvXf6znPTgGhJlxZ49a5fCkRxl6qnGkKSoneZWbgULcOI6odW89aPs4whCS3V5G
	NmdNEfkeEKoc1NurSTgMsPEyLhQIEeVunXDeqJEf1qACq962Ywb1JB2lbsk7LwKx0l61JAmclw4
	EpxH/JcrNPwsn+bnEl7pvSrztLHZIskA7NnX5Jq3TcMlWYKi6TuSwhbeZc5JdBcsDNvDJuk4Jms
	NC8cFe4GgUcYYnSt5D8Poo7D2P3UBbDVBfDmd0SEHysDqi4Uyt/2icV+HCAxmVJAAWrFXFKmUf3
	sxglvk98cC0bvg+fRjC+a1NVhrzHj3XWX7r9VHtJiR+VFf2oDaKncitHZhldZ3tYvpq5/qzYxfg
	ye+m2RnVXS719JitqSW/ErDaJgnp95afqOXJohhB2fw563dc4X2vMyHWAbP762o12QQORaWGMx3
	kW1bS7d2cOCkmENcikDlAGtG2VuILpFK9AUUEy29HQrnir/19rxpF4W8kEX3WZbdQyN4inbBOkU
	2Qph1RXmXp0Exelxo+205oZUGcfDu6tQkK/lEgkL++sWJhZoSHEj0uvSk4ukUb/LbMGscg==
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id ffacd0b85a97d-4f00e1d50eamr43582226f8f.46.1798669853103;
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm53498252f8f.10.2026.12.30.14.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:51 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH v2 00/15] clk: core rate propagation fixes
Date: Wed, 30 Dec 2026 23:30:35 +0100
Message-Id: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6toYOoODKexgW7TiVUaSkBSIh3
 N2CB3D58r6fRQTyTEFckkV4mjiw6yLAIRHY6O5Bku+RBaRwUqBKie1LIlrpd2n5M/ZBVgSlrTI
 wCChitfcUzT57q38cRvMkHLatLdFwGJyf999Jbbk/F5OSqcywUIVOc322+dXouWXj6YjuLep1X
 b/8wu7szQAAAA==
X-Change-ID: 20261218-clk-ccf-range-fixups-9e28f932bc2c
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4343; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=XOAAbL3mjCQwoXDBiVOLlHnbfCTvwTW5hUp0WN1ALFE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLtUvpeWtER88U/Tn1YeevBYYMpXwSn/2pfeGrNg
 fZlpkFGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIXDXDX/HZpx4uLPvS+87m
 sKP0mXKp+8Jb3CQ6vvHoyb5SzLYxkmdkOHZjNdeX6rms8dKHahznvMt11vheLcl3OPzj2eAw1W0
 72QE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

This series fixes problems in the clk core that I found while working on
the rate propagation topic discussed in [1], [2] and [3], or that the
review of v1 brought up. It does not change how rates propagate. The goal
is to have a core that behaves correctly before more is built on it.

The core assumes that a clock with CLK_SET_RATE_PARENT and no
determine_rate() runs at the rate of its parent. This series relies on it
more than before, but a few drivers did not respect it. They are fixed
here, and the core now gives a warning for such clocks. I only searched
the sources for them, so other platforms may still show the warning.

Things to be aware of:
- clk_set_rate() and clk_set_rate_range() can now return errors that were
  silent: a range that cannot be respected, a rate that cannot be rounded,
  or a parent switch that the hardware refuses. In the last case, the rest
  of the rate change is still applied.
- clk_get_rate() can now return 0, for unknown, when a clock cannot be
  resumed to read its rate. Before, it was a guess based on the parent.
- A clock can still keep a parent that is unregistered, for example if the
  clock is protected. This only gets a warning for now. How to handle it
  properly is a separate topic.

Tests:
- KUnits.
- Runs on Libre Computer AML-S905X-CC V2 and Khadas VIM3.
- The mtmips and Rockchip changes are compile tested only. Tests on
  these platforms are welcome.

[1]: https://lore.kernel.org/r/20260327-clk-scaling-v8-0-86cd0aba3c5f@redhat.com
[2]: https://lore.kernel.org/r/20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com
[3]: https://lore.kernel.org/r/1jtsmch5id.fsf@starbuckisacylon.baylibre.com

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Changes in v2:
- New patches 1, 2, 3, 7 and 15 reviewing sashiko feedback.
- Patch 4: add Fixes tag. Check the clk pointers in the tests.
- Patches 5 and 6: split from a single patch.
- Patch 5: clarify the req_rate description (Miquel).
- Patch 6: do not record a request on a clock that another consumer
  protects. Fix a use-after-free in a test.
- Patch 9: correct a Fixes tag, document a limit of ABORT_RATE_CHANGE.
- Patch 12: report the real rate when the PLL does not change.
- Patch 13: add Fixes tags.
- Patch 14: correct the recalc_rate() description (Miquel).
- Add stable or noautosel tags to the fixes (Miquel).
- Collect Reviewed-by tags.
- Link to v1: https://patch.msgid.link/20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com

---
Jerome Brunet (15):
      clk: unlink the registered clk from the consumers in clk_unregister()
      clk: report a rate of 0 when a clock cannot be resumed
      clk: return the rounding error from clk_set_rate()
      clk: apply the range of pass-through clocks in clk_set_rate()
      clk: do not take the current rate as a request
      clk: only record the rate requests of the consumers
      clk: do not follow a reparented clock in clk_change_rate()
      clk: use __clk_set_parent() to switch parents in clk_change_rate()
      clk: report a refused parent switch from clk_set_rate()
      clk: move the protection a clock carries when it is reparented
      clk: ralink: mtmips: drop the recalc_rate() of peripheral clocks
      clk: rockchip: cpu: add determine_rate() to the cpu clock
      clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
      clk: warn about pass-through clocks with recalc_rate()
      clk: warn when a child keeps its unregistered parent

 Documentation/driver-api/clk.rst   |   7 +
 drivers/clk/clk.c                  | 313 ++++++++++++++++++++++------------
 drivers/clk/clk_test.c             | 340 +++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/g12a.c           |   2 +-
 drivers/clk/meson/gxbb.c           |   2 +-
 drivers/clk/meson/s4-peripherals.c |   1 -
 drivers/clk/ralink/clk-mtmips.c    |  10 +-
 drivers/clk/rockchip/clk-cpu.c     |  21 +++
 include/linux/clk-provider.h       |   5 +-
 include/linux/clk.h                |   4 +-
 10 files changed, 584 insertions(+), 121 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261218-clk-ccf-range-fixups-9e28f932bc2c

Best regards,
--  
Jerome

