Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125010;
	b=MedtR6ETuuzsddqZjO0aLxFsKZhnIlU4pTlY+Ic8hXPAN8v7hexAURbhn4g6DdDtDKIO
	 nNoZpHaOsokChJ3SlrDp2SV3r9mkMDOKpj1ADJTJmFNWvRK8QK9GSaJFZQpU/OITpLcwi
	 LDSAFvda3Wy1AMnbpGjt2kEa82uWUDILJF6XquM9MBnoKZbTQBXRaZ0/Q4Aq5ezA8ntds
	 Qy75RNe0q8HtFoy45DOS8NuQpUNgv6fdOSK97yPfUklLxtMkWPvCzecn5AmSAuLO4iJu0
	 sKW9hX6El76/aZy/VFt3mDxoyJS75yBI/Y3te8WXr7sWrN5wLcvQZIdzrRn3kQGz5FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=heyIUr9FLFzbjp73M5R6njffk8CWCSXwGZr+ABmbHJE=;
	b=JGgtBwFiD9MTRKf5EZ8zCuuSacORfW/CYOvoEecvc76/E/dbZYT9eUm8Bjm2TdFcoROJ
	 KMCQ5e1F76lbjYZPctqR/0owXVog2km1meQvH0gJDpXzH8ofdyBm4zEWxi6ibgca++Ex3
	 xkzxEDMFknQu6G+2IgRnGBjNYhP9SuOcEgGQXC/ACZ+H5HQs2Vb2oYeY3/e8fIg1f5xlP
	 uIPSu9+uaap1n1eiZU+LZ6l2S4FwmlCjKhUTchQLt8xyc2t3M6ATMXwBzLArYC0E3ZvDN
	 yyREclkIdOOEvasDxl2857PwiU3GPpak8ssEycvojoeinn4N6z3xIAJ4mB7lJWHkvyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApwK+H3O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B97606A33A;
	Tue,  1 Dec 2026 11:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApwK+H3O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125009;
	b=wMJTm1IzIfsx71oYP6X59kzPWBH/I2KAMooxIwdr21DsYbqQeh8b6SIR2j18VHZaI3hs
	 wPEKyztzCQuLxZm/zkenYVzXgZZPC1Tf7vz1N9wQGbEMOEXDrA7kYbVnM0ry0HeLEDE+g
	 HuVssMwVpEhOcEtE/Umb19/eYM6N72k5ppE9kzifjEvTktdMLJ35/lgHCfp340S2IrDN5
	 8v3nW9kwvuJT9ndX0U3Fh/HjxAUjrJ+VmWSmqQSjtFL5Jjw/slB7iIJfd/qKM4bR6U9rP
	 epFHc8mkTQ9R9FfcxHbEn0pPRhgYntXmqOHvd9R/zmTMj7TP81089vzaRmUYkWNffnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125009;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=heyIUr9FLFzbjp73M5R6njffk8CWCSXwGZr+ABmbHJE=;
	b=SaJGBGNDiqiBewxlnwFu93y2Wsh66NXFe6y01aCl2E3PfgWoAcszhBRXbZaaerzFW6ZH
	 Z+2LTwh1YYBwFTD1McCPLykv9X4XuON0Xx47PEJYsgfrDkA+3903pWX/S+LUE1PdWjB5I
	 uSdIO2flrw4+VwTkQ+tXRUXo7Jl9Zenax2QB1ErY8PF6h5g4q6u+dYraYsOi28SwYbue8
	 R2hU/vnZrVUNjbjKtPy5+dM7lqxYmLMDGiNMTvhChCqLzjNAFz0NsGeiXTqPVhq+inY3S
	 /vOtDuUHm5I1kO5cbu6+1EkhYy//A/hPbYZwhYwKb+rZ4cU3S7wv10L0CUFZm6tGIfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7D3E1F0089C;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125009;
	bh=heyIUr9FLFzbjp73M5R6njffk8CWCSXwGZr+ABmbHJE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ApwK+H3O2UYj/3TqBnWH/Zv+nErV5ADBSgib4z2P2AQ0BVbmRSvU7s6fuzyjH4a35
	 uCGK+GdpcWJU9Sp0/l43+Sy6N2ChuptSeZTlr+Igr36G1U4IN4iYz/WteMbfgTZHcW
	 Mr29A05kAruLLemr5a7DhI5VSpDaj5cDfvlriTtOH0FY2FI73Y269kGDCxmASzXJ7R
	 LFf+tYMznrsU89P286gjAHsrPQaYQUtLXEAHpMnUxf4Zn8XRdS3bXv6i5Qmm63nd0Q
	 aOvM5sUrCRyNaPJLz8xFK0ISra0IupRYKkzWCm6gpAzAEoYlzi8R7jd+/ld1mW0V/g
	 BdkiTEmQP5m7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B5534ED6E;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:39 +0100
Subject: [PATCH 3/4] arm64: dts: qcom: x1-asus-zenbook-a14: Add the
 DisplayPort audio links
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
Message-Id: <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124997; l=1835;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=bUtdEheQMIhs+aYybIO4GOVeweG7L/8hgmVMonWVdNk=;
 b=gNIRO+p2Vr36sgLnrPQffMqa8lswiPzMailJ6yPqkoX1ZlXYQErB+EjNW1tv3uGZUFT6++UII
 6suyVRBHJDDD8UJdfaVQ+coU1lenPBxVsUb7UIpETNRVfLQDdbgPUa/
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The Zenbook A14 enables all three DisplayPort controllers, for its two
USB-C ports and for the HDMI port behind the PS185HDM bridge, but its
sound card has no link to them, so a monitor gets no sound. Add a
playback link from each controller to the audio DSP, as the ThinkPad
T14s's tree does. The laptop's topology in linux-firmware,
X1E80100-ASUS-Zenbook-A14-tplg.bin, is built from the T14s's and has
the DisplayPort graphs.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi b/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
index ceda30b1f..d34ea83c8 100644
--- a/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
@@ -227,6 +227,54 @@ sound {
 				"VA DMIC1", "VA MIC BIAS1",
 				"TX SWR_INPUT1", "ADC2_OUTPUT";
 
+		displayport-0-dai-link {
+			link-name = "DisplayPort0 Playback";
+
+			codec {
+				sound-dai = <&mdss_dp0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-1-dai-link {
+			link-name = "DisplayPort1 Playback";
+
+			codec {
+				sound-dai = <&mdss_dp1>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-2-dai-link {
+			link-name = "DisplayPort2 Playback";
+
+			codec {
+				sound-dai = <&mdss_dp2>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_2>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 

-- 
2.56.0


