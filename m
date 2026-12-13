Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182857;
	b=iZHlvwIL0BKPUYAt+sd2xUJ3zbVzXKEZLLtMPjG/pLdEFm6wEf1PRp8s8ZhQPR1zFgr8
	 ZuS6M1w7Ug568hC69Iji6zKUFVX+R3CcY5BnxXYe/CQTUSOjsYpyxl58Ma1tJqSwd8g8P
	 srJbquCXuZerHMfY4rYr5gJb+AVPxEx8SyIP5Rk8Mt/F5HuZMuVcwb2k8vSTS0tgt9IM9
	 8/vghQqdOBFg37BB0ho9dDi5ZxcLdNfRH9EWzbV8Fbr7hBZUduyKjUPm8jTTuXgiThpeP
	 yR0DjM8deGbPHmMCMzEL7S1jlqTDYuq0IRvHBbdc2/MpAJQRp4zIdA6mT7nw9GCQpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182857;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FFYuKeXC91t46QxjIsdVG7Jwp9umGoPOLH4DjCLTxfM=;
	b=ldtvIQOyhODDCbo4QsNyx/+2OuTQ4CcBAVaUdPY6W5opt1oIjvD8UDOYm+ydxPyZf1Jf
	 XC7/vd9d0Ga+tQ0qeKgTIQT6RI4YqehfLzVwIftEIoeFV7gQwk93n6cCvp68ZzSWicYCm
	 0Ms+EXBaqR+fbmuRP5xxYWtwJ0m/PI+B1G6WuBS1EgzRMh0/0adsDf1l5HAK2pukrs2rH
	 6X4JHAAmA/x/xUlc6dOcMNHrc//8RzTSUF7Tua6IW3MM/T3UK96z1eU89h0XApA6YiqBo
	 OfDGJgYXFbpvXcdYIJl4Ro/UfI3115eKP4jBVtAKAieM0N0tF2fE56IAroK1Srsy+3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BInIbQsS;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A5F606A32E;
	Sun, 13 Dec 2026 17:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A5F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BInIbQsS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FF
	YuKeXC91t46QxjIsdVG7Jwp9umGoPOLH4DjCLTxfM=; b=BInIbQsS2qR/6uhZcT
	j1gK33mFkpd+Y1Q60nUph/mcv1f6GBoWi7qXwflfTN3E34h76mSmmnImo+UOjCyA
	SlnTJxBH2Lo2Ebt8Stp2v8rcLJSipbVQF8oMu2/d8pDoEFnQ8b9n8VZvCzQmeDY3
	wKw834hogsyXeQ6dzSrizaFfU=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXFHl71R5ruzSeKQ--.54225S2;
	Mon, 14 Dec 2026 01:27:24 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v3] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Mon, 14 Dec 2026 01:27:22 +0800
Message-ID: <20261213172722.9618-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213171731.26596-1-zy349931@163.com>
References: <20261213171731.26596-1-zy349931@163.com>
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
X-CM-TRANSID:PCgvCgDXFHl71R5ruzSeKQ--.54225S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr1kXrWDur45tFy5Wr1UGFg_yoW5WrW7p3
	W7ZrZ7WFn29F15tFyYqFyFgwsxAan0ya98Wrn8WryjkrW5Zw1kKr1ftw1SgF15XFWrW3yI
	9a1SgrWIqrnruFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piAuciUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Rz2+2se1XxPQgAA3p

The TX SoundWire controller at 6d30000 has one output port, so adding it
to the port tables shifts the DAI indexes by one.  The capture links still
point at <&swr2 0>, which now selects that output port instead of the first
input port, so they no longer reach the microphone.  Point them at
<&swr2 1>, matching the port order introduced by the sm8550.dtsi change.

The sm8550.dtsi part of this fix is already in your tree as commit
0d3ab4b8d41e ("arm64: dts: qcom: sm8550: fix the swr2 port configuration");
v3 only carries the four board files on top of it, so that it applies
cleanly.  Feel free to fold it into that commit.

The same change is used on the Xiaomi Pad 6S Pro (sm8550) and capture
works there.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi | 2 +-
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts             | 2 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts             | 2 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts             | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
index d567708f1..c48011f25 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
@@ -241,7 +241,7 @@ wcd-capture-dai-link {
 			link-name = "WCD Capture";
 
 			codec {
-				sound-dai = <&wcd938x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+				sound-dai = <&wcd938x 1>, <&swr2 1>, <&lpass_txmacro 0>;
 			};
 
 			cpu {
diff --git a/arch/arm64/boot/dts/qcom/sm8550-hdk.dts b/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
index e75e3b878..6dca8c59f 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
@@ -239,7 +239,7 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&wcd938x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+				sound-dai = <&wcd938x 1>, <&swr2 1>, <&lpass_txmacro 0>;
 			};
 
 			platform {
diff --git a/arch/arm64/boot/dts/qcom/sm8550-mtp.dts b/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
index 7b191c955..269dda830 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
@@ -146,7 +146,7 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&wcd938x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+				sound-dai = <&wcd938x 1>, <&swr2 1>, <&lpass_txmacro 0>;
 			};
 
 			platform {
diff --git a/arch/arm64/boot/dts/qcom/sm8550-qrd.dts b/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
index a3ab0bd3f..cfdc8786d 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
@@ -164,7 +164,7 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&wcd938x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+				sound-dai = <&wcd938x 1>, <&swr2 1>, <&lpass_txmacro 0>;
 			};
 
 			platform {
-- 
2.56.1

