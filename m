Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947088;
	b=gNdVLvIt62jcX0zTK2BcKyr+BDe7mGO+RGhnUjNv5nubOVOkFtlwnbr2dnTUTmOdW0s+
	 Ka6N0OQKNy4oBOmlDY8ebQ8qdwfSVqEg9phnEsqe2CEKYi0sdKaTgEePyi4Np3QGlYPp7
	 /10cjV75M4Dc6nDOt9NLQEHdMhwSfPvAXbZhjiiAHT0OJfZ/VNSPH2scT1QpRZtk0agv1
	 RbzyfAJafRlrxXvceXKZgWJNZ56wQEb61W/W5GrKGqxMPPQNg+rgdDXxQQIQ6x//pK4IR
	 PPR8IhiRUTgZiG6yuTlAe53SitlPIThVnGLwOXELDWCYtd4GDnIQCyX+ZCKE7V5CqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=C6/E51rjG1HAt63wzRrgAXPbyavsNVNvref0RHPUtYXp+JzfjUDA6Ni261aXrmkUawhq
	 7ulK2ATPQ4uwjtGDlE8dJBHJsh2GV7jJ2KQK6hoGEOK2mz/3gC7RVSzfuTMCAwFGE4rOT
	 vqOrsCsYslqWexpfwodeFm/Cez8rFCM3t3ZXQFVWr8GZx4hgdZKoNLbwrDBeCKOQKEdB/
	 XPTvxSAMhHysgjy8Cc843maYdwFfApfKJi747XPRrqzk8TZREP2CxQNb41sRjITg8NldU
	 4PMtFUt8HhY0lZB8N5AW9r9Bbk/3qWkeFjVHO7PhpXi4m44QY3V6akGO7/RJ+kRw0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbQAJUra;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1866D60A2635
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1866D60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbQAJUra
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso134317f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=bbQAJUraC5MYAcLyW45Rm4HbYbZycbiD165d/HhqUWMXToYooZ+y5b/XoDnr2LnC+5
         zSrOR4Uve4IW834Z64S2rfZS2zmlZEAOf3OnJRauA090AvxRd4l7cGMsLR8amYrHyXs9
         ajc+16cmFl6/8anT9NkGXSxU+kvAT/g1bkCzh4KEcsqmRHzsP8CsmbkGDH21+m+Dxfeu
         bJFDuyl68L5Ju1b3Jv9CGEOaafDawpE7agkn6+hrIwVCuX51FjGgcWOnhbphyVrxAx+W
         QCx9l5zYpTf+5wsOON8OIq/WMkxfzJ2yk611NSi0XpZ9abBRT/iqS5cR1Rh9eqwVKxiN
         6H7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=bEhS1QrhG9Do+OKtJv0QlM/eFpieaFQMxUdmguC6Czo+RfXvgEjSUul+H8JX8TkD0m
         j4dH09m0pQs/eeASQD9lP5De1BH5eXU3TCuNuC9TJVMbmlWiGZ628Z61B/6N4/yv7bN2
         Y5xmfzXjBwISUmji6EuzChkyk6M4C0FGu4vRiA0x/5NHOyLt3TEqj6vV4M84lOAv30FA
         Wt2cFPMkIq5Vm5Vg3zEXKVY27e/xdGJUUl3/KcukDyLHstg/zBCjUkf1Yvi0WLc7iaY2
         6yCyLMaGubhaWHXjJYemyyApaM1pr8OPrhz7O+PO56y3m7ti1CczodIL9ZsTX51cEY/9
         Gk8A==
X-Gm-Message-State: AB4q+uERtEMPQmTxeS5BUVO6t4stce7jk1yuDtGdGRjdmdw8xf2LiiU5
	GAuAoT9Y9dwqDxrGdheXMnqKhWsDDEYD6BEQk+/jReLpCigjG2oX1Joj13Hzyo4z
X-Gm-Gg: AZFdTZeJbWOVTPdrRm6fFb0adBcEDzEscB95WWfYhaOE8skT+lgXWIiyTJGRlY+0WsY
	k+xSUpm/0Vg5Ve0DWhXEZvS5QIsYkafq/vwgx+vRHKpNQ6mlYVifDks/GcvLdFrNdUSfaR6uUNr
	OQnOwna9RrUnjGJuTW4EU+cspZQ1U9LPDwOr5vEHD/t2pnDVzkLS2xKurGBEP9vEzvj0Y9WOmtG
	2qi9F1u+u5Jvp6eKBLDvsfCI/xGhfG4iIo5MrPP/oD7/M1t6MzmcOfyyZlTUzQpGqmGg4aI9C86
	ywxxtcQNIKrwlQvTEm0v2O/q1plLnAWOctXwakf4vhh3CT7IiFNLqpTCDBu4KRiE5rHiEh2x20B
	OE2ntvdDux8O+8oWWn2W2ZEJg9SUO/frODuyDJzwmP5Lm4dKa55g16fwHsEo7rOBtNf5jqdr9H8
	8QrXfOaaClNAp+3yuyuAxW0LYh6Q3uV+Qs5hYwoTNdvBfsuVuQYNeoXi3Ul6Sdb4AF5iVN2cwFi
	I+u0n3THMPceUWmlEx6XtK6O4pFU9bKVq7FsUL7570Fk61ZFliiq/qyq4U03aHVEQwMmIje3SZW
	nscu4uiwnx165Z5mll1egLyAtcMUy3q1zVqoW0iUR7J5JsbM+frHeS6bne6hLNd+3t6TYM3fleC
	S+9ts4yMj66XpIYOQRZjWHT1cKqnPAiAu2emxag1irw==
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr3009608f8f.18.1797947086376;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 14:44:41 +0100
Message-Id: <20261222134443.120120-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

