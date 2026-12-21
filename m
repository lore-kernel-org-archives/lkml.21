Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854240;
	b=lDIlYwNxHcoTiz2KImVEszatMIyuzYQ64CSHj71qzJQVwpvHk+ADJLuPDUcnFUGREaCG
	 sto2WFwiXV1kuSqXOdp3BmcH4ygn2+r4TCBAF7cscj5kouV3NV+JI8AnvKTor0xpeKRlz
	 ekzgpQ4glK70FVxshgH94mVOfuqUr4R7EYNBjNR2+5PSAj6a0R+ru82mALySw1lnmfJRa
	 +LdAEv5IjpptTY57q53R6EaDbKTzUPQZKwrDwjCxd6MTEJ8RSHYoEFVx1NvKRhVh+KrWs
	 ruMf5mS7bNH2CDrTpbzUeCCER7HkZAtJSd6IzUS14WA7mkrjZglf+A4MEQW1Ujo4UiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=Z1R9hOqJiLB7/V/U0ZKpyBk8iYlmp38Wyqtcgvj31QQ12avQe+pFzCGAqeMV9qRC+tK1
	 QdMP0sEB1/AeolYoY3w1lrRpnt0QaSJDE5llWt5drfLu36IRERZHmSwzG7dUIT9yVIVQE
	 wdsUs0QKwAw1ZDnZ4ASm+z0b133ZzDuXyOt3eFpTyntgkYrkpQEV2py1NI01L9Gg+cLP5
	 TeE5BGCBbPD9hNJdiW6uS6JTDoJa/2dProbOGOtE0w2uatA8694QCdxmlX7OHlHiqrSd+
	 IDf/jh10QmpkA/fAtJ+jRbD8avCBNk787dhP8C5+JrVIygeGC322mGcSQJB32Sn0AXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1EKlZOc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F4606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2F4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1EKlZOc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29198255e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=s1EKlZOc4uTwYBXXYQV29iR+kJ4eEiu/Q2UTMWLilC+oH7XSzFjVujuvAgJDUFkz9d
         D7naLqpiFNNQxQdiZgDeZeaaXTjW3Ewqy2/Hbf1i1TkGaH1Dg86ETqPvUlpVQkOeNSh0
         S7mzTW4gBwSZrWC7u0IzEb/3vfraWapgl5N/nEX4QRxxEUp/dllirwSzKdJIsufBCNEX
         LYaWvCqslA2dULDTfAbBTS5u+yEcDJDyA3M0ILrtvok/tzLUa4Vn+qVLEnOkGKPixjUP
         JJpj0j8o1lNAc15QDtFkrmRKlh+Ux14Dv/gDcNCoZe+7mhwfQGjq2u+/PpZNEa8hGA+b
         Mlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=uQsTw8LVifEw8M5XMNKxRWdMpDtKDVw5FhC7LMhawIYiCkd8cCmCb3o7VB3pJYUNmJ
         16g26QYgm8klz6N0EZ8doL8dfGa9jnvWI380q8Nw9Y9ZVZ1T9wfbbPbMDPXVqtMo+T4j
         fPk4Y+mQOxo+cotDbYJe6U+1yYvkOxAKcch9cKb3MQSYn1yeiV9oA3TYjOgt23ojiX39
         DQ/5tzLdSfU9ZzXuOMnUh2k0Kite4Sen5Q0ksBJtINGIjTMNCnDzMW4Gr4XmixOukxxM
         7FPfemxifC3Q5FoFuIteodWHpdqA69gotvMLU5kTJ18SiofTgSYJadi43YJQQmMiwONy
         NfrQ==
X-Gm-Message-State: AB4q+uFwB9sqNimER6YwZhovqT1dlQJ9FToFsb9wJsDRGb3m7OkDtg3D
	laZwUklQ/K8EX9/lzan8v8HBv3hPux+IFDe5TbNutkiOP2ioOaGKexcStwm1O5sE
X-Gm-Gg: AZFdTZfl1LoarBxBw/68Qu+u2MUDT1xAlIagXtZ6QOebly7dUxnIVWV+rZP6bNf8BX0
	ez1O7Mb/LUcdKU/P8BXOutDy4Sc2rMAueUFwCSMzNy+3psda59zzuX+A45G0pSJXRAI2hH4S8dV
	lY/vuSm2kpSfTsXcvion67shYNbaRFntpIUnn8c6D4gJ/dE4+Wvq7HzcyCM+yn5Lbfiaa+EWgJS
	OBILQ3PcK82hjNxq1s3LuE/vSal84YQQyakPn6yhInQunj4Z6deegzf83pv/CDMfxsUdjmygIiA
	76xpnTFfJ4MmsvP8Uuo8gMFhom84Se3giNE1h+cq1FMk4/qQ/J0jn+NF2xA2axtQNUvZg6wp8OL
	W6P3gmaEgENVLxsxIFE0a+wgvlKrOdw2uT92TY2zFvVqjAaavouuU4AyncyzuYzOTJKtBDmkzMq
	OuCbMtQ3AZKQ3LuO3Dle59mPT7SKmLz6NUBdbJSx0Vt396rZIJCybbW+ggkUpk6riXHWL6EZfaI
	XGTbNsO9/ioWInQyvy7CKZ9Y1YYrSaBFoAVOBUFkk+uQ56UC4sdrH9FM00cZ6RcMu/0Qfn2VtCU
	HLDg/Iqgc3pHj1W7U9WesUc1eR9TmjW6Bq5WGN6jz+VPrFzXBw00ZJ/KqvlEmq4IBbQLfyd+hBI
	+fuqN54fekSaPE+9HgilY3Rd+NwyiJYtw2yvT1M2O+g==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr111113035e9.7.1797854238419;
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 12:57:12 +0100
Message-Id: <20261221115714.99826-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

