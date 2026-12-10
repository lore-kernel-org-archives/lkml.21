Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943391;
	b=hBfEKiHr9mG89j2ELOkPDNpv5duH58RKMmpXl9L/XCIWAI/8OHmmyuWxOXcUNoeqzO32
	 mjvjc99rarJjbJYW36g8ylYCFB4np/98y/jYzv5IAfv/Sl1bICGULPwRXVO1CQQMdqDrx
	 Ykn5WLFo46mV6HAoX2Tj7PSn9JysNZp36+U9MTaP2UqgHcMHDCEzsCDzNxPrs8b3p69jz
	 LVzmeTgALocT7UGF/OROJACK7EcxR9gmyWY0zQXR3NbejHWndB7lZriw+WhMj887ZXmyA
	 hiF0VW//gExEVkk7dq17Wy0SsCkm6BsxfkbRTfKSu5G6JHicaZLsyJUHElu7t+hS5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943391;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9/OBJSKNuwULiue9GSjXN3YqN/Fj73IEZX08Xw2wmSc=;
	b=TXQrIb5m8KLZjysXLqrtQXWpkOp0qDSz3xuBGcqmS1Li9mmrWCC8JJ9YRLP3vebUyNx/
	 yTnzBb5zWcMUGHP0blxHecKzHmZvr+1iyD3tUzuZnfwnQbhnae958+Gv3C+ZHOqAxlMx4
	 0p6vDlObgsnsS5kYFiOIW4ieqKDmMQNaZuhVD9onteF9/+giq4vbGqE/uzB81+QT3sBk2
	 6CO0CDm5Kdf6QIe9MrM1vt68ArbU06EKLxHKaGogWXPM5U/60UzYjLm8qQWxY437RXtkp
	 +hJGIGQRgowRgjOBXhN5NIcwfoE4z1xnVOQ9egIcu7PR9hMFUr9BVxvc98QYHyYrt/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=RrNV3b3p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="caGgR/pm";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCF4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=RrNV3b3p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=caGgR/pm
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id C299AEC01E9
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:22:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 15:22:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796934139; x=1797798139; bh=9/
	OBJSKNuwULiue9GSjXN3YqN/Fj73IEZX08Xw2wmSc=; b=RrNV3b3pJOJkzEj5NJ
	BlOcei/luzJV+SH/ugWvf7F2imE4bNzcf10ynKFeawXS8BCfP6W/LUw3AY23BL6/
	osoR6jPx8lYw04rLKNkfrEBFkjM5bstunsX0dBRO5a6kFHR7OCso+hsrEzOSMqJE
	vwVdJ88HKRZy7J9wXB9hpCGm4MwilGRpfXty8LWW24kz3cNvYkzIDflnJVu2Wtvb
	WoFxMtgMJEOJ46/aBkp/eQhnUJPUQDguDZWJvUrHmg1MXAyVYPJhjLKK5URVdBJG
	T7jE/4U+L+TRdwFFfo+PG91/Z9p7TCew87TNZUJOaGDzrl8GH+GHVxLSgZ5i95KB
	rz/A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796934139; x=1797798139; bh=9/OBJSKNuwULiue9GSjXN3YqN/Fj
	73IEZX08Xw2wmSc=; b=caGgR/pmC1uElbI8BLwlSFRipPLujwEK1oDFIh3YzvID
	3W1dAcrXB1eqq2JqJAsR/9+owL13DzBEixNHYC/loijh0eKsfJoguURtUlzpGxOe
	iEixVbNaKzit9sec7WiDRx6urCcXVZKFOtLh1l/8bU+D2PDrpugNtNvLA6EcQJy4
	r45BLiM2jhFvL940jSV6BIfvIITuwwK45PAI9In2YASqPI5OwP5iiGo8f36rql90
	FmfV/vf1FkaW9eUACqTeXJS6HvPL8wKI49+HDFcziPzgrdBQ0cN4Gw7jKyIR4rhe
	zVHNdgx3uhEJAnQ/8YuT33lz9GnBd5frQOgenzdkPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796934139; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IKDsLHTZn7QjA3HU2slzJLfQ8dMT6YfS+/8sRkh+5ZUo7RW
	sBhUyL7IDu3LFTB/sEBg2QToBsgWmGCaccI3niR+t+J13b+R3U0boQmNMSAdyPdr
	vx6uXxtG/PLzHiADDFknLBs1tuTOeNCc3U7nXBuu8L1foTjKuKrTuVVMuXpkJ7F8
	ihBW+VdC6vppzy6/X4uEOz8DkDFwNnHDz3XUx5rTvo4of3zHQwGyCS6VJf5DgZfb
	WhuoDVlxoWMf3gxeTU+4iIK+t3Dj3sF/5NzG6MTnURxciZ08kBP0MXdhGU7I+gNG
	cvmDH4uFp9DtmS7t9uAfkE2Ynrrfp8WLK2LgrbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7YhFmAK+hx1GKASATXVeg7rv3bQ8/uEaelzboYYVtyE=:r9BWZbwl4bWFnVBSgpDFo9H7NVxXdekGkd4Bd2LbB5U=;
X-ME-Sender: <xms:-gkba1-IRGlIckx1tVkTtm1XnrjIK70lq4PheGhADL8b7yC4ri8-zg>
    <xme:-gkba4xlsAyueyCleYI1WjE6KVg34imAKN4_mVl2HJENTeLG38WBkUOkpkEQe7Qnh
    3iCgkzcmYvpBARi9JXlrawM4cUY5tzDIaUeiQ-Fll4x_aSI7xmbARjf>
X-ME-Received: <xmr:-gkba5PC83puG5V9NmKnryIo5QTCeyLrJy6QTNe-9LHEa-2PZoyrqtHcPFlQoLIFIU_eE0AiMyz_eT_-mZkoG7aNgOHuniEJCA>
X-ME-Proxy-Cause: dmFkZTGbKK4TDau1cl4HOyx3V4SxVUVbDu3scFReKOyduK+NE8tKWfPcRpd9qZpHYJBmx/
    3SldLq0s2VYHReCQehF65I1MaEPtzNXGcIqofWYu40X0Cn9GLbJUZjDnd/qKlCTCCo65YV
    gOqLGB72NpScjx7DKbOPmggaXac7xlN/3ECPNpmOED4tmotTdnBfz0dKxiq7Z6fpilNhtR
    uy7UPR5C35kXntxjqfx1nVbWvYHQB8nHlisrqv5tZ8FbAAVV+6aHJuJKCU5m5rFhzQ/2wW
    OxhD2WhF0A92GtXAxN9R6H9/7WwWtKwumXPyY9PNp2htt72wo7pRlKScLHVqz+zlJ4h7al
    kCdYfuSSdsldfj75BAlFUFBGW/C+RODAjTD4G+vKrCAtZaz84y4AnXDOwivYeCfIraUGp3
    QqaIjGNo+a8FZ6EsgFDeXDov4a6E/F/8Wvi62G0LvlEQ1oWb5Z4ptn1Mh0w70+3bnO+Hb2
    jQKG3kfXgJTfDM8YrK6TOyDFFiSPjF5Tm065qaclSQD8l8MC3t3G6H2X0L3kXnzs9fj+1A
    7bKASpUyUZtzKBl7jLfoVkBOWP8rVGkC9Yy5v/jdFu7i1Xhu+GMfmcfxGdXHo7RX4BC5Nf
    9Sc1SvAn3fmyVTZWzK36d79Umpx0LzLnTpx+cYACSwJWMIHProxyIr4pAV3g
X-ME-Proxy: <xmx:-gkba18IB6mp7dx_Y4B3_c5S-sKZyKC8wCcn1BZ84ypoVoWVDamBgw>
    <xmx:-gkba-54VosRYZbv2Ook36d9KKFmfFyMlIEQ5zwGdmm66E_IVdXs2Q>
    <xmx:-gkbaz5Pl8QyUXitj8DX-kuin93VhEq5etVg0zrMABjwiJdJHWoCtQ>
    <xmx:-gkba_rBifmjFcjRAUL3JIBUQAdgjhNmSqRkYmRhhfc8UBfBDqL4gA>
    <xmx:-gkba5dqMUI2Cs51mzIFKnFsM9MEWLtecz8_dEHWQoJInR-vIDxJN2tQ>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 15:22:16 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Thu, 10 Dec 2026 21:21:48 +0100
Subject: [PATCH v11] extcon: add support for Samsung S2M series PMIC extcon
 devices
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-s2m-extcon-v11-1-5a92cab9a3f7@lvkasz.us>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqEMAwAvyI5WzB1FfQryx5sGzWCVZoqgvj3r
 XqcgZkThAKTQJudEGhn4cUnQMwzsGPnB1LskgBd6Bo1Fkr0rOiIdvGqsrVzBsvm0xhIwRqo5+O
 5fX8vy2YmsvE+wHX9AeZvj6pvAAAA
X-Change-ID: 20261210-s2m-extcon-5c6ddb13949b
To: cw00.choi@samsung.com
Cc: Henri Ommer <henri@ommer.net>, 
 Kaustabh Chakraborty <kauschluss@disroot.org>, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>, 
 MyungJoo Ham <myungjoo.ham@samsung.com>, linux-kernel@vger.kernel.org, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796934136; l=19595;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=fNRCNairtt/wojYVwwiBFwITHf/f5HajDq6pD14tWdc=;
 b=jw2Iwiv5Tgt35X8RXVYxIFfv+gNbcn2tTDVLjOdXMSNEt91X/41nbOCiAzlFT2fsz3vodlzpc
 cNpimRtoRA+ArJasNtRnDG2SIXa4/1GgETjGDuB3PJAUVCEWH9Ja1ON
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

From: Kaustabh Chakraborty <kauschluss@disroot.org>

Add a driver for MUIC devices found in certain Samsung S2M series PMICs
These are USB port accessory detectors. These devices report multiple
cable states depending on the ID-GND resistance measured by an internal
ADC.

The driver includes initial support for the S2MU005 PMIC extcon.

Signed-off-by: Kaustabh Chakraborty <kauschluss@disroot.org>
Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
S2MU005 is an MFD chip manufactured by Samsung Electronics. This is
found in various devices manufactured by Samsung and others, including
all Exynos 7870 devices. It is known to have the following features:

1. Two LED channels with adjustable brightness for use as a torch, or a
   flash strobe.
2. An RGB LED with 8-bit channels. Usually programmed as a notification
   indicator.
3. An MUIC, which works with USB micro-B (and USB-C?). For the micro-B
   variant though, it measures the ID-GND resistance using an internal
   ADC.
4. A charger device, which reports if charger is online, voltage,
   resistance, etc.

This patch series implements a lot of these features. Naturally, this
series touches upon a lot of subsystems. The 'parent' is the MFD driver,
so the subsystems have some form of dependency to the MFD driver, so
they are not separable.
---
Changes in v11:
- Rebased onto v7.4-rc6, no functional changes
- Add a comment for the mutex field (checkpatch)
- Resent by Łukasz Lebiedziński with Kaustabh's permission, as he is
  currently busy. Tested on Samsung Galaxy A6 (SDP, DCP, OTG, detach)
- Link to v10: https://patch.msgid.link/20260722-s2mu005-pmic-v10-1-9240d7b96ba4@disroot.org

Changes in v10:
- Formatting changes and nits (Uwe Kleine-König)
- Link to v9: https://patch.msgid.link/20260616-s2mu005-pmic-v9-1-3f29fabda993@disroot.org

Changes in v9:
- Remove critical double lock acquire in s2mu005_muic_attach()
- Remove superfluous priv->attached field
- Restructure hardware init code to ensure proper cleanup
- Link to v8: https://patch.msgid.link/20260615-s2mu005-pmic-v8-1-562530c0265f@disroot.org

Changes in v8:
- Drop applied patches [v7 {1-8,10}/10]
- Add mutex lock for IRQ handlers (Sashiko AI)
- Add error checking for memory alloc (Sashiko AI)
- Link to v7: https://patch.msgid.link/20260516-s2mu005-pmic-v7-0-73f9702fb461@disroot.org

Changes in v7:
- Add missing tags collected from v5
- Add trailing `#` in s2mu005 mfd dt-schema (Sashiko AI)
- Squash [v6 04/11] with [v6 06/11] to prevent bisect regression (Sashiko AI)
- Remove ack_base from regmap IRQ as not needed by hardware (Sashiko AI)
- Update commit message of [v6 04/11] (Sashiko AI)
- Fix reference to leds-trigger-pattern in [v6 09/11] commit (Sashiko AI)
- Remove Kconfig `select REGMAP_IRQ` from [v6 07/11], [v6 08/11] (Sashiko AI)
- Implement lock for s2m_fled_flash_{brightness,timeout}_set() (Sashiko AI)
- Remove superfluous lock from s2m_fled_flash_external_strobe_set() (Sashiko AI)
- Remove incorrect (void *) cast to s2m_fled_v4l2_flash_release() (Sashiko AI)
- Change regmap_{s/update_bits/write} for slope setting in
  s2mu005_rgb_apply_params() (Sashiko AI)
- Allow for extrapolation in s2m_rgb_lut_get_closest_duration() (Sashiko AI)
- Explicitly initialize ramp_{up,dn}_en in s2m_rgb_pattern_set() (Sashiko AI)
- Use duplicated s2mu005_rgb_subled_info for allowing multi-driver (Sashiko AI)
- Change s/CDP/DCP in s2mu005_muic_attach() (Sashiko AI)
- Remove EXTCON_USB state from USB DCP (Sashiko AI)
- Move muic_attach call to irq init, preventing undefined extcon (Sashiko AI)
- Properly propagate errors in platform_get_irq_byname_optional() in extcon-s2m
  (Sashiko AI)
- Use duplicated s2mu005_muic_irq_data for allowing multi-driver (Sashiko AI)
- Fix if-else-if chain in s2mu005_chgr_get_usb_type() (Sashiko AI)
- Consider errors in extcon_get_state() call (Sashiko AI)
- Handle NULL possibility on extcon child node in charger (Sashiko AI)
- Link to v6: https://patch.msgid.link/20260515-s2mu005-pmic-v6-0-1979106992d4@disroot.org

Changes in v6:
- Fix build, UAF, and functional errors with
  CONFIG_V4L2_FLASH_LED_CLASS=m (Lee Jones)
- Remove (ret < 0) wherever redundant (Lee Jones)
- Remove extra conditionals for supporting multiple variants (Lee Jones)
- Fix OOB condition in initailizing flash LED channels (Lee Jones)
- Declare i inside for, like: for (int i = 0; ...) (Lee Jones)
- Rewrite and simplify closest timing function for clarity (Lee Jones)
- Link to v5: https://lore.kernel.org/r/20260424-s2mu005-pmic-v5-0-fcbc9da5a004@disroot.org

Changes in v5:
- Drop port property from charger dt binding (Krzysztof Kozlowski)
- Create separate dt binding for S2MU005 MFD (Krzysztof Kozlowski)
- Move RGB LED and charger schema to parent schema (Rob Herring)
- Fix error of using invalid revision mask
- Link to v4: https://lore.kernel.org/r/20260414-s2mu005-pmic-v4-0-7fe7480577e6@disroot.org

Changes in v4:
- Use OF graph to connect charger with MUIC in device tree
- Move DMA coherent mask to all MFD PMICs (André Draszik)
- Modify pointer names for flash/RGB drivers (Lee Jones)
- Use 100-char line wrap for flash/RGB drivers (Lee Jones)
- Revamp LED device initialization in flash driver (Lee Jones)
- Add proper USB 2.0 support in charger driver (Łukasz Lebiedziński)
- Link to v3: https://lore.kernel.org/r/20260225-s2mu005-pmic-v3-0-b4afee947603@disroot.org

Changes in v3:
- Remove "extcon" text from dt-bindings documentation (Rob Herring)
- Add connector for MUIC node
- Fix dt binding errors reported by robh's bot
- Fix kernel test robot const errors 
- Remove FIELD_PREP() values in register header file (André Draszik)
- Add max_register, volatile_reg, cache_type (André Draszik)
- Redo [v2 07/12] to NOT store the PMIC revision (André Draszik)
- Add a commit to fix DMA coherent mask in I2C PMICs
- Implement various flow changes in flash LED driver (André Draszik)
- Use device_for_each_child_node_scoped() (André Draszik)
- Fix CFI panic in devm_add_action_or_reset()
- Link to v2: https://lore.kernel.org/r/20260126-s2mu005-pmic-v2-0-78f1a75f547a@disroot.org

Changes in v2:
- Drop [v1 06/13], instead use regmap_irq_chip::get_irq_regs() 
- Remove references to driver in devicetree commits (Conor Dooley)
- Propagate errors of sec_pmic_store_rev() (André Draszik)
- Fix documentation language errors (Randy Dunlap)
- Link to v1: https://lore.kernel.org/r/20251114-s2mu005-pmic-v1-0-9e3184d3a0c9@disroot.org

To: MyungJoo Ham <myungjoo.ham@samsung.com>
To: Chanwoo Choi <cw00.choi@samsung.com>
Cc: linux-kernel@vger.kernel.org
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>
Cc: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Cc: Yassine Oudjana <y.oudjana@protonmail.com>
Cc: Henri Ommer <henri@ommer.net>
---
 drivers/extcon/Kconfig      |   9 +
 drivers/extcon/Makefile     |   1 +
 drivers/extcon/extcon-s2m.c | 389 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 399 insertions(+)

diff --git a/drivers/extcon/Kconfig b/drivers/extcon/Kconfig
index 68d9df7d2dae..b052da947fc9 100644
--- a/drivers/extcon/Kconfig
+++ b/drivers/extcon/Kconfig
@@ -183,6 +183,15 @@ config EXTCON_RT8973A
 	  and switch that is optimized to protect low voltage system
 	  from abnormal high input voltage (up to 28V).
 
+config EXTCON_S2M
+	tristate "Samsung S2M series PMIC EXTCON support"
+	depends on MFD_SEC_CORE
+	help
+	  This option enables support for MUIC devices found in certain
+	  Samsung S2M series PMICs, such as the S2MU005. These devices
+	  have internal ADCs measuring the ID-GND resistance, thereby
+	  can be used as a USB port accessory detector.
+
 config EXTCON_SM5502
 	tristate "Silicon Mitus SM5502/SM5504/SM5703 EXTCON support"
 	depends on I2C
diff --git a/drivers/extcon/Makefile b/drivers/extcon/Makefile
index 6482f2bfd661..e3939786f347 100644
--- a/drivers/extcon/Makefile
+++ b/drivers/extcon/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_EXTCON_PALMAS)	+= extcon-palmas.o
 obj-$(CONFIG_EXTCON_PTN5150)	+= extcon-ptn5150.o
 obj-$(CONFIG_EXTCON_QCOM_SPMI_MISC) += extcon-qcom-spmi-misc.o
 obj-$(CONFIG_EXTCON_RT8973A)	+= extcon-rt8973a.o
+obj-$(CONFIG_EXTCON_S2M)	+= extcon-s2m.o
 obj-$(CONFIG_EXTCON_SM5502)	+= extcon-sm5502.o
 obj-$(CONFIG_EXTCON_USB_GPIO)	+= extcon-usb-gpio.o
 obj-$(CONFIG_EXTCON_USBC_CROS_EC) += extcon-usbc-cros-ec.o
diff --git a/drivers/extcon/extcon-s2m.c b/drivers/extcon/extcon-s2m.c
new file mode 100644
index 000000000000..d74f212b4bba
--- /dev/null
+++ b/drivers/extcon/extcon-s2m.c
@@ -0,0 +1,389 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Extcon Driver for Samsung S2M series PMICs.
+ *
+ * Copyright (c) 2015 Samsung Electronics Co., Ltd
+ * Copyright (C) 2026 Kaustabh Chakraborty <kauschluss@disroot.org>
+ */
+
+#include <linux/delay.h>
+#include <linux/extcon-provider.h>
+#include <linux/interrupt.h>
+#include <linux/mfd/samsung/core.h>
+#include <linux/mfd/samsung/s2mu005.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+struct s2m_muic {
+	struct device *dev;
+	struct regmap *regmap;
+	struct extcon_dev *extcon;
+	struct mutex lock; /* serializes the attach and detach handlers */
+	struct s2m_muic_irq_data *irq_data;
+	const unsigned int *extcon_cable;
+};
+
+struct s2m_muic_irq_data {
+	const char *name;
+	int (*const handler)(struct s2m_muic *);
+	bool call_on_init;
+	bool call_on_cleanup;
+	int irq;
+};
+
+static int s2mu005_muic_detach(struct s2m_muic *priv)
+{
+	int ret;
+	int i;
+
+	mutex_lock(&priv->lock);
+
+	ret = regmap_set_bits(priv->regmap, S2MU005_REG_MUIC_CTRL1,
+			      S2MU005_MUIC_MAN_SW);
+	if (ret) {
+		dev_err(priv->dev, "failed to disable manual switching\n");
+		goto err;
+	}
+
+	ret = regmap_set_bits(priv->regmap, S2MU005_REG_MUIC_CTRL3,
+			      S2MU005_MUIC_ONESHOT_ADC);
+	if (ret) {
+		dev_err(priv->dev, "failed to enable ADC oneshot mode\n");
+		goto err;
+	}
+
+	ret = regmap_clear_bits(priv->regmap, S2MU005_REG_MUIC_SWCTRL, ~0);
+	if (ret) {
+		dev_err(priv->dev, "failed to clear switch control register\n");
+		goto err;
+	}
+
+	/* Find all set states and clear them */
+	for (i = 0; priv->extcon_cable[i]; i++) {
+		unsigned int state = priv->extcon_cable[i];
+
+		if (extcon_get_state(priv->extcon, state) == true)
+			extcon_set_state_sync(priv->extcon, state, false);
+	}
+
+err:
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+static int s2mu005_muic_attach(struct s2m_muic *priv)
+{
+	unsigned int type;
+	int ret;
+
+	mutex_lock(&priv->lock);
+
+	ret = regmap_read(priv->regmap, S2MU005_REG_MUIC_DEV1, &type);
+	if (ret) {
+		dev_err(priv->dev, "failed to read DEV1 register\n");
+		goto err;
+	}
+
+	/*
+	 * All USB connections which require communication via its D+
+	 * and D- wires need it.
+	 */
+	if (type & (S2MU005_MUIC_OTG | S2MU005_MUIC_CDP | S2MU005_MUIC_SDP)) {
+		ret = regmap_update_bits(priv->regmap, S2MU005_REG_MUIC_SWCTRL,
+					 S2MU005_MUIC_DM_DP,
+					 FIELD_PREP(S2MU005_MUIC_DM_DP,
+						    S2MU005_MUIC_DM_DP_USB));
+		if (ret) {
+			dev_err(priv->dev, "failed to configure DM/DP pins\n");
+			goto err;
+		}
+	}
+
+	/*
+	 * For OTG connections, enable manual switching and ADC oneshot
+	 * mode. Since the port will now be supplying power, the
+	 * internal ADC (measuring the ID-GND resistance) is made to
+	 * poll periodically for any changes, so as to prevent any
+	 * damages due to power.
+	 */
+	if (type & S2MU005_MUIC_OTG) {
+		ret = regmap_clear_bits(priv->regmap, S2MU005_REG_MUIC_CTRL1,
+					S2MU005_MUIC_MAN_SW);
+		if (ret) {
+			dev_err(priv->dev, "failed to enable manual switching\n");
+			goto err;
+		}
+
+		ret = regmap_clear_bits(priv->regmap, S2MU005_REG_MUIC_CTRL3,
+					S2MU005_MUIC_ONESHOT_ADC);
+		if (ret) {
+			dev_err(priv->dev, "failed to disable ADC oneshot mode\n");
+			goto err;
+		}
+	}
+
+	switch (type) {
+	case S2MU005_MUIC_OTG:
+		dev_dbg(priv->dev, "USB OTG connection detected\n");
+		extcon_set_state_sync(priv->extcon, EXTCON_USB_HOST, true);
+		break;
+	case S2MU005_MUIC_CDP:
+		dev_dbg(priv->dev, "USB CDP connection detected\n");
+		extcon_set_state_sync(priv->extcon, EXTCON_USB, true);
+		extcon_set_state_sync(priv->extcon, EXTCON_CHG_USB_CDP, true);
+		break;
+	case S2MU005_MUIC_SDP:
+		dev_dbg(priv->dev, "USB SDP connection detected\n");
+		extcon_set_state_sync(priv->extcon, EXTCON_USB, true);
+		extcon_set_state_sync(priv->extcon, EXTCON_CHG_USB_SDP, true);
+		break;
+	case S2MU005_MUIC_DCP:
+		dev_dbg(priv->dev, "USB DCP connection detected\n");
+		extcon_set_state_sync(priv->extcon, EXTCON_CHG_USB_DCP, true);
+		break;
+	case S2MU005_MUIC_UART:
+		dev_dbg(priv->dev, "UART connection detected\n");
+		extcon_set_state_sync(priv->extcon, EXTCON_JIG, true);
+		break;
+	case 0: /* OPEN */
+		break;
+	default:
+		dev_warn(priv->dev,
+			 "failed to recognize the device attached, unknown or bad type\n");
+	}
+
+err:
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+static int s2mu005_muic_init(struct s2m_muic *priv)
+{
+	int ret;
+	int i;
+
+	ret = regmap_update_bits(priv->regmap, S2MU005_REG_MUIC_LDOADC_L,
+				 S2MU005_MUIC_VSET,
+				 FIELD_PREP(S2MU005_MUIC_VSET,
+					    S2MU005_MUIC_VSET_3P0V));
+	if (ret) {
+		dev_err(priv->dev, "failed to set internal ADC voltage regulator\n");
+		return ret;
+	}
+
+	ret = regmap_update_bits(priv->regmap, S2MU005_REG_MUIC_LDOADC_H,
+				 S2MU005_MUIC_VSET,
+				 FIELD_PREP(S2MU005_MUIC_VSET,
+					    S2MU005_MUIC_VSET_3P0V));
+	if (ret) {
+		dev_err(priv->dev, "failed to set internal ADC voltage regulator\n");
+		return ret;
+	}
+
+	for (i = 0; priv->irq_data[i].handler; i++) {
+		if (priv->irq_data[i].call_on_init)
+			priv->irq_data[i].handler(priv);
+	}
+
+	ret = regmap_clear_bits(priv->regmap, S2MU005_REG_MUIC_CTRL1,
+				S2MU005_MUIC_IRQ);
+	if (ret) {
+		dev_err(priv->dev, "failed to unmask MUIC interrupts\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mu005_muic_cleanup(struct s2m_muic *priv)
+{
+	int ret;
+	int i;
+
+	ret = regmap_set_bits(priv->regmap, S2MU005_REG_MUIC_CTRL1,
+			      S2MU005_MUIC_IRQ);
+	if (ret) {
+		dev_err(priv->dev, "failed to mask MUIC interrupts\n");
+		return ret;
+	}
+
+	for (i = 0; priv->irq_data[i].handler; i++) {
+		if (priv->irq_data[i].call_on_cleanup)
+			priv->irq_data[i].handler(priv);
+	}
+
+	return 0;
+}
+
+static const unsigned int s2mu005_muic_extcon_cable[] = {
+	EXTCON_USB,
+	EXTCON_USB_HOST,
+	EXTCON_CHG_USB_SDP,
+	EXTCON_CHG_USB_DCP,
+	EXTCON_CHG_USB_CDP,
+	EXTCON_JIG,
+	EXTCON_NONE,
+};
+
+static const struct s2m_muic_irq_data s2mu005_muic_irq_data[] = {
+	{
+		.name = "attach",
+		.handler = s2mu005_muic_attach,
+		.call_on_init = true,
+	}, {
+		.name = "detach",
+		.handler = s2mu005_muic_detach,
+		.call_on_cleanup = true,
+	}, {
+		/* sentinel */
+	}
+};
+
+static irqreturn_t s2m_muic_irq_func(int virq, void *data)
+{
+	struct s2m_muic *priv = data;
+	const struct s2m_muic_irq_data *irq_data = priv->irq_data;
+	int ret;
+	int i;
+
+	for (i = 0; irq_data[i].handler; i++) {
+		if (virq != irq_data[i].irq)
+			continue;
+
+		ret = irq_data[i].handler(priv);
+		if (ret)
+			dev_err(priv->dev, "failed to handle interrupt for %s (%d)\n",
+				irq_data[i].name, ret);
+		break;
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int s2m_muic_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sec_pmic_dev *pmic_drvdata = dev_get_drvdata(dev->parent);
+	struct s2m_muic *priv;
+	int (*variant_init)(struct s2m_muic *) = NULL;
+	int (*variant_cleanup)(struct s2m_muic *) = NULL;
+	int ret;
+	int i;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	platform_set_drvdata(pdev, priv);
+	priv->dev = dev;
+	priv->regmap = pmic_drvdata->regmap_pmic;
+
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize mutex lock\n");
+
+	switch (platform_get_device_id(pdev)->driver_data) {
+	case S2MU005:
+		variant_init = s2mu005_muic_init;
+		variant_cleanup = s2mu005_muic_cleanup;
+		priv->extcon_cable = s2mu005_muic_extcon_cable;
+		priv->irq_data = devm_kmemdup(dev, s2mu005_muic_irq_data,
+					      sizeof(s2mu005_muic_irq_data),
+					      GFP_KERNEL);
+		if (!priv->irq_data)
+			return -ENOMEM;
+		break;
+	default:
+		return dev_err_probe(dev, -ENODEV, "device type not supported by driver\n");
+	}
+
+	priv->extcon = devm_extcon_dev_allocate(dev, priv->extcon_cable);
+	if (IS_ERR(priv->extcon))
+		return dev_err_probe(dev, PTR_ERR(priv->extcon),
+				     "failed to allocate memory for extcon\n");
+
+	ret = devm_extcon_dev_register(dev, priv->extcon);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register extcon device\n");
+
+	for (i = 0; priv->irq_data[i].handler; i++) {
+		ret = platform_get_irq_byname_optional(pdev, priv->irq_data[i].name);
+		if (ret == -ENXIO)
+			continue;
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to get IRQ %s\n",
+					    priv->irq_data[i].name);
+
+		priv->irq_data[i].irq = ret;
+		ret = devm_request_threaded_irq(dev, priv->irq_data[i].irq, NULL,
+						s2m_muic_irq_func, IRQF_ONESHOT,
+						priv->irq_data[i].name, priv);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to request IRQ\n");
+	}
+
+	if (variant_init)
+		ret = variant_init(priv);
+	if (ret) {
+		ret = dev_err_probe(dev, ret, "failed to initialize MUIC\n");
+		if (variant_cleanup)
+			variant_cleanup(priv);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void s2m_muic_remove(struct platform_device *pdev)
+{
+	struct s2m_muic *priv = dev_get_drvdata(&pdev->dev);
+
+	switch (platform_get_device_id(pdev)->driver_data) {
+	case S2MU005:
+		s2mu005_muic_cleanup(priv);
+		break;
+	default:
+		unreachable();
+	}
+}
+
+static const struct platform_device_id s2m_muic_id_table[] = {
+	{ .name = "s2mu005-muic", .driver_data = S2MU005 },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(platform, s2m_muic_id_table);
+
+/*
+ * Device is instantiated through parent MFD device and device matching
+ * is done through platform_device_id.
+ *
+ * However if device's DT node contains proper MUIC compatible and
+ * driver is built as a module, then the *module* matching will be done
+ * through DT aliases. This requires of_device_id table. In the same
+ * time this will not change the actual *device* matching so do not add
+ * .of_match_table.
+ */
+static const struct of_device_id s2m_muic_of_match_table[] = {
+	{ .compatible = "samsung,s2mu005-muic", .data = (void *)S2MU005, },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, s2m_muic_of_match_table);
+
+static struct platform_driver s2m_muic_driver = {
+	.driver = {
+		.name = "s2m-muic",
+	},
+	.probe = s2m_muic_probe,
+	.remove = s2m_muic_remove,
+	.id_table = s2m_muic_id_table,
+};
+module_platform_driver(s2m_muic_driver);
+
+MODULE_DESCRIPTION("Extcon Driver For Samsung S2M Series PMICs");
+MODULE_AUTHOR("Kaustabh Chakraborty <kauschluss@disroot.org>");
+MODULE_LICENSE("GPL");

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-s2m-extcon-5c6ddb13949b

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>

