Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686498;
	b=EcuJ5iJefsojfzT0VaI0b2U8R2vnsZOjKOYVB4gLQKyv/OU1wtnaLAVZzCVhj3BeMUP0
	 t9nYWVNiYpTScfrIwpx1sxQ/jW+f6ulH8m+AolkMlyOiy/D4IMh57Y9YR+PVQRPIimw8G
	 0EM21a9ri4AaoT8SNX4D0jB95gdvH/Q7KHgnEI7EyeNp0akZTuq5diHiRcG8W1CE+B7YO
	 p2fFu7zcLfVl1etJZ9o/9yQ4I5hnBHq+Sv8xViqhYISivf0q40FNJwXOb7bIuYLtkM9BA
	 GBNmGaIgciuVwqNkYsWXOTAHTvNSTXMbh3WeXEIYW0lkHnwevYFw+GblqowU4OTG9fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686498;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k5pBMdgClHL0Nm55RdyeRngqY6qZh2tjSvApyWzOfas=;
	b=CQVB8tvGfhbwK+DOK4NWwK2bVApUXS+loo65eiaFBD6OQLvZ4CtWcMQViCTtfU5tmVFd
	 N1et9eQbTdzflWc1mHonpiIrzOwXlz+RQOj0X54Eul3IUIDjTpQPQGqqjMppBRK/uJrp/
	 E/iRQFnprkcCmWYhHiNZ+wSFMeuUtX0iERfYBRJk7yz3KeP5qX83TzYsTyhSJnwBUTV7G
	 QKExQFZXema9MPaPMBnNxxJ+Ste37Z0vNNkx3dJj6PHtrPR3zhxnbEzE11GSXOceMffMg
	 C59sUsTf6BG6wxrNzGU/9mvYkDv/tg3g1/5SAaNPP8jjwGGg4vKvAZWgbCSNe9RdrGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jefv7EDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3727A606A681;
	Mon,  7 Dec 2026 23:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jefv7EDa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796686497;
	b=oRFoiOlDPe1gpK+xfbodptmpJ9RpUE5aDCH/7flbcx+Bq59c2ejrepmbG9t/Wm16lHHW
	 zxQbL59iZzhC4q8EatXkpqBNsnMDRwcXpZgufNXjUdsFyS0/z7hINGHpoIOgSmDWobFZj
	 uAqNMnfYg7+W7RcdhYd//xqloY07hFQs4GK63Jb50DnWPqjMPqARl7g9viLdUOKIOWuLK
	 ozw2HGIlk4YJJtAS27YGg1karCbK2+DOzQEQP79h3mmpJ5BAM3hAQcauJGj5Jfl0EDGH4
	 LDBGwSLwrMu1I3enUQcBHYDU7HIbE7HFA2pPx+gr+V/yw8fFOdT8WNpeheRI6m6KFbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796686497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k5pBMdgClHL0Nm55RdyeRngqY6qZh2tjSvApyWzOfas=;
	b=F668JQ/zVlEz5m0aaKRru2y6cpo/O9WjUDCpGXpHnXfQ0gdbLoiK8PXnIsK3NzoWlI0j
	 FsZeuj+cNLew4D2LnBcmPpP1gaJ3GEzGapyzrJdrEzQ2TwbFYYkXlcnJrSfHEm4rmmm/Z
	 6XmPEp6r4EtsYXZXkDZH9IaPB6hQwE+ibxdZ6CIPdC65guiOIZs3AQ0243/5XcfUNn8ct
	 Cm4GhroxycuFDal624sj/aoKikzY/7jbsJuaamdw640wl+wkzfZeBiFF63/HyAlwSXsjU
	 Nt1nQ5fM+qu9rPCL003dvLOERH9lSPM6LzPqOj7IahQQTRtRpLlr/DQMn0/WFYvD4fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41E3A1F00A07;
	Mon,  7 Dec 2026 23:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686497;
	bh=k5pBMdgClHL0Nm55RdyeRngqY6qZh2tjSvApyWzOfas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jefv7EDaHlqOJW/jl4AYXQSI3+u1O5SbHNoPpVH5uoiF/nZLCtyRYSJaKq3dII4QS
	 UAR57Ny0Pn1vmS1McwGi6TBWgzY78zdHuBN/wx7+XA9gTqbTDF1Hkw20gGC6wf4tLp
	 azRuXb1gDIrVG1ymOcbF3J2TG528peVNGldXT83zDWTdo2SU8B54wSavSPZuTmU7k2
	 SroU1zHd2GwGBehXf+U61TEKRcT6VHu75PBPT+wDuadJESLwAuXp1Bqr57H1dH9Sg+
	 f+h7hAOuSzmyL7YrYuh6Y6dzk4Jl4GRRb+GrQudkkr5AGnB07Rpt86V7Igz1qZ8FKL
	 hAadvrXWsrYaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C22AE50FBA;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Mon, 07 Dec 2026 23:34:31 +0000
Subject: [PATCH v2 4/4] arm64: dts: qcom: Add Razer Edge Wi-Fi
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
Message-Id: <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
In-Reply-To: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796686499; l=1681;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=Y0xXXbP5mO4ozdm+wUEtlxSBC572lwwipODSukv7O3k=;
 b=0f+FZqSlS+RhdUi7/d84VddWgQMidi71sKV8CDPkN/m+qduHK+8TsDrI0v74G8VIwQG/ShNOS
 6X6dZhUr25QCY9MzUt6jv4mM+TttDTqWTjrmQiLYL5O3VzrG9O4gCxF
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
index 31cd4d94a..4b1d811e7 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -486,6 +486,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-hdk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-microsoft-surface-duo2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-razer-nicole-5g.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-razer-nicole-wifi.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-sony-xperia-sagami-pdx214.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8350-sony-xperia-sagami-pdx215.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8450-hdk.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts b/arch/arm64/boot/dts/qcom/sm8350-razer-nicole-wifi.dts
new file mode 100644
index 000000000..aa578c373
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
+	model = "Razer Edge Wi-Fi";
+	compatible = "razer,nicole-wifi", "qcom,sm8350";
+};

-- 
2.53.0


