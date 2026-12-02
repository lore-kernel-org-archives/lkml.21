Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222553;
	b=WcidssSdw8T5VjZTl8FbXdfkJ0BScnGzUOnP7Skpnp3u/+V/NBStFZOTkC4xNIJPe7JV
	 VjC3CWx503/tuCZp+rQoSjj0r9IbM9/zd9Pb5cTB8JrzIO/0rl27/R2+ZrOW1Bw3hzXuf
	 uHNvIyGqKb5Trkr/4i77ZpZOotD3SgHfamtrpcW9nbU7WBoiFDhME+u81+3HaMN9S2dO5
	 S/MYbDAEKH1HtqjrG5KI/gr1xcBbb/ealswgYXvO91wZsL6v0cbOZ0RnBWU1Xvi3mNrhK
	 hCcJy0Oyb9dI5PAx3IZuOSOER7dzspKvNywONeBmLe3HY0ani16ksPwQBJap08gNe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
	b=PkDigI6p49AYVxA7rMSfrMp6jtVZE5OsnaeT8L1xfHZ3IWjKpQqBT3hyL+eUEHjxjpv5
	 qKGs/FDT5ksbcFY/pTcY3FEuo2FuQMd28RJ+m+h4rQ24N2DMCY1t+PdgYZjnM6r/3lmVA
	 bY/Cq/I7G2AmDHNb5oUn315Ade9HoN89J7NVs0CuxDjwc+MEo6m52UmDFv6J31sjv/Cfo
	 wh85GVpTA4g9LAwRK2uFQPPbOasuGn13JwwG9JsXxQgJcQ0kwZFR7UBxvCz3AzHLJgmTn
	 MZNFIWsxRJzbFcGx5ICnNvVb1P9v+ircuSV41OIXLc4P37LxUNTET222XiUc8QHx3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/uhrHxr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iC4KSlko;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9DA606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/uhrHxr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iC4KSlko
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQMBe1054715
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=; b=b/uhrHxr8WYh1ChN
	+rsoHglaA4i3lYfOn3iLMO++3iLo+tIxVDQmk8VUpjRtShFTa33oRrgohFTGzfLb
	0MmJaSlsGsB+ezvs1mNqodEAejm0hS7eeEu3e9GPoEu1fhUg4dtCJIKNyEumrg2r
	LaUoTFBFGVBYiR9BwIXe1fFlwMcTm0bN9mZsJ+OZc5K/7tBdjqu+em6hrYGeEx53
	Vmw4q11jqhO8QYVx1K074cecNvzn0EhkbuQ2N9JEgZmEQxmA+xVplBjS86vGOewA
	YVbQ0BvF1TItXXHPB5aM9qufpbezHR3wHA6hFsZ5dD4erDjj0xYHnvw++x3egtH6
	XX+9qw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyr9pu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so12341354eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222550; x=1796827350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=iC4KSlkoffNrgcorIO70+02qVB5l7WapUq8ksrLqn6V4HMTImejYHRtljxPF0Z1zaJ
         0uqj83sGemD0H2E35uT9eIMQ9S3dRO8XY+0UPJ6e1UeBPcziuZD3Vi0pQ26MZz9fMVVJ
         UYICtYzI1Q2jvoLOjgst3ZQz+cEcQlVb/QPKn8wCxSfPTOsh1i43uSdXgWN9sCgbqTSl
         28yKLbqKA8uu3aGtUQH049blepM1/VsINQJf4rJg3J+rtL4TyOZ+8Mjb1htV+vNLjBvf
         FmxoZde/kqZJOmEnEJOyjJjfbF/Byd1PFwDEQMfAw4Xxxu8IRTao6A/lX/nuU0c3LZKS
         1mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222550; x=1796827350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=yTCXyc1/CActzOslfwvdhm8tcG4F6q/1DUtCys+vls0aepTP1LvtMjj/f8/ojgw+BV
         aA4L77ZbdAzFsFpy5FwhF6+DtAocvIbI73wAv9UTcAOTP2WGCqh+W8CpPQsKFaGYIW1G
         1epOXiHJyOcj2LW+XmD7L7AKmOFfoRrT+xpXYj074XsDsaWjirIyT0Tzw4ZUJGgTfhWo
         nt2RQxGPFIF3XuSxFrdPkUKADdYJ0b66M08FThYrWxUaTfzbpuFZSxMZqhOPmX4JEFq1
         lnYtAGzxnx8CAir87Sv1UEiTWIv++RA8dA7gtLLMO6OPR0LwVrQWmaHlN7fVZjkA4j7e
         QSGQ==
X-Forwarded-Encrypted: i=1; AL+hErF0Ivc+7h2uMQGff8LMJsCkbWOi9B7v/z8cCGydeI+BTecxCECTbugHdyrY8ibdGkLy4fl60vg1LBhdRkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DlM+XFfDRCUqq64sXvcDlFNE1p10S9luayR4LWhEc+sLUxTKz
	8ZMFJzwH0cLtNHSpF1GZOwUKH5QRc+1FLyMUlKEAVUL+3iObpCGVHe3KL5kXQz6z863lkgbBrRF
	LfbObOKfXhhJdQWTHjb4AS+82z9hMaWJKdhZjYwyjFRANquV3mrZhVtlljgOnJsmSe1o=
X-Gm-Gg: AZFdTZckCSv2xKURBHufFyFNUfwzQN26jyS+l96+VQ7m+ZyeAylEP+wJHQTdLMtrwWr
	ojARrY0UD5OWJsGXDJj1T3ZFX5zDucrj/VS5EkweJFjhyHIH3v6pXQNeF6FhAjoVGwob/U5EicJ
	+njlaENg2BIFjfCX6Feb01fZwPgTCdzm1P7hNetmc9xwcIyZjIoXATlBQCJ1vQoUC1pQ+6wTFJn
	vxlFkICHa6jqSS0jeH3y4yikEQxW4AEAGBAFBzocjdSVUHiQ3DoAstwC3bHfuMk9jfUqQ7QvzYq
	fM+4GwSjhfkuzw1odExubdVvop2wiRsVtCvFkb1bs8flqtEOpoGHf9qXZbNNr0XHa2fLC/YJtFW
	+fZ+knb+rGA3ABDAIzoN7wc+yAAOWYzSF7VtGlrXZHORnKiqXtlQhFv3Xu1DWnMeKwFfTDXJxGn
	M4NYO06G/lqGk4diKdHgso7ZlrW7iu5x/t4tAXTxCMRanfnSI6859S8UeFKEg=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077055eec.6.1796222550231;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077018eec.6.1796222549528;
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:23 -0800
Subject: [PATCH v26 2/4] arm64: dts: qcom: kaanapali: Add CCI controller
 nodes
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
Message-Id: <20261202-kaanapali-camss-v26-2-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-GUID: TIipQiERCEL9yzLUsiBSQtiwF3x1MjO-
X-Proofpoint-ORIG-GUID: TIipQiERCEL9yzLUsiBSQtiwF3x1MjO-
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102e57 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=09nyjJ-fxQ_OzqxZyrIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX0YtIebvQIOIK
 Ef642xJ2U5fHdiVn8KxE/XfhANtCu3IDDz8+JNaEJhTFgDmUpxE9cPAuFbGEew++KdgBCnq7bEY
 DN5D/DHHcE7047k+vTY7znn7/9G+gog=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8wBtHld3YEGf
 97YcjLENDEISqRbEZZoHwJZX5LdoUUInjcL0Z1+zuk6Vs9qUNOLBNrmPxBxUMw/rbVAGhi9/dHc
 aXZfmSMNpfmsrq7Mc1mWSDov81N7EfDbiT3RMit6qx+qJ72f/AUiJQ0/cUrS6s9K6iSwM9QmD1x
 AKMsKrw8HJ1N06wqUxb04tfz7dyISt4AOZpaen+UOUPYtzc8rR9WpJc1JKC+A6YwMJ2lWoOS8Rl
 iYlFreQ+PyKmB8/YoUlGJimUl9pfXzg0vfOcZlnyf+BiV2Lwjz+2lNUJ2t2O9Guyn3Yhf45ffG2
 2N4NzYuMCuYXeTshcJrtC02VCZEyA4T6lty9g7NNt9kpt+8nt88KHB9FhVBN1raEuTFSzzDzPfN
 hgjsV5fIQs681iXD4um2TKyjkGlOgGBrHm1xuBBCMDu1XJ5cEQNCxK9mljkzALLuYMqIQ4NMSNN
 fIgYxOqh5Q8rndK04gQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Add the three Camera Control Interface (CCI) controllers present on the
Kaanapali SoC. Each controller provides two I2C hosts used for camera
sensor control, so define the controller nodes and their pinctrl states.

The first bus has two CCI bus master pinouts:
cci_i2c_sda0 = gpio109
cci_i2c_scl0 = gpio110

cci_i2c_sda1 = gpio111
cci_i2c_scl1 = gpio112

The second bus has two CCI bus master pinouts:
cci_i2c_sda3 = gpio113
cci_i2c_scl3 = gpio114

cci_i2c_sda4 = gpio107
cci_i2c_scl4 = gpio160

The third bus has two CCI bus master pinouts:
cci_i2c_sda5 = gpio108
cci_i2c_scl5 = gpio149

cci_i2c_sda6 = gpio115
cci_i2c_scl6 = gpio116

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 303 ++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 807bca6d5bfa..382939c33915 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3763,6 +3763,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@941b000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_i2c0_default &cci0_i2c1_default>;
+			pinctrl-1 = <&cci0_i2c0_sleep &cci0_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@941c000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_i2c0_default &cci1_i2c1_default>;
+			pinctrl-1 = <&cci1_i2c0_sleep &cci1_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@941d000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_i2c0_default &cci2_i2c1_default>;
+			pinctrl-1 = <&cci2_i2c0_sleep &cci2_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@9523000 {
 			compatible = "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x09523000 0x0 0x2000>;
@@ -4552,6 +4663,198 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cci0_i2c0_default: cci0-i2c0-default-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c0_sleep: cci0-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_default: cci0-i2c1-default-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_sleep: cci0-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_default: cci1-i2c0-default-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_sleep: cci1-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_default: cci1-i2c1-default-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_sleep: cci1-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_default: cci2-i2c0-default-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_sleep: cci2-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_default: cci2-i2c1-default-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_sleep: cci2-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio66", "gpio67";

-- 
2.34.1

