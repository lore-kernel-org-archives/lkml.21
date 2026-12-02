Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=zCygEYD70JUdOwpopC5P69y1lG4PzrrGJf01r8qwHyuppuKezk1oS8amJoqKEbRTZs18
	 0my8PLuFK5c3SVtx9lBYXaZvi3ljUNnFDTqUk3xzmFQkCrvF40aot6H/8MCfWmXDXiDyu
	 MBG1pNcyiuh5pJ6+q9rPCBIfoB4PMNhPCRtNHmqYYycaGnj8kaArR7RHyZFGL6sigsH7C
	 XBVabV/YzyDqZCigEszsoG6zE5LjVixKZ5u/6q+b+fdth5GgHPW8AIxra9q6TRVkYk+WN
	 JOMmUWaXOwNo4xJVPFJuAmWwm9E6ZtiYlIg1JEcVhK/6Ds9vOlbLpry295Q6Jwn9zWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
	b=y3DMjljoBuMa8x/0l7QhzkcVVgKLQg+TlxhjlkVjcvwRVYXuepG2ouMcETPk6Fh4+zsr
	 eVf+KkOi9+LaCLEZcHDzrdn7kuqnC5JtnlMFa1IB1Arm9JlnOjdeCRlxw2HK/HfjRdy9H
	 juaA7wAQuT4i7EaLY1/CvK1+mMRUMn29p9H5yx3q7g0hZQob+lHuchnx4v6KYk6fnBExb
	 iXGVK2sXq7rpfQGDTdl5LnZWxAX4Zm0eP3Q+m0YXaGqpdHoDaQVaRcBsRu3IrCgDMAqBz
	 W706awPW7Vr4i52taihR31KQVHeNAwbJ2MZ0PH1qnwjvM5uI9Wu3uslwIhLwyEVl0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E00606A68F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E00606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2jP854615
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb1qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92126ecb4b8so51272796d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MtzcTMNNrTgvZcAQ73rG4C331CGKKJ6Vic+gDAoGPY+d+HCZw9Az3bHGAfgoBWqOF0
         05q/Toz0YIlCgc6EYuca7ff9/WUh/f9mGI9lUfuZfWPc++wkAIufuXNmMcXEhe6C8JvN
         hyLdJFUf4aWLLSAV2rdcT9/eZbhRUuPEPC7IiK4X8YDeDWGZluhXahhtD4n+2aeULpll
         DIceEvm2vyEXCye9e7RbILG9xh5u///S+ky2f5vUwd9lhin8w0mvBH2LNEOGN+DqGpjG
         mHxX9JLqWVvrai29LCVlvetLVHntwvHF/J9A/eAK1YRkfPmfyno6kNtyZgexlFTnUI8Z
         1njQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=NdeX93vxLXZ9XaSZVLnFtZd2h0V7xDHXEb2D2aB3AdX/OulgZkoROK8OKs6rX8KDaA
         6NS3CJtXWaiFO3p1X53s9GmbBAwbBq2j3pHLTaAYwoQamy81yrWWVD2ZH32YEKajSGMb
         Z7/HI5dVmUZmVTYxV8BRiRgKDrLuK1YGnH1xi8abcg/Q/CDHtaCpCMXFrdc9puepfbNK
         VRxANprgLfFz75ilIE1or7smEk39DUv2JZNMre7rdrfYcj90AcfLqt90pFwX7xi30zu7
         lqQkZYg3VW5mEnve267hMSatMYZ/g9jM9oCA9LgVAolJdsEbuEhKpyMLw80cD3MCiAvT
         xz8A==
X-Forwarded-Encrypted: i=1; AL+hErFGU/PTbLXZpa3MBFVHNL4G0T/s3V57FrVTYDOYoAzoI0V5bFIlOxXsc9C1pmrNSYL+sH61oM/iC3+VWjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qldF/HTlak5KZxrP1QaFVOlo7HWF22+uJ+EnAltoV6b7liIxF
	WA/DExVf6cOabidnqEjLnisQKr7GP/kXtFhl0OD5gBCITdFAptjBfxBvlkga3uYsMWP/KbNcwlq
	TCeWM+lMr6dMvi+5JOhEs42t+NuF7fVbfADFyhGeCt2vocptFUIZqeo0k0qG3EpOd158=
X-Gm-Gg: AZFdTZfDcSvzM1RWvP2PHPFfrjtcj7qGJXZtxxG555YOiJDS4rJtqa9dpS7b/QXcnLC
	zgd3in4jTK7MQHw7cW0JQgvBWI+zSuWu1/+CE6F8cxGt2KuSnoHlOLO2DUPFXQxkgmTakDxjSds
	86a1CRthRWelW6gVJuU2+E4wWCedBsF8HdZJszB1VaecXRpexqDsELJz9JUQlmegdDVCeZtYide
	hGR75bn01zA7a812lGfyZu43pZsL1mfuCMyBsFYCsHiGeFog5H8xpK7z8c3/GK8qTnbxb7/wvS1
	O+U8JpCywvRzNRI4i5Jj6dm45KOswqr9/yf10wMo4CTxhpD98DoajMNu9nBT5f0m6PcGjyWw5ue
	k0WXlxkVAzMAoMINbMutUX5W+Ync1+SRdB9nfEJQwoaDJPYz8Qx8uCnKHnOWxuz0g1oVGCw+pmh
	IGEHj9DA1j1qLXG0krLoeYYfLeltk=
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724559016d6.44.1796205608667;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fec2a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/hUDyWUaD9uI
 EE200zepDoo/m7Q8Tn3+ldU2K5vcG+ku95e5AYN7hvpbErqL0Q7QBxFuRuGEQYUHyLT9DV/V/NP
 RhHP5c9OH8FerGsSEvG8vV9aurh/VNc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX7qtOHhjGf8aW
 xMhullvQNgnLbZ7ipvwH7EKianv4yfsqEcWyCByu+55fGXdlfEn5+H635hFqRBY0W3qtN6IuH2w
 F4JpxNfuE37z4tyxDdLH6Bmq912PN4G0ohMHfH3KJVuZNOmDeemCpFj+LeJ8UZemYOieYiSAABF
 OKsXVopMQ6XRM7v3qF0BB94BL1Ei28t24yQP4myphu5nrS2MMOTPcCmh9SOJFEwSDizT4qQlICl
 ShxU9DCKfyxUGHSX4M7KKmf3A0JIp27FEDHd6YB+pDv5zXedGNliuqVW1z+Vr3zmrOkKNfUALEL
 aAbCSYpLLzqkk0HCKW5IglQXXPTROIO49BuQ0+YRgjnU5ShpyPL/Sc6jpgVpQqsdX9l8lzeGFJZ
 GM8o+n6t8Il6Tgm4EinblVsfKLgAVjNxfcstc/Swmq0qZPvRN5tt3yTAa8mEMlcfl44i3/iJpEA
 ZnZhLokHAJbZ5C3ixiw==
X-Proofpoint-ORIG-GUID: j334AttKZ2RPSUodue3x8tcBDvCw-s15
X-Proofpoint-GUID: j334AttKZ2RPSUodue3x8tcBDvCw-s15
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1

