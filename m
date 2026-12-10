Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918771;
	b=sNOvh4ZQifzTN6Pu3psSQEXiofJ69gM+nIc4N3CMKQrFjpSFLqwV0JlAVWCiXDLG6nwJ
	 XBOIbRJp/Psk7ejVCW3GW7eAoAWqnR2ebEtjHEqS3zEPWRYzj3ZHuKTyJiMa/D/18peAf
	 rQ+YZfT4Y7E/OczeGVqYjnK6EsDFDh3qz+Uu8WBa2XGqp+FtVVOzJD/kpFyKR5dy4fP1V
	 r89gmVivrNwr2DjXeSgA2xnNgUK1hYiAgjSR8wiZimA+lCFbL8aJ08yNSgr13Wh75/B9n
	 OtcXnxOFuTNo1tfUcVkZLRkXgImvvqFkX9IRB2LIDCVinagH2LcwS4z4OB0PJxmpTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918771;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=HB+kOMvJRfNtRvs4/99uDvSoG1n1s3n6Jb8iLhNK0Fw=;
	b=4gfYAtypBOq+kK0HVhw9ZKW5KKm7aG2CL4O+8DiyEZlza8h5uO5LLYGaKbIUyjN1EoMp
	 91a8UwF1g4TBYHZ+PZbh8B9fWQMv7UDigtRo8tbtiwlHPTdIOVfnabYNnBK1env+7R3l8
	 6uMJNpd2rQp7RjWB9W1kyb5rN44QVemK3Iln/zVC0qVBAjVIX8quAlIJOyjeCXlGb15cb
	 02b6Ftr83I0xQT8cd6OiuU5yWj+BDooWmcoAGYvf4QxI0iczrWakxTqYuoon6m7Aj0bY2
	 7z+H5l03QV1Y++IniNlfkfHOo1j0iGyLmw6CJUXSHBVW4mbZbF8eTuL8ByvivqsKh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A998C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A998C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918742tc1cba187
X-QQ-Originating-IP: kL7qHN36yu0ifupOsS7HTa5CHv9M/WENaecyKNJeHS8=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18300458931059552115
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:16 +0800
Subject: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3113; i=sophon@radxa.com;
 h=from:subject:message-id; bh=dpNkkcpG7xBX6KxkmTDzcese907+NsqnzfYODPSV+Mo=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3d5R+x7e2He1o8f2++9/f/C3cRTnPfvRYk37pave
 KvZha20O0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExEx5qR4TaHg9OibVyelb1C
 3YWBj3/bbjn0X7b2tI6RzK7Vs2JypzAy3Ftqfka66fZC+SMCCgv9dS6Zqj0znZEi9n7xYanKlVP
 bGQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OZZSS56D9fAjW5dS9FQkbONXqA/9JguRMjtuwgfd9E0r/ucldUAv9kx3
	T3orgHahz208KRrMi/0S374tgdaLmx+oCStkPg3CYxZ1Y1Cz+VHWixgsQsa6RR7Ga7HHbG9
	U+FfEUhWKzPHZyPMgN9tsByGew6jRT1B3T44OU8Gy9/K4iGLe8fVdKZ35bzwt6BaOFwhzsc
	k3ebIFjL68+gTDX8SehuWQsCO4NFwfF4gguSrZZXuqfELH3e3L2hbgLEh0GvwxlfjlGzQpX
	m9gy74os0vwQpKuPKRX0QI+9djYRJYt5ecc9wFcJlga9fvBYGpdBahvGUiD3vPe12elpT1f
	5pHd0+Q+UGhHK7SvbEQcCtg8s70DxBV/9s6J8pfJUvPlORGUr7dubRvuAXaUbbIL3n5eGIl
	pf6WOSR/E+TRPqhabxWzQnQrJ2F/m/46h1D/apkuaJzXyYUrm2LNlHtddsTuW6GdrsfdghU
	EI3h4YeGuX4OfmK/qTOuQU8+WHJ9F1qSU84J2uWr8UM6QjIZbpqaLVmp2vW9VQ/R0XCWmq0
	s23eue8mzadF2a40L4Ghw0aZgTd3VSJ7OaO/RJL1N5VsQ4XUN2dlfGXeUPRentLr72okgJv
	rXfCIsDkdFeex0rqsfRHpdjkyFizbqHMT/oumAjogdLa1g5ml7YuPqn7VRBen//7yzdyo/s
	POWeSbd7oZ+FvLqcm1y5NXUKjjLlRDmoGlYY6r16+Gf/DFjwMNPdnhHJknbU4zAy00mYQww
	zUP5RiY0W3yWIJfg4o12Ddie0zLuWTY4AsmcSsHxnYmehoLUqrkCShnYq2hmx8gZzrIiKh8
	onMMNNvE2mUIC/1daq72I4swK8nFMOSNGUhTwHtMiWL3j8Q0EoXZHzeRL7EIQK85EGFeeqS
	T/Y28z27AlN509sEwS2u4gv7tVID+e+soD8Ln4/O4xwzprDZQPWvmV7jqmDfyx5JGg/piYt
	N2GBIEm6NOcEe7esQ6DNq+6OSQ1DChPPbXDE46Z5ridPTgpYppaEOt3XqYEKata+jkdJdjK
	QOdtWmhokWL0TtSsN4d/zb8wKXsZ4gGvjGEuXWWjgKIsch7JJfME2LvvnpS8c=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

The current board DTS no longer matches the reserved-memory carveouts
used by the latest official Dragon Q6A firmware. Update the memory map
to keep the DTS in sync with firmware expectations.

In this memory map the ADSP remote heap is a fixed carveout at
0xc6500000, reserved by the firmware. Replace the dynamically allocated
region from kodiak.dtsi with a static one at that address.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 43 +++++++++-------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 2b7b1a5282a8..73b811b1697a 100644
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
+		adsp_mem: adsp@8b800000 {
+			reg = <0x0 0x8b800000 0x0 0x2800000>;
 			no-map;
 		};
 
-		adsp_mem: adsp@84800000 {
-			reg = <0x0 0x84800000 0x0 0x2800000>;
+		cdsp_mem: cdsp@8e000000 {
+			reg = <0x0 0x8e000000 0x0 0x1e00000>;
 			no-map;
 		};
 
-		cdsp_mem: cdsp@87000000 {
-			reg = <0x0 0x87000000 0x0 0x1e00000>;
+		video_mem: video@8fe00000 {
+			reg = <0x0 0x8fe00000 0x0 0x500000>;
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

