Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725460;
	b=JsJY8TmQTpmX1QW0AUb/Z61kNCWBHugOroBWoFP7j7p6C/T1Gkl2zmDkt/yXDhbMZSQt
	 /rhEcJ2nwTAbgnJwNITRKTYTv8IOXkc/M+cHVjDGs1ZMpnXGXprRexD8gbDikbV/RM9P3
	 J58k8mvf6g+R5u19c6gI3zZP+gKXEy6iwCkAh/zMzOLZTlF3VI8Fc9CDK0z0kOQ5EPr7E
	 1wYMEr66rP5f8rbAbnmB5t6eGYodaKDFFxm/qZ38LGn48qHeu+pNfZ0RzuAmWJMu2tOOC
	 m27yc9mLp4wKgCTQCnl2tqxl21tkW+wvwaF+K3FyACbiQ0HeqHAbA/o5dlkOk0AGfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
	b=ttmiYOtEr7ujsmjLt1XH2sRNlZrpt9cpJy6po4vy3iiYJi5+uA3bP6GukCHkUqMB8OHa
	 +3Gxw4opRAzdb7F3hTw4ZB+XW5LKEZKmjlcMHtgViTI2jv/Nzim8ThgbjBXaM7uf8/qz3
	 urd78/l75F/YnpzJWc82KQMW1EvSKTmh/8+UXxRpqzFf3ObROXZCP5jDOzXDtKD5SC29C
	 o4cfpN0/NECjNk5Pi0xUPLj93bI2oehBCQjKSTWXBkU27JGCsEVbmVl7nnCb1Oez/Lb7/
	 vJkxgHqgQR0+whLfpamqbjx2BxJ7/hD6KqGDgD+CnfdrHOooI489kd7o8jg+BYkOxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034A3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R4h72100533
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=95xUFy7PcOaTKslFajOYL6
	BzKF09nYec4yv7eMRDMzE=; b=HAhhLssVd3YFtGeEO7sgKgU459mEtegpp0+MrZ
	qSxu8CbT3N8yVMe9xV//K1RiDSkciVIqo91GcUyaK6Kn6tVU2wfDTlNdbhKe5aaW
	4xobrsh4aVIrZ2DpN9CNULrRPEHHr+go6A56j3T00mDyh7+qRbOgyeJY7NXb32Xb
	Y+mUogG8LHPSOUEzOO2QF9wUCfhobXpc0zzNTcC8svaBXF6q4el0n8QEe2GWd6jq
	JZo1AwOZueWuEw8yXfuzKoP8KAAQouboCNwdLtr/aIMWtOtiCg9CRv82FUjIdbHo
	Owzljss1a4X4/gEA6fl01G4hPARGEHCMobSfO5FJW/eAqKWA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gdwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so73418351cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725458; x=1797330258; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=QEL8fqZDupgJPJi+fGWr8n+COBsoVsuknp+4+UWCWTj60xgfI/ZYWEmvYAzshu098b
         iq1d4A/7RElSJHM1nya8PzgggN/uTsFm4kzsbNRBJ2jVJV46oc8NFrEKZCrxYJgrfDmD
         HI6kR3VvjucZDleEZc4hdz5kgjCi9qXRWIl3FTeMBkoHZFMlk/GzvyQ89yLDIARHpKs3
         aON0iyvaasC/lDQU8n2HL1vb80D1HS0k3DvRgd2UBk66yp4pttkGKnq6UffHxq6keNo+
         ImKj1U8+GveY1GjGnA15Slrk4w0SLxiMG0f++7sTc501x3XYNpC3eMiRpAXd25oRY6/M
         sCCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725458; x=1797330258;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=O7fXfolbCzxLzU6fQOm68SsKZ5kEfkffOGMJwYxMQcNoLfqrRPZvecJ+zQgR/45T50
         xZ+4kqiHldo19eujXdWY30N+IbusVA8bEhOsWehRec2D9qNSb8AzsKhdP9EP0HON2qN6
         cc5EHw1HcLYdQQNxNT9AXaZskCwmyw8KTWsnK4lTsnC1ECbqbJSiHWUYukTuyerA9Qf+
         nE1kM0BM1idHvR+NEybHaN3B4xQNq2oObq2IqyWgrDXi5V52lVZRJQOqb7BWTn7lF42/
         jxzhEH/1bYszBwLgR1DdLZtfZTXS7NMauXbVmjL7G1kV54kevCrCRwTTvv1et8Azx4rz
         11Tw==
X-Forwarded-Encrypted: i=1; AL+hErFT5pB6Wfg6F0epTxyfq6++FWNb550788SLd9LZJw9GqOuOtyB1yhzBhAOF2TNpMkGu14ozjMJaZx3u0mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JT59Yzm5jZhdpVnyr+FeiFOp+60uTKYXrWGVgOe+Uh5Pw8dnk
	sRnsveF4EgfOoZOYM1l7iOfp7UgQb9cMgzHVUoNQMAlqYz5zBNxaBOcIq+c9RO2jHIaYyzGopLs
	l5lQVidFbL730f39+AcRrlk9p8i38ViE29C5cS9rJBgiZwTFLsoSrV8/aVqG0Rnk04lU=
X-Gm-Gg: AZFdTZfimGIx/1Vo1jG4MF8skxPPdl0QTkjXWjeTmPDKIyazS/QbrHDi11Wuj3aG4c1
	6PBVpPFm61lFYGYn6WqWlN4zQQBZysM6HmE1SoPZjiA7SOkDauyR2EqvRqSbnQ626hpCXDMCgJE
	feoDy39PchOmfiwASRg6FG2Hu3+VVZbcxNPtqPNCoXEqdmSB7EEa0XxbGMtmxpycxbIqAxce9TP
	OE8A3+6JYBboUWMVdvziafUtC06obNijbkR3NZNCp2Ahe+QPz3bJUkkpP9eMCoGQ/3O1KtBnKYK
	+uhpbv42UqEOKQ81X+MjugZWBAfLQit+CdSjwkgYlcjMq/vYlMBZhapSU3tklDHZwR6GMooS1dj
	lsTCTnR0tAM5HdpQ/h8sFmF/G5LWTRPVyIV+FZ52lm2SpyNo29EY4FYVsn2iN3AEZBzaLDvnqJZ
	85VOdUoy5Ex4LOgNwpyCtmamLTCktTqdjb92yXc1Et8A==
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355351cf.45.1796725458095;
        Tue, 08 Dec 2026 02:24:18 -0800 (PST)
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355011cf.45.1796725457481;
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Hamoa/Purwa EVK camera sensor support
Date: Tue, 08 Dec 2026 18:23:50 +0800
Message-Id: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALbaF2sC/22NQQ7CIBREr9L8tTSUUkRX3sM0hpSPEG2x0BJN0
 7uLdeHGzSRvMnmzQMTgMMKxWCBgctH5IQPfFdBZNVyROJ0ZGGWCMrYnVvVeXTDdCONNo5XhtZY
 C8v4R0Ljn5jq3Xw44zlk5/Urr4uTDa/tL1af9p04VoaQWRh4axbiW5uRjLMdZ3Tvf92UOaNd1f
 QPqfzGOvgAAAA==
X-Change-ID: 20260227-hamoa_evk-2455daf43d86
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3435;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=LHI1g/TIWGPOY9lB3MH1/coXDWdGAicL/Dza+t7nBww=;
 b=kDSmjE6bxi/6U9CcUYgbjJkWjKavi7cPl9wkEgGaIlOCkCGnuXyamtN78emDCQDGec0TciMHC
 MAO2A0/u0BUCHN8wwIJI2OOun6y1PVkgEo/4LdGs/JtUQ3Zv2i5SS6t
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3klT+uS0M8dc
 qU8x6S1LZNKDadoZi7OLrgFIiqHrnsHDCXdid7tB/hVzyo0hOYJE53d7v/cKBaIOvdi73St2htX
 zrtBmYb1sQ4LAO+SgRD1+fxfdhk+nnU=
X-Proofpoint-ORIG-GUID: _BqqoUzUk8DVX2XBx3W2Dui3GmMsMwVs
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17dad3 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-WcVRV4RF7nLA08vY8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: _BqqoUzUk8DVX2XBx3W2Dui3GmMsMwVs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX+jqc/roReoE/
 GfynVaxNv5aj41CakheParUFiO6zLQ/TxpagX1soZUSalh4Ihmyv5LRyBtshmGBZuJPZPphbB1w
 cDt+iI4VSXcck/X7DZfE+FL4ldExb3iaexLKbbXwTDokD44c5vc5oo6uu3a7gM37HsOBiwyoxd8
 Mjh05Sa1qQMsEj3mjS3qpVmV0NkdAwEsd+HmPkb2/9gdukPOndXpEnShh3fwSzUiVjSA+ELWeGx
 /oHVk4PcGmBaWXqvhQTyL+vTiu4XtdV+3/BCmP0sKCgBTPegI2P+F8+H6nHpTyyemKFqD6Pk6Ya
 nSy3wTFTMbO0BJakqarKX0ElVL9f+Qgkj575hHHF0sJAXySxxEByI8LYZgAx0hJrJ9/fw0tN3JE
 MRgMezzizfFplKgM5ic8fABLmurWerm7FQpbiU4lK9DMzlcx/4rs/FJjuhRnK9b43jHUFHmSELI
 THV3ttwZghP9TSC0xVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

This series adds camera support for the Hamoa (X1E80100) and Purwa
(X1P42100) IoT EVK boards.

Patches 1-2 are taken from Bryan's v8 [1], with the CCI pins switched
to bias-disable as requested by Loic, and the csiphy4 power domain
fixed to MX as it sits in the MXA domain. They can be applied from
either series; if [1] lands first I will drop them and rebase.

The camera MCLK pin states are added to hamoa.dtsi, and the boards
reference them from the sensor nodes.

On Hamoa IoT EVK, add the PM8010 camera PMIC, the CAM1 3.3V supply and
an overlay for the Arducam IMX577 module.

On Purwa IoT EVK, add the CAMSS node, the PM8010 camera PMIC and an
overlay for the OG0VA1B sensor. The X1P42100 CAMSS binding and driver
are already upstream.

[1] https://lore.kernel.org/all/20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org/

---
Changes in v4:
- Carry Bryan's CCI and CAMSS patches: CCI pins use bias-disable,
  csiphy4 uses RPMHPD_MX (MXA domain).
- Move the MCLK pin states to the SoC dtsi as a separate patch.
- Add Purwa CAMSS node, PM8010 regulators and OG0VA1B overlay.
- Enable OG0VE1B in defconfig.
- Link to v3: https://lore.kernel.org/r/20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com

Changes in v3:
- Rebased on Bryan's DTS changes.
- Added the missing PMIC information. -- Konrad
- Split the board regulator/pinctrl out of the overlay patch.
- Rename regulator node to regulator-cam1-3p3, regulator-name to VREG_CAM1_3P3.
- Link to v2: https://lore.kernel.org/all/20260508-hamoa_evk-v2-0-3ebdca3e4ae2@oss.qualcomm.com/

Changes in v2:
- Drop src clk.
- Fix typo. -- Konrad
- Port the code from Bryan's IOMMU, CCI, and CAMSS.
- Add mclk define.
- Use the unrefactored csiphy.
- Link to v1: https://lore.kernel.org/r/20260227-hamoa_evk-v1-0-36f895a24d8f@oss.qualcomm.com

---
Bryan O'Donoghue (2):
      arm64: dts: qcom: x1e80100: Add CCI definitions
      arm64: dts: qcom: x1e80100: Add CAMSS block definition

Tingguo Cheng (1):
      arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera PMIC regulators

Wenmeng Liu (7):
      arm64: dts: qcom: x1e80100: Add camera MCLK pinctrl
      arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V regulator and CAM1 pinctrl
      arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add DT overlay
      arm64: dts: qcom: purwa: Add camss node
      arm64: dts: qcom: purwa-iot-som: Add pm8010 camera PMIC regulators
      arm64: dts: qcom: purwa-iot-evk-camera-og0va1b: Add DT overlay
      arm64: defconfig: Enable OmniVision OG0VE1B camera sensor driver

 arch/arm64/boot/dts/qcom/Makefile                  |   6 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso |  76 +++
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |  29 ++
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                | 555 +++++++++++++++++++++
 .../dts/qcom/purwa-iot-evk-camera-og0va1b.dtso     |  76 +++
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |   7 +
 arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/purwa.dtsi                | 103 ++++
 arch/arm64/configs/defconfig                       |   1 +
 10 files changed, 975 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260227-hamoa_evk-2455daf43d86

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

