Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815731;
	b=kw57c4k431Ox9jvUlhyeJtshVvi5vG1hO7J9Vaa8hIRPg1IiFxGWiV667IyQ0TJfpIRI
	 rVnn6eyILCFaZgpQm8c84606LLG9IFY6layFagSZNFMbB3iABF7KzxZKRjLgjD4YXkvnl
	 jxTNC/VfrZFKTmk0F/H+W9sQvkQIWKb3mzQydzhm2mF5odhEQYg3ZBmXYg0h22zq0P93K
	 m/fJPe82y89QNnsJ35A/Z7PQfgZhXnQKE+n/Tw41gLM6XaLlgXeFUQU3sq/qFDGkLpbxN
	 DpOx34ppMFmhdBfKAGtzY+nbc3wVHFJNL59beFBF19MK//tjRiE9FDpDdlC047Jg+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
	b=AYp3oZMthbR1iEEUEhFplleWxfGpce+JNDE+p78Q8E6vte9+i2Vj0etlSXrEI+iaxlYZ
	 xQyqb31bc21vmVtLUQ1pYfpc9OAl3oZ2rFqOldGOPg0/v338+6GI3JlQWNho0g8kfyJ9e
	 RPSA70pZ1TnvLYVWuG8pmyrDWqlDA2J55ftn3aetesg7iAgn/1BFb2A2jkvsB1EtI/f/p
	 mm2qHOQ0iGUy0MZq6CxX9l3iSed7MquwDNYPjU5oSUbybq+rN8DJJQtqRwMO3halJKmAi
	 JtsHOi5hXPcro4H5qKIg1Wy968wEuqu13EsaZ69ikfOhO2UPQOJPJA1fOea4Nw4wGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2288606A6AF
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2288606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASIPf2324485
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=; b=MqpPycLm6goFl75Q
	623G+2KAbul33jh3xgvPIaSwt4JQ291DCGXCufEIYOZzo7iA5H9fzp64FhwzvrYZ
	8JQKm1639bOl0GtN4LMmsPavkq2C+W7csDHwhpcxwFg02NA6zt5SEr/UQS6gsgKv
	AEAllgM3gEEh9FgVDZhggO6yGTl5kuERygMWewvunLgoyM1ggOLW0ZAUDn2pyQSS
	XmIXbhVeu0sO1l2C6Fw8NDSxXxIhqrIUrWyRSoqS5TiKEOR8vIAKCvANkKXWeyGd
	zJXHk739WsyaAsCf9aykqbpo1oCPeLcCsWP5+93fz0JJeyPnfdNDNMwhN4DE4JsH
	AJv2/w==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh25k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:28:49 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso1021831b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815728; x=1797420528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=abOrIk3575dKdpRDLRpnj2/sqZ0wGiBOMk2VcHFmKJVY9zHr9Op9A8Yo/fbHqIPd03
         twoHuSBvYMxPWK0ySOWOljIDwQkBklUMLlr/4arlyzikCwTcfAxPBAL0QCD12vGM76h9
         AZuBdNMNSPm9XIW+J/pcRUqikN5avxdhHFKntwVLuFmrYYSCfuFPxMy0CRjW5POStxWO
         bejBmlh9fas7wVLfonXO/bLDWTjlDApBGFK9ytpxXJv9u+m5dkQaDXQ1cmV1I2rNWORy
         Dim9Fpq6LryeThdAjdZIcfb3v2ftlEljywt81FXv3tRd+0axjn0d1xV4Ypf1tOZJdR6j
         LhRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815728; x=1797420528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=Iicp4SvifHv3R37ziF0NLcyhqQUi3xJfJ4ZewW1SRvxgohaOp//WdRPxqMyRIcA7a5
         w2lzVUhD/7r+cP6asi2ynYgY6arXLP6Tsh2cKIiz3fy62F9f/wSMKCtwi70izDACkPto
         rphMcXFqx/DHDilnaCDwwLVaKSL45sKtY9e5DDvy+joBbGhdW4BDYxe/mcueMJ012m85
         fTLtJBO4Hjk00Zo7nhx/KQFSn4zXFmaYHMQIxSjdNSC+vR+M69Y7uGbLfLOQ9nf3ObPj
         SHXO+QTwhXh0bRbZx6fQ0588q5vsOOBUB5rpqfiGWbsPaZ8mdjUD8i8kbTo50dYJcKxO
         C1vw==
X-Forwarded-Encrypted: i=1; AL+hErFhg/yxSGWD26LxPqfxOt6T+FK9mjAkOzMILVepvGOSs0QkRArJVmx4HPzv11FAvvRvdwbZwwIgkgNl4Vk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MHVRSZDyD5GjtTMiCF5LKBlp3S7ADj7BCQFk1WfULVvDA7nzo
	eQ/KwpXohHsgjBEritjlsFgAJFg/N7SKJ98F+zPq2Hb5d1uvfbohtD3HSdquNdqKblkLektX7bO
	q2IL7ig+jxFnv7RjmoyhW2ML1zShZW0l9dVJFmGy3Wc2ESdtNVvsbN15Og1XQzLCDTOA=
X-Gm-Gg: AZFdTZdpAy1dWE1B5Uo9JZ8BT1qbw6HDAJS7mHhJddVDQ5qlp6zcwkY/Jrb/OV3jjfW
	yIPRVW087NsXpZYg+ImjvzroHB1Hvgag4Y+5IYRyw5LAQmTgktXldVn23u/gb6ASTp8W0tgncOi
	vuhlxwnbWOt+6zx7yqLnV3c23PUh2XQ81rm76ySqvuBx7beFEXgj8VOzv5r2SfN3RTjh7JG58FW
	eYIxjs7ADXajfrLW0PRZBN/JxKEE9s2JnE8N8NWS+NoHkSTyrVmKWZD5aLJ2hKsG6me9uNXqES4
	ozBESojPFl9Gex0cr0D9qBlLW/FMBnUaA4mCZsSghPg/0KpOkXjYttIQ47okHpIZ90hNyUFqea9
	tld2XNSpdrSHG0ZaiWhIb32xSP8zpbuGO/1H4vWbjKq7kpLKEQvwRszZtGizZ2UjiGGWj6iB0dT
	Sillb3ttMcgFfJiYJfPgE8
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972648b6e.18.1796815728371;
        Wed, 09 Dec 2026 03:28:48 -0800 (PST)
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972630b6e.18.1796815727936;
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:36 -0800
Subject: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=1304;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=2q2ypTLym4EqTruYtagojTf2mMgo/PF4IYuvkO5LqgU=;
 b=PRMNbsOE8/CBbvKrsm3w62IQNkANHSqYAS9oDDA2piuBhY0CnWo8NeZhXamWxqxgjSF4OY4vb
 fpD5phB3il/Bw2nhJOAeRrUrtuXKbbG4DuCo5Vc7wc0w3AlCxN5Awbw
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-ORIG-GUID: QqxwQjykUFYJQxnmM9RQoaL4mxg6espa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXzL37t4IVCiEK
 BJeiljPU4rQw2Q/V3il2GbUSDsAhEBMdAx8HlUT28DaqtdfofXlv+M51gEmrBdvZ/tQ3IYokH8h
 v5c/FxlNxOGzUWI9URESMWD4SAOXiSc7bJmwpWOf1t8rhE27ge0tI/oVOsiTmckcrI6My6koB42
 VGKSEVTzurRQVYI45b541VEpTkAKb4hA0MjPNIgHdBvlCZpzHNxmBHWupqRhuVMIxj+mjv6KEyQ
 QztaXbb8krFAT+uEhmT211pwtuTlD9rKmZ0WwMJfQh72st8Yc1T9fI/BRQiAE8rDdsthhLCkXF2
 C0hPvzBfG3QjQ5hGFu6aQoOPg7W3O9C2uxaBycRIfHud2p0n+MnH0Q8ECKMcE/5YKTmsbyoh+FM
 ojayo3/zsA+H7Qu751EJLh9EgciWQDkNszZoszEA3KYO38XEgFd9i6cMiXjnPz/8e7CF3WGc582
 nnD+Qreyr6bPS6r5hkg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193b71 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rLVSsyQljGi54ROInG0A:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: QqxwQjykUFYJQxnmM9RQoaL4mxg6espa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX52qpKRO2WeqD
 jjClpyonin4z8TQMXrD9b16FKfgDz6NkIex853Gf8jyfUJKmHvhjH7h6fIHhBFj4dlCp8RUKMce
 vgaX0awMtcM+4sP+A7LhPmh33UDJoh8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

On Monaco, both QREF and the PCIe PHYs are documented to be supplied by
REFGEN2, but QREF is in fact supplied by REFGEN3. Because of this
hardware issue, REFGEN3 has to be voted for explicitly, otherwise PCIe
PHY init fails.

Describe the refgen supply for both PCIe PHYs so that the PHY driver can
vote for REFGEN3. refgen is an on-chip regulator shared across boards,
so describe it in the SoC DTSI rather than in the board files.

Fixes: 46a7c01e7e9d ("arm64: dts: qcom: qcs8300: enable pcie0")
Fixes: 7565ec017020 ("arm64: dts: qcom: qcs8300: enable pcie1")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 7b5955809866..4b5e31d5a6bf 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2542,6 +2542,8 @@ pcie0_phy: phy@1c04000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 
@@ -2785,6 +2787,8 @@ pcie1_phy: phy@1c14000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 

-- 
2.34.1

