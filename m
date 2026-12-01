Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125007;
	b=4N6LjcVmt+GiLXg9nRDSMYUFWXqhzrVC6sOXsODGjyh5mzuk5i7oCRrPqrk9V1z32PC0
	 vvFByT2OqZkg0ggAB9OySyJPJDDwdq67UOvAj8VNEJ56T6NSs+Es8Nni/ZzGfxs5o8S+h
	 QiIhWfmJoghLu/pxC2Vo3PY7sTeUDaPM+rQDNutbCdUzasbyTsCzilmC2QnofoR1N5vFq
	 ylLEMhzQXUFsq6if65Ubym+S3oTxXa2o2dWSP76mx1KS+YQ3zYCkxWShYNoMZ/eaEY7i5
	 PU8jV+ClHmX/pJ67IEVFNrWWRN+MYwlzR1CCU8Olgir0wcXUifpeoMgPuqfhkjGzMww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qEm8oD+MkqS/1EgZBPr6mOPW2YSl+LRv7dBukXNw5s=;
	b=H3XxfMXOeK9zvsVLiRiJ9iZNPgU9v0PXdV2Pw76kDEpP7HLedoMEq05f3IwiRLlYsNPv
	 NgWypcbujixg2wXSX6O0gfzrR5GScMZNyTUILkc4uiZr9oQd0lfqw7KG6Nhy2kQRa+F4x
	 F8oIMZ8hN5t5MJ1wJWijr3gFml2Ws5XVC6zhFVabc/SRt4qtwONBgb4uShC1WHiN1JW8C
	 vEQCSG8kWD4QRRA00HdMC3vIqp46ZMJ+8VUEcFoSgoWbkwMWbxHkUbFIfmsAFvhnSJvvk
	 ILviJyKvotoX2UoDQ67MW7dXWwW7WknfWP9iGbvYMTE7tl3lB38/gNMNH+LIEgkb5Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6anGxCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423D3606A337;
	Tue,  1 Dec 2026 11:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6anGxCz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125006;
	b=FwrD3u0sbtD18qS56Uz6J39a5SUESuBWkC/oKw2u1qlcSxBNTpEk2cYZCIuNu8s+Bsui
	 7XzObO46Q6L60AIGDYGlpeJ+QuS3EZfJLz2zfHAnbmUTauB5h7xqwM7i2kFrzrOchSZGE
	 dEBibOsIXLND2h/a8ORtkfkGovEUE9cGFSN2FoL8oIrxWWNsiWlX0ibGxEKG4mMq4hj2U
	 XNUSKzJURes8bvfigNvDw4BK7+83S1CNjVirby61motjd/OQ3ITTDkw+H36qMF2gRPmH3
	 Rrku/ZHdVzUQ1q4N2AQ797vrYwhuhrxS8pfhXNcOj1aozUGedvewXTb8P8AaYOpb65Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qEm8oD+MkqS/1EgZBPr6mOPW2YSl+LRv7dBukXNw5s=;
	b=B/fXEA3U4/oKg6PWohxKWR88g895LVs3HY/OGZRUEuR/wi+043UbQB5mZZfS5RfpxLKc
	 hmVW/yIcd9hF/4w45Z+RusTep34F+LMljYAdfG6z/c0L5MJDulcKiV0BaFDDADSwWBhEm
	 UhW4CWjy0HhscD1L95FyNKTJy1fV1CqGzj01BZOknf5cle1N1NX7pdmP/BaJphU4tDT1E
	 QqOIBol8Ct28DotAZkzVnUdxbbVubQ8UZQpuVPFpNEfO+Nlzt3+Je2NSv7ktFIuRch4DP
	 2FkUF8OsksJy8cMu60Ps0t1rDtdjnntAuq48uJxNf/YZuYh/7xGUCDw7thxQ+Ev6tIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB5FF1F0092A;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125006;
	bh=8qEm8oD+MkqS/1EgZBPr6mOPW2YSl+LRv7dBukXNw5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g6anGxCzOQlYD1toKpera+hAiLXs8wwPy+LNxwA+/LBzyyWQOx6PD7H+VKw1w371Q
	 IphdBLm4woQ4NYjhpAueapTcpn03CaHxie3hWmmYiELfZU4++6twA5+0a3rOnJS6eO
	 Jus1LbB05JUvExPUGQKMd+9Kwo9BrFlERPloinj+zoAYp3UosHa5pr984Rm5hlkcSg
	 6kKQIeu2hApK8a/dFMt51cmscbW8X74mnHZkjiZBVX/mzEltjiC4HMRqoR7mkHfENV
	 YIpMTzgnDv01292McXQ1RApdM/Vj3fP8Y7tjbn2gbfRXze0vZ3m14OSh+IXKCqIoWk
	 IjlfSab/x4+/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 611D34ED72;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:40 +0100
Subject: [PATCH 4/4] arm64: dts: qcom: x1e80100-romulus: Add the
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
Message-Id: <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124997; l=1541;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=J5opTB7zEpX2rf7Vsw6Kg8AgW3WxlYPS3vopI6e16Sw=;
 b=49TQjmUNVcAeD5EunJcNkUyAW1wBx8hGr1807KHHox82Wt7l+dLXDmDl+iDKcB1sxpi8L5Wyq
 AXpE3EqH3XmC8IqbmyhN1TVWOeyGCWtJwSVr4RWgliAXJkSYnpTEn4o
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The Surface Laptop 7 enables the DisplayPort controllers behind its two
USB-C ports, but its sound card has no link to them, so a monitor gets
no sound. Add a playback link from each controller to the audio DSP,
as the ThinkPad T14s's tree does. The laptop's topology in
linux-firmware, X1E80100-Romulus-tplg.bin, is built from the T14s's
and has the DisplayPort graphs.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 .../boot/dts/qcom/x1e80100-microsoft-romulus.dtsi  | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
index 9f45ad930..ef5f3578a 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
@@ -381,6 +381,38 @@ sound {
 				"VA DMIC1", "VA MIC BIAS3",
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
 		va-dai-link {
 			link-name = "VA Capture";
 

-- 
2.56.0


