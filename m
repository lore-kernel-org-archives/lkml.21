Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165970;
	b=YnTqFT7XunsrCLMt9eZsV4V5XAsyqfEwIVdqObPThsNVwF1x58+8uNEVFWltp6PzSx5V
	 rR/831yFCDMELCxND/ibX4UUpFBMhW9yl2Vki5zl52GmEgdCfoVeU5xATpvP5nyFc20Rv
	 71kA/1layVI0AXW4iHBMzEF7v101oU+DZmvjtWTIW+LOgZWQSRQmTu9VkixPkSP0t7SI0
	 3q5sAHthrHQix2w00tANJ3DpAxUhZTw/kqwo6v6293r1XGvBrKUKdsrcPfuwR0bcP1Lml
	 tMITx3R4bNacwuxst0OIEGi4tG3+J1kfctexlxHXcvOTMSEaj0KJqvL9aRtjy2a/HHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
	b=4I9RFINdLgsOeLwkorcypgp0u8kNNhQjxYnC7Cuex8I7n0zupoV4GdaoLLyN78N/sjcC
	 l4IX+uIpUBZ90wlOpYalDom5+tb8V6hvAIGPo5e4lFCTBz17Mk+qntAMq3n78nR8IZ+IM
	 U4BtWm1DcpQONHup75siOY3BmhqOgRkNTf0vZihpsyGEtBhK5pgZkaflunwnGmalqX/AI
	 d5QKyc0zYeoXx9MtN5XnUA/rqs3N3BI1tZL4jx9hjG8lDVyvklqnkHQdEytf9Z2OrnRXi
	 vMDUT/nl/G/Ab9Cw1gg5ck/ZK7Zn4m69kLQMOzSxh4lYffKSHyPTH1xtgm3QBIwQIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxsAHrrA;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C93C606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C93C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxsAHrrA
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso1951291eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165969; x=1797770769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=sxsAHrrAj/L3hIs0vONUBbMi+h+xexwfSfkvtvfi9SzhAsXlXPPbipqlNX5XaLFdWa
         GlTS037lcNVXTM/sLCPOUJQy2v2P2kz+3plqiaJTL+8Th1E+Do6Hru5BCzhn0DBRnYIV
         EZgJN7P7NMgajRxvlw16OvRYOTuw/Kp7pF651Z1Vi45Pi8wDvlQJ90sWNZCgkc8j2dks
         MbXkY+8mTU75xQK5wvSiLjY4NAR2RRkmHVHXoKVkEYIoY5BIGpxfNkqXwgmwX88sMqrc
         iXxA4HXRBdWu/oerXpwQ+ggUnD2eue0EmCY+aEBFbZvE9j76Sh60yue1V81UGQCok07A
         Y9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165969; x=1797770769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=yVqueLdWAD4e/fd+xQDpm6CyOVZVfBWAOhiI+WqW7u91325W6+9q1dw9PFixBzJL7O
         e/+mOOZRKpZscv8ZYJjnzVuX0Ncbq8LWYW74zbP5bFt1yq2kBrQIYAfbX6vHiNsJdJNx
         Ei/Gi227ua2jIHY2oO78FKUx6qoOZ9gOiNpFlNA821nFTo940L7QleHM0AeXT1GbUEzB
         7Tz5bBqBQ46yTl5vyOqN1l5LLKYiZcyrskOQA1tzAYla7B3Fkg60xHL9Q2wnkkf9T8VL
         B5PORoJYpkONi3sAwR5v9oyUwb4Q02y8P+aZ7FwseyPXUUKIuuNmA8C1N/quC9JUT6il
         8JaA==
X-Forwarded-Encrypted: i=1; AL+hErHyL+U8VFlkdBXncfEu8Ln7YDEX4ygn1VWpXEwfLpa1jM3J/ZhQKADNT8sQht8s2+kZJkwK2F73HYVp/28=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHlsT34uOVW1bJGko/wqBoK/iVhhHqnXtjC5wehlI/Mq8y2ZoD
	xjOuVtpPswFGfkTYiSB4YvyzFQhk2fCsGPe5IkVS3bhBDc69kR9yqC6DJ3ZUJg==
X-Gm-Gg: AZFdTZeDv9EQhw1+Be0NcVqRZVduyhtrYjpfumBf6p4Of4Su9/8f7r2qOs2Qmvkep/u
	2DP1VJ78KbgYkp3BqxNobsKeH89waCdjzCS6vP6WUm2kkoJrcd7hksiYtAaCrpIzsR15BidZaF7
	9SPrgTMpLzufzTKEEiR1vUNi1nx01JNc8Ubk3K0Zwnsd5mSDrfXOg9rTL9lojQJwsfHJPfLgMWs
	i7Tx7Em3oskw7SqHcr6ATFT9byM6ycnKIawFcbXIj0SD6C2r5l3C3EP77eQzXeqkYm8tuk4GL56
	Duw/xiTXbW0lzbTwPvbvx1OvEyesZvjakqFFcDykqy6LEovqLp2/zOAFtT4sHiIb/LVR03+vjfn
	mHRswFzAdVpNmGdxYDk8Br3VdxQe4YLloKjsy0aMbFK7nEthWQyDP+o4//B13Aa9pTxpVWRvaAD
	GSwTk3CDStN6KsMMoZDXq4Sh5nDWV2PTu9cdHWsHHxHC+7gS9HnbndfbTLhqyr5mGl20HjTebv5
	auNMWw/3J5I2+Err6Wcq0u7AdNruJffwIftd3x0KhMy4+NGJoqcUquZ+BWoqRoJ1Pjt9i/XsVHY
	MOl1MirQIB+HnK8unf56kjQdJFfFmxoiZ/MTscuC2tRZxco=
X-Received: by 2002:a05:7300:7307:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389f4d9d7a5mr6324183eec.13.1797165968716;
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v11 0/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:39 +0530
Message-ID: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The ASRock Rack B650D4U is an AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 server motherboard with an AST2600 BMC for out-of-band management.
This series adds upstream Linux device-tree support so Linux and OpenBMC
can use the existing AST2600 drivers on the B650D4U.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Changes in v11:
- Rewrite the cover letter and DTS commit message to explain the platform,
  its use cases, and the motivation for upstream support, following review.
- Keep the v10 device-tree content unchanged.

Changes in v10:
- Restore the binding Acked-by from Krzysztof's earlier review [R1].
- Place asrock,b650d4u-bmc after the aspeed entries, as in v7/v8.
- Use the inherited serial4/UART5 alias for stdout.
- Consolidate the root node and address DTS-style feedback.

Changes in v9 [9]:
- Enable ADC0 and ADC1 with 2.5-V internal references and pin groups.
- Add the sixteen-channel IIO-to-hwmon bridge.
- Rebase onto the Aspeed ARM DT maintainer branch and normalize GPIO
  comma spacing. The binding Acked-by and compatible ordering regressions
  were corrected in v10.

Changes in v8 [8]:
- Correct the validation report to multi_v7_defconfig with ARCH_ASPEED
  and MACH_ASPEED_G6 enabled; retain the DTS and scoped review trailer.

Changes in v7 [7]:
- Correct GPIOP reset/power/NMI button/control names and remove the
  obsolete F5 reset name; leave the binding unchanged.
- Subsequent review requested the validation correction and carrying
  Andrew's review tag forward [R4].

v6:
- Prepared locally only; no public submission. The sent version number
  moved from v5 to v7.

Changes in v5 [5]:
- Add I2C7 EEPROM/NVMEM for MAC0 and select rgmii-id.
- Use the standard OpenBMC 64-MiB flash layout.
- Add initial GPIO names and the reusable 16-MiB graphics pool.
- Drop the previous RX-delay-only justification.
- Follow-up review requested GPIO mapping/style and threading fixes
  [R2, R3]. Andrew's Reviewed-by applies only to MAC0/MDIO.

Changes in v4 [4]:
- Correct memory size to 512 MiB and add explicit flash partitions.
- Report RGMII traffic tests and select rgmii-rxid; that delay rationale
  was challenged and superseded by the rgmii-id selection in v5.
- Order peripheral nodes alphabetically by label.

Earlier public submissions:
- v3 [3]: board-compatible/DTS series. Krzysztof supplied the binding
  Acked-by and requested preservation of review tags [R1].
- v2 [2]: early board DTS, including UART5 via serial4. Its complete
  per-version changelog was not recovered; the archived patch is linked
  rather than inferring an unsupported change list.
- Initial submission [1]: board binding/DTS, with QEMU console and
  board-identification testing reported in the cover.

Review tags:
The binding carries Krzysztof's original Acked-by address. Andrew's
Reviewed-by remains explicitly restricted to MAC0 and MDIO nodes;
no complete-board review is claimed.

Validation:
- dt_binding_check passed for arm/aspeed/aspeed.yaml using dtschema 2026.12.
- CHECK_DTBS=y built aspeed/aspeed-bmc-asrock-b650d4u.dtb successfully.
  It reported unmatched schemas for inherited aspeed,ast2600-lhc and
  aspeed,ast2600-i3c-global nodes; no B650D4U-specific error was reported.
- Strict dt-check-style, whitespace, and checkpatch checks passed on v10.
  These checks are not a complete kernel build or boot test.

Both ADC engines, twelve configured voltage rails and recovery after BMC
restart were tested in a custom Linux 6.18.24 OpenBMC image with the same
ADC settings. That image has separate power-control changes, a different
flash layout and ttyS0 console configuration. The complete upstream DTS,
including v10's ttyS4 console selection, has not been boot-tested.
Voltage scaling is userspace configuration outside this series.

Base: 8db593481c8669eddb8b4e21ea44f3fa11d9f030, aspeed/arm/dt
https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git

Previous submissions and review discussions:
[1] https://lore.kernel.org/all/20260512175019.47548-1-prasanth.padarthi10@gmail.com/
[2] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-May/1129461.html
[3] https://lore.kernel.org/all/20260518033440.17569-1-prasanth.padarthi10@gmail.com/
[4] https://lore.kernel.org/all/20260830182036.284736-1-prasanth.padarthi10@gmail.com/
[5] https://lore.kernel.org/all/20260915013110.4780-1-prasanth.padarthi10@gmail.com/
[7] https://lore.kernel.org/all/cover.1790079398.git.prasanth.padarthi10@gmail.com/
[8] https://lore.kernel.org/all/20261002062933.26497-1-prasanth.padarthi10@gmail.com/
[9] https://lore.kernel.org/all/20261027034911.99482-1-prasanth.padarthi10@gmail.com/
[R1] https://lore.kernel.org/all/20260518-rustling-watchful-viper-b9c4b4@quoll/
[R2] https://lkml.iu.edu/2609.2/00630.html
[R3] https://lkml.iu.edu/2609.2/00642.html
[R4] https://lists.openwall.net/linux-kernel/2026/09/22/1982

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 3 files changed, 171 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts


base-commit: 8db593481c8669eddb8b4e21ea44f3fa11d9f030
-- 
2.47.3

