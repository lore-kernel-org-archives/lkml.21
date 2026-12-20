Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808394;
	b=oikQD5Vp2PitTUa36PkL/aM58cMdYT430mbq/rxLzmFUDE4UCsRjwc07qsv8LSz2+Ljx
	 CU4rDlsJY0fQvfj4FuIdJxQVDlgTDJ+RYOnsRDuLR2By0wI4FD7hoLXDh1RCRABJqVkyB
	 N/NBynCsAHPa5d1/6niPOWGifP063c63Hjcl2shP8Oo7rwirJsTA/WI0NfptpJRO8Bxxh
	 t1RRZ3ajkCjDDJKN91k0Um2GUxpyvxP7+uqbC4inTClzalY/ckkMlpGv0Rcx2AtG6kngO
	 pOXxRw0O4R5botzixGnBNBfNgTEBn3sIkkpiHz0B10ox4NtBeWNqCc/1JqAW7sJY3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=F9bRj9VPkGJkVhjEIcXmFkbrzoa3VTd+/RUZglunM1UwSrXscxvSvU2YhKe22KLbERQl
	 DmdvFXPC5pVfPTnKQ6SiITtrSN8ZDkApr8ggCgy9wUoBc04Sir6eGSFBYswO8gzoLZxUx
	 lw26J4uKM5vdKMVk+v7KS8StQ6XPjuoM+odrg1602nxUwIEajfoP5q0k4nZvdkUMqBM8C
	 dfXIOalajtBOuAm5rqtKfufYYO/11DXQoJGV1+zoXmY5uMtLq9jYTVXJgfu0ENJ6SoXbS
	 +aawkLce2ZQI69UUgYW/q06fzqQ7T2BB5Uwf4u/+fSOyVkbRp4Y9g8Mtys4PBVyXZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPN0HLce;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B48606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B48606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPN0HLce
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2136761f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808392; x=1798413192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=gPN0HLceZg1oAGRmEVsCnivMGOflBcCXv/af/1zciOdcF5cyPAFjELQDsgssEH26cx
         fDIY+bvLLSMkgU4f4Yj1Jdsno12rcUQB16C9bz41mU7sdZr19Thu9wz4lkDWP0qP9DVg
         xSSDLzDFnVyzxax6m8SA8HyMlvp6NXRGZB3jvPk3TPs1vX90n8A9fZBhFuPPnIv77Mgf
         rG3DAFvhBMa6jgn2mAmY5CgeAZd4eEi7LjYMYz0BvByi0/3rkBeOVH6SSLcDKX5z+hkM
         MHV8UIhvCTUj2M3/bkbrwLf8UeG2BT+beE9XHzFKJF3LiRwILW6/vKpCwkRCjXxMH00H
         9dvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808392; x=1798413192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=ycF0tfDcujFbM2/D8S87qiQqQ9v4z7QOBZH4u/OS1R24QkWY86R4n2avPez/nY+Xxn
         AzaIMgVvbk6yWzI44T6yW4Rj4tFwIqlXqYrJXPKtJr3SQzpEGt0boBrR8fhQ3CteaNfK
         66WiSlHCQbzfawz3oskQWePmFdcIHmUWRx1Kg2HoTYS+lgLVr0bS4qEB185kLQGN2fqe
         +NY4W3X8QpH/FlpItNMAteBeE+JuBep1OPAlcCkP+9RUktKc1f6odB18BXIN53PkEnQ4
         oMZtysEB9k1a2SaUaOfKZ0aJf6hCS1Zf7S84kh+L21VzSLvONKymj7lrN9I63ybCZ12h
         rU1g==
X-Gm-Message-State: AB4q+uHVXHRc89bQjYFDtvLuCPzIvu916XKCWr5IQMiMZ7f+fpLzJK6O
	TCqUTMH1FDeoD25QE7JpW+66O3JroxLTk2THaIdHzYWdhli+p6iLurEdgdbb26Lk
X-Gm-Gg: AZFdTZeiyCxF97r62fZCUzx3E8w5C3FqIBoM2UUYCzjQXP3Vkg0RDueFa+58KIxUzRR
	P1GKqKQqgtnPtoEFCNVFr/VfXqqJ5yHnU2v/BsL+HsNH44rTPx1F9swMvWF3FHvEGBadmmuy2IT
	HRyDwjvEluiEVkzdlHT8XxVBCYFxpEdwykt/4CGr3oVSPRpebU1CblABVwTybQjZuIw5fuP6dtC
	rqDpYJDpkvm2UhskDrjyK7wH6SCaOrgS9GZa1VyvJH5Wspo/1Nd3klakucEkhKR/HKSBZZbrDsI
	a5KFtw/3Z0S+kYk+Wfgq9XhNCQJMh+tup5bihJGpj3mt8NvUKLIKQisqtJ2/G7IV7yGdacG0WtQ
	01EYCCK2TkpAM18cUGpxpDS4oi0my8xebcHxVA6X/emrpjlOtoASZE8Z1gVXqp06t1cYrv6TFuz
	TQi8yKaU/PulQwRWgiVJBZJzIXVzPRHwqGTF0GHlMED66IxPN8oUGm+SdKwbBp5TEkERyuHBea3
	20s1tFQ4EmQAsFZqBsyYVzcNHGehjaBhGpmOXpTpZ6L5tfopEYvthcg7wyqma4+QeTGcUm/gwf3
	k0f3XAOR4WzUUjIcpzBN7TwC+rQ9jyh5aQm/qpLreZseC5SvspqZI1bzBt5gVxo/mscCnVP8I2p
	vDfcZjQDrxeBZx2MjUFXvZ1uG
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr1460498f8f.29.1797808391974;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 00:12:58 +0100
Message-Id: <20261220231308.40951-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

