Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125004;
	b=YRM4S9j/xt+sfp5BAQTWPJjoXipgZOXKEzcvWKjQgS0H6jpeq3ipRhDi/Q0yE/2KbKhM
	 ym5GGIexs27GKFmRP8/pGUoX+zkEQQhx1rDt6/NTfoRohM4CHI6nV7/INroJ9tSgdO+mY
	 Kq5R6SY26H75IVSKxW/TGQotamkJgOPECQwZzckK1qdnrvssuCc1xa1HKzOpU/DrLNuS0
	 s6h7yUMbzR8bFEArKF7NntiqLcIDLmnXzKQatqNii0Qtc7uFt6nZdKcZ1xZ0dEQIWkeP1
	 D2K18/8cXKoXliU1kEBTJfxnq+maGtbxiiSy19l7d07XPEcJD02r5XzJoReDl611+JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125004;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=70MjCSGQbMCUlCpCCweSdlRxZkqAF2XG58WT30w1sDs=;
	b=xPrg+pB2k6pwZX5cGoR2UalXoNRRWz0GabA3PbimX7vafKV4rYmukVFYKYwkDllWpgHY
	 T4s/IYzieW2GuuBMXfJid0LVf74qyNXKcufIZTzWFLS5+9XLySJxFa8xulsjXlAO9hV+G
	 vA5J5x2/pp5rEn1lRvkMyvSU56ua/Kw6huY0fBUEt2qL+nvT8HqWCMErAoeftRMfKhQoW
	 epvR3ADQJWPbhjU9FRJidXNinp75SetqZ0LdhFf27tAEYhbPYZF7jJhenIHCCsbMn3uvD
	 81j3dPDHZdHPqyB+uh5i1CaWfcIXSI8FGSGZet5KA/ztxNhvPBvozsaB6LNuW0ys1ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGfLquBF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CDE606A331;
	Tue,  1 Dec 2026 11:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGfLquBF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125004;
	b=rr+/fDCPUR2AsFKmgP+72Gx7u7oUKAO52aXNrlO/sknmTHoWDte22bvLSxWgc6byv3xa
	 QaewR6IoX+8P68dlqRlknYh4rxbx5a1Bj4W+Oqb5u2q5fGCi5qC+el3UCrvr+aeB9gAOI
	 4DmHG4f75YqKLW3Ur1rLI7UuEH0HhK8AqE537RXxjPZUeiWV74DDZJEejxcO8M9DMYUIO
	 iaARUzJ1LVVrBbEHMDcRHaxnXz8rhY2rC/fqfs6wEdhN9Dw7V8LkuTQito3Dw7SGR8N30
	 nY/znY3Zd53bfR5AZzJVH95/e6ZwKGuWiIcDzqtG69L4zBQa0MacOchgl2S8Q1JLdTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125004;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=70MjCSGQbMCUlCpCCweSdlRxZkqAF2XG58WT30w1sDs=;
	b=QwsNg0daB9qN8/BmwH3FA04iJ/CdQPlMo4b5pMF2xH2Px98+NKHOO44EDY58v4FEj7xY
	 aGI0X/8lI/bgPNc+eyQWEwb03l7euI10XuDKEK4zW9WEa1AvJPY58iw6QWH7bdYTfppbM
	 QzO1OPTFyOWTbkaJwbp/+/osWsqLLYp1XrEh0577ifn5W3J1H4HoEOaU1ZUc1VGOeq67+
	 GRp5Sau05EGZfFacHfYx30KV4qIPPe3dPFMZkWHXMYwVnMNjYJskb0lvgjj86jqamsjVp
	 aqVrHa5smS1vJNLq6ujsI6yMXjGj81ggYlD5O33+YFz0gK33/GX6De9xgI13dIidb4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FB2F1F00899;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125004;
	bh=70MjCSGQbMCUlCpCCweSdlRxZkqAF2XG58WT30w1sDs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oGfLquBFziLq1x42nCS3dwLkBf35ix1CAI93fxcBkwTvuVeBYon6aUST2Gl+D7p1K
	 62PWTKkxjiKzTrST+S+Dom+OSKCnEHAA7mez3+H6SZmlzYCC/01VgRzS9v1mTs6kIF
	 Po64U6epsmI1lNNPV3gnM8kpl4hKq3b+9muGv75Muq+yooujT/zFpB9izz6g5FV2h4
	 Vl9eXRrT00RVbS6M/87WVtt9vBteesitLbko4K/UVIl61htORHxtJSdJM+M7LPovB2
	 W7BkuzmTPgiGYj5yBncBFdDZHlf5XlocHmsHpHl+xtXjxp4uitNXehjWB543VEgG6y
	 L3gsbtCZUulmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 150E04ED6A;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:38 +0100
Subject: [PATCH 2/4] arm64: dts: qcom: x1-hp-omnibook-x14: Add the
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
Message-Id: <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124997; l=1533;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=tcaBFHmxGv0V/XWhJZXbygknK7F6k/SYQWHkbiDFwa8=;
 b=d3tAMLRiok4u5ESSXPExq7jGa33gL6EgdYr9XSgVaXTDe14kWcYREbQI+xCA8V89S+cRWKzs4
 o0IQ0+nZRlAA+sO7AJyB33ohF65N59g39m0+6u+3lLUOJDQ6Y06yAyZ
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The OmniBook X 14 enables the DisplayPort controllers behind its two
USB-C ports, but its sound card has no link to them, so a monitor gets
no sound. Add a playback link from each controller to the audio DSP,
as the ThinkPad T14s's tree does. The laptop's topology in
linux-firmware, X1E80100-HP-OMNIBOOK-X14-tplg.bin, is built from the
T14s's and has the DisplayPort graphs.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi b/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
index 3f10a7612..6f95f85c2 100644
--- a/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi
@@ -187,6 +187,38 @@ sound: sound {
 				"VA DMIC3", "VA MIC BIAS1",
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
 		wcd-playback-dai-link {
 			link-name = "WCD Playback";
 

-- 
2.56.0


