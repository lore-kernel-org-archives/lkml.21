Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155398;
	b=b08xu81ABG2YYnpJ0iVjDhY3FK3xGF8MnsEhankF8qSqqkvJ+MUOwtp8wwXLtZTT410n
	 nW89inpYK6ff3VNFxtxs3ZBLeK590fRQ7vLPConDoSXX9/2XeuJqXg9rHyTtRNbbGdupr
	 P2Zj29ThQrdhoKwYOwdh+vt6+pcXVmIkZinpQcBD3u2wwNOfRwRXZqA2mSaOAdXxDJMqx
	 jPzNElx2km5BfxG0mQMs+iu8h59lXPila4OfUPrWs8bbjk/Ts+Ed67BTHZcakH7x2CA7D
	 ZzMILMwqZ/p5Ni63JTuz7Hk2biOaB3uUhHxDF0bmU74OAyvebuxYmswG08WtM0nWsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155398;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=lwjSNAN2r+PQlMSuExNx7jHKbNezr9UMRUPxh9hG1zA=;
	b=Fx+dRYLDptdu8B8U4bdT9IgJn7U+YmEXqE5QHMiEBRsH5MAMhJRaXk/hjsC5aoujjXk6
	 TT4JNlXrUahgFwFJw91+XXHg+Ni5fx1Vfp07LPVMMvBAyPcS2LDHGi+LdwCEqjPrqCvqm
	 qb/5LXH2T0FD9i6wfdT4y0UM0/8KI0CUkEX0Jngv92U7wA3xsASu7sOsw+AwxnioNMobP
	 uaTfbFyDvAigOc+9PbcNCIHsP/9bHPZQ5VowOQufrkai1Y4MRCO3e29XTF8VP/ln80mFX
	 Cn5QtsRnyITjdrS4rlcJypfxgOoE8pNY9E6QSZ8MreH8XWyd/VlZs/26ugrHkQKltmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CF460A261F;
	Sun, 13 Dec 2026 09:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CF460A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155390tb6b2d9d0
X-QQ-Originating-IP: xAekm5ertNBmSUiKe6GOAW/gOyMpaSIL4vu0c1HOJKU=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:48 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1702544313026795523
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:08 +0800
Subject: [PATCH v3 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align
 reserved-memory with latest firmware map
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-10-d8bd3ca545bf@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3218; i=sophon@radxa.com;
 h=from:subject:message-id; bh=ThI2VqrnBkRY2rPGUyPwF7vSCrIQT5PmtChXQc6Xd0g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWYrz8hr4+Uxiv2vu+z5zVfBl8RuMSRcLAq2t63WO/
 xU+8jGqo5SFQYyLQVZMkUUhnmEue2XutadipXowc1iZQIYwcHEKwEROfWH4p74sWruOuzCztm1B
 +NWc9RF3ZaR/OC1yfpoQa3lcf8WGgwx/xXv0XNadfltg0pcY8bH2uv69e2p68VMvRaYaTcwVTdz
 ACgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MxDmZisZxeG6qPvrZexYG7km2YrfIvebMF7OwDH6lfkPcP7if9Sib1Hi
	vdi9Mc0LZVbO03I3pcPAePGkIoyHoxeA8qaTqzr13PLqV2uC7bsCQyx+K3oQhWDaOxuD7pY
	tuos4KK8OYTbRtlcuMv1xcRtgl81Rr5rtm0h7RBefK7QTFt/MQR9G8ezCNW7KcRTSmYzvce
	a182qxJ2e3lCPqJaLWs61n8AhdUsfjv5fOCSkeRxiVKZyvikCkkhESKP7F8LUrJF16uIXH/
	ySuyoj5xRM7+p3nARHmLEyh3RaoYiKt9vGvMAkhHKoc3AOmjO6r/ZZZV1urTtqSXwc2ff2t
	etX5wge8C+9DEg0utHPEwhFbfBB60OOUhMv7IkamktLdThxP8PGZhs+VRDmcV4i95ZAiIzP
	Gf9tLqxGaykyaQZN3Ow8JgUhHaF3Z7IHLwW8ESEZ1qXp76OEwWLBJkw5I2b03XMANSoIfVU
	Sv8GWKKFp822f1UAqEdogCT3DYRpUTgHErz78hB2Kju9kKWyHMBk4iqw0p80//2+UHoW6GR
	/zphGE9/QSCC8QPCRqQQftBhCijt5EBYl8hUROxgtOLqV9CuUfH2y98k0NAyBrwD0hfPlXD
	K+wtp5yub+G21ZCH5lKsP4kbgUc4kxcgsz+Qb8yfEOcq9DuLMzTKka4GdLAiMzgxTbNeZtg
	riJU0/itbT06lo6H6G9CdejFSUaIEzfNujdKfK9tHDhaSXtQiE+aQUnouiFUV566YDSXqqU
	gqLGH/Lo3ISP3Z1fo28/JVH+lyyJ+i3huPZXirVuW71aFylxgxf+6tUkndVI1WpXmNTvnym
	48v10dBewITpCqQJn//d3420T1kL60n/G+am3rGkJ9wz1cRyqtxWd/jDBIKFbMsAkx5h5gI
	rizJJGJmye5stt6itpYglAYCA50YupY9MvYlWY0nhnjGeDk5OPDXHG9xouYLXJysKewSUpA
	DwcysCTNE4XxBIzE0SPTZ6y26hAOYLHf+hFFyMlM/OgTWVs34WYaF1jFDluj50M73mE5mTj
	4s35wWzeOcRsr8smMoomNfqnWL2ziiQzMlSa/ay2b4qCvm4PfwrL8Auyz4e5vHfBDUCjhyh
	QwU8c8stNlv
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

The current board DTS no longer matches the reserved-memory carveouts
used by the latest official Dragon Q6A firmware. Update the memory map
to keep the DTS in sync with firmware expectations.

In this memory map the ADSP remote heap is a fixed carveout at
0xc6500000, reserved by the firmware. Replace the dynamically allocated
region from kodiak.dtsi with a static one at that address.

Keep the video carveout at 7 MiB, as the Iris HFI gen2 firmware needs a
region of that size to load.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 43 +++++++++-------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 493509ae2030..97996f505ff6 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -22,7 +22,9 @@
 #include "qcs6490-audioreach.dtsi"
 
 /delete-node/ &adsp_mem;
+/delete-node/ &adsp_rpc_remote_heap_mem;
 /delete-node/ &cdsp_mem;
+/delete-node/ &gpu_zap_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &mdmss0_pa_cooling_map;
 /delete-node/ &mdmss0_modem_cooling_map;
@@ -41,7 +43,6 @@
 /delete-node/ &wlan_ce_mem;
 /delete-node/ &wlan_fw_mem;
 /delete-node/ &wpss_mem;
-/delete-node/ &xbl_mem;
 
 / {
 	model = "Radxa Dragon Q6A";
@@ -202,43 +203,33 @@ user-led {
 	};
 
 	reserved-memory {
-		xbl_mem: xbl@80700000 {
-			reg = <0x0 0x80700000 0x0 0x100000>;
+		lpass_ml_mem: lpass-ml@81800000 {
+			reg = <0x0 0x81800000 0x0 0xf00000>;
 			no-map;
 		};
 
-		cdsp_secure_heap_mem: cdsp-secure-heap@81800000 {
-			reg = <0x0 0x81800000 0x0 0x1e00000>;
+		cdsp_secure_heap_mem: cdsp-secure-heap@82700000 {
+			reg = <0x0 0x82700000 0x0 0x10000>;
 			no-map;
 		};
 
-		camera_mem: camera@84300000 {
-			reg = <0x0 0x84300000 0x0 0x500000>;
+		video_mem: video@85b00000 {
+			reg = <0x0 0x85b00000 0x0 0x700000>;
 			no-map;
 		};
 
-		adsp_mem: adsp@84800000 {
-			reg = <0x0 0x84800000 0x0 0x2800000>;
+		adsp_mem: adsp@8b800000 {
+			reg = <0x0 0x8b800000 0x0 0x2800000>;
 			no-map;
 		};
 
-		cdsp_mem: cdsp@87000000 {
-			reg = <0x0 0x87000000 0x0 0x1e00000>;
+		cdsp_mem: cdsp@8e000000 {
+			reg = <0x0 0x8e000000 0x0 0x1e00000>;
 			no-map;
 		};
 
-		video_mem: video@88e00000 {
-			reg = <0x0 0x88e00000 0x0 0x700000>;
-			no-map;
-		};
-
-		cvp_mem: cvp@89500000 {
-			reg = <0x0 0x89500000 0x0 0x500000>;
-			no-map;
-		};
-
-		gpu_microcode_mem: gpu-microcode@89a00000 {
-			reg = <0x0 0x89a00000 0x0 0x2000>;
+		gpu_zap_mem: zap@90300000 {
+			reg = <0x0 0x90300000 0x0 0x5000>;
 			no-map;
 		};
 
@@ -258,12 +249,12 @@ qtee_mem: qtee@c1300000 {
 		};
 
 		trusted_apps_mem: trusted-apps@c1800000 {
-			reg = <0x0 0xc1800000 0x0 0x1c00000>;
+			reg = <0x0 0xc1800000 0x0 0x2200000>;
 			no-map;
 		};
 
-		debug_vm_mem: debug-vm@d0600000 {
-			reg = <0x0 0xd0600000 0x0 0x100000>;
+		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap@c6500000 {
+			reg = <0x0 0xc6500000 0x0 0x800000>;
 			no-map;
 		};
 	};

-- 
2.56.1

