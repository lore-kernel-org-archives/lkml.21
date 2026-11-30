Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004573;
	b=V9hWdBGtn+HKzC9mkK5Yj5XEB6QjbQv0Sd9YtB2d9uaduZVRnDkDOrvimRaQdAfVpK8Q
	 xVlGVzmiZ6hPznBxFCE0SYt57rBfYXAhjiEwKLfFB6viRQXQLQTir5l4wsPqGzGjnHXQR
	 J4BGHIhzgP3DEH8FRFfLEMb5YZKiIdsBxbCoq+woqN99ySve5IJJcjNbQZEM1wjACJHIS
	 incMCmZMb20y46rGjXmwIL1+dFB7WlKIZ6V9hFBG8pWozDgfLkeeYnURlG71LNPkn2dTh
	 QeKfwi6yK4PbuW6bqyXaXEa2eS92Nse7HoNTsVmUAUKJ+U3lXZF2f9Ip9Rc/6sRbKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004573;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tWoZRflpl9lCtpUtyGiviF9nYfuPgBZhpG+TqAT3dMo=;
	b=4ziEfnCqPAyDqYqU3mAWKEdrhkYGcyTWUCkLV0eiBnTsLdoh/mI+XAKcnXiXtUOMgNb+
	 at9DHt1nSLtky+Ssblcv991abmNpBYjVDSB0PSWWC758/s0/+EbnJl5DtPNJODvhqxm8T
	 hsGYrhJ9HFoSqlPl4LFP/U/GIjyLFMcVoH+gKwaTNmdMQk59ewZfruNjm0q81Ck3vhEKM
	 tJVmQvNTooSg4aWS7UvPoU0+HwyK44U3KejhAXGFhdCx5PSIHUdHBkDy1JlrQ3CHbI9sj
	 qSRiNgK1+QC7gt6JrUQ/7Mht+v5J+/lS1+AJs7XhEo4NXzOSBinYa+yIdSICWn0hT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=yWL6Q19v;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B72606A32D;
	Mon, 30 Nov 2026 02:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=yWL6Q19v
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 9033244BB3;
	Mon, 30 Nov 2026 13:09:24 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004564;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tWoZRflpl9lCtpUtyGiviF9nYfuPgBZhpG+TqAT3dMo=;
	b=yWL6Q19vKcvoHsMvfA0+Ocaal1jvpoPUadvWK22Ph5EBtB9KBKozPvRXwhbY/sQnAU8t13
	ATOmijIY0W4DJcU8l/zN5AZwRslttzs8ROvCefp9rVPl6mJsl4ejwvwSsTKfNfiySjaMJL
	eCAlspSMEaGDoU2yFZcuBIDXz1Bc0r71M7xXKSDUSSV+LL+I9ua2Gr7w4bkUwSdEQHAUZ3
	n2qGUxVARpZF1d0hRhnifR+sqgsoHMWEQ7M0qJ1Fu84VYAtF7p3UkNCkRV0herdjRXfliM
	zo+JmdhdnlHA0wibEQDdV9Er4mff26c7KcKl8PjC6JkQcQFpgC5kSIzHZ0IgWw==
X-GPT-Reason: legitimate; the email is a technical patch submission
	(RFC PATCH) consistent with the personal mailbox of alastair@d-silva.org,
	the sender From domain matches the recipient's organization (d-silva.org),
	and the content is a specific technical instruction regarding
	a "Cubie A7A" hardware configuration with no marketing, phishing,
	or scam indicators.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 12/13] arm64: dts: allwinner: cubie-a7a: Enable HDMI output
Date: Mon, 30 Nov 2026 13:07:57 +1100
Message-ID: <20261130020758.3593663-13-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Enable the DW-HDMI controller on the Radxa Cubie A7A. Add the HDMI Type-A
connector node and connect reg_cldo2 as the HDMI 1.8V supply.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..eff71aa824be 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -22,6 +22,17 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -103,6 +114,21 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&de {
+	status = "okay";
+};
+
+&hdmi {
+	hvcc-supply = <&reg_cldo2>;
+	status = "okay";
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
 &i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c0_pg_pins>;
-- 
2.53.0

