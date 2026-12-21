Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=OOHXGxypSHGYT06MBfuNChkmBReqmRNljRRau60NY7GbI7zoJD46ZtqqozuERmgml2CC
	 K2TH1ZWHbplWqeOFx9A5H4i8O/9PnS2gzR/3Q6ouU13qY+YdSLEwCz3umAZfvF2Qn5HP3
	 LdCUGawCaUU3JbHsqFACiCuwqn8xjRF8cyhK06qw9AnUx6syiVL/4qX8LBHbXUfAAHuJ0
	 039uzgpZc1qRXWpsb/t3qR4kA+w5GyEUg09gKci8DOb7mUF5wT7CgpKQolT5XlAPLVWxx
	 B08Ex1vfJzodfPNEO+HZIIRlwz5Md2otO61emi1tgXlFtz1TG08R8BZLDGX468+aKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
	b=Iy0WAahEyfn1iT69wzmHkU74vQQ+/GaD/B62C+kwzOYGbHyVDcDjYr/grwOTMl8DK5Hy
	 M5g1SDnJpBfOO78n5vWpJN+bwPiAe45ulhGOumnQHe0JH3awuPxO5unka3Mv9QKObZFFw
	 ur5QXNUPsInJeaj8XFTCnRE7id2Hu9QrsNrOjiMbiNAIoDsDJ3oj0jm+WsLNaEb7zRG/G
	 HCsPNuoN1s9qMMX443b4vMk5Z5WgdcJlvNNSN4+biKayreEnCM2flcZVq3nIZkzgJLewm
	 KnUhm6iV2DPyvn0Ya4fh7jRYAF00Xwm07MfnhJOu6VPYwZo4AkPi6xb9V+aYwKd2fGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB23606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB23606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aoGF096092
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=; b=KrGltxQwSUdItAuF
	rJHHvUfCbylWBjBRxTMmKX1a+84E/iVA65CsNtOuQ0BQSulKyZ+RDKJmRxT9aFML
	9XD6XLPF2dCOeTD0W72QFNsNiE4yn4FVvump/6wiXNBKFJa3zBND+Q2YW1JwTO8x
	xDN51xvz/VCT6QIRKcjocR0N2oagjmmwkTY6Wz23QvssvUht9+JkfDqOh0VZkIRX
	a+zV9dYLtAy7Ob3XPbRKi+txEFHfOp5V+MFBDWVFHtMJoHH6ctgh39ZqulkVN+RZ
	lFXik7AUwpMPsBqUVLEfpLhXQI4lWMdyeTMhVCSSEZESwDMh4JZSJf8SlVL+IUJv
	jr8pBQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfctgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f52b177bb7so57591245ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=CAy+AOOY6BZ2uCScmXO/d2+CmtJpM0GYt8HYbxU93K/XERQB1qWarjcXiShgSVAD3P
         ReD/L3/wmWTBtD/h7QZBMWw+NWQJ64qG1aYwPJt06eKBTTiKxDYH+Pcq5q8x6Zp/6F5A
         pbQM7cyiPrLBnx5oE4qBWoQu9tn9lOOP7b8KsuACntnvneHsB/YOSBDQZ/PugETgLOfE
         7i47QkPnN8scW52E2eR9YhAaTfx+dnBnnxi3imaPe8DtTKwGBzDMZYMis6iaD/WKTEZn
         F0WGmH/9XXZwICllXA0kK0kkOc1Oub44HA9tpBH01n0JBRgaFkimzc2ogK6h8pSSrrAI
         EP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=v5Qo+V5zfZN/uOLhh/C91FA8wrcNSK3+ipDZGMirUOWcPH8A1lWtXGUJ/bc+lnbwyC
         fmzzNGKwjdVOvHGs7WgNA5unTViXF5oKPVX8u7S02O8b3UOUhU+6Ni2do2Vov0CVSvbL
         jmr+EbC4tV/Ma0hAaFmm0sKejLbC3kGGTrDzYBpwtRdCNsutY+1qZdqSOdQKWONQ2938
         AmS0imBZjr+/vvTAGc9MQBJZnE7L0/lRF0Uc8WmZkzcBMSX64TZReYKHSE3WUcp2AYGB
         PywkBDzhXpyE8IS7ykMQ587NOo3zitK6bB2eHR+381mqRHO0yKLPqmfzK21rHjaNC3u3
         EPIg==
X-Forwarded-Encrypted: i=1; AL+hErFS4wGvHl9qNa7QOW0CbPEZccdkaTFcibn0u+b6UN6IRJoLf9eLttxOjwBjtlz0hDJJBgzxZUtS2WWWGjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc/bPK/if2+K6FaHba2i+qJP3nLrZ8fIhFwRH6T7bJVqL98JhV
	k+QGodZj2KxtlBcULxMXrhSfmDzn2seKPon7j6pOy0bVQfPq5qUvGDVvjQFsVYrXQRjcRuMN2UK
	Me1RlkpCnw15sC7FJgyAg5/NiX6jZ0BGnnIOH02uuSeJGwkdI0v0WyQXW+aZywLcLBOQ=
X-Gm-Gg: AZFdTZfiash+eLsUOXtl5iBEhZPyaycUkJmUC/Q7sca5Ajy+u6dRNizos82+YNJLFto
	ifbN3kr8FzPVL7PbM02PtN2SPgl/zeJQHvfTBqY5SJDTACKmuJDu0MaXAAQHy7Ln3I2dJbJlCF/
	D087rWf3G1pvdaJR7onjAsdDmSOFzGEER0gibxpt2Th9yGMTpWH7EvSMrBnEmW7AY0Z2rKhcBJf
	DloNznjc/bsnpAlk6WkGP+wYWC2eIOMkBtS7GvRMj3SbJKYsvIE8aCHgk1yZLgbfbW3n953osmt
	zeqFQo7U2RkzfhuRtSG/cIaVYc5r3UfqnD/IDwN7o8ETwVnajQKl9p099RIZm7XCqGEzbsnUUgW
	RldoDgW4aPVUoAxeV9QxO4k5BHckLDUFNEOBlitTTOcpZD9XRmRDItbJKXFtVRmjlKQrW8e/yaE
	bez5xqzUN/
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971445ad.22.1797833768042;
        Sun, 20 Dec 2026 22:16:08 -0800 (PST)
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971225ad.22.1797833767576;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:07 +0530
Subject: [PATCH v4 09/14] arm64: dts: qcom: sm8750: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-9-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: caNKBwXiPZk2NGpyBnSk4_UKfBkmTCid
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6UifS6Y7bdtH
 oGJBiPtWtAtxG5lZ0WjVmXfF+9b08WsHt99vUHlPFEihhTYuqvH70ava6iNv4duW+mxWPqABhwH
 eta/X5bKmVGETXBz7cRjZ9wKxwDRNn4=
X-Proofpoint-GUID: caNKBwXiPZk2NGpyBnSk4_UKfBkmTCid
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0lHjM8YwZ9y3
 vxN4ZpF27Q3mNfWZ6KS15hCHlQH6d997hy3XSzJDBNE5JLVxg5vZDPnqZyw8hPM9wk3Hom5Iq57
 o6GmtoJoO7s8j0vGAk7FjQEDbcvF2MhFTpDnQEKweoXXl1hz+VK0NB8MSZjl+A4lKexwNl2HfL9
 nubUBc8C0QlNt76cZTVt4fW/zcfFqhlBKafIcItH0zeYk1VzBhZVgqIVE+b7TiJUH1cN/IOzgYv
 hHsKUVJuZnBzoyrI/uLWbgypo7gQ/DZIUvByKmW83Mihx7UGtjKd6c1A4fhBdJDueotthwRJBku
 QmOBcpEsykRwtlipQ0M5/IA5MSvHlMkGKgU+hhjoFc5W+Fug5daP/9wC0IEvTah3ta9AuLl86Ao
 0x0wEED+BUKwV8wOcU2wQxHokVytY4jVhz8s8UaZJ+2IrKtcxz5/mZEcgWBnoheSSwJ18exCk7O
 3QIUw5R+mtERx4ij3lg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c428 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=HUH64fiotF6NkaGqlAwA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SM8750.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..2745a95b739a23de7a11b04f3cef4a55a5972194 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3268,6 +3268,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sm8750-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,sm8750-m31-eusb2-phy";
 			reg = <0x0 0x88e3000 0x0 0x29c>;
@@ -4127,6 +4141,13 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

