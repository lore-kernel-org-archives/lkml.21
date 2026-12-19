Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655133;
	b=bJPTWG8OoWBigaw3K39ZkVOL/YN0wRHGXZUSxXBwh/35ktitW+xCuVUV4qHbJe4i+InB
	 +FBQtuqPlcLMm4LqtXq5P2uzZuOqLeshSjqd8UUQx+hqqKACL/XwdGv3yi39e8XTgoPHV
	 9s0j0HKdZbpau0ORmyLo7pd+aAb09tXjHs+OtNKpukRASJI1brnnhR6o+AAryddZCE465
	 RR+CJA4mOiemhRSekXm9E2ttoQy6O4tQSrS8oFB3BAzneX6S1RcZXKF9BPPIxy8SeEUF0
	 rxdn1jAcL4A6WgaahRN/DYg7/3pecKqziGVvA4RSjDcDcPBfuuFkwIbJyYUbD4iSshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
	b=XkqnxUoJDFKZn2OlmfW4kY7JCu3/7Qp07NZBRg9D1tXImr2nnbG09zscwnLWzS2PZuxq
	 dmXxT3WN0OAW5+OzA/YTU4YhTx9igiGNUqfFQGlpsLo75W1r2VkOlEQmVPap1Ff/+hYLV
	 DgLIeFu4C+VwGy7dGivrf3wGsEdr1QRDA8beZT6XWbchmSTRmgOYbl7wC5x4ZvqqLJXdf
	 3XprkqTRMszBSWcDAwuKLlZgXN1U4oUx1UNoA9ApwMJSvfgkPbuhlbRRbhtvY39Ia4WCX
	 N92hmJR+5HjhIAsoBA5rmkwQ3j2qhT0PL0U9hKBk1UvfD8QziERjYmC6dvlkMORh/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwXT3JOT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SqPCBUWW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03292606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03292606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwXT3JOT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SqPCBUWW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2ktPE4108037
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=; b=cwXT3JOTJcsxX/of
	P4O74y9eb4rLYk9UAQ+uG/kiNlsy4yeczEt8mPGbAMPdNoI5pGa7EsMGArz+ajMw
	UOAR2u3dVZIHe4b5oq+1Nm2pLD96JqkdkwDtbEXdvB/b+mTuryJxzxotIijNB0d5
	WYads8yPs4BjhwYvgdc0iW1ktoA5zdjZkaS0BIuh22EfcpnyVSa9EGKhVjZt6nse
	Q3BWwUj+AD6CCNoSyRAHzZA8aCQPvT+uC2lZY9dILbVAarUSESY2stsllyUsRygg
	FXYMpclmOY/VUVn7VfTpPqqZ45mOatB7qnamYrbdeMjVesPnPCrYWIrmPQuGxE8a
	7+pT1Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrraq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3034013eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655132; x=1798259932; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
        b=SqPCBUWW3TmrrHHreRSW84+RU3mqrP4vzktQtxQkuxGEEKIJE2H1iIgJMsqHTvqG70
         irXSxr81JXV2mYxNMDugVjwBX1HkR15TB3bF/XfhBE9TQOoxkSyMTdtzlkDMQYK5lQWQ
         MJrLarYYrFi9gN0tjNXu+68sRFJNiwaSv5sejhXLkcvNgLUUJafWWE80bYsu2QtNx20x
         rFLmYGrNQCHA0fS82Rpe3pjDhabW2smzTrtYQDlI7CYBfn3waCBN3M+fs9draEJlv1rb
         7v4lo2fMu8hkOtyIHAgAM8LBYGU6tei6XdHBdSOzpUgT1Du0/Piy3ENkFAT/Zf7j+LSa
         JyPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655132; x=1798259932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
        b=ZC6UiG/iajLovsLzNAAncwIFwbv9//3e0SDtNIB+2df0fvKpavy56sV7p01UGy6dMf
         whg1bJrG2v3hIg4gtqwMiFudRzD1h42i/KY+MUnS4y46p3+P5rKvCvVaqqpvtuJ9Hn9E
         Ld5nvvkjymceBHMPgT55+kWP7MeTfTL2qzczadz4Vw4Bbt/yiSnO+x3HyucMHz+YqRAj
         dkgUskJBDcLemuC7iNT1JLO4lkATJmjuK6bGLXhQeO6xMen/rRxYNFo9H9ucUCoJPX2F
         80nl3tHI+vwqcm2k9qJc7Jx8kZ2q9P34kISWjViFEBeYuXA24Zhq/F+O2Qd8GpfEnBOq
         WgKg==
X-Forwarded-Encrypted: i=1; AL+hErGo0Ls15BaY+zoQ6E6JrNZ+Vv8ZkXKehcJAop+i5paZHYuQUTCmFbMcYub4XNBTLrBZGyF/FwLVmPuf9A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpOKTMFnGXHqn3U+AniURm3AXGjpn+GG35BYl876qs9IbIvpry
	la/7iLsBhBIvyoVnB2MpClbX3HfDErtkoOUQk3JG72Fj44rNlg2Rd2bXg20bZvXlMa8FSQryKT0
	5wSE8Bd+O0xzMW1/hb8gIUpCyHKRcGMfTspiJvN7WjZi0q16ywzCcMGg/+y9WTwf5AR4=
X-Gm-Gg: AZFdTZcmQgWZZaMApu3mzsj7ColjIxJJWS19RFI6CI5M9geScHohNX/OanNOT3Zl81S
	TVRtXVtwgPp8rsClOtDU1h5xAAxZ28CEFE3Jl/wODtK652i3ygogmWbzeXDrjBxx2UyJQdmq2bL
	KxSSTPW4v0Lh6qsB/HIN2lZm60vRmBhNxudOiQ2IVsOgjaO9at7xWghKq+TNiVK8V5xd0A5u+No
	X9fH4i3EoOVk1K6JOR0bKgwdVMAkZ2yefOA2qaAAi4daKqQGdfPaJXJuxTkp4j6kaMhoKN5A0JW
	GNCu0v6zLVCOL5Qh/ZaMTv1mBuuaP8+Sv4a9KhTL0DBPxLHEsiFpsFxEEbe51l0G1kBHfhDsjV2
	+SdyDV30Vf5KaqLSYsedw/2E4uYPUdArzVX4L4j8cbSelvUExsDpRrqXXyv+rMB/yN13XY1kRPT
	p0z3CKKOgC2Z1bAkNHR85kgrysSzYStKOzt5T4dsF4/eA+V+9zeTohDgC4e8h8iKovSYAQDLZZA
	vgzsRLGrHSJRm9j
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr1064963eec.2.1797655131600;
        Fri, 18 Dec 2026 20:38:51 -0800 (PST)
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr1064922eec.2.1797655130859;
        Fri, 18 Dec 2026 20:38:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:15 +0530
Subject: [PATCH v10 05/12] arm64: dts: qcom: ipq5210: Add support for WPS
 button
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
Message-Id: <20261219-08-dts-v10-5-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXz6fzg32vW1p0
 rgSVerxJSOQn2U+p3eVGz75qtYsv3A9B+5KMCdZxitmghmMVY8bUu1fLb3Xcvdld6U/c96S2l13
 ofmvYnQSo53AFY39V9YDhzJsyjADQZ7A+xJoWAhZIM6WmxKmFBwpcfheAJxMi1CrqH12y3HD5Z8
 7xJze+/cy5DofFsxjyJ1iIVPd3vqhYspOhDbcVAsGEUpSV1LX9JcXI6kbdexmHBheWln2HUvRVK
 u+KkruFL0DaFZBHQHNuuNwKsrJ9jvyRHKPRHgzgWULftvR8hCLZppOXxfhlWo5uPO9V1UQrIl/1
 DMEv0D41SvOt7AE0N0LgqzOr0pCmJ0JJ6j70VgMXdnoFZnxMjeRlTfyAyGtcLIORZ+mFxWBZ0It
 kz5JIwX4UpPEaxyHg+rrbpLFClCFq3IqyZMFo/hTQVqyXcNBPNlQutdFtqK5UqDbO6jYBQvHH0b
 IdfM0ebQbGn1F1upR7g==
X-Proofpoint-GUID: 9qIrimq0hGsm2l6OkVkCOslGPda0Stp5
X-Proofpoint-ORIG-GUID: 9qIrimq0hGsm2l6OkVkCOslGPda0Stp5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6TQwbqHCAQrE
 FspHxE5NmHTb3G7NWjnAxzjGrH3zgaLuBR8AmXCFvMK9Snj0L+hIQnqiFAFKv0JMiEXLkQgu/5B
 lvkQ9RIdzCi+X+Im/1NSpu5foCa7CS4=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b260a5c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=nVy4eOtUigsjo0hPaBgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add GPIO related nodes to enable WPS (Wi-Fi Protected Setup) in IPQ5210
based RDPs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index c7db3ad5016e..72db2886b3fa 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
 #include "ipq5210.dtsi"
 
 / {
@@ -17,6 +18,19 @@ chosen {
 		stdout-path = "serial0";
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&gpio_keys_default>;
+		pinctrl-names = "default";
+
+		button-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&tlmm 25 GPIO_ACTIVE_LOW>;
+			debounce-interval = <60>;
+		};
+	};
+
 	vreg_misc_0p925: regulator-usb-0p925 {
 		compatible = "regulator-fixed";
 
@@ -138,6 +152,13 @@ &ssphy_0 {
 };
 
 &tlmm {
+	gpio_keys_default: gpio-keys-default-state {
+		pins = "gpio25";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-up;
+	};
+
 	pcie1_default_state: pcie1-default-state {
 		pins = "gpio29";
 		function = "gpio";

-- 
2.34.1

