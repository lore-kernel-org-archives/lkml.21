Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022566;
	b=iwtlPDuaKJGqx1Y5HyoT8kkgnrg+6jTuSgBm0sAI2/MwnXYNZ4CYtAW8drClGrkcdis4
	 QEN6bNv9hJSFM46Pq9KYM7XzsjYHjoLWtyimAq6B+of4ktiYKOkWbWBIAkKIaPvn6V3VA
	 dvFbR6og5sC/Jc+i24KiqVbscDTCsIMXkI2qp7IpOxgdKh8kL9vn8C8jXIB/QSdUl8ORG
	 d6UmUoxlnTcEzBoUONJiBtUdVF2Or1JwQ8lnI74+9m/8v8TLtuvgcDCsZMEpeshh5ur93
	 QH/y+agxYP5psnwfhLVrxCJlAv13LcbntlaOF13MHQCYV4FID6RH7XW2XpLErMlMr9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022566;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WQe30PD4FhDfSHO3e6m9i1MU/WJn6hAC+wCAt3q9Go=;
	b=oHV+P8YTu6yftFtifOwC5CzMkMSVYayDGYMoboVqJZTea0KyWGV8eLa4s6J6ZXehYPvh
	 YwgrOk5rwD4EPOw2hCguV6T5z3TcNgeHrew5P2GmA6+27oCE5/PhtBtz74MlIPticaHxb
	 eWhd+TZZDvj9lTP1xUURQqE2FX764ZE8AgO7Upd+zG9Jia/b3UiaajByFL7uA2xT33JEn
	 KOiBmhA/A2LURo2FnncCozisRdJbmNwd+V1aeSB3KwnoX+ynsUHePNuDZa1aKvwlUJUeU
	 NfrH1lPuluClOVk07EW9Olc+AyrLd4u0eszdyu83JYS925IshvggXwiwSOIYcwTR8cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MA/9okrL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF3B606A31C;
	Mon, 30 Nov 2026 07:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA/9okrL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796022565;
	b=wk3jRCaAzpBBcEMJKJRgvNKnm1+GypP7AWaD6cg0cnNT+FiMQ/yzfyj6pYRp+nMuNIP+
	 7NXk064MoN6mwVdSzP6lvwM2C/PYjfYuDukHUkDTTxfX+RBFfqB+KhiHO97B/m+4Rn+N8
	 XNtQ3D0QMOjuAJknH2SWSDUeeeUbTXuTaeGUlipu0oSKkv4D73+aSx2jmy5E5yK5PR7LN
	 f0d35GvIdywpdwBG/B42hAmoO3C9X/sDb2yPuahh1elWTP5NsW19FJjdHgIm09083iGAi
	 adZG5C4KZKRjDBoIOob0mqwQIWUfQLlNIsSFD90CQdiQX7cLuSGWpOXAMncjuLv1vDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022565;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WQe30PD4FhDfSHO3e6m9i1MU/WJn6hAC+wCAt3q9Go=;
	b=Hmn4Z3s/DgHM0STti63lSRI98fHqEvIoUAsYHEhBaMnFuYfl2VPQnH36rbmE6jIvl00j
	 lXseOQFRrNtd/jPSbICYmMO+hNLQARczcKU3MFwVESNNimdibbNugawBlxG3wtyCvfJr8
	 PZp3Z36K1oQgVVYyL5UtEHwxKXPeybKOLwShzL8eyh11wJTlBveghvoJDXE0C8Y4DtnxC
	 9LLBjJak0/pBO07j9AmDBLETT5kzxJhPrsG+3lXQ9Alngku3R8yg6seSr37emX3c39p65
	 od0XAkC2YPxGiZ62tA82ToMIG8NQ0okfunHOMvt7LxgIMNrW6ZalPwmdprmGj06wK+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D82D71F00899;
	Mon, 30 Nov 2026 07:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022565;
	bh=2WQe30PD4FhDfSHO3e6m9i1MU/WJn6hAC+wCAt3q9Go=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MA/9okrLz4W8aJQnzOvjaud1OsXzL7Ydt/NVO6j2epJMpwmHwCCg9uRWWvAhGcU3D
	 3yHlnrA9Bns4SJWhqO5gmglbpB2nkgHBwx0erkXAE3cQX8m0WmpIiMavkto6gRnPSZ
	 Loi3FmuHzFT99b3hnQpEQteq+rApOPCJKl6QNDAN02Cue95QZagG+PM9MAXLwzZL0J
	 soxY1tEk5S7xnZDIn+aL3T9hvaoBoNR6paID4bXxtdjwY9CsPRZlyt042PgVyYU4/H
	 6UQTY97ZOOuqEa3gZR5B0q1kJh+r5wa0BeO87D8o8/AV0e1HcrXDhhfQiNw4C738n6
	 j9iAE9amy4+3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36F924E702;
	Mon, 30 Nov 2026 07:09:16 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 30 Nov 2026 07:09:12 +0000
Subject: [PATCH] arm64: dts: amlogic: a9: Add power domain controller node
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
Message-Id: <20261130-a9-pm-dts-v1-1-3ba98d179174@amlogic.com>
X-B4-Tracking: v=1; b=H4sIABchDWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3URL3YJc3ZSSYl1DC+NkoEiKuXFikhJQfUFRalpmBdis6NjaWgB
 XbToPWwAAAA==
X-Change-ID: 20261130-a9-pm-dts-183c130d73ab
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022554; l=1562;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=DHLAUPC3CREGDlG36Z6qWzctUUwjjZtkG2ijRUWwGj8=;
 b=wjtLkVFMKhu6G4r8cZyLpVX6Vsuo5eklEFeMQQmvioCCnMuboO41Vfc/WczbTozCMADau5KRy
 b9hPsuqh/yqARVSw118LVvtQ5n0+H/pNZtKM0kgNqOP8cWKO7+dk3wU
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add power domain controller node for Amlogic A9 SoC.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
This is the DTS patch from the previously submitted series.
https://lore.kernel.org/all/20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com/
the driver and DT bindings have already been merged,
I am submitting this patch separately. This is a resend with
no changes to the original patch.
---
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
index 91f4cf319b0d..78ecf139b5c2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/power/amlogic,a9-pwrc.h>
 
 / {
 	interrupt-parent = <&gic>;
@@ -72,6 +73,15 @@ cpu7: cpu@700 {
 		};
 	};
 
+	sm: secure-monitor {
+		compatible = "amlogic,meson-gxbb-sm";
+
+		pwrc: power-controller {
+			compatible = "amlogic,a9-pwrc";
+			#power-domain-cells = <1>;
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,

---
base-commit: 807a34cf91c1d91f2beb3cacef9eaa98bd56d172
change-id: 20261130-a9-pm-dts-183c130d73ab

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


