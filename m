Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815731;
	b=K2x/Lb7KdaBZWCIc+7JGvVLHsvXAJYJEBjsbjrdIDQIcco/cZ7hZbzyZj0rGeWTUPjQX
	 n+UkvYaz3spUcxsYqNCuCJtmVc28J/uXNuFSH4FL9bPK38X4w4TlkL8Y/q5rITi+5YOnW
	 DJ7jVa6FrLsRNr8P4IxAC81K0RtbokzV6GoHTwOHQJ0DIc5C15XqxNaNu0dnE0c4CQZ8N
	 SYx4fQ6/RaSqwy62l+W26JUe5vBCiktega083F9gJKYAjEZDo5FXUJOk7G+gc1gNhJlbR
	 w/bf0vc79hz9rgCZV5NeGvgbAb+JxIMESQZ6EKmQaeZhuis7VHLZKzDSojqIErSMtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
	b=jpmGb+YoPJ+8Up3XYZHbN8cHHdeUgNSBo63GvlYmMhLZL/s5BHk94+jWhyqjrv/C37Rs
	 cxG6UzkkKz48SLAbRQKThgZeIdRymGkx6Kxx9h/3nRXATE7NlI9YiwTfgcvDXj0oCcyF/
	 AwcEte16MFsS+FCHlQdm+B1VwPqMQzKrwr3HAqmaoR4uhgmzOhSiXWEbV4XnZRVa6Is1D
	 CbtP8b6tZQqmrvB4wsHQKZ99UiaqM/9k6r/okh4CttZvpT3xz1c93/XFKhmypKUvqmWC7
	 nth9Av6W4yvQO+14AlDIS9ut686mo8dvchaXFDy9nz0F4Z0zC1/x/+Tfm4TliNo6aFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V25VobEG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLVoOSYt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76510606A6B8
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76510606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V25VobEG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLVoOSYt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASGYp1863736
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:28:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=; b=V25VobEGIvIZMyd0
	biiFY3I+7nzkewXhb6KyluEpTP7UmtK8LzDHYtkKxyDNDasJT6TISr+xuwaq+N+8
	yHnuE6zBcc6klR7i3v6Oz+db1dj91XlQnnNapsbY+67ZKpU+mZX/cApWdv+ASnQh
	AwZNslk4kIOkTs9sO/JaIua/rynSEa0W8OIN3+D08DlgMPymnCK05OUy1pYk6fz4
	xVQrwapfnAxTf7ZxH4UvodRaQuKHJiyU71UHbYZd47M6HEauAQcPCLEYAvkyC6sI
	vv+maZP23I6xAkZciEE1XHOskJRXA4gsYdnaa+OVVJP6rkes6uHqCOGyBZ6Bl/fW
	+xzTHA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb7gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:28:50 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-55bf11583d9so911250b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815730; x=1797420530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=hLVoOSYt+qwNuzNUhLaGPZ0vxvWJq39cPT5M+b0Lt5RI7BsHDZzJOiPK8OItW/ndRB
         J5tZ0BuboEQyhsmlB7fb/FubBdY6ezS1XDEGTbjTtxtp9nICKdY6DxGX7/O+j1e6ogD8
         e4GAjGRtRKtajiUEIBJUakjrlSRzycsC1ARt91NFG+lNw/XQpiZtBuiW0CHXaU9ejmKp
         S0u7ccBOhGuEEUe/i9qdSsc1o9lRsHZwhnqvrOfuGaXERQKYtGjthH/2zAsgpNrJpMxw
         fRzF+iIy2fNJXWolGr8910lAH4r92tw8a/5gR8xaRQkMyjLGe4fmSqKNSaFW1LgEJh3/
         E06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815730; x=1797420530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=LEFNug2oZevInqeguogd8SQd6P+/sLpZ/sps3bFWS4jLakw50An29QMSSulpFlDYb4
         hxla+7IusPExT4KTrBNpcgK4LbAdbezm5yCqWNypPzODsZFL8rtCky3pdJPuWzxvGH81
         vs8Fjf92uEiVI71bAdIQPVmtWMGlABnnf5gwQqqWk2LuMNem0IqpRHI3DAPpHgmHdi+5
         aUtORx4fwq38IyRMiUgxTPS1N7y/DD1JBdkY8npjxrF+5r0fM7q6hasKIjpYwAI6S5KN
         jGS/WF0W2+VT55mD+HJ5b+JZl4KTZ2nqE+QNAqHEqYPAicAHUcRL18QadCxdRBtYh6HS
         4SmA==
X-Forwarded-Encrypted: i=1; AL+hErE1JjwfxfHRXusPJ/AcbOpQ+OrCeSz6w6BF2xiU4DKurRUXC+I4Nmg+8gWpWFMeZoQrwGVH9Bpe7oqcQeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aBH5oB9LDHu6aIo97+4ammYSdjJV8XEsxKhdNrzsCmt8rqTRe
	UAq1149CEkyXClHOxcC5mqcPH6K8uonsDn1YVczbZriuCsW090fPawvfhDDhpIEaKblzgH+v/T3
	WTft1nFSltQqksFqtrYMfPRdwov/fNA7Bt2QEwNBC+e6wgkYCYd+hfDsbfSyENAKoa9E=
X-Gm-Gg: AZFdTZeN7r/EK3WwTNwYgjiMIELuMAzfVt3mE/pcOns7Ho7cr8riKMP9WWmODUgopNu
	cxUTNZtq316ihO7DbtKTo6+RErJOMyV4YRYpR+UlADhGP0e+G6A1KpHHTlpWWvi1U7Pv4lCm3cv
	9A4+YfHlNl/aBOfws4rgmUpcZV2+fkG57PSZpT+lHD6LK4fHPrcgMEywJQHz0b0ydnFm1Hv3l/n
	PoNdJru57e9I7RRDQ/Fg4YAySwQeERb8e7N4jJFsTyGVW7kbAF4/4hpM4UlHYr01hYiSuDY26Wv
	8FlHBxwDybRpGmFpi/LfjlRNCmZ+MQKVq368pu3xrCVw5IQey+dlRneOztXeHy65yaqDxH9akzM
	GWR9feVVIVeVOQeDHbrq9nGx4nOsAsxbO2hSJJXygmpj9WA328AB5M7apVh83YuSsaDK28Ke7Bq
	a8icq7y3fF5CvAyZNzZc71
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265699b6e.14.1796815730091;
        Wed, 09 Dec 2026 03:28:50 -0800 (PST)
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265678b6e.14.1796815729655;
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:37 -0800
Subject: [PATCH v3 4/5] arm64: dts: qcom: monaco: Add vdda-qref and
 vdda-refgen* supplies for PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-4-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=4109;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=97/IJWc27RWTUQb3ZSwUWdnAIw4F6xfEegxEXbQIhHs=;
 b=iQ3D8OrYTB8lScvA0rJqg0HkYxiki0beBQ1GW2QVCHm6CFPPFRgF28CUqfIT/mrRfh89BOV6u
 mN3CDdQ0ryfCBfRecV0X8UkEXXOMUWficgVrt8Ala0X8MFHx03n1NJs
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX68is7x38HcFp
 6b8JyngQZD/Rh2RMHZzMQQmsgEbS2gzK72UeTCz/Pa4fdrOrQlM7l2+O7P8A1/1uwdrxMF1jHNI
 PU6DnmgLa6OQCbS5/Q1D8ASxkfpGk/ZpL/tM9WQO4VTl5wRTj1kmXdWl39tk2+ipqqsPaLGbRNf
 2HtSxwmkDVHG7Nb1/ZDqo4NrlBbSNgGHsdIxdhazd1gmG/JEtSAM20AWrABZ1nXwf/IWx3r2GqE
 nfzrJAPCJA+bqlodkdluT4QDrYDsEq4ChqwOzjMuGYEgzzRl3VI3nhak+kdhIZWbpc/9sY3+9SP
 P2ID9v4UbKmgOm/X1duOTweZgsArtHXRGbBD53sBeSBJXoHXL3TuPrfafzkI335t3Y4OH3Jv2oq
 PBjYlGQywTvrJxtSm5LhDESApL6OyNUDfvVb0bnvNn1u0rkn3zWOKr8bYBC9TCwpQHDzZtOuCMO
 jiGicpllIq37beV9b2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXxzfO98ZSDdjQ
 c8uuBsf5FnVZpqCgAPp7aVoNemXC1alJvbOYKJlV4ZoHoUQGBJWmTwbLFZxEfn6kaXk2ozQHMS4
 nawi58GhHKp4ed7coIdP5a8EeOXAQk4=
X-Proofpoint-ORIG-GUID: 8h-nRG8nh385gPZXYm-0xs9DuXU4QZQr
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b193b72 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tj1cTMSA02BOwUa1KLUA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-GUID: 8h-nRG8nh385gPZXYm-0xs9DuXU4QZQr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1011 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

The QMP PCIe PHYs on Monaco require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(QCS8300-RIDE, Monaco-EVK, Monaco-Monza-SoM and Monaco-ac EVK).

Fixes: 33967eadb215 ("arm64: dts: qcom: qcs8300-ride: enable pcie0 interface")
Fixes: cdb613a84527 ("arm64: dts: qcom: qcs8300-ride: enable pcie1 interface")
Fixes: 41e2424651f7 ("arm64: dts: qcom: monaco-evk: Enable PCIe0 and PCIe1.")
Fixes: 146c4c718620 ("arm64: dts: qcom: monaco: Add monaco-ac EVK board")
Fixes: 5238f4e7169f ("arm64: dts: qcom: Add Monaco Monza SoM")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 6 ++++++
 4 files changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e048f90cafc3 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -680,6 +680,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -694,6 +697,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..317b70706415 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -667,6 +667,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -681,6 +684,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..2460d4f89cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -211,6 +211,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -223,6 +226,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..072b854e5a36 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -638,6 +638,9 @@ wifi@0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -657,6 +660,9 @@ &pcieport1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };

-- 
2.34.1

