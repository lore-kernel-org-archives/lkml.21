Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833790;
	b=GiK3utps9wi9nNztx/wAfgann7Bfkjf/uGk8nr42IkNLEpGpIlCvF2EzYZW+Vw0eeayq
	 SB873qRhCZxZdhDUWsUb6Huyf+YKGz40DZMT9FtPDnst04fTt5JODcefgoqyMpAst6mI7
	 VFbDx9nmE05gjNDmdXPLdpSZk+GWX7wEMpPsxyU/W4IQvk3CCVgMBs+ikkpsTHvekda6K
	 XVhRjiXf5+iwVg5i7VRDn5RtA/pmbH53dnQTrdiSR56Yki6PCfff56UubaG7yQ0owlolN
	 HQtZsJlDnd0iBkfh6ATp1BmkUJBZYT7CjBkxGi+NE1Wql0ykzfKaOz0dyaeuL+BioEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=pdFEjCytcEpT6syzQ2cimemjedvX11F0J40BVz0ZBWTIiGvoybyG5k+L57JRBwHXCKPP
	 SKmktNV/A5Li/1tyEqSHEws5HdW60kj7eh6O4efOw9J30Am8p7qwtRrG9P+AqVNh7mFDg
	 nAtn9As1Gx/jVtwapG1oRs6mj2in2cSMOKX1LUsV1jVKudahUUL1ACgNbnryqltYbEB6t
	 9JICukxBl9M1l5iX/wiFb+evBVL3/gmC+WKy/Oa7/D8Bq+yCPtcGZAT+jdHUGIRvK4kMT
	 W1gdQX1GnS2H8IKfXNcA7oc9ZN7IyylxoVYEeuoebK6752ZY9COsDupql3hHfzwH3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E109606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agSG2355133
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6n0xw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso33101405ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833787; x=1798438587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZDogwpEfOOdBGOP06Eec/xcHZUtPLxgfKiIrdJ7XRuNHyOOLDT15exlSrmZz0CNjfv
         8rXoiaBT54POBbL+hyvhV4cGSoUeae5FFvnQ4yKpk/wA+UUsR2ZnJbcri69fkzgfQI1t
         EAbfoOzWSsNjbZ5CL/mP2bnSOOEOaQjVOSsVBUufHehQmsbvQY1uoiyRYzjqZyX+4j5V
         5ALaAXnfpgx2nMMUDPRV/rqkP5mYXUZho/xNQ1fu0ccCwAr0GC2feezSwOITRzTJvSRi
         3Q70T3ZOV7wYnwiHTKQYIsJ0mS8e4KYjtR/u8vaKlu4PZSxXpQW12dPrLMy7/afaR0Rl
         94Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833787; x=1798438587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ps7lZ3pb8wumzFVuCwg6FpkEKaA4xDOBl8lTnxw9bMLZoiw8RrJCEK7wZO5l6wiodF
         GtzN8ppjLTw0R3vkKim4ZNF3WZ+evRffIXaM8jZQafyu7nt51srQ4SZ4fz7R/P3hpNBC
         /M7YsSMdSS11mKc/G/R2oqfvRWzkpXQt9AQ+TltroeFtWhpo9+NVdRZ3QmzuDdfiIX3H
         //N9gA8MRpyRZAbEBydwYhEZNe/JGOX69/zMMFwYtlTBQK21Ud+nWvt5GQYs91cQ6khu
         xHiRFxPVbmBGvGCq+5YH4ljrvl88Mozir1JZ09FkYPJNxTke0bnfabg4QzBHEKy8uryi
         cFow==
X-Forwarded-Encrypted: i=1; AL+hErFMqoC6KT0gkLgx22hIHR4XMhEtjUCH1doHEEHnLPVua3b8OGphqvRLm80xl66PcPrtMGdAjGIonBIP8Dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcnXkM1+C/aT1YWaRPMgWoesPvIhjjJx1yPG/jUAb6u6URrhlo
	c7PKN7Xq5CMBUAN0lxI3VjhEhAyt7ZrgHcqZ3irdIrv7OU4fxOP7c6C0vYTiRU4I4VI+I9X58Mm
	7P/WndRBkFL0EApBHduc3mNAdIEGRF7X3/fzgC/hFTrWFcbltShGPDVndLKm0SIDrDRg=
X-Gm-Gg: AZFdTZcRxG38UKC0MjKDM9JGU7WZKmjqwt7JVjjDnafQCleH6/4EPMD02Ws3U1R3591
	mukJuqvFx8H410VmQSBrsO9VkfGvGegbk+nI72Xj4rRXk/hEvbJQ8EKxeGTiQrbA64h4T614SmH
	G8bEA8ouPQ5Gc9pidUELjBphY+PwQwGj4muAZkg+Nt6xtuR7Frr+JFThji5aE2nnxJ46Eq14SYI
	TQs1+TLA/t4HmJGS6iwr1XspdTHoRcWB4Ud9ykZq2ADKv6/OuMEXDpSMInDGaP0JiAagDlIDnOh
	Q7n+UVm60O66tuim3Y68mDKAjHUeqYNEm/7dPneV9/QnL2UpUn54WmLxy9msChoNVwZACC5TIyL
	NrWoj1IFt9kKaLI3hxm+oFYfZVlgeZWioAYsz2u7Hi9eLbQe5W+L7WWp/a6dDTYOkDAX+NX2TU0
	OTHRnZpV9W
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197415ad.73.1797833787345;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwzY8FgurDyMt
 fdpdikIBbsrl6E/5PZQEIItjComzu2RlEpgrRutNRwaPw2Hi8P9u9nruFuH+UpraEttSWqE++zn
 kObaTy7lD5yfy3JSeOwrhR6E7IOSzrxuSLXBr2Ddu0plDj+slHBxVZzmc216/Zm7CePChr6t8g2
 G1MZBX+qSi7ffVpL90xRLPDJazwSs53d3nfokfo1H/ATd9njeEj3nHeLR+GqNLZM00K6mNJGDS6
 1LcAbOF5NseQTko54jaC6uz/4HEUxEbzoFb/Ker25YOiXIjyFnavdWySOi5AMeRJNLLC/HM+dnJ
 tSG46QrGFq1WD4sePFQdXz6KtNKttMHUOh71acOOUJEUrR3iEVZa9w5mWLbBE8hnyopbQhWaajI
 pEjTAu3uWaNRFLlLKVUgTH20SjNa3toBheNx/M5sVtneeN01WfB2a61sMYZkpiQprfsiMFug7SZ
 uMf/dmqUnISD2UtK2hw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: Zr8fF9n78VblhxOXQgWogbbnn-9Wg2WU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3bjyzcDvZnEs
 fr64c+7ztObxczptu/v0EwWlEs56VALmFzkyQ6N/ymEufLOM4/nDNv801ctTosReOdH7ymSOvbQ
 UgTnAaTB9aECMe2O9nLpBARRZi0hFPI=
X-Proofpoint-ORIG-GUID: Zr8fF9n78VblhxOXQgWogbbnn-9Wg2WU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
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
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

