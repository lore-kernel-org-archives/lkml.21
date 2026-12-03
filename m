Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294088;
	b=wbaOCpAFmUApnfPgMokNJov2CDx2q4YLALzctOWwx0LezrvtClNdQ0MyMcmGibbgfUgy
	 N2f/XjtjHXk1AXsoKVa6o+CHAFRacSz2cL5EL5T8nIJwdOCETx5QBGGPjYKG/IkVlCbNG
	 +LZo2mM7MqUP4cYQ371NDUEbZIzVgGBj1c11HOR20//xWQVcV0bp7knt6kgly1oRzZ8zd
	 MQJuLZHBn55yxMiikQEEf7ZMxfuPHTysMN31oPxn2w24xWQA9JgZJmsw8uWMS0+G/n513
	 2qF4ZBWXPZR0B5rHfHMsl+OqNmxiAyA552VX56D3SwCTS/BF6DX+Xgr6oE1gLSAOfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
	b=0lMbAO8jXwe01oNO0QTvJJcNDhBIcZWOSjMlcnsuM0YEuyHiujAWMyackJcWuXMriHTQ
	 nJE0V/hof1yasTu/0FxCRR0PrFKdwqdGKs6lOcUU0TgHilBBSdbY/urOEVxOo+i8nriMu
	 ZFLHr3saOpw/Oo6Ynqe4bCEwDOtGSh7JLiWGW0HLfrMuDZUgW0Enua5/L9fm82pmzJ5pa
	 lyjoJfIWwv8Y8fg0uEfa9Sfkn1US5CeWs7haHxCBUYaqpVpQxZdeSgujn1Lh+pepMw7wD
	 SYF3tMwUSyQbhEWgphZQl7aFf3Y5K4JAg8R1sdRqTzSCnegf4Fr3xbt2/zx8TySuimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD567606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD567606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGf03707707
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h6LvWbDb+lzvQ0BAnwrRaQ
	IrCeUr8x4xNQd9tIT+M2k=; b=m26dahpYim7N3tZ1EfYMlHCNI5uzLoX5S6L+BP
	iuqjOzPZYiVQWzc0YxhiU3VTt4Igv4Hcwl+ZvIvHIG25XYI5XhEkmLmDcnMz81+a
	nMjty5M6Wq9eRgfDVg22MatORk7ayZ6oScEXt5vPiv5KSwmZj89G6fPSXnxrTBGq
	ZgZSXMRC5fyRNvD0niUgartIkgDctyQdmKND6IH1OBLOWDNrBrRJ6RFuKv5o80Jg
	B0bMBPN4l+BdPaL/YBqd/9VJv68SeaTi3qPAYAvEGTSYEyscpalxx0a/jGhfz7mi
	ZMRAQrJLnIxvOnOprNppx9miVijF6te1qMc1ZJzBxnOMSwPg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rbfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:34:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c16eb248eso238045691cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294086; x=1796898886; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=WgjkmF7ZV49HNA8odH2sd3gSExebMVjNoHegJw9L0pLyOTfO3AHE98lvSDl157X0J5
         FFUXZwDmsy1uBByW7Z4UOQ0VPl6WmdKOAolN57ss23mLKN49Y0w2YNVJUNXwZtjkRW9l
         /Qmb7xahCeSau/PfcR5v2v98khKkacoEAPnoJVwZdmJN3ISk9RdxPEHdQrQWxVyyyovV
         WC/H3DgWf8ANh6RhJ9NcYr9Bv6HfaATCzh4uUlcfax2tO6zEsJMeqAMd8ZHvGwBHD72B
         E9cSmV6uzVHvL7ef3a/PJssBJPLzCQGk7CmqYkx9emCD31frXneGJIUsKwpiCsD4Ip6D
         ybZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294086; x=1796898886;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=X4WQKTUpW/SXRtuornW7enTw8u7GD3aU0q6pJSUeu6DFmHtSkto5+gtUIvgUI9Ku6t
         q/5Nl3c217mm6iCDsmvKrTKLZwUnBwigonzHrfaLXx6VBOEELKZP3QMBk3S9lEoKUDUO
         EBhWonFbvR45HhGwBON6Qm7a7N4iV9RAFCKy8PkbPdfK4AScu5PM/vEYmMxy9wpsdgiE
         Li6Q0soqc8390yq8+3HXMZGc6onTB5hppRowwBkiFZQOjQCBwRSJ/5S32xxqoc3alXgG
         CiLNOoRcc8dLz8Z9nH6SCG1gqwZbxQ5UYFNamyQGyl3p+oLWpSYIjYput1KF/rFQrxZr
         70rw==
X-Forwarded-Encrypted: i=1; AL+hErHiwkymOs4XvLjt2CbEWPjEvp0rx3hkTvzE//4Q2oMTkDgj55CA4eAED/MnfQ9SPCb4vLBVuozpnSWSlxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G2ACiY4bYJZzv2Wu/ppruLrtvwaP1hToLgQVGe7b9yFsmLzx2
	eWvFy0i1MxV64QNynV6d+trcZu8pqFs9rFi+xpdlQGAno2u+AEv3dbwpjyJzMVuopJaSmTNuuHO
	JTXk9Ig2rUElQgYFEXFga4GVsqBdbrCj03E+aJRbFDcN1GExN3wbtz7u7BICLxfMMRNM=
X-Gm-Gg: AZFdTZdyCxl5VSzVSbQBk7APyAeYwMzlkwPHxy3yxwc0ayO/T033ZNtsCemqQ1TimZm
	4yzzjRvFCWF2wLZPGKGBOS6LPlwv3Ye4UpwXDwBXRJbE7u3/NC+PNPsvJowhPUxoDWZG5OkhCkI
	YZDAFxIPTkeb10kVP9SLF7vU2gctlW4mRIB71hB32tiHAQW31Rd5+kF1Cl/cPqK8aHXszLS7oJM
	f+ipOyXhy1dhkchEjrvr6Z6+pFJk4Lxe0BAkCXwdBQ2aM3E0Vk7MvXtXwfFX0DMPzJFegDx6jOU
	bUdzw78LvsHwqbybcEaxLvbuI5wAfH3jYKr6GQ0iF7j4YwaOJtAfS/P/tmrlLRL0niF6/rIJTML
	Z9qNSi/JsVHDR0dX1pz6TMdCwRS6zoi7LfudSjZ7AlAAYoWr9zZarehGbomp0V1EJf5tx+W8ZCF
	0L7EoMB0kD/RO5WAqQBAL39MU4/lIxhBVEHdYjaAuO
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916151cf.39.1796294086062;
        Thu, 03 Dec 2026 02:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916021cf.39.1796294085554;
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] media: qcom: camss: vfe: Share the gen3 code with
 VFE 680 and 1080
Date: Thu, 03 Dec 2026 18:34:33 +0800
Message-Id: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALlFEWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3eTE3OJi3bK0VN1Ek9Q0CxML42RDQ3MloPqCotS0zAqwWdFKQW7
 OSrG1tQBJBQQZYAAAAA==
X-Change-ID: 20261203-camss-vfe-a4ef8483c117
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=1633;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9zsZ1YovqgshPuwF9QFRD6psYNYIrY3/8TAFUMoJBfc=;
 b=YOQZW3fojZo47E0V+120AN65ocRJL7gE2wTrw3wH8ugwBp8RVu90w1B794yrstfF5Ko9YGvee
 6+65d2AWJU+DhU9P/YBe4qswBQpKN71Y8WeQ71cPc5sjwgH+VBHPYdF
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: Ad0IdfUBQkAv32v1KI9QHPZeJ8tvL5t2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX+daCVpZBsGWT
 GFUhrC/5eSG02Nu/c0LIi7B4rkwfQpr1vKafZ7PfDZVnHzh5tmDPPzLsQQY5pLDOupwMFqRQ9zE
 NSodVGxGnDXCYLznBk+dAFMtrTtX7Gjw+KFZwxmxuHBgMSq1eSIqec+pDCGpk/86CBsa4L1kubJ
 2IVZwQ67j6J7bzgSFGJjk24AAvaMLEH807cwIV4AT8Y+rvwGiQRTgQI8qc7osyEkfBlJfcmfKbl
 NLlebrvx2tAcflc/dqUmIaCyIKkrlboa2DIhmJqi2Cub6FuDKAUz9vVFOlsU1hc+WIO+UYYOlLq
 0qUb29CxmXeAAGdYaFtsRcIeRQcLF1JRDB/z7mAJS9W3jHCzmDhdieZG6H3DCSJhx3pMwNHdUyH
 z6abe+858Wm6Js8DX3CZtGjbNzfv4v0CbfCbXPrBK85TMidm883UO+bNCqQ1mTArwygDHXBw9uG
 WhiF6tdrEYWB66zsJ6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX5xDHBQMCa7MF
 VlTyxGavkMOS0mFG5tqtBiWNahgHI/CF9Bv67ZuOUSFA6zDzd4iuiXrIb/c530nn+XAR9jUEE1N
 JvhFTXff/0vwNtsILAIjpH8Jd07+x4M=
X-Proofpoint-ORIG-GUID: Ad0IdfUBQkAv32v1KI9QHPZeJ8tvL5t2
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1145c6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cjixwdqhPDNTvw9sUy0A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

The gen3 (690 and 780), 680 and 1080 VFE drivers program the RDI write
masters in the same way and mostly differ in their register layout. The
same applies to VFE 970 and 980 from the SM8750 and Eliza series [1].

This series describes the layout with a struct vfe_gen3_cfg referenced
from the VFE resources, and moves VFE 680 and 1080 to the gen3 code,
dropping camss-vfe-680.c and camss-vfe-1080.c. VFE 970 and 980 can then
be added as gen3 layouts as well.

VFE 1080 keeps its split address and register update through
vfe_ops_split_aup. VFE 680 switches from line based to frame based write
masters, like the other gen3 VFEs.

[1] https://lore.kernel.org/all/20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com/

---
Wenmeng Liu (3):
      media: qcom: camss: vfe: gen3: Describe the register layout with a struct
      media: qcom: camss: vfe: Move VFE 680 to the gen3 code
      media: qcom: camss: vfe: Move VFE 1080 to the gen3 code

 drivers/media/platform/qcom/camss/Makefile         |   2 -
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 213 ------------------
 drivers/media/platform/qcom/camss/camss-vfe-680.c  | 244 ---------------------
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 170 ++++++++++----
 drivers/media/platform/qcom/camss/camss-vfe.h      |  11 +-
 drivers/media/platform/qcom/camss/camss.c          |  53 ++++-
 6 files changed, 178 insertions(+), 515 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-camss-vfe-a4ef8483c117

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

