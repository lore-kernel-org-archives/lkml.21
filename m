Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725479;
	b=EvpGjs04mSetbYsOfFZ0VI+nZALlyPu8ekXSZCEis+LTLta60BMkUP7n1njOgksigEbE
	 VS1oUIDuWL2egEZnxGpa07Wpaz+9d/K5HgBoxeApmhLhzkAmrHdAG69P+FCOc2BxOzYhI
	 tC6MeIJ54Ls+zTIoPgJpgmknJBDFhFQfrqR6zChIne+ylNmvjZoGr3yGmz+0ddyHtJxM+
	 NSy1ygm81F2NGb0uLF0xw4bIusXxDDgVJgZhKt/WjX6a9TL7wb9b/bN6lmR+o4uTEP7oH
	 SZRbVpT7yTpCbzKlC7LCT6F9ZrY/bHmK5H+UD1X4kgkWGQmmKyoyXkVwIGgr6Lhvpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
	b=ecfTgoXEG10ZQrt7Yx4ZXP+l6ne9fvb8bdGYRArCN87SgWTRAiP8knrLQcOzeKu9Ll9W
	 CvODOeUyFyG9+JiSCrIwZBQ9KPDXLUcll8qeimdWPbvWi1YJK+QKPqQTs8lUL6CiIKOv+
	 XjQKq+Hl+l5sOR4JY1vFsULMFPJnnzA2dl0G/gPZBHuS58pVO4OKkr/NwCZUFgUCBQkOj
	 OrubMNg8KqFMp9GbV64SrPEczFeutzFuhUdGWDe6RsPMssYDEAmDEHYuvHEsrZQ/y8Hq8
	 qq2z/mPoTKxgCMcp3rlnHMLjJKX/9zflMa/UPHassJ1DbzOg0P3OBs2A3RW/3CZXEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6a6nnS+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bg08FuAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC935606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC935606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6a6nnS+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bg08FuAs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R05i2100393
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=; b=H6a6nnS+n+nLftD3
	zVyjaQT5CEpEyYE/7QYTr7O45DXQ1QbRHh1S/Qq6TFJj2kObNiemyxCGe4hBtYg2
	S0t0MqE9K3vWiBZq2qXTztxIcISlXoJTXO8S1Pf5xyq7eJK/dvfhKlju6CScfy6m
	eXtEXYnDUxJAcgaWiNy44vZTFlmCPO174HpPzuXzdGy3OiGFxJa53W90BxYR5Utm
	gYbVzYiHaHA8YJAeC1tWbl947n029CBtI3xABEZItlkgWzSeYSZWVApW7Dfx0VIu
	clvX6ZUr2J+XHWqDo4MKGghgQeRLYk1naVrKrQAasBh27ObuzGkmhsHYIzFgGVpA
	/GIzMQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gdyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:38 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e1950a0dso84457366d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725477; x=1797330277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
        b=bg08FuAsPxKwVkmp1hP+FUZ0BrkPz4pIARC5xbvO8EyoUpL4L3r9zwBUcFhWxGAP8O
         b/etTjLdpqlGoRxMrdqYYTfSRrLwjdiFHi9fphXYt807m0P7/kmfWNJnsS4wiw3cria+
         3s6vRMWzNjSScrGwJeo9F1O8MGYb8JEzCLij3cd/X5X1uaMkcMQm4NcT9QwuOoOre+9c
         30b9s+D6RZgLEL+/TbvSGQozGdURocZylvJ634HmWix6KXbzKh17uEebloIldeDhgKC3
         zSxRk3oFemTGHHi9CTdXJu/vJmlGjG3tc8uudXB0Y73i4/56xDZ+ez+VJR64f7fB4bMc
         lUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725477; x=1797330277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
        b=GTiquu21KsEPnTK6B3eoD5w+6a0hGuyDVw7Up90ov+YDeSukQvJfglYbz+fSeD954d
         HXD5jbqGN+Z/0auW+5R1g8dOJbXzIJJ3VCxVONh96jnX7S4hBppQpxgIcGvsGqxIsUrp
         RFH9jNbqtl42sJ1AO6XAD5SUCmnP6x9pMRv4tsPDCfGa01mYMjCnqdNKGy83TfEMuVJv
         CGj2hDU8cQ7LzH76ss1Iz2ngM0zqzoFgpZsb0en3E+/NY0UJUuBwsDkb5O74RJi1Kdbv
         vHU9dlDZyJGpZjN4zyzxIVFx882NFMopnxnLx9fUcE07lz6X+ojKuxGz7+sywI1Qm3pv
         WVmw==
X-Forwarded-Encrypted: i=1; AL+hErFSApAh4t8EtMAGQkuvRfDPPa8RL6qgnzVIzdex1tj8ktm3AX9x2+js+IDqb2XNcpl/lpQS8V0yeB+QWNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ+0eY3sk9db+OeaP1yWyaMr4bagn0qI6tztuSuhtOKc5hUNMN
	MNsSFQs/IXl+fPWn2TOzBeK5qXQsqHa7bHES7+/PCg6+0y6R9ZkHVhv+Yl7rMFX7MYa1RzV8uwx
	dwTJ1LV5BQquWA4IguWyOxcUDMSZJQL5x1aVAQPDgEGmXDErKWkroqtvJXAX2mARAswEEUnfd9R
	CNtw==
X-Gm-Gg: AZFdTZekoltl37JQhC20/1RT/MbKpasEcGUzqHPXaWgiN0uWN6W7DgFvGj1mcy+hZAo
	jWVwetdD7uEQpqXsH/ePBlQAz7/PCSO0ZsFHSY0hQgBhTc05uGx7GWi7Xeu2HUz1l07MDsvh3rC
	EKnUiCLTUkksHs5UefhNNaTYABqt11c+SpaLq41Slh18SzG5rFw4274jObO62M3jbEqni+bz88S
	cooItzpYuWmIbeCW23gNO9RD2RxBudOM4pjiM7Wv7Qg7n6ZiziBSAerd8qZ1Q9XyPqc7lBeDIv0
	EECFnPlBpdFkTjKrJMJO6j9QloSvhEQfHlQ2zfw7YrOtGyQ//LX2CXGmtu/0E+I5HUdECHg4ozz
	+0lArWBN/nvvBaYFKXYaIPtZQukg/T7FilW1ldM+jgdNCwdZPSXtyeUE/pzyp0ze0wUO0CA7LPR
	Lt9AbCBbv4onY4Alw2Ne0wKRRDTRMIBgwE7pQOhe7PnQ==
X-Received: by 2002:a05:6214:5090:b0:921:200f:c7e with SMTP id 6a1803df08f44-921e244f3d3mr192704406d6.12.1796725476955;
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
X-Received: by 2002:a05:6214:5090:b0:921:200f:c7e with SMTP id 6a1803df08f44-921e244f3d3mr192704136d6.12.1796725476553;
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:54 +0800
Subject: [PATCH v4 04/10] arm64: dts: qcom: hamoa-iot-som: Add pm8010
 camera PMIC regulators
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
Message-Id: <20261208-hamoa_evk-v4-4-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=2922;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=OqFRAj+bpMxzZ9IaNWDpXoHbctTFaVe9wTgWH/HvX6k=;
 b=9GOBFXOxq24AkAz9Iv/RFB8QAOCB/UhKvlayHXvLyNNrrJduVrApFPTFEWSegU8+Lj3glADRa
 g7ei9yjTQVgDeHIUPVmtC0gQIcjFTWXzs1w+b/h8Pcrx8Eb6czalnXB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX9XRzoZZ29f9i
 ceXQT6cHSoYJD3S3qIotT6cDYS6RShw2WGffv62UYvBiy0d1jgnHJ+T6QKYoE4+P4ZNQIdZaT6M
 4uAuu/wFe5SJ3fhOoJr09LzOI/CngZo=
X-Proofpoint-ORIG-GUID: ygD-6CPBgu_5NjWUDaqzUkRlhkFnZbaZ
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17dae6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: ygD-6CPBgu_5NjWUDaqzUkRlhkFnZbaZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3CYoGOxRcCod
 PnLxZ7OqDB/jIJW0VzPIxVKTJX/MdctiUSgMg6cgbNXorbCYjSjdHXL/UfPcYMOn41FISE23YdE
 0BpKFw+xc3yS3ywkWuT9WgW84tR0yP4UomzHFOat/Qouo9XOcOF4Jz7Q5gonPFJymHWjxFmrf6n
 t/vlGUS93VwHB6qxUmWlP/EtkiNMcU/75fS3V92eSvZecMFS7eNb2PZzxcaMnnArOJO2BfP+4Wa
 77GgsPkG6zTfRtj1Ie1qr80XbrAmqnL/NFALLBpUoUxaop2HHPVO2DNcdXqTo6GoWWaq5kL1saz
 wRrmtZnns9Ljvdf+AdW5vt76J42PtZKc6rCHXfAx5ZaU1dHCVNJv4pu2KkSgCFHUjOyCu9FFQBz
 X7NJPF4ilkMIL4sFzwkxtMQfzZM7T/DJZp+J7HBjT0INfaFaqwmeow6V+F9fhZ+qQoktrmnGfSA
 vhkd2ORhVO+02nPSm4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
index f139f3adb93353ebf99e65d8bdda4e9209e2ef00..8b557455defa745bf5dab94bf5086001ec4bfab0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
@@ -376,6 +376,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &iris {

-- 
2.34.1

