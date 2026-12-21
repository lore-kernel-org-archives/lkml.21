Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844554;
	b=4xAj6KsMZd6K7XgiwUFeZoWVdJpO5sanvnE0vWTMfhzlCaIdAbOe2bXqO0mjWaD4WyTQ
	 W/+EoZdKeNZzAqcVGofdtpJ6Ox3dIzIh1SUwmdWW9sjKgQahMoAmO5C1mdQinHa+qNcnU
	 z8s8aiUy28FPM/pjvu7+Rr9A5WvmfKqytLygRUbmjff4Lc7idjfAuxFEZADiKnFXzTZX3
	 6TgG1W3NxkNOrZwX0vzoJu3rAOblGOy38qSwVvT2vKPw3Cbxt1Cn41ndMTFw1WPP0WPLI
	 Yrzf5vnOjd8Y3HEM6jFHENbWw+Soa4APMmVCdVZfuGj1oscsdSLhxRlJmEzSh2jl2TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=Mw/DguTbItnmR0GhBFC7/YY9RHakm7r38S/rVviwtZpxfoGAbQ+rcy5sGCVIW9p8TQhf
	 xKkaXKitEJm2P03P9XaBrhu81IyJ7OdYXv1XdlYIwQjIk4d1xKPvvO651M27xto8u2Ubg
	 HvkgI4ukve0dAsfgEPWb0B6nXy4LvqjgIz5Xy1IGq96JB0RaN7zef9bNRM3vUaZLV+dV/
	 JdeINlbVAjOMnqJsQVFpOimcbRjHVpmLMzgAU868+ScgeCOmepGqyPi76/U1MQkA5NTxa
	 T9SbQZwzg9DoeRMTOtqzq3EWgId1eV8BjfGcwDzFE+NFYIYgEFftA9j/cw6xanSbx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IArTLG2X;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBE960A3819
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBE960A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IArTLG2X
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef23c94113so942716f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=IArTLG2XGmHRvXOGEHbjZxPvU2+k4TH/hf993dI6PDIrcXvy4IJFWCTGn3tHZJ04iK
         +wWKnIlL2IIky5JEgaHhOWMUIjiZwmP0US+EMp4Hp+MxaFDe1CxWvMMq1j/QX0W/PlZj
         Q2V4lrffApSdhkphpZ5htOK58NDWnJ99pzp9A4VAmIFoJFvOu2PtrcxCs9Jj4xm0if+5
         y9iDO/Ffu++xa/Etye8UTB85Z3ySruNdNuH0o9CByOf52WEYS5qFQy5vocsHHEuJ6AhF
         QyC+eWYklUYd3wQ7j+9AQ8Tu2n9i11WQttOJVNsINE0DmhbtqULv9AxMdK76EL034aob
         iUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=rj/4/bpJyymNNkNFRTEdlGVQox87eu60F3Q1DnUEW12rPIRyirDbLwCSYRvPM7dpLI
         sFHj2+hG3ydCuBRm653b13tiXpWxOTpDgySpHk++vt+Fptw4oHAqjF3NY93naHvCHzIE
         dsMB6GKruJFivRVFfDOoMLHaAKUI3xhSnjrcP2ZcIIFjhdTNYyY577v/icrZ7PKEjV/U
         ouZdDlXxhyj/rJpzI785pgRDUiKZ3ZWyl7Ssaa0zKJnNdoH6iRY+plYrKUkfWKg310c5
         1ufu6qUlgGF8TBwOnmp7+ql8jxglCoqBdpW8Kn4JOCOwqQxBna5TBZwsmzfuIjdX/nvA
         yItQ==
X-Gm-Message-State: AB4q+uFB5SqaTsYHwvqUucFEgAMorkGAZTLbg7QChe5ci/vUNznlsyOn
	FwsDMMaD1e2ekKCoGIG6TaNh95Lo8ZSjIo2xUtz7KGeO2O2FSapq3HUZ0cSR58nF
X-Gm-Gg: AZFdTZf1R1zyZNns2T4b5OWX9N6A5UZdZFrHTns60bF8qMqABJGONsGAIKOtpupBRQ8
	yiAX0HF5Hv4QLjT72z4wRI6yd2YQAdYNzCTH16oPUno3xRPhQ5wZC4QZ+mtxlw9RoZNuNs67Kix
	bXwKeqAzCVInMMB5oXAQn/y7GkYfdv+G9aPnesn1VybeK+n0Mz+no9730J4zugO6kfLGakq37dd
	Owc2R0gIdfLbvpdko65o2UTdOVIX6aHa67ACn6e4nyvJUgok1dKvSifNYNjwpeGHzlUFIWz28Db
	Kne+WhWB/KAjK/SodAulHhs5mP+m3QkEA3gKA2WFXAwXh7J/U9bs+OP7csEGMhh8aKFCUWveB+K
	schzmIVK7wLoyyLcO8Vu2qjiMfchPX2l+OttDhzgFi/ozzmdRZDF1qjNJO+bnNggCBFQz0OGAiq
	sCa11HCuALHcU2KYfsRr9OtFygoKWC6fen5+YvCzqDx2Rs7XMCubutDiI/Jev7JM3E8DruS8SaM
	Bi9JVCGFbE068/Pmoi26k/4ZfycYB9JeCVopR6jBcL3ijCIjH/rwBxf1IUtxr1FJu8FkKnsqshK
	tDzQcta+MChBYYZIUOtOBzklXu4vMlnfPnDt790QY4i6wWNIu405fiHFf1eblTmIl18UlmVm8D/
	ahwOOVzKmWDmihYQI4kfboYqKPy7bRjJ+lFS1NhjS8w==
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr15032258f8f.21.1797844552843;
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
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
Subject: [PATCH v10 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 10:15:47 +0100
Message-Id: <20261221091549.17221-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

