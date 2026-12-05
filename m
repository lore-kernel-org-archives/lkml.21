Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796507317;
	b=YHyihcEZoex4CWt7wNplQqcmV0L4Bxw5w3vY0LXONM5e9FoLYoVnA9STJtr+tqIZZk5x
	 5AC6vnhga4wsLD2LhV+6pnXPHNl7w1fih/Pvp8HxdEEYEHCHSh3Ks/yKQ4Q3qcxspWmDa
	 wmu6rrm8twYR8twL5gtvl+rtIyd1mzc5F0fDVBiuCNXXIq3joqgY9SW4F80WQRKdJZ8pH
	 A9ventthMTNL4qLo33ybuIBGGQa0e21JyX1OGA0HNXGPAikVNuO6IfjQgiPY1lZwtUj0e
	 edKI5BprbUhY782nYEA85+3JTVwaZiXUp94XXGsErJ/E/zhCFCbMWxV71ag5yBW5vwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=;
	b=adUKl+MpyFed0LPu5ub5DyO/iIZQRD3HXUoXJ1vKKwMCuz41WMVytirTPzcdmX9JnP9k
	 1byi+Jjs/CuFjkmErO6hns1z2O+h5PWI6lP135dCC7gtBDxHK/x5HCkGRigCi/dsB2OWY
	 5NIjPoVvetNaFTsK16av9+0baFBq8psTRvMoeNH/YgMGVHZE8FlX9UILn+ovkE+IS6uYT
	 0MiWt8AZ+DSe3rIyh7fz+VeC000TcUXTPnaVd+6X1kNPSq99zXdZk7wvEKG3gCrWs7QMc
	 5k7/RBnIJM22XzRT82i9gQAAhY5VkNDrRYuJxGaQdvf/j5+tK2uB3rXb/zw5qaTlH4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbw11c8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A0606A31F;
	Sat,  5 Dec 2026 21:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbw11c8Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796507317;
	b=T2lN8vT3EzjgboOisexsyu+p7ZU0PGEWSnSKJqJO2acSsCMtdBT0OpGno3Z4DHULsKFq
	 WC61t+pUtYL7xL34LUiMK9NMR/iZerWLIj9rQxUhY5VOirbrKIi5NjNMX8SsR/yDIi4U+
	 KyR/EX7lhSHWTPiXw3ggGJCBHiS3r8XPFCxVamhq0XsSCckSIqH4CaX8VOO7vgz8bdazK
	 cwI4csj/8fmsn/m7E2lPIt5PArvDihmjagcdNrVNewC4JQpWZCNMy2eZnbX9xq7hMaqIE
	 qMUQjvGtpZ8x8BqRR8/qC2mnPKgUChTe3OA+pyDsMrAEjUmABIgFfxuS6SXDRW9Qsxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=;
	b=BgR7Rc9HBkonXnpx91Sfj7ZBlwrANyTRZv/wcN5/1hmLfZRurB9TJsoBuXlbSSQ+vWWu
	 6aD7rU2P4iBOo/5AgVbhLdVJ7ac+lzSZX9F4pvHPLyNbVWC3eRxnuMRdKZo7BF4Z6qSqZ
	 fxVFn8muIAaoyD796eHlnPzEyGqg18QU+G/85onfQqIVCPVmn/5lydRUyYa0VTyCBRACu
	 FUPAAx85FSnK7OUP1JJbK1P5x8AlEY8JBN5T6H3TGXL91d6f1YGF4jw9Jl+Yx3vQgkBS8
	 BOZyuYigJiyNQUMioTeXsQbfSUYOCJEJQYjgK8sY/O8XC6Wr/dsKDnl4TVMWj9J6Hfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 932AA1F00936;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507317;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gbw11c8YYy/GFGxMUVEPIqSyqHpdR8H51xnRH4QT4G0ykbNEeHHcNtI9fIfOd1qAh
	 zjBE/dK8xGS1BbGYHTMDOKu+oatsehcDOjS4bt+yMvuPh/2v4Kg+0WoJBcyD27CL1l
	 XO6qGyF+yG3ELp55mYPrdzLtJHnKdTeFoSBCmtSu1JtYCZQi4DT3c593LWpOSzF47c
	 93zLAE1QcuKYbTcgEtx+VifnGwLX6HWreHXLfCBBNNE9IirPGgKn0sFlA3U1m5qjqT
	 dqvs/WYnM3flegxCGcx+SgANqBMsdYLAXS35Hequ+XrET5yQRMzy1MTmHHnmipIr18
	 eKn11CTdCx5fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F40E504C2;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
From: Sylvain LE FLOCH via B4 Relay <devnull+vantom.protonmail.ch@kernel.org>
Date: Sat, 05 Dec 2026 22:45:34 +0100
Subject: [PATCH 1/2] arm64: dts: rockchip: Enable PCIe for the M.2 slot on
 NanoPi Zero2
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
Message-Id: <20261205-zero2-dts-v1-1-eb08c4eb5ab3@protonmail.ch>
References: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
In-Reply-To: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Sylvain LE FLOCH <vantom@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507315; l=1592;
 i=vantom@protonmail.ch; s=20261205; h=from:subject:message-id;
 bh=K6J8fs9x+pIe7kRyTz5GwPQlQsbxH1SMGSKMVrKy2Cw=;
 b=4ondFVEHYvFBKQrmy3F41ZVEZbJcpbQ250RH5A+6k2dGTaTAGkwklSskv4KXAKe3cDqPzJuF7
 1qoHmSV8Dg3B27sJuK9h2P//Lfcr3qk0VPdow+GYacDBUjAKrrPlREK
X-Developer-Key: i=vantom@protonmail.ch; a=ed25519;
 pk=ORBr5XNfveJmgl+kBwhJe88MWmutg2SXHQM+1fWxdMk=
X-Endpoint-Received: by B4 Relay for vantom@protonmail.ch/20261205 with
 auth_id=1756
X-Original-From: Sylvain LE FLOCH <vantom@protonmail.ch>
Reply-To: vantom@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Sylvain LE FLOCH <vantom@protonmail.ch>

The NanoPi Zero2 has an M.2 Key-E 2230 slot for Wi-Fi/Bluetooth cards,
wired to the RK3528's PCIe 2.1 x1 controller through the combo PHY, on
the PCIe pins of mux 1: CLKREQ# GPIO1_A0, WAKE# GPIO1_A1 and PERST#
GPIO1_A2.

Enable the combo PHY and the PCIe controller with the pciem1_pins group,
PERST# driven as a GPIO, and the slot powered from vcc_3v3, as on the
Radxa E20C, which uses the same pins.

Tested on two boards: with an empty slot, the controller probes and
reports that no device is found; with a Realtek RTL8822CE card, the link
comes up at 2.5 GT/s x1, the card's limit, and rtw88_8822ce brings up
its Wi-Fi.

Signed-off-by: Sylvain LE FLOCH <vantom@protonmail.ch>
---
 arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
index 05ae03622e85..2e43f1f4c2f3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
@@ -45,12 +45,24 @@ usb2_host_5v: regulator-5v0-usb2-host {
 	};
 };
 
+&combphy {
+	status = "okay";
+};
+
 &led1 {
 	default-state = "on";
 	function = LED_FUNCTION_STATUS;
 	linux,default-trigger = "default-on";
 };
 
+&pcie {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pciem1_pins>;
+	reset-gpios = <&gpio1 RK_PA2 GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply = <&vcc_3v3>;
+	status = "okay";
+};
+
 &pinctrl {
 	usb {
 		usb20_host1_pwren: usb20-host1-pwren {

-- 
2.53.0


