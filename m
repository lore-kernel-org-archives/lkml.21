Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941221;
	b=nEyjHSyiC1GaJRHILAl9GwIvuP7I+zOa4+/RGwYDeW71nf6i3JLAbdHLjpKf+1HsFrXt
	 E0Z+3tEic59A8HwtbdZehH4+CUxUYHGfvUUAUzfogE35k2Y2VJ5IQ3fwnoYVESErP3KE3
	 ezCGPsKAMRYi0Vj6QNwEo/LiGj2i7qdiOZrebQTYBQD0hEJuZnddjgLaxlyMC5nNrRh1j
	 C1PDO3pTyonVU4/HYp0su6ooCsEbVXNmZqEgdbiRYbd9gNWZy/CVqZT9UcCY6aiVbpIS4
	 Kv7vzNp71mMgZur0V07CtzBqPWESCWTK9RFXvfeaGonZ0OOMhcjXv2hiV8DVEgljnoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941221;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/nrODpxQaeIBpm/f26ULbm25j1unD7tyWjSxUObwCL8=;
	b=joP+hn63e6EVqSds/pAU7RE5JfUIC/nMWnMDB8W2ruKmwX69pZjdJj+Pw2G/NwZZ0VPW
	 +1fpI/B3VQhZjeJX4cLwe/DapmQzfUOE4N8UV83p39DLqETXpNaQdI6kcYhkuAcGN1cxK
	 zbvPObc62EGV+TL9GbC2WIhLZrxcycnHsMhaZXFQFbH3st+V0ShIyRDU9IrvbkRbvTpa5
	 o8+nZUqY1cP2RB1K9ftqvn25O9HlEU/QGrPMEJvRbd0eXf3DC8TetVgAHoPOfNJZEOIbT
	 VFZEHDgNCFOeOroQzWa1hDDheK4tSdlpLM8CLQfAtIgbqcKLC6cBgJO1DPTEIKvsjJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW0Vzaut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8552606A33E;
	Tue, 22 Dec 2026 12:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW0Vzaut
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797941221;
	b=LW8LZcjoXAQR/4X20AGJ9l36LSsAVN/3ok64PrbFe/RkFfQrj2BCjPE126ZRkMdaUQVq
	 qdGjUWuYoevgz1atE58+TNfjem2uqDxLScTNPkdwy+6+lW4RCAsu6ZI0dK79VHsYbTYAD
	 wWxZF54U4iDCsvc/RTnGk0ZwwdmI2EZp7mFKYGzNPcAM5QJA/tf4ERzHjSeyUkSiEbCU2
	 dBMpOAXfZINlMer2hgzLc/FTC6B1NI2ePkZ1e3JQiB+TEDV0q/6Y6LcrnSxUpL24Q7R0b
	 sdDuSlC4P6+Ensp6D9i5Whh4ItQYefy8IuVygLYqjLHVCOxFo+Qd/WKPAELgmxS6wXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941221;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/nrODpxQaeIBpm/f26ULbm25j1unD7tyWjSxUObwCL8=;
	b=BQ9nlEo0chJKDtXsU8/4RsI7Bxuxzx8pzIpowrAJd5y2/u/zuq6Bpm2qTplNCsh7MR/x
	 S+fNjgHdn9LhFVF8TP5Ae79mRm4AFhBxvTxwINq1yxfQWKuB/eeT3a4Mxz1EI9oYuK6Jo
	 v7eK4GuDh1OXWN2cxgxfZLx3ZsvZsn5EBWN5kZG8s4Ekxt5C69ts+04+dEb/fL3ZH05yD
	 fYgtMAXABgk+58EFv2/MmntZcFSXzKsznv6pC1kN3y59T60GN8wpVmNGHRq9Tqb5uL8Ja
	 jr3lmIxNtJOc3c+S+C9tCLY3KwwM4cBFI5S7mOGPus3mMk4PUmT91HT8yTvTTcp3jrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D3FC1F000DA;
	Tue, 22 Dec 2026 12:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941221;
	bh=/nrODpxQaeIBpm/f26ULbm25j1unD7tyWjSxUObwCL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dW0VzautCaxaAvyIz4Be+B1JJ+UEnCq6nPkn+VNKfjHXTCTJScvxsAUp+6CYuP2Ne
	 O9OGsb5pFqICZ9xW7ta9qvu2rl+QiixiWPBGCkLcysZ3xx5Jqt6l6V8LRTD/5m9bZF
	 l4gP6pjwxHQBPTTC0a/JcD/nW/yZxo2sJ9Eucr81YyEbk6VMmaTp72dl21/VWpxL2F
	 Uu5ioLjqM2auA6ihGnygq0A0GNiiGOuExyixqEqFZd8TRTzczAzceBAdt4CWFjqABH
	 g38g7w4ZfwrWbyxrZyn/rQltf5KnM+96yRy8p/JVcBql1aErbEVxvsj8W8fV2NBaOG
	 DAKglmb5GDWuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB5335676E;
	Tue, 22 Dec 2026 12:06:59 +0000 (UTC)
From: Anuj Tripathi via B4 Relay <devnull+anuj.tripathi.oss.qualcomm.com@kernel.org>
Date: Tue, 22 Dec 2026 17:36:55 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: mahua: Fix GPUSS 2-4 thermal zones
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
Message-Id: <20261222-mahua_kalambo_dt_changes-v1-1-021a4fa31b3b@oss.qualcomm.com>
References: <20261222-mahua_kalambo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com>
In-Reply-To: <20261222-mahua_kalambo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, anuj.tripathi@oss.qualcomm.com, 
 manaf.pallikunhi@oss.qualcomm.com, gaurav.kohli@oss.qualcomm.com
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797941218; l=2246;
 i=anuj.tripathi@oss.qualcomm.com; s=20261222; h=from:subject:message-id;
 bh=V3/1iwrCHq/vFnHT3hivBLqLaqwqc3dGgXLkeQJWArk=;
 b=333CTl4TUKB/gxS8BBoeIiF2Nj9h6RZR/nllkJGxt3PvR2m2vDVted39N8X4itic98OA5rbqT
 d19e73Aaz2FA/KYdVhs9xR8SSgXmTUsj/A2tPamVn9HCgyQB6uKe5SA
X-Developer-Key: i=anuj.tripathi@oss.qualcomm.com; a=ed25519;
 pk=1JuZ92kX+aAIZW1F95wqhbVN5B1IIE+XmkGFlma26bw=
X-Endpoint-Received: by B4 Relay for
 anuj.tripathi@oss.qualcomm.com/20261222 with auth_id=1961
X-Original-From: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>
Reply-To: anuj.tripathi@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>

The gpuss-2/3/4 thermal zones are specific to Mahua and are not
inherited from Glymur, so they were never wired up for GPU throttling.

Add GPU cooling bindings to these thermal zones, similar to the other
GPU thermal zones.

Signed-off-by: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 45 +++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..a3cbb7e3aa98 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -349,13 +349,22 @@ &thermal_video_0 {
 
 &thermal_zones {
 	gpuss-2-thermal {
+		polling-delay-passive = <100>;
+
 		thermal-sensors = <&tsens5 12>;
 
+		cooling-maps {
+			map0 {
+				trip = <&gpuss2_alert0>;
+				cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+			};
+		};
+
 		trips {
-			trip-point0 {
-				temperature = <90000>;
+			gpuss2_alert0: trip-point0 {
+				temperature = <95000>;
 				hysteresis = <5000>;
-				type = "hot";
+				type = "passive";
 			};
 
 			gpuss-2-critical {
@@ -367,13 +376,22 @@ gpuss-2-critical {
 	};
 
 	gpuss-3-thermal {
+		polling-delay-passive = <100>;
+
 		thermal-sensors = <&tsens5 13>;
 
+		cooling-maps {
+			map0 {
+				trip = <&gpuss3_alert0>;
+				cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+			};
+		};
+
 		trips {
-			trip-point0 {
-				temperature = <90000>;
+			gpuss3_alert0: trip-point0 {
+				temperature = <95000>;
 				hysteresis = <5000>;
-				type = "hot";
+				type = "passive";
 			};
 
 			gpuss-3-critical {
@@ -385,13 +403,22 @@ gpuss-3-critical {
 	};
 
 	gpuss-4-thermal {
+		polling-delay-passive = <100>;
+
 		thermal-sensors = <&tsens5 14>;
 
+		cooling-maps {
+			map0 {
+				trip = <&gpuss4_alert0>;
+				cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+			};
+		};
+
 		trips {
-			trip-point0 {
-				temperature = <90000>;
+			gpuss4_alert0: trip-point0 {
+				temperature = <95000>;
 				hysteresis = <5000>;
-				type = "hot";
+				type = "passive";
 			};
 
 			gpuss-4-critical {

-- 
2.43.0


