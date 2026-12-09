Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844877;
	b=mMSgatsIQMjG+p83oYZwm8j9tJk13Qqh+Cfi3av8vashsBJCdcgMxLjyJL6K8/SNIfPZ
	 5b3S8m+qVjvEELJfSWIEZ8vbYOiDjVHZLLVmiuwSFLMEYjv7JPplcegeyP6/UA83ZeR8U
	 cJ/3/tGd4rZ/o8q0/T3frembMFItUFjmQOS5WXz/D0fczdXKNIH9pDZXyili6YZ9zfT0k
	 EyXqVv3/oUrgyKuMQxI5SnnansrcJ+OyCgcr4W0klBrYM/v7AkDFoUu+xZlBbitwbsnl0
	 4Jh9JKdgM4x5IA8ungvN89/DlL71g2BSr4dhFlI888brzBmumGvE0u3erViIhLutVsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xitLsLBNDUx9B5Jb6+oZlwbpDoZB1sriOYTuiWoZWgI=;
	b=ykhoQyyMK6dPBoe44JqJQdo6GnXsgN7uxAPRqzUb0dzUoqdSxx3Oqvxs+rxpPWhiFtse
	 SqnQeWhI+ott+rSAE/SUyf3WF5cp+zrw6ICsfwBZMRqbtuLWDGEezVLq9wIaoxPc3hYtK
	 JgpzQU04JI/5Gpm0CXLzdO/n5lj9pg4RKgcBUzASUy9KJcTsg5VhWTlp6uAjbUvd4Ndso
	 Iu8HdHd2YxeAfcKRQC9gYpwBtI2EqsJZRHNnb4Br2lbDPSGKp7LVxdbds2vuSqcDp7huL
	 /HcQn2rsYJx5ItKjF7LL2cD7dNDAF+V8wTNJl1H4FYDPQdSeEHpeP+AQd2z+lqqI9ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaGWMsSs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D40606A33C;
	Wed,  9 Dec 2026 19:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaGWMsSs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844877;
	b=cWoclhtyfz45J7JF1FzBpwS43OfeSOAET4KW1JxiTgWquFFrMgEVkvq6QEOeBRYuPPHM
	 ukLGFE9oNknmLpQdGPrKA2ch7NaoWLqeY8ZTzBDUga3l4vHsN+6IgXNyE46oIP24ZztSt
	 Cp9muk3iS1wczdpl5Fzd+5Pd5hJwQSghQmkShQDI/MKYdiSyVWMO+YMYp0KqdaGKD8P47
	 IbGMBS9bHhPzqKajS1Pi+jN6Hc2kDtarFKQFzORasfw3LQQKfBx8JIrdp8Au81+2bz9xv
	 TEbl0jSuKZwMzOfbOaBfS+I5PRqn+AYbV9FRnHznJleku7DLJcM05sVWju+SpIYwXvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xitLsLBNDUx9B5Jb6+oZlwbpDoZB1sriOYTuiWoZWgI=;
	b=MGnYejFZ49euMTWUSkIxOFDJ0RjgCnPj/ZOB3b7U0pqhtpl1vRgqIUmS3asrG8Kn/upW
	 CRqoQ4H/r4wq0ouaMNUSMwCCE8p8mjjxuPBqAt7cDmCAHMwxoVGERT0AiIOZm6jRETKZn
	 lz6bY7QsbQU0yB0J4Awwv/svb4OJJ9ZFLd4umYgZXaDXswzLLr9OH0ecGw24BwKEGRjMC
	 6Xms+A3Bo6gess2b3D2nVZpgsq9EIzGb78PqSESqUb+crfSgr9gFXOcWiGR+ISPd5ud4P
	 nsUhZ6aCm90/fsBLAbtc+Gl/uw3QmYioaeYlxZ1Vb5zRxhv10f1WmxNkk7r6jlVV5RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 828EE1F00A11;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844877;
	bh=xitLsLBNDUx9B5Jb6+oZlwbpDoZB1sriOYTuiWoZWgI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WaGWMsSsEjy3WZbkt1XuKufWksBxZEHM8crfTDS9Ek6fsCGnU7ES19SluQ655P/oU
	 Q8hPPRKHNKtIl7+iSgv3y27kb5V5SujblNiLlS24fA/5r+yHx9CqSdMC7Obsf+v9kQ
	 2ojAbiBFStulPI7Ps60vbvCbbTt9QmWkAsIb12P9dmnobR2iOCIoiXcfcr0B9/LQdp
	 6JsQ0ZT29O+q7JD4PQRxaIA186+V33fRsFFo+DYyZfO/R59lZk/Unws5ayYFnwG8ur
	 Vh98OQZRSbYMfg+1qdTWKNc1s0ST+xkL9kwQaj1JjO/vtj/FtmhwW4FbFecuDhzXNG
	 5dovY/QxbcieA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 142AC51B3F;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:33 +0100
Subject: [PATCH v2 2/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO
 vibrator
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-2-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=1175;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=0Cr/y5PuaU/tpLD7l3V3w94qMQkDFWkrGRg7Nck02g4=;
 b=xgFNgQ5aSXbhPyOJQFW360Do/8Qvvw5I47uoR+Za8eTuCSXfPQUubcjlgTbQ9b+4tIzFld2WA
 v4iKrJSDVnZDoGcKnkZBTLz3ehWZRUGQpi7f3qeLcxYU9pYqX7nfkpD
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The vibration motor is switched on and off by TLMM GPIO 18. Describe
it as a gpio-vibrator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 8e906b7e2af4..3832ea0deb46 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -161,6 +161,13 @@ platform {
 		};
 	};
 
+	vibrator {
+		compatible = "gpio-vibrator";
+		enable-gpios = <&tlmm 18 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&vib_en>;
+		pinctrl-names = "default";
+	};
+
 	wcn6855-pmu {
 		compatible = "qcom,wcn6855-pmu";
 
@@ -800,6 +807,13 @@ tdm0_ws_active: tdm0-ws-active-state {
 		bias-disable;
 	};
 
+	vib_en: vib-en-state {
+		pins = "gpio18";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wlan_en: wlan-en-state {
 		pins = "gpio80";
 		function = "gpio";

-- 
2.56.1


