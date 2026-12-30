Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649591;
	b=LQMVLys9R+ATeC+HhBQbNlSJz6HoYmciSbnT1dikB13HF998hgjfBtnW+FnDQyr7oCbK
	 CxAyzCgHZnVtDhgbJG760/S4WBDXKsISwqu8wJp2MRdUDDM+ocHniUsVWMFSh2PRuDjem
	 4MPphxQXunCMkg8jRgr3IpfjnkAsukMcFPRIKF74pTm90kiFTAZQ2ASOvwOE7HGq7+5OU
	 GKpwAY1265WeBEeEs5s2kGU9N+sBwZ7QEJc9pvZPMe0ugz/RdXZpqtd9mU3lTPa74VBlr
	 WYuXIDGtl04mfeABv94oPux5U/Vn208AAWI+yoxh710IVR5T//+G4s0V83eY4+sQp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
	b=OwLycpBjs8/SamLMjddE8aPQQdEgK6dAWLr71YhZwd6f6St2wp9qwXkbvvTxo4HTDS9L
	 BF6xVgXZNUexYlPEJVKJLDGE+FunGd+QF9fRDUqSL5wYrhK+fpCvXfm/xUKab+YpNz/AP
	 s4qqFh2xr2LVHjBP0QP+btBqMLAB9bBMVT2gibCTnLKkydf54eEo+dVuMxeZ1hqvVmEJU
	 EEKxRwlf0Wpf+8SZPnVGRO3I6eZohLtniBXDINMuJiG8QX657RzYRKJyXKqZ9G8+TJKmk
	 7AqMH6I4qk2YrJMczCGSFMlu7AB0fegP+9OT9ImwhTneB1egNip/fOA+4ZpG7dov1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C59606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C59606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq3FX2675706
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iYf1Q47d2cF
	wGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=; b=bDK1enj0d3ztLWQhxz4Abs/tDGT
	dIRYa2HD1raInUfri5/l63Tw6h82pBckjmdCDuqxee7Gx1qK4XtuxqHDpWcVECLX
	CzBEAAI7InPbNDNHT22OAYzE/RTqxx1We/bUoiU9T5KteDpHB2FrivjGPpI9YRQF
	rwvoIBxdyoGKbr8z6Q98bSE/sJXTJx/dN8rYhYJA5Jx0owYxwYFpGC7W1wASWUCH
	mRmA6BqSiZrqA4VLivht1iRCkVEByM7zmAq149iY6hyWHNGenKlkXENoCIOzNZAX
	NwNdx/rIY3WnowGOaLb1h0mqtCDuFNrtEwJwaH6nQmnbTOSDd+zYuCWbVPA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3esu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2e97cf962so544487b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649588; x=1799254388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=WpWpxuXvv40EBazUrk5oikdeQqhBEfec1Zqox4heZC8buMSYnG8BmdFLuVxXeMuT0R
         VqQjWVoHZOU3q54/B1pCrroZylW5BDJshG471XmBe5VvYVtJbT0HQli36WOBYJ2yPlJm
         0BaZGXyn+mbIOWj8B63Yd1wtZ0/bJm8bDgS5PSgG4k5teaPoACz8RG/LCEAYCOZseCEw
         y2OrKlezeEK5bOidV8kveHMjU37D5DXKRws04izVAIjrgtywcHM3ybmePJecbV96pSNe
         bU1L4YmAPtlsQGTnClINPSqOLBcKCh3wk3TfPsx994bGiKlcamzHoBf6KDTji6es2vNB
         Pv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649588; x=1799254388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=FynSvS6a0gI7c7uNsxlptcO6KR3T9G2+ozg2AZkB87HoCG1UW2g82P04mLOIGrOLOQ
         LMhCsrKVpu9mWwr5gUIrX7q7OhXPLwKe7Z7n1hVz2za6kBKER5nGpolYaOe1p/Nk0AsR
         NnPTTPcbXm1ASZ97dXSlrzgjW/W9q5pI+pe6S1FJ8R2/0LvZOJzES70sJPKC5DodLQ2B
         eck2RRZ8njYCnCFesJZ6FncXkMEnfb745IGhluG4HU6YSfrqaZ63BlmiKhvB0kApIuor
         ZT9ZmUcTu/lFN9Nq4fmv+hLVEgls5iLPN7N14z/kYvauas5gChpZGW4bmTRpUbP2nJGy
         aHeA==
X-Forwarded-Encrypted: i=1; AL+hErH/+wBvxEEg5Aqc8ytle8gdcHutpidfGvpoL160lw7+y3bkllhn4ZlGeyvfdgGunZ7VnPzEjYxG5YhLXTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaCDEhU8UQA56ioEardGo0k3L9q/oVlKK3VE3RX8/sjSEBbI3u
	Fz2RC1sKOQiSsbez7eW4I9dubq+Co3UQBFoBXTfg5mnuth1/lmhlKgg1QDAFF1KQnszghrPezML
	IyvoqSWGa3M8wuRjWBNE91Hjg5gxxj+IomkTsJe4MMXidV8UQDsp7vyflWmlvCk+G/tQ=
X-Gm-Gg: AZFdTZesacDkCytaB82zMoOsAxh7cGA0P8k1R/vyZ4cLCqFuyFxxa/WB2M76ugaEsXN
	CpfQmnvncZnx4iSnifcO6731wU3jjuABWuGav846gULaWBhvoX6g+wy1Gzee1T5tR3wp4yDHbHV
	Bf8xqh0ZNUprYPMs/ogMv3HncRp0c71BZxe4ui9yyeZTS/SDig1SsOBhOyvzZIllW6kkz+0WOsi
	oB3SYw4BT0jcSUupJktPWWQvfl6EATACSqoHqUrZc2wA397oXGquj9yvVlmcZ7kaqjcouoPdrZN
	J5GNtdA670EfG5xPNaMpD8SGTLxj5zger1kIw1md8ZJDHOwRFjwTjlGm8xwgOcWzrYvNt/Ecz4M
	2Gr/vj0ssc7IQ1c3s+0LzaETmA1JvztFLrtRBcxa/VQjrTnFoHb/ZMZsm1lAzNPObuvsJKc6PE9
	TPNjm9Gg619Yqlp5IvKdInafXaeqjBrsoD13Qw+wSUFJLypEf4kdCopk3f0hq3bcPawcC2qVUiM
	+o=
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606237b3a.34.1798649588200;
        Wed, 30 Dec 2026 08:53:08 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606219b3a.34.1798649587754;
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:35 +0530
Message-Id: <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX3B3tSt0X08bG
 UriGxGXykVeR752Q26blMpNl4i7XV8mwyDNNik1UTIiodfDjx0AMu/BLUzf7q2MmriqLZSXOCKn
 k9ABbg2xR2mY28cWZ+M2hE0hLmB5T9I=
X-Proofpoint-ORIG-GUID: ckOG-oIevi_HRlupK5zHpC9RtSq-tNce
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3536f5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=yMJL7SNBTKvOXhvp9UwA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: ckOG-oIevi_HRlupK5zHpC9RtSq-tNce
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9U8PiOEAjAYj
 A213sz8nWUP5boB8Sm4oY/Un50/ca00goRF7oLLd6KtCmMzGls+jhFE4Pv2DdkKCJ56HGBrJEhL
 gKifZjVPzv8AdC92J0hUOlx4PKG+eMwbVgM4SyUnMwnIgaEvU24d6iKqtCN+9U9QWT3dqto3v4X
 iODUENTa0rsZhzcyx7bQa+TCJCP3IRdd+VB+TwGUPDDwoBY55m+n5wrgeFNkIKyfnN0DRRZSxhv
 fVXgr234+AvAVHAGdq0VwagNiwV/RkaESiJ5GGj3+xyc0d6J3QoxQfTyt/mmdzjx54mac2nElu9
 yDVG1vN2luZWjysBO5ViNfG2KqYcLi03G3FBpuFT7/xLCc9s50Zfd3QjYhhffRL0b+oqkASdooV
 zpXQ4bVFIYVAOJfGkmbsAjx+eU/5h8gUKzprtMlxss2NHWFwRAm5RePDqOEp4WJpcqE7Pu2D7bi
 kdg5ttFAgYcR5ZcVnVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on lemans includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 88db1863e306..7d915023814f 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3106,7 +3106,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,sa8775p-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		gpu: gpu@3d00000 {
-- 
2.34.1

