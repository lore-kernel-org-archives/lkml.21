Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018435;
	b=sivTZAY6Kh0nWbuAyQZGIIH5h9vJw1SDboKY6EwdUmlvCVlPxGQhCK3S9BEE5wRo0q0f
	 dt41udKNSOQvksF0NuDCqIHN3bgag6GTzA+CtsuUSMY6kiqCJBRXXs84wldqmzezQ38ER
	 Fo/0kvKNvWjx3HNkBLSAKw1A1Q3a/E1gb7eEGzaiOUGNOzIiCUSpoOEwFQlXo5mjhpdWp
	 xXk2giEavfXoUwgjACqE7UOHRgTzNajdYUphP8aem92fE5gjy1NC850Hd7EtpWp+7fNjO
	 +wdCIRs6sbbZvLDKXXjWk6LHXuaCQC9Q73kkbDGQt7OiM5EQSXqfH/N4UHgzx/ZUKdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018435;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N1yrPS53TgSJRZiVGkhnfO7LgUwVVBkwpkBNY3YtKcI=;
	b=reDWwH4iXtss2BnspbJW5g0BKfeOx2U420DvNkkv9yeWfxYhMXKmp+ZcFSna8fjXcLqs
	 O6z7P+XJl8z9MiBiqvBYKVgWGASeIRhKQOmmh/ureutmuv1seuUPzMCwcajGUHOh+cqNS
	 VFryW8eLL5cFw9lET+JEn+ZgXtzPSXG32iWkh8nOarNpGP4+tOc8+qtug6QG28AGcCW2t
	 5C2gMyrZ0wg0JkHmD1u1v4CEgtpmzKIasgojpuCh48PNwKb+i/vxOvJ59xSxox4ujZHpv
	 +ZJSV6ZSsMrq2O5FnwaYAkxnQOIJkvL07Hxw9DgusjLr6P1cq71k9v/w96eY8HBhlRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEjW13mh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED1A606A32C;
	Mon, 30 Nov 2026 06:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEjW13mh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796018435;
	b=tX9m1CHjbGbBXqdwIu/snz8cON+hsdjnv3dhjyGZuDte6EkNSHTxj42WFRP1S6z4HYy8
	 L8YD8XgOJO0VVU92TZ7sYn0OPklI/47z0L6s6IDlAb0Ra3WgYk6Kjr7Cle587D6tc2ys0
	 VfFT0ER5pYcflS9s9UHwzCZX31H2e+15q8+h0ec4fn+7sL5Uv7Su1chvxhTFsvUYMgcDv
	 hje3daa15BMqngoNWIcgiURgrEm7xtpNJJzAk48ECDfx17lLujHHG/tLxmJ4zDYR4T/Nj
	 1LpOOR6JuOlzxD2CMKfQe+LLkUUQ3PyR/Lc0QPibMZ2+d3dEzn+Rb6SdC9bGJR2Ji/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796018435;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N1yrPS53TgSJRZiVGkhnfO7LgUwVVBkwpkBNY3YtKcI=;
	b=Tgtd1/qjwfeY0LymvjPFBmF3re28gStGpAjxMsMh/e8pBruTo0PIYryfNqb8AC8wS9Ki
	 NChstk1Cg/1p1L8giI00UiD8wuSfO9wlvLNyY8r5VnaDUHv/XNBogfOU5ShMxeUp6V+zx
	 r3D1I8YCwcr3ONWyrl9C1l7CF5WkmLk1ZNL7O4UaIuFE2inxAG3QmtRp1jEVQ7yWRnU3I
	 XU3QNpZU6WtbC1Azf5nqYoY+a0BUjrKTiJXfv8Qo2o6dH6uKimiMCG/8ewl7TBfLnhHA2
	 qBJUneUp6xKRqcQ7di5Ch2VrGWlty13UxxFaO/DQZqdgpOTnsQNFvCU4KFlaCOS7Reg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 934ED1F00898;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796018435;
	bh=N1yrPS53TgSJRZiVGkhnfO7LgUwVVBkwpkBNY3YtKcI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fEjW13mh35UouJBF02aVcmDJyHjCCQPL8cxmpVbD5LXPUaeBDcPKmOWff2Y65lwIV
	 ARF2UclR33P5bRdVluHoTYJTieKN1cY5XaK+qwtngAmpYVUtlmUSRxFAy99cHh6Ou8
	 K2lO/8655C6XphushwH3FPbBLmmuhIWFvbqDMcZ4js5yLV0Rl+hoGHGQjPEM+yG7rL
	 RV9PwBDwH/vDhZKStf4eQVNxirM/BO6AwoRX7obZhQZtWrAkzDoFP6cDczINl1ikzr
	 14hweteV6TRSNfbNoEgzOR1RveM4XIcWW6EXCBlZo5mGVh8j7ug2kOE7SKtA5Cwcgo
	 27XoSHC9UNJ3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 207814E6CC;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 30 Nov 2026 05:59:45 +0000
Subject: [PATCH 4/4] arm64: dts: qcom: Add Razer Edge Wi-Fi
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
Message-Id: <20261130-razer-edge-v1-4-7cc9274057ab@fromdisposition.org>
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
In-Reply-To: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796018424; l=1675;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=n4VX2VCbiQAa5a99r2Kb3wazQMoTt1IBl/7J+Df1jhU=;
 b=C/g41aTZu8P7dg2xLL6fCWvPZpJNkbjem7A8D/pgfFQo3fkFIRKhBDF3uNCWsyRQaIpm5S5cK
 x6to1eq6ZGfAPWbhTmUjjjzCIc+1s2JjS2JdjMEcPc/20EFyK4N8MSh
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

The Wi-Fi model of the Razer Edge (RZ45-0461) is built on the PCB of the
5G model. It has no 5G module, no M.2 socket for it and no cellular
antennas; everything else is the same, so its devicetree is the common
part alone.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
 arch/arm64/boot/dts/qcom/Makefile                     |  1 +
 arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 9a4868c4e..a93fda61c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -466,6 +466,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-hdk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-microsoft-surface-duo2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-razer-nicole-5g.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-razer-nicole-wifi.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-sony-xperia-sagami-pdx214.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-sony-xperia-sagami-pdx215.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8450-hdk.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts b/arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts
new file mode 100644
index 000000000..5d8137a5b
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Demeter Barna <me@fromdisposition.org>
+ */
+
+/dts-v1/;
+
+#include "sm8350-razer-nicole.dtsi"
+
+/ {
+	model = "Razer Edge";
+	compatible = "razer,nicole-wifi", "qcom,sm8350";
+};

-- 
2.53.0


