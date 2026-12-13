Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182275;
	b=iWmqpktbOZJ2hosU7dtq8MWGMPXpiTJcBXMstU41vu5b3ZS+++0Pdmmd8QaSziTf1jE9
	 rRQSzlg00fB3IqJuxELj4CHjzZBptZe6Q+UjBgKVExSVGVk1s3impHleTXqB6e8XSz9Wj
	 p104XaaE+QDJyEptcx4ZpnYYXdWMeutJKjny7QkF0nvGEzMzlhlQYKaiKULdwrsrEVtC1
	 P/d3p3am/htbOpNu8nUW6FDl4/S4SwdIrN856S2mAep3mvBuUkSwAEjur2FfyNlD6MElB
	 3smI5+2bBrbpmAyo33236m3o3aLbmljSIv7/7VjaR6NjCt6ix5LH6cgO4Xdc+G2E4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182275;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6oFk8epAcQ6r9wBKOcWZ8OGkjakwIYOwGGp5nvJxs7c=;
	b=PnYjf6x6R3DvPJOBvdXeF2MBFb4ZTCUvLdzG/QmnrQ0m18CBu47OWennIuoWeGyQx7hO
	 nVt/3Y9l4PX0DhKdAqPQxdyfbrLaCmyiglJ4vUhwjY7xIvZSte8hZDS/BdIn73TxL4ZzV
	 OfyipkVH4OKX6kc4oAHGg3RJbehyHb1zkCOUgVToTFAHwTghpq6/yh+4tezi2dICWECYf
	 tMlouxtl7gXOkrBRyuZwUlJca/a/2tsEVpas66Oolz+72IHTS5rR0NyBUjxY9wfchcrv1
	 ebNkJAiMR3Rq9BAw7cY1MWPZedfXAd3/Ag6uDTjcOBUostV41uv7FZ65ue4RB4pOrVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pw9It6XC;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CC4606A6A9;
	Sun, 13 Dec 2026 17:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CC4606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pw9It6XC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6o
	Fk8epAcQ6r9wBKOcWZ8OGkjakwIYOwGGp5nvJxs7c=; b=Pw9It6XCtecBTTGAju
	cjMIv6haUJsRFlie0Vs3HFhGEaSqVifo0R360cMI2C1qgpDb8gAROrRTDu4nQzeQ
	WR9n+4iSubknbcZtpag6LQJl6hnrjKphXdpuBeXThvDe3nQlGrfRyt5ivBaw1ATB
	BqpEBjx461jlOyc4cuepDeO6M=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3nzgs0x5rg6ujPQ--.29326S2;
	Mon, 14 Dec 2026 01:17:33 +0800 (CST)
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
Subject: [PATCH v2] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Mon, 14 Dec 2026 01:17:31 +0800
Message-ID: <20261213171731.26596-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3nzgs0x5rg6ujPQ--.29326S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur1kXw1DuF47XrW5XFWrKrg_yoWrtw1fp3
	W3CrWxWrs29F1YqFn8Xry5trs8Zws0kayDuF1DWFyUtw1UZw1jkr1ftFn3Gay5JFW5C3yj
	9Fs09rWI9wnrAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRnqXdUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q1iZ2se0y0PBwAA3i

The TX SoundWire controller at 6d30000 reports one output port, but the
DT says zero.  The driver then logs a dout-ports mismatch and configures
the ports from a table that is off by one.

Fix the port table and, because qcom_swrm_register_dais() numbers the
playback DAIs before the capture DAIs, move the capture link from
<&swr2 0> to <&swr2 1> on every board that uses it: sm8550-mtp,
sm8550-qrd, sm8550-hdk and qcs8550-ayntec-common.  This follows the
sm8650 port fix (commit c0bec4b58b8e) and the x1e80100-crd DAI fix
(commit 74de2ecf1c41).

Fixes: 61b006389bb7 ("arm64: dts: qcom: sm8550: add Soundwire controllers")
Tested on the Xiaomi Pad 6S Pro (sm8550): the mismatch message is gone
and playback and capture still work.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../boot/dts/qcom/qcs8550-ayntec-common.dtsi  |  2 +-
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts       |  2 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts       |  2 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts       |  2 +-
 arch/arm64/boot/dts/qcom/sm8550.dtsi          | 21 ++++++++++---------
 5 files changed, 15 insertions(+), 14 deletions(-)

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
diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40ed..8d3a10de2 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3450,16 +3450,17 @@ swr2: soundwire@6d30000 {
 			pinctrl-names = "default";
 
 			qcom,din-ports = <4>;
-			qcom,dout-ports = <0>;
-			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
-			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
-			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
-			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+			qcom,dout-ports = <1>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x00 0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0xff 0x01 0x02 0x00 0x00>;
 
 			#address-cells = <2>;
 			#size-cells = <0>;
-- 
2.56.1

