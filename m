Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796844878;
	b=2K6BT50r6AWzdM9pHpt8n/r7aAnR0bKJwU+rkH15Oqxv/ogBZizxfTSaWdf7ldPzQrB2
	 w0qD07Byl7W9Iamk5LPmr9lA4rNH2ZkGduLgyma554PJ2HWYNwQP6MyVsvS2krwTDOjW3
	 O9zKWAI/ziTOH37ebG4KyZuHV+rebnJin+mag3AuujREje/Tum/9/JmPlxyG5e+fDVVZw
	 JwODOBMod6m6aBChtbKRzv8TsxpaEAc6cT9++I4gjdOqaxP+r4SEjkyQgXoL4Ls9J8J/G
	 3qx4zMX7s3/aRUtgwNyOZKpU5p/XdN190gRpgMrRVx4zg4XhPfSx7dp5s9rwGB+OMvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=35UNC2kccAQZwSnDEQAS62IjO5uCStn3jMLY1wPjWPA=;
	b=v3hjyHUmDDh6pIFFTddl4spglIyPBLtkm5fCag9GTwnhwY4yyx474qiSOZAQf7dPRQMk
	 AWUsYGy24Uu+S1AvEE0fI04VNolNJ6oXJ/Pm8Et1JHGsui6KwMXxOP6DdggmxK9QTOg+u
	 wIL0Kb4IECnLO0vHA0sk3HhssC4L2sZIKuKoGPBPnw4DAK5k8lCqtMXFaDZKxYpA8NjX0
	 qRMaXlYS4pqPJxZlHhYSKgIHs5oAw7zkjgKm/aW4SVNyoRaWDAt6C9i8UBrvYZhRhD72z
	 aK1i0ZVyzu1XgqzvnYfb+zhls+wuZB9m2pdWj1R6nH1PvTKt7+56SW7iDkRFRfXATEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h90VrvNE;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A07A606A6AC;
	Wed,  9 Dec 2026 19:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h90VrvNE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844878;
	b=VKNkyYqkjGbg5yjoAdUkTmanLMp+KtxwHnvnj8G8hwPOddViCd3zeqTZbSUnPhaBh3sP
	 dtjqaUPo7yNRNQbPHUFiKa514q+0LXbxRA74H2uLtxtXpmcJ1zW4FcoV00C0opmnLLmkd
	 ZnFVb9VaudbqyV8Smxb+1p2Sp3/+LF/JRrBvrwbU/r1wcWNSsmZ8raqc0tZg9WReMZ9e1
	 4ZSdBvdj1QQ3TXogizcc25aeoni6ofTyBdaRkry+EpO6RngV4J49dGrusV+k1rB9xhCiS
	 7GxE+Jm2JoSzHHvKGgTeu4O6sJjKrOX4gYIRJ+5disqWM7t6mgvsVrQi18EAEVGLc2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=35UNC2kccAQZwSnDEQAS62IjO5uCStn3jMLY1wPjWPA=;
	b=3ttObuVpmsX50xEVQMy6VPi0r0xz27XhlmFxQkefKQIpzxAf35zwu8/E1BHcqUcevWZD
	 sI7j+xvVwg1qwmF92gqHL/gPFzd/Srg7ygve4RiT9MZsLhEVUZN8HOb21XRCu5oPgQdh5
	 V9i8mYtKVQlFR/4X8pFSIudl5d71+ZAB3gR0+X3QNm/pQPN3/rcYPuz5lwPQDuZBFSBV4
	 Sa3P+WQgAW4VhH88dwXQN0Sa5hL3rsnzBR+fihpva7/jjbIV+AMS2TnmfznOwqnIrHJy/
	 GqJWX8xkgDu9m4m5BoO+2gAsCe7Ir05TUk3bcankWI7g5HgfEUD1+WoxWqWcLZvgnqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48AE21F00A04;
	Wed,  9 Dec 2026 19:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844878;
	bh=35UNC2kccAQZwSnDEQAS62IjO5uCStn3jMLY1wPjWPA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h90VrvNEIyj67UkapM7kuB62qepLHY6mN+K2Eb5jaxsH8vH7JQgiDH8ZDblGi9O5X
	 w5xoD1YaICBYMn67NEmHoi+lXh1JnU8fIlgbjPJ+r+2ev9VvC16odBiECLUMDtK8VK
	 v/umB9+JBzE1RoQt5Ghc9NaX6M6VJnzUCjXtdroOJF9ug1Mux4H740mH4vbYGl7U3U
	 3AE3p7jdXiBdACM6LI9s1AbIvbXadX+G0fH/LTfoufPw1Urd9Hxc41L3Yu0ZFlhCe3
	 7uVDfr8S9HX34oJC7B12+RFyaTJUHWSdtgUCMTCBV4+kSP5KL6aVNkKEbqn2l3JoGw
	 vABg4ie77YAHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9EAD51B4E;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:37 +0100
Subject: [PATCH v2 6/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add
 battery fuel gauge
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-6-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=1359;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=juMOwwH8mdSNrUBN+ohaRD+Zjl0qOCDCDKaAtLxyuxI=;
 b=/RizyaD+4J2QL/NYKxGI1fLK4mYWkWlbB2kZfVUtGvpTVujP+aT4y0loqsTaok7gzwFCShtRB
 Q2rzRxcCVzpDLmHCpWoidLB0PE6gdfcyGQaOZj20/weLiqRyRdw5AwW
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

Describe the Silicon Mitus SM5714 fuel gauge on I2C hub 8 and the
built-in 8400 mAh battery it monitors. The battery's full-charge
voltage and over-voltage limit are from the vendor device tree.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 8281649c44b4..4416d481eb76 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -31,6 +31,14 @@ aliases {
 		serial1 = &uart14;
 	};
 
+	battery: battery {
+		compatible = "simple-battery";
+		device-chemistry = "lithium-ion";
+		charge-full-design-microamp-hours = <8400000>;
+		over-voltage-threshold-microvolt = <4520000>;
+		voltage-max-design-microvolt = <4440000>;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -604,6 +612,18 @@ cirrus,gpio-ctrl2 {
 	};
 };
 
+&i2c_hub_8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	fuel-gauge@71 {
+		compatible = "siliconmitus,sm5714-fuel-gauge";
+		reg = <0x71>;
+		monitored-battery = <&battery>;
+	};
+};
+
 &i2c_master_hub_0 {
 	status = "okay";
 };

-- 
2.56.1


