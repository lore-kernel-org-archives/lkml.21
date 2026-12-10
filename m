Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927194;
	b=neV7t3COuLiECAHSviPm0H92c87w38khzsonMGozSVBupHks/j+QYD1hlU8itlWJLBr6
	 9Xe+sIMPGQO03qewGMWwMPcJ4NbxB+d+yR4iljCD5eY/0PC44kz5UcB5lBFIabq/X2Dm2
	 Tbvm6St1tqtAolXX4fKyOqriCxfbyyjvV7Lhxq0edvHXE0NfSiSyHDiQKQ+a2wlWCBdW8
	 1ZUnshU2ZydvdbnVkQspWWblxv2ZaOlLlkIIpK2ILw5xdTndgcHeI0g+k9cEYOjEQLEs/
	 FLFIrmYHYcT3E0JKcRVabnzFrehubCsGzgNl6Mqb8+k5QqqQStyZig8+VLSMDdWlg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
	b=5IBKprP23ar7N23R+opTtZ7+xOEMAkmdLqkd1hJ+LIS/KCcJ2Myk4nMHuXkqCWb0POLM
	 KZOGARTJSv47rlmr5xgSlx93TJ3enZUCRn68FLcEl0KO5LvjzMsXiMRpnvdsQzV3/dIDP
	 tIboc3o0wIIaQDHbD+2FpRogPWV0mZCRITYD2ee1IjswVJFbd2MSnMZgRmhuJErt8XODn
	 AnSJXR+rO+Ku1CGwfNO2n+rlnFqBAWrNLClqzgiWuonQiP2l+XwGK73gcUTWQv2MB1P0A
	 hfwwXMm0L4OsyqcSsREZwqNw/kfwNdrd+LD3VDYLxnVuIJbJC4IgxnA4QndXhHPu4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2978A606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2978A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so50711f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927192; x=1797531992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=vtwGVKwAnkIddyiaR6M1Lam6ecNdxEoYaE7bXB+fvlsFt3AXpHkGaUvPJPGa2IdFmE
         kOTUa74majpBBOM2nP0gY5UJv4+jpYRnQjCXXUn/6FwQX1edfr/JJHG8UiQSSm7V47wX
         fzIpvY/Jn7oKaoRWv0it8DqXF+/YG8fcfPW1EWnrDAdSnsAktnkg7Nb0BUmOiYbsdCtz
         C87E+1L7Z0kq67VFcIj8XvbtBxNT9zV4WsnVHb5PiqqRUOdD7CKVJB12j7p+18VUXnwM
         D8QQ5DZF2jcE2WN1a3zd3zsW85QrycVw0WN6xdNfNewLvPj+LoGOw23okRZxwrAo0g/H
         ApXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927192; x=1797531992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=WMyFtReS8BIDY/wI2kwFrKYTUfSaALo4BFjuoCd1+HvKAR79cetUyeHXvg2Qe5HeqF
         pJpezTxhMedRCMK/v65EJtSGB8gQXAltQPoM2qPJiP3q/InW+84DQ5saPIi5GWNNGx9e
         u8NOEKw39Sk1XPPNU9LebyNv4iKvsm+1ZGii66DX5dglo8UU75U9ZIFugiFJqmmXoRiK
         QlGvBOI+rZ1Aa5jfujranw9iy0SQ0WrTBzlVNo1Hb0+uJ7DuIYvaUG47rq485f0Ke3C5
         hG7n00bKYKjrugrLSn0QeX4tQHPYLOuWuBvAAmDv3s1XxVaggR4hcykePQLlGCz30GTQ
         ox3g==
X-Forwarded-Encrypted: i=1; AL+hErFTQ9U5y4F3Fdpec1YaHt//DSr4i72tMuZr+MRqnEboObjd3vpmsGMIoArACHmyJGfY2Z0WI7ZiOtn/EWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHktU9veiARVOzrT3KvJX1Efj3JkiqjOR0q92s0j8I19u8nzmVp
	464hC2gfcFs7wWAZcKj9FTcvgw4czSnm24GKYNKHJnRabLjM25PZrOJc
X-Gm-Gg: AZFdTZfpq9oJK1LskyF7ceFSUvHOnXLYfm0/GIMFQUTmPKlENwapU2ebKtgzKwPW+4u
	wEDgBKPexuIf2BFiVBwfg17X9N4sAD0TuhaVf7CZRe7+TZdF8dsHxnjLCJl0wlWOp5OC5yzzNHv
	GYhBCAWGQJkGa68EGNTIP4mdc1aSH5dG37L9V7/mNQ2mLUazu3dtYiKmNg1UG3uFNk7m30H+GE0
	4E90EDoR5kFrwEU9Wtk9t9SPO+qw74KYW6DfvjuqcGPy9KoPkCVMO/40GUjxQJLl7xSqRSwRwQl
	OmH0WEIq6EP1h7iHfgo6QrHntyHxBFq73JmXp2aE9r5yuemwneQIwyupMlDU1VskN7B6nq6Jh39
	5BFnZhhoiORVVpG22iwAbCpoSA7QlPOvpOAvgOBu//Lo8SGij2gHwI9oGSi47tWK6aR5RcQSGnb
	9y85WGMN5GgmTVvFM/lius9iNOw7KVSNLolfg7/dGAF7qSyyj+qF0WkbOKU8EamdmiwNJyUi/q7
	fUFXs5RM1UF3SpQNmjL+eUn4wYNjjgXZyvQaalA9cOQ6TEZdbG+Hm6k7YAL8edCc8Z5jymANHd/
	zQpjg6KWdC89M+fVQfli2VSUaCPS85Ym7bglHGmjDDd3umI2XcAaxlc=
X-Received: by 2002:a05:6000:2c12:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e33acde53amr202208f8f.5.1796927192349;
        Thu, 10 Dec 2026 10:26:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:31 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:16 +0000
Message-ID: <20261210182619.377618-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5 RESEND:
- rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
  carry the V861 context
- add Chen-Yu's ack on 3/3

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 04b93ac5f0824e34715cd00c05785ecd149cd88d
-- 
2.53.1

