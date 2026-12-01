Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113210;
	b=rdiFru8CV6YeaPLe5KZlRN7tt22o11rhAZ7A9K3Y4VemKG/OVo+H3UErjj1NVh1P5O0H
	 r5zLOr/NlYHegbVpdngNa/GKcryeVNrlVDI0DdJl+6auor7HsgrX+TjqlXwY1YsLXaXgV
	 lGD5Jm7zYFGITSLQhrT6Z/l1QRyANQFdv30PphtjYF/aq6K96r3ZiQvxeZmtgPw2PRfQa
	 903kCoqmEhO04eTGZwR1OSUX+Q2DxAwHEKJvcYR/dp9vRUXPuu+Iei2R+bqn0R7W9HYyn
	 7KfYQZqtyEC/GyBoeWDy/jpDK+gTujagJejWG51ZlgU5THG873M4Mbg14LqMavTgYsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZwIdGKFlmknYR3zt0WYpfARWcy28v2oXukMDPfGWGu0=;
	b=0ej8oKZGsXt5gQXb/ltdOWxIF923rSotbgZy2aF4/+H6tw//beFr9e190nL2aY97P01n
	 dbg6E9LvxDPGNg5qBwJHbKcZA1/RdZlRLdnIAF+2Zl82mjmTd8BOD4AwDbdk7bNBE6iAb
	 vrF8dbjP+R2fXw6+jrr5Wn4omV8jHtV/6ytjuaNtQj+KD7leB+RlYQzIaUnKxFQaxaHom
	 qqJVMQvfaGKSYOdEClYGCuJyYN7rRF6ngD/yyy9WYa4GGfiU5hdiyaYMBJEMaNz3N6enL
	 XpIssFZXh6QbJWJdwvNL0dOuIdOTKUPFP79rSSpg5aYl58H+9CB5NaaR40eCSaD1czg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZGV8mLl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgzM6IxG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70FD606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70FD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZGV8mLl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgzM6IxG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B183Jme1043687
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:20:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ZwIdGKFlmknYR3zt0WYpfARWcy28v2oXukM
	DPfGWGu0=; b=UZGV8mLlLI52W3ZrRs9QFsn3VuRTp9rKxgLhFbJP7p13oHxM4vS
	8DKCoK2KBLm61DGsnL/IvTWajNrBDXr3ejVhIcLoQxnRfe3uz9OthfU7o1jTd3R4
	YzT2LUkDWmcCEO3tQBZ+hcJ7bt4oungr61WW0bxSuCTd3PrOj3oFVNLVQTIyUYPL
	o+JxrkmbTRFXQLABLO8y5dW+2YxKK3234Fp1Ag5h2LzYc3r5Qzow5leCoRAL02SU
	b/EeTxzNDfbF3DrAERHl8SDPeWynRWyEDwB2xtqpVPaC4V+aDBaR5bf82nYWcVmn
	pnTrEX2LzoiczgDITryooo6bbcJLzkJiNyw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31nrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:20:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so12705522eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796113206; x=1796718006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwIdGKFlmknYR3zt0WYpfARWcy28v2oXukMDPfGWGu0=;
        b=UgzM6IxGzr9zhVCr2KX/FW377kmb96YsH8BqQNtvVXHhZysEh6W31RW5TcVDM+xhs7
         BESWu7r0Rxjg7cTAcA0XtsZDDsnI3AaGdv3v6A72XnCwmeYMv823C0HjDGr1bAGXToA/
         irD4Uaw4DxyNUa8sbi5HgQMkX4UsH9opNjrQjmcaoA1EFxWijAEw//aVremcWOw3Dm4/
         tuimYTyFV5BOTa5Dd+e6xsPzDP7WtZ/LMxCFnonAbTYO+R30AghxNvtKPIq9mHJMxbsm
         jKaAY6iovTiLke6KcyEkH9uKmXWe+JmJJEC6Cu8iRQgeHLsUWgEmKGl/Updpv11aak+c
         NMiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113206; x=1796718006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwIdGKFlmknYR3zt0WYpfARWcy28v2oXukMDPfGWGu0=;
        b=zby+LdJCTbXQyBwMLjOWphB3LzOTaW+dpTXNsdnFp4qijAmQvOuiwlrAJ1WBZ8MvxJ
         O4QpdWEvaGxbZEyg1zO7bGFztMRBIGLxmnkmar+VENxzyAVgQ4IZxBbyKZ6iZFoz7/rC
         zfTN50ijvRauaZUyNjAv/6EfvfT7IMjCkeqS+2ChHhXE8SLBUkWccQs9yaX+T+E9tvJj
         RVoFlZMJtrsjB7KmSbIoD/mDhOExdFiefNSJbOKmHAvZFc+63LhhkhMEKVObHrosiUze
         GfZ+IQvJUGvCDJ22nEZb590pQAOufkgtKMoEoIoQcqddPx1yqeD9InuAiTiUyGDaUn1V
         0LmQ==
X-Gm-Message-State: APuU4Z9nYnE/LkdmP3vMAPPBFqDvcvv/tb54gZIxOSpiam1dfPJkTTG3
	K48LKH9kxpPp6x27RxfI/pRONWYT1BZ9MC6iid0mk2mJLxPHIikoOef51dcItWPNWHyFtoTCI2f
	aj6uQA/wHsOEwUXvJtQNg+kWkfs7HWHo5A8F3FeUAKUxNXMrNgF9JG4QWHVso5/7HB7o=
X-Gm-Gg: AZFdTZfcxw0Y+C6DEnU0V2jog4pvmv2BNUUInNcXo9R8s+RkBjozCaokn7etcKk67Uy
	OuzUmp9AGoKCLfYdb21A3um/muDQBCK0YZ8OHJxaaFmEwoi9VEUGr7v2lUYu/Hi+lnZAfhTyt7v
	LWJe+MJ7jWlzJLYOwkLHDszdD+4gmANBqN7iLrwpU3p0SGSWEdMXRGeJ71G2c1pmKeVTySft8zg
	KaxuD6D9Raj++R8KBUj4HKzavvQWbD5viRnVY1ckkEWllJKxNOAr+8ZOINqKnCoGpRWDOM+C/ui
	l5jHCkFPxh4t8zRFjbYwO8bZXpS0EpWZ0cSs0nElkPGAvmtKGaxYtKoh7FWJcIhNGoggWGQHgcy
	pCMw47VRoxqw5OpG7vOKEjd9gDeCtAgu6Hm+EKvPT33BPOwLSnhi6241fAbEJ0yYgH6o=
X-Received: by 2002:a05:7301:dd8b:b0:372:32a1:b384 with SMTP id 5a478bee46e88-38571510675mr38534854eec.33.1796113206375;
        Tue, 01 Dec 2026 00:20:06 -0800 (PST)
X-Received: by 2002:a05:7301:dd8b:b0:372:32a1:b384 with SMTP id 5a478bee46e88-38571510675mr38534832eec.33.1796113205865;
        Tue, 01 Dec 2026 00:20:05 -0800 (PST)
Received: from quoll ([2403:6200:8872:d30d:a43f:8809:44d9:c69b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73567389eec.9.2026.12.01.00.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:20:05 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI output
Date: Tue,  1 Dec 2026 09:19:54 +0100
Message-ID: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3623; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=5jYKgW6zgXn9XP7LiSpSDI1xngi39hqN1NziYWIRNjk=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrDoMpVu6Ugh3lMpP8JaSHWbumFaPtjpNsGa4Zt
 hEtV2/c/PKJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaw6DKQAKCRDBN2bmhouD
 15WGD/9EvsqgCkLMh4i/XDJS/I1ZZDO6vQ9gy8KQxgnVKX4x4aaSsqV2xwLc3Z0mAelDkPopYvR
 +IJ6BzTz+AQ1ve0ot3Xh1GIe6pGURrLe8MS3BHLq/zEh6vlxtRSPuW2QjkFJ8NWfnohuTpundbT
 tTUc5od4Xeq1qOClY+OaxSJPa8CcHk8ehC41F0lRRK40IqvfSTGENVXo+wgMk047N+3j/dyPjtz
 YvBa7EwOYIpQKu3WjPUzqWy2aig9NsGJZfI1Og6m/iivXgJG18HgjDCTg9lwFqoUKRafX6WwZQD
 7gdIlW4VF37/dVpw0utGLO5gTOGQzPzY19SHRUjF6hi9iY/DZ8bpkJjZCKdCB/N4tLrePCPa/vY
 C67WFUcM2YwVcJWwXOjNkdpx4XywpgzEI8wC5DLLAx472PvdamGwd3SpKUpkH2GDGgGjbZ1mSMJ
 p6jJTkuCtDxQY3gobW8/2w6h66fbjM3sdg4z1AJLCKvx7MV/iiiZ5FxZegPgy/qz/R8LvBdOapP
 UCg19jkApMtbw5B1mOwBnBuKOcke4XE985au4R30jNM3X1oNkSI0JshokZoXjeJLgiFNtSAueQ/
 WHwEP1K8tUHiyLjy1dk7FbgYHu3B/ocx46mlbNtypIkslyrbbyqgzpz4ygFwM4Rh3hAK7VSts6u 88CMbpN2JMIbNJA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 9i7PCjc5-I7wsWqWdrqeYaN0jr9LjsLu
X-Proofpoint-GUID: 9i7PCjc5-I7wsWqWdrqeYaN0jr9LjsLu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzMiBTYWx0ZWRfX4F7HnGYQJNRy
 aG0EIPM8AvVK3DkRXyNgXKeHchjidEkGEUr7gIFB0rGcA4X3eBnnVyYzrd2rO34aD5dElwaafiJ
 osbVGMuE3E2wvYnvKPHod0bjmehWFOCTat3idDP5mdq4mGOEqgsltWpePAA5PTlG2kXoFztrD43
 bR+Tc20RzsNlEwyl45vN497OxKfzPJTMasgIaLWQbcUzFDaGHR2w8cmiNobpmKXqdOopQRAT2AR
 m3BAv63t1mAR/5YuJ2lYA6NXOPMqrA4rmfXptgrCXIZv7hFcF1565DPKX1QzxtmYSGqBBrFEcs6
 dvKBaaeZA0NKe6BYqJnthwmRF9w5bWkUhp5Tn9/hdk6xFnGKBsk2UiqE4D1n6llw9dmZAeVWBop
 pRfA8z7M8ILrnO2+aqKjAtBinaEyIwltbKF3gtdL7heAo6rKpg6YcTDbfl4RpF2SMk8UtpqV2fd
 0itnq8y9DYlWyZc+yhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzMiBTYWx0ZWRfX8gr7XGZQ/I5n
 x1gG9zw0IPfZif30PdzZgqrujsLUF1rd0GySg6aXQh+quM5SXwCYvHpFB+pNVkqC3o6xRx/gHNL
 3jQ+1/Tv55S1thyxKAo9xeTtyTnQkk0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e8337 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ZeLjV2GcrMaoJBXD0FgA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010032

Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
DSI2HDMI is an hat, which could be missing in some setups, and it also
requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
mode.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

DT bindings for lt9611c compatible used here (not yet merged):
https://lore.kernel.org/all/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 127 ++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..069df6e0044b 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,17 @@ key-volume-up {
 		};
 	};
 
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&lt9611_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -209,6 +220,81 @@ gpio_expander1: gpio@3c {
 	};
 };
 
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	lt9611_codec: hdmi-bridge@41 {
+		compatible = "lontium,lt9611uxd";
+		reg = <0x41>;
+
+		interrupts-extended = <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
+		reset-gpios = <&tlmm 16 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vph_pwr>;
+		vcc-supply = <&vreg_l7b>;
+
+		pinctrl-0 = <&lt9611_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				lt9611_a: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				lt9611_out: endpoint {
+					remote-endpoint = <&hdmi_0_connector_in>;
+				};
+			};
+		};
+	};
+};
+
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp0 {
+	pinctrl-0 = <&usb_dp_sw_active>;
+	pinctrl-1 = <&usb_dp_sw_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	status = "okay";
+};
+
+&mdss_dp0_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&lt9611_a>;
+	data-lanes = <0 1 2 3>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l2b>;
+
+	status = "okay";
+};
+
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
 		    <&dmic45_default>, <&dmic67_default>;
@@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	lt9611_default: lt9611-state {
+		irq-pins {
+			pins = "gpio13";
+			function = "gpio";
+			bias-disable;
+		};
+
+		rst-pins {
+			pins = "gpio16";
+			function = "gpio";
+
+			output-high;
+		};
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	usb_dp_sw_active: usb-dp-sw-active-state {
+		pins = "gpio177", "gpio178";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	usb_dp_sw_sleep: usb-dp-sw-sleep-state {
+		usb-dp-sw-en-pins {
+			pins = "gpio177";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+			output-high;
+		};
+
+		usb-dp-sw-sel-pins {
+			pins = "gpio178";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+			output-low;
+		};
+	};
 };
 
 &pcie1 {
-- 
2.53.0

