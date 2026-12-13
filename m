Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155383;
	b=gcdJl0sgfiLK1IEIXmq1y6xbnMJ8HZ0fl44prGyjC5OJNvCS3pBOzFP9hDQncjGkHuFg
	 z4HX+viVKMIu19BykU+QxBwYNKna//yY3W/kbnpvch+h7sto3Xi/KP5hUuo5F3jGlZ4YQ
	 ekDmWtBO4jubNWShyy/bL0ZUXWT7RGea1t5wjU5RMU6DOF1S+UVFsOvLndrSG1mRfqX+U
	 zqJkJESwD5MfQUtkQQzwSuY4L9pelhiCBgk8z2S6PQvG2pH1ifpeuKbK8mBrlXU23nFRB
	 oHf8a0a64166Yl/NjN31PF+EAPElPbDSu83hEgeCyVvblEZBBEx0R3D+B+P3uJZN55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155383;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=5ZQ0Il6zTCr0L0277/hFmEkkC58ekDUxyuezrSZwxZo=;
	b=oSSXlpO2ndjqvvlaNY9k4iBXDymJbdWayNRsNuxMVvH1DiAx5azfbYREjD8L87MMPF/F
	 0zl6PwguKzJKnEHPvQ/xux/NJZ8y+Y26CQLqwsAIQSCvb7MND8d7+rrALQBbe8M5AlNHP
	 OT8LtEysVF250Yetz9OZ04PRL9mmoTWizQejOASr/JnoPmVkTqG14D1lrfgC52n6j8a4y
	 JeIFAmxv2O/Bpjga6v+xzXwY/tnaObzeCfUYy1Fs3qdpRj08Qsnc7RMnmKzaPKQdmnnRD
	 ax8JSDn3OGiyO1KkEt7hE7B82a3XWHQA0QgwqAeulJEMSspmXA0QzOSeYXarxioSCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B22606A331;
	Sun, 13 Dec 2026 09:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B22606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155369t8bf2b4f4
X-QQ-Originating-IP: meItFAPP1xNlJ85P69eoDVIHiy1c6vPvajjkbHOivRY=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16614195777275048023
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:00 +0800
Subject: [PATCH v3 02/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable UFS controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-2-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shigeaki Asai <asai.6265@gmail.com>, Kel Modderman <kelvmod@gmail.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1365; i=sophon@radxa.com;
 h=from:subject:message-id; bh=f6KsOGVMyfGDMjsAVQ5N/x9HSWM14fPLuJ2zySjsp8A=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQryAppzGB5N9leslH6/1fvh/h+Hgw62Tv+1Y4OV2
 NzihcqrO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExkES8jQ1Mtc9aply0nIzwr
 VR5u5Ju/XOFQzoqlCUorNdy87+x78ojhf8TPIotrPNztKmwrv/5NVPR9aSXG3ufB/zNcdrPDxtk
 L2QA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N0mS+7D7RQfjFW20DHJ4JBzQ9gDUov/W1pfrVdCw9kmvCLhFEZYelAO+
	VnktOzLAJq1k1onXBjtYT/3K6VfzloOf/fr6enefNluEfo5IDGjnnbisDK/6FJfwkjYlvgP
	4rv/GVAtWmmHKYlJfYeNjLn1OS8UqWnnWm+JIxcVHR5kgTRK84fZHcCDWRyoHQ0BYYkCaNl
	eDVRxRSokv6iokjpPHgFLvY0RqBygopqJvKdt04I66QvjoPgpZ9rFv5+qXfFP5zVBKq5BKm
	Y2h0iIAzsnzlFVrvc3NLxMUBZv4jFKMYxCm/9vjE3F45mG3leHeAP6HOKgriK9pqo3emjAt
	vAKYPBAp5Wl/r+fP/lm8es/sobEqNoPFBYRPxnZYCwjwB0dgowoWuaJktO33D9Y7Vcpx55z
	mgOs9FSKDC7v4J7F/cPKA4N3g1fD6HNa7PtPlOiJOzpjuuOOFOEUNckA2ir8JgJuypMm8ka
	nLEZ2CEWXDfQrnCNbgQ+Eb4c9xwbe2fF06jtE69lX0qB2HYt0PF1cUY5zc3vEeyTVplGiRR
	rTo9hKZCvqEVhVvLosGuhyAzX5dNDpYfnmXq1NiEReT222qqfu7b/qc5eSPGsABbSsGUpLN
	wy3WFHDbRrphCDjouPoOHhmMmYR1920HRRvamLr38ZAQ5lJNHRXB3ohY7a80gSKatwHurzR
	kW6rw8PoNNe+jiFeytjVy4KxsaWxMz93TlkulYUAdd+gHQEbqtB5XHlwIxxRNvapsn9cEyY
	dpR0C3tZxszzfihZ3MKz+Z6h1yoILjm07y4vqSrRIUFe5PpYFUER3hnQVc6OqsrU6c27iC0
	fuu3HBa8PJtRO1lV4EAz7rBjLRjpBALrSHbMMRyKeKL/GxD6FkLRELzI3bJqkVZpKrE5m6k
	OxI3xBpy+7ngfRv2QZCOcpoznNguiyt8JFosmZuRlWnDhEYavDHfbPZcozFKkZQgnHgnrjW
	dKCjiW1/JHBeBpHa2egMbjsDBKtyefu7BAaGDfxCpmQ1UK60/4SeQncY3HyoaHVLhk9Zc1n
	RijsLVNkDZSVWWlwT8UZ9c+3ju/w4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Add and enable UFS related nodes for this board.

Note that UFS Gear-4 Rate-B is unstable due to board and UFS module design
limitations. UFS on this board is stable when working at Gear-4 Rate-A.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 45c7b8c2db6a..6372b6a9538e 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -975,6 +975,28 @@ &uart5 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 175 GPIO_ACTIVE_LOW>;
+	vcc-supply = <&vreg_l7b_2p96>;
+	vcc-max-microamp = <800000>;
+	vccq-supply = <&vreg_l9b_1p2>;
+	vccq-max-microamp = <900000>;
+	vccq2-supply = <&vreg_l9b_1p2>;
+	vccq2-max-microamp = <1300000>;
+
+	/* Gear-4 Rate-B is unstable due to board and UFS module design limitations */
+	limit-gear-rate = "rate-a";
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l10c_0p88>;
+	vdda-pll-supply = <&vreg_l6b_1p2>;
+
+	status = "okay";
+};
+
 &usb_2 {
 	dr_mode = "host";
 

-- 
2.56.1

