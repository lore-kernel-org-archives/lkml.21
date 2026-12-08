Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758211;
	b=LEmCl+LyNTpoyDWaZypGYru0m2Y/zHW1/p/arsuLnTsvgvYX9syeRWT0lwJNgfBoWmsM
	 YBKozaICHMAcCrGl3GBJp2tEn09eKCM+lV1Y/SUrt5zDEFFdq0wnuSEBLN72idvh7xmPB
	 0jCRWhuyYET7FW0ym5TZAcAF6yuLFiiW2uTUAYy6BA1Lc6/OGtLIUZ3ou43M8XNzbSB51
	 RFQD3Xyt7/Wik9dZoE+wJiW2u4CND6PDWpVSksD1ymmynfuNjjCNVquIOms8LJMybaggn
	 XKQK5MldNgylE91P+UlFKeD2ltGETBlzrel9cAjpVlCgtGvQmVLEVtvkrIzdelWCBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
	b=XlGe2WJPUI9PsOyWSv2ZAtAYIj2/7QrCWnh115+dW1nR0P1IF24IKVjJ9CFcS55q1hsx
	 w9vEor50U2zRCTAMIC9osiioq7szANv8v+EgslaPuoJmRkmR40MGI/p+LJeKUfKFGrz/j
	 1V0zZQxK1/ipzUL05K8eZ4sF8EW9j2YcN2xSOGDfhhZYC/7nbauzAY1ZPZ4xqVzQGRwcq
	 Y4bZxYjV5SW+jTsfh39KLDBRb6z9jLJ/owNapkX5QHyJleUWbuKoUFjN9MxIca7PY9FzG
	 h4XQjinSpR1pFiYPmYV3+l7AEGvJLXVB5TTqqrqKHTq4Qv0qZj8o2eT1Fb7Da4YBhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/mnJl9O";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256D5606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/mnJl9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqLwP3066523
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 19:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=; b=n/mnJl9ORrC/qSqw
	/xENkJUZ4pRuJxTqpiPkNCaEBRfKETavnlR4ynwPzaoZSkPOmEY42agu0cKxVc6o
	AQyXWSDW2Qjj3Q1pzs+8DqNmmOkRhYXks377/urhtv71EohUx2AY6yRHHaDeSbHc
	DFYKGAhfYvOQodSLcJbOBJGT3FYPwIwFWRdJioNX8DDhF+i+uInrVjzxZ81GhFgf
	7m7XhRrQM8qNPqocZtN2v2IpZHmb21DW/cf0WFtA60Zghn2mrnuKoc6yicuD6xHm
	xsZwM3IHhtDgPQWvlKFo5kUq0TMuCDjhM8J0aDCqic5dnapZllyugenc2aBNncql
	94JdUw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebeabcxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:30:10 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d8f1605f88so31486137.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758209; x=1797363009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=Imgk2Nx6Xrz4GHfG6BJEvJtR1oDMyWktzcEXTfCxG8JvZ+xY1O98XAhkccOdMUeGOF
         Qx+60EAvKPtByQw1Bf22dfmOWKCI//7t0GajfMuuSUp4N4JPgvMZ2TK45dEtkhuQwPKA
         a0ZCcZb4CsrX29Je27EGIJQFNpuOONTkxr3Ra9sgGs+JcZdNDW7Q+UzCi0rdZ/I8biPL
         TJxgw0bhxZ8xYx9Gmp9Q4Hr+73WYKQW8/6vah0alK2DXIkeXgy2+jouQ98bOnTLSxn3g
         NbJOalvKDujXhFI90DA8ck/m0ojYg6KGkHrLYLtR+RYJyFnhbhZi+32XCmRH0DSAocT/
         pSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758209; x=1797363009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=SCK40pZEMZhem6MhvFBnhlInoRn+qdt/faOwefNPKMiwzEJaaxyw0mxbxqLQHxPcnM
         +APuckt19oKwxe99zOUHyeply2IxLeBhqoln8azHAa5bxuHyiBBl269DXXT+LJ2FhXH3
         l6+st5dCMom7tZBGxRGYSkYSxxoKnMFpB6OQyQSLvMQ8VutOQsaQ7Ie5wTceY2S90hI/
         H4tvoj8ue8u3Jd997i+2t2E/hNiwer2z9WkBwkgsOCHNEtCd2UCIiiGx7lEQ/mm301Z+
         hPpxv21sNb02+FmXoES/eIpSrS+l5XGinYqaDxwibP+upkW7xBZoq98FL4P02LDMJU2v
         177Q==
X-Forwarded-Encrypted: i=1; AL+hErGIsVnsl9eWTUSsnULuLM3wuXrRyckMmi0WBitFlx3EQRikRlJ3UrQv7tVFj6otbDCI9yE4qU8c8j5a8CU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYtq6HaayukeB+Dkdz4bkfwEzqXbW63qc6yXSz1JeqU9ueCy6B
	4tIyPW3kW6ccbXGA8V41xi9mCqW0+Fa6mm21XaQR93nbv59wgCJu4rxYwFhHqqALalFha7o5KBq
	t+yeCLEGCxAkweoLliQ2MFQvTghyg+1BZdwP/wqV7iWMdcQJmPKJZPV7kO2xJosjH7VW/b+npwy
	Y=
X-Gm-Gg: AZFdTZe5cBYNX8R99Yb5mnPRwPRc73xgUSH8qOAAhukv+A9FoHqnDSaM9Zyj5iJBvFM
	GtS7T/602WLGRGsUwFaNvZyOdu2z0wUIYY/ExuLhH0wHYRUiuya2IhI+fYegNJfPjwF44AsYsmU
	dQ8+Z8NzYqKQdPYZWuXvoG4StfS6peBiuFNvE8965QLNgSZdatdCEkf/MZKPnnmpLIbZmQUoDS8
	MuyivixY8cnYsBU758N9BQcHF6cFqpyOZIVb4ntBQ2yG0ielUhqmNsukzAXce+geK3xVpdWDJFZ
	iaVCy6Wk+LwLmE6TxFhOwSrDEX67FBeGaUTLp8HGGI721TEWtcxYO50UFmZQbyNYAX6kRA4NJS9
	k+xj0BOjxF8Vdr4tGdI+H7xXNfSMO7LQB9mrUC+SwVF0oMflcOCZc6NpT
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr144060137.29.1796758209204;
        Tue, 08 Dec 2026 11:30:09 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr143964137.29.1796758208106;
        Tue, 08 Dec 2026 11:30:08 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:50 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe the Embedded Controller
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
Message-Id: <20261208-t14s-gen7-ec-v3-4-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=vPJYo6J+bT4TpxLqA3/Es0jINXmft0N8ccso7tuTlUQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFq0Mm8wLj2Z1PgBgLmpCigouFWXLlQLmdBjv
 oYsRlyKW6KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhatAAKCRAbX0TJAJUV
 Vqr/D/0QDfAyug2lhr5Ym2SjOYpuFuWTow7i0LmSH0Rr+xG7mT4aj/fvS3nboaWsY8nQERNXVRO
 uIpJZeH0G3xb35pOrxCT2WQ/PXqkmsiIZgvaClyzNodOmHdf4iihlCccJ8NGKJBYs/a3YrWrTeW
 dU2RJseCzK2dz5qnHmsGJUWrrkzsqAP8NrObQeITAY30SEkXthJ4lmTTiJVcfuWNKGzBQcoSAWj
 01EfFqRGkHSrGAxDL+mZ4liWIBxjvS7jKIkP8fRqYTlbdoUu/l3Qp1kVXJajBihTCPhTFtBPduF
 2gPMpsZoZbZiy/o/fYTJffjEnnlhjvbhSBISY+ElwIgvl/F0jlixZRTtyu4b5hNTI8Ruv1CL73+
 yaHjKxjXKfnIljlyohlqIeHq4V7gUxWtyXl0eGi7P19Olu04E9zlTMGftJ2vX2Qd7TaI4o35r/s
 PHVINtHJ8hylmogpQEmTPJ+Sr369eW/StqzRGDTvsmQtVB/0JYOEufXWvuoSNiUOXNEZdXJRWuQ
 jaEFXb/8cGpqKRZijo1Ebk+oAsKCEvhxs9e4OPvlyxydWPDkU0xilAMAjRi3m6KLylmRN1Yn2S6
 /Lz/hLpaPg9qXEftkFYkEpYaXzFosjdVhiADQb+28KfnqiQG1CSTC08NRJlaLyWbu1k8h9yRGZF
 0MKUgWn6OC/uUgw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX0gOgcjKPIS0b
 afKhwc0wKKPG+RYL2qpfDrVpwH/S7pevvmdxIRs2CSxTubNJN3vVBkQOnzQvmzJ2lCptrM3sd8c
 LXl08I8SZOknzcrEUFViKCmALQnQKNoIX85YZqvtepcKyC/tPTIaEqcOPx6NnpcTNvrFPa7RXMx
 e8OpCS5zV9F91OHCskAUtmN6zAcKMCOKPnn97czyKUrKSFWb8fwCRh68WtWahSAMPS2R6jqR1vL
 f3ODggHYFpgF5YpeBb67hcE1kiEaMECVMvnbwx5PmH6vKbVGr9WE1z9eKhQGnZiJVihRDIooppy
 lKrLd9lFJ+m9HWG34yvsLjjI2IkyiYLDmVO5d2LUAVHGUTaw4zKhYhHTWYKhUgVW5j/n+q6jXHz
 hVuYFhDPd1wETxUZihaabeAKcZcZR1zS90wcg2vDJs1j0c05+a2pr2p4S/lX+nGfH8q7OJcISsp
 WZyf3bzx2sxcH40MUrA==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b185ac2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-ko0rdnKxUD0urDMsK4A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXxSLcUWoYHVDb
 vWVCD+q1zN+XgppxCV7CdzittcXmwBoPn9yacwxA97cVDw9uiWldExK/7Ls/DR2vNGd7ZrDh336
 6xH1yVRYia10j16opguYTlP7QyuVq70=
X-Proofpoint-ORIG-GUID: JDH86JJ7bZLKYn5oJCaB14wiDBTXyJp6
X-Proofpoint-GUID: JDH86JJ7bZLKYn5oJCaB14wiDBTXyJp6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The ThinkPad T14s Gen 7 has its embedded controller at 0x28 on QUP
i2c9 (ACPI \_SB.IC10). It uses a different command protocol than the
Gen 6 one, so describe it with the Gen 7 compatible. Its interrupt is
GPIO 66, as on the Gen 6, but the firmware describes it as edge
triggered, active low. Using a level trigger makes the handler fire
continuously while the EC holds the line low, with no event pending.

This provides the EC hotkeys, LEDs and keyboard backlight.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index c4b4eddf5e4e..a5ebb0f3a5bc 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,24 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c9 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	embedded-controller@28 {
+		compatible = "lenovo,thinkpad-t14s-gen7-ec";
+		reg = <0x28>;
+
+		interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&ec_int_n_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -886,6 +904,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	ec_int_n_default: ec-int-n-state {
+		pins = "gpio66";
+		function = "gpio";
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";

-- 
2.54.0

