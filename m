Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942839;
	b=xed1DDfzjjorjM8B0mMAzDWeJPdj31Rn9szwHJJtZJczUHpeu2ojyrFK7Y4UwSwTpcy6
	 Jb9HjJByepP+MFKOQ9wOvqJ/5/sCeC2NzAVyI8Q6igiyPFyIadVlohtuCQBTKuKYuLvlQ
	 WMqbcOu1k1HgDPKoGb8D4bf9GKA7Dd4TEkMMXX8nLXGcvOrwBNxC5zllbZaar+rJoRC5k
	 ED42UEJO9nXUyWasZyyf/jV2OWQj0AI55Vlru+LD6J+pjdyBOM7rS6zJzmCQSe4afni/u
	 89388XQbxzidClpq/BOfY3cjqa4H/yLiwJ6M4iPbo1CdIvxgwSJuxRBtNuo3jVlGyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=40884/ofa189gJLzlJh7CbOT4Udm/4zqG+BA8O52dXHZID6QBML+jEf/oQlxtXgvQlNW
	 8cgLN4NBpZx2QcxIucx9dvdhBn2eVTnyWjbVXCNQrY3xxGaIgU6nFRjIcextOfDz4pqym
	 yGYfttzm45Bq+yy8hKuFsb9bB481EkiSpjezB6g8gOaXYuDq7N0AwyAd3KVaXT2NgM3bC
	 sHPzS8SflFi8bx0oBdM/XBSecyF32E+NKyy6E5yU2acUOVwiVsLsddxyKa63zrIsE4pNJ
	 SOzBEsm69DRb23rsQ3yLnIqSNZZnZv6jVQUHbASCiO+vEvj8XgYEV5J2oxVcrjJ34EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnT6xXq4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35FA60A3809
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35FA60A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnT6xXq4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6900295e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=OnT6xXq4RjO1Ln0oWXuCeU8+Di9DmDgSzSR2nor7mdiqJuF63XxrG+CEKI6O0OMCP7
         DShABYCg7W74jtbC3A+dnIP3YuJsvYxi/anzmbj3tMn1RgI+9kOusvum82RnwBb7dgYB
         TJo/TP3v/FXiTXS3OSui9OG+WUHFyABzpGorBxKYCTV7xivUtXdVh7TBIsZ5HHnCh5O4
         xWussvRASKnrHvlat6EeSP+7Flbr8Qiilli5SgiQC/85mVYirfBR2pHyWiAxf9Lyrj0J
         B6/77j0KYTK1XmJFMjhFam+B2SqeEdY5xJkM0PE0G9v2BlAZ8xEGjk1f2mrRmz1Ni4LN
         NAWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=s4vSjF9M8cENvGrdUGqMofR+sqgEqw9Hpjq5gJbt6e29lW57yleDUGL6ZbD/yvdJEu
         Vuz1dQUuji2t/sw8FlUFCJJg87yhtro2cdriKGezYPC7oxLZBotvxqziAdj0sQoxYrIJ
         D/jx+9BjbzCySQmDBC8aA+g2Q4cBgBXCuqsY6pAOsFSwCjZzF3Slups/pNtwcezuRdlw
         rBCWOH0+0CoQGjuaqZ7KIkIj4my4evuxcMxR+Zv92gHq/wNCzugqN9dX2uUNpGTz0dMO
         3EEMCzgTjG+drtSDU40HgXrBXq4EmmGDk4j5+taRJXf50+3uZY/vhm4bLxKlS2h0USxZ
         tZNw==
X-Gm-Message-State: AB4q+uEPaRmzP+plcH5GhvTlHGdw7MeMfdKlqkSJ+L88IQ2KHZd8Itv2
	XIpH7PUYnHiAb7u67DixYG+2QnbVGN1fkiwUPMzscCJ1RzRZcrpiiXpmPUYap+cv
X-Gm-Gg: AZFdTZfUS/CkYdqCcxE8sFzHWOYsd8mWpLsgeG0WgQ6e1oD+JR52kY9rgaifqZEJtxf
	B9IJ5xTtKdzxsgKECInZfYwedjcJTfKhRwloUHPer0IXNX8qmpTaiJQFwQO1ueVnlGP64404XtX
	9JvWxkyuYyPUptoVi/IFt4YlWLzYvk9nodx6GdPIkH2s44C+Y3tDZ3AQLfRcEiS4HGmL71Af+L3
	rrw3sHM//pGm6Q8reb5/OyLDCfCeXgPOKp19Z4GoiyGYzsB7oQMm/t67oGgJ/mbnGSjWn4SqKE9
	s6c3BwmUAFubZ3CDVBPFsBwrogXX82TsEoQTfIoD2JUOPtjKD0uNDeE2eBDFzBHWr/gkF6fGTOg
	qx9QwSPvbUKNuinp+STrZ+kGGN4TU7TKjAZhVYhkClKir0USXT8hqfJ++x6HqnWgMJemMxQRtiG
	FQ3BORIwyn4qpB9cR5Gquxu9kMJECW2f8E305tUhThkabhwAOEP1LT4+968Cg97VJEqzDZdu5Ha
	9okWxRykABhLqHsYt28/JEqp1WA1bxnsf5/LT40LQzW4VddmRs43OFH1x0cEZAQ0PAAgGuYxjv6
	1aPF2fNzSpTUVE9CIu0fq8pVk4XYfd4oCbieNa0AFURrXBWW5Q7GM0SFoOGECqfinoPpuuNGN8h
	gds92OpdLU80ycGCXn46O
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr30428095e9.30.1797942837207;
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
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
Subject: [PATCH v12 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 13:33:52 +0100
Message-Id: <20261222123354.89289-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

