Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349538;
	b=yut2+I77XO1KREfZXyCQs4vIJiGZU8eE08xZv94/Cxq2COOV+GgPEsO+Eqc3N2uKmCGC
	 sFyBqdDaUo8D6bm53zOmf2e640JU9n3R/ZcWAbml8/yddMuS7gEtG99WGmDzYohWlj3Zs
	 IH2v/+ZMFpNOTW3QpPNEnw6N58qAkst7iLx8beGWPIBxdqm/6ph/fe+wKbnHywHBw1o3b
	 //kge9z+/P/mNMQFM10zSN3rMJ2vvRG3KV+Ek7qaJEeEONyrR9Jo5Fl3JXOKpaF/xQp95
	 TwyQwV71LTD45B1Ie5vaijHUDYgRIGCh4OqecyCLAlgbqGdkjI4XbvZSL5uDuaFI94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
	b=LO31oE9NK48W/6aUrKKlR64btG7bbrr+6kYyi/oEbTzHhTYNaqTQiMG8nD4kayTXULhz
	 xPInk7fs23Z9WMOgyUIb50nMsgdGVkQJOqkMHovUkS/nir5UQmiewZ01xQn/NSd99QQSB
	 ZPO5Zy7EyGqWAIIlaPzvSi1eLXXatDnO9oVwSDYCiLKp7A3l0+ce7ZINEzAbTX+xIgrDM
	 qQy5thF73hE3zulRBTteY8OAXmaTRzksBXXG1s27vdpjBN7QVoqhO9vI01Z0c+QvSCELA
	 mZkl+q1bC40h14aTMu049VSeaK3SXaxrJBwD4kJS2e8mFWx3vxBVjmRpJ4IScJuvBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMmcnPzc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBDC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMmcnPzc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1CSd2602842
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fK2StTnocB+QmdhBd4plH3
	ksFGKxNIS5ZgbfpkqD4TA=; b=WuvRhM3JOj2lb2ll07G/+gBDXgYpzXkM+Jq08z
	u9KRwt9XZ0L7Py1hxJ+laJB4deva95NerH4BQViB99VoWhD2ZwpHBi6XMrj7urm9
	Z9Af8EzSS4ptRSk+Wsc8s2jSSDBTDQlk8ANvtv+blCqi6+2+uSqiC3P2VL8Mokon
	q/ejZtk7ytvvH1TYu0CfxhPBsHULNgZNZBwTd3LxkMbNThYIf2dQf5lGFPfST7p6
	y5uboQiTXHpmJRdAGeG5NhA7n4Fq+o5Ty2qPpk1LlSX6qdvD4PPkRG1EGxDVDQWr
	yHeSaOL2jmwKJK50Wuer9bqTyM+WlS1ZsWtMt/p8QlgsoCsQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma2c31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990ca9607c3so370692241.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349536; x=1797954336; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=iMmcnPzcWo8EqtnWB150PNIhUNjwCTtVSFoBcW7wgg2G83NgfhicZgv3EJQZIhWoVg
         Dt3LVWnVCeloD6Wf0Chvb9uMvVqwmAmlrcgRDbrn5RfLQL/ETxkHo3D/imsdfpUPUWwf
         YQZh9E4Wf//ywGqy3YlZD3p+CWFRjv++Il1qSjlNukFodnRR/5X78NvXc1KHXyE+vceU
         Mde6N0zp6gqIPm4WKju+SObDIhqcxsDivzPXTziSJcIWL1tDg9tumyBgyKTptVsUDqwv
         aS0OcABCzYeei3PzOIiNhuiNmLhLuWnTySnuTaiTxsUng5jxahyeHFwflBOxAgzali0T
         xJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349536; x=1797954336;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=XsVNax+0gfWzGo0Woiz3wAWKsex1Cl1Pk7JkGyb5fNj4mZtCbLeDb9wOQksWDq+myH
         vd8mPk67oRcycttnpYAzqaA929y/KFhNPAcyON3vNLV/HIo0r3rP6yXou2D/mkeXelyu
         ZiQysuoMziS/PfENTogzsnt+k3lDW9UbmsEfgWTs0Z75rCornhlnSSDXLKWaER2l1D2i
         0J1o65gmvmelTVczh4tiIDue6baEmXL/3FrSU1rAPl3PcCShPRCq5GjAhOElLEIvlx8N
         aNMMblmkABHFMEv22cqBt1EJIlp8OKNPHa1Xj2NWg2ewtFZLK9dSkxDvPIgg+dGFcZiB
         5AWg==
X-Forwarded-Encrypted: i=1; AL+hErGH+OUlVh9+dUdBCd+nnDpUj0+lq8DzybGYP3yGi4sUfuTQoeM8nrqVyON9KsWqVvtgCK4/awtpV9qRf3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2tmvTQR9hlZwpgmz1sPWXI9vBbt5q/GPbTOyBvimtZ0HAm30B
	W+KtwoA14NoeHXQzcyW+swfzx+YpeNnGFwEXzTEy5Otospo/g5sTtGJZBogRnzxpaewR4ZcXTGe
	wA33HbqyweLQFxDMiv26vR0VDBuPqRkACFZOMZj7k62rdFyyLHAjLvl64hn9yEkvwTgC9img5ZM
	s=
X-Gm-Gg: AZFdTZd4CiBXO0Krszihqa6kqCTxWHtsSfk+t9oyTR8JSIINFXf9kVoI5zivwon/ksm
	S6r20833TgVwavUTDuEHA1qweoCp/hICBCiqhUsaFPWPVHfTiiBR9fo4M+fUfgawt0QvHyXMxze
	iP8JAEiaRvksNh+EpHRfX/wkaI4n6HXwBZB9DsaEHvGVyTilV37E4QFdfandx2Z6o3B/eJ4RvNQ
	Sxs7H/Eal/4fkXmp8oKHkdM4i9anR01NSbIIyNXaRprTpifpFpQQOwAgPWB58kpPXnkEjODD2zs
	bT6FIWuIejWymz8xt1Wzn33h0BgWuKzWZX2N9MTzcXgxivlxaLNiqaadw+ZL9AMM5lmUSlVOI3c
	d19F85VYJXLcrR11MVG/33BklAAySRS0Mw4ViWjKOeqRN1Ldw1eymHPg5E9Nf2nSIo9o7Vd3Osy
	OHMbNQ6D8BplhCXktOxkwvOv+c0ReP27InEFk2+ozpyUp3UQ3nij01qWWwsCsbcNiZtTcDM836
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128800137.24.1797349535453;
        Tue, 15 Dec 2026 07:45:35 -0800 (PST)
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128780137.24.1797349534915;
        Tue, 15 Dec 2026 07:45:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm555288e87.28.2026.12.15.07.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:45:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:45:29 +0200
Subject: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate defines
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
Message-Id: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJhgIWsC/23OwQ6CMAwG4FchO1uyDobgyfcwHgYUWRQ2N50aw
 rs7SPSil7/5m/RLJ+bJafJsl0zMUdBemzGWbJOwplfjiUC3sTPBhUSBCM4OvW2hdcZCx0WVNzk
 KWdQsXlhHnX6u2uEYe6/9zbjXigdctqvDt1iCo4dx5w8XR8yAwIGobRTykmTO98b79HpXl8YMQ
 xqDLWwQX+rnpSAAQRYVSSpVneXqDzHP8xte3JBT+AAAAA==
X-Change-ID: 20251211-rpmhpd-drop-f0294c41256b
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2787;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JfS9wUDna1H8M4yfjcjBz/dQG6CA7B22cH38rA4CWS4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWCb9SRQcTgrcKeY+As+3evyTZQQWzYrb0GNH
 Zp91YGMw0qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFgmwAKCRCLPIo+Aiko
 1TDcB/9vplqYdngYK/0K6Kq3L8tjYaLEnBVAB9PlQ7r/+AgSKFibx/S1W20jwq6pzl5EJeiu5e7
 hsUElxjpFm78306jt/6N1qDNvk7/bZ28YkktBdTUlUOj14QuAOXRatsDrIfVzogqxK5D0qey5G5
 DzEhaH0g6ALKzif+p3ddb4xDNcByKT3Ep89Ghnr/nGzxd8PyDVmY+aDn+zmerWLxYLskuPgrJli
 Z36KNoA3X/kfKmW2C0wpgsn6uTY8LP5Jrhmk4yyfiL67rYSyktETkb0KNwnpcr6SLmaVynLEVqj
 u9gMKPcVXMIe0ZEo8oz0gd8imfVUUqjbh3UjzRSBdhmfd6eZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX0bH7lAT5XkxU
 EZ91acko+uaMlz0LRPBN9ywidHCaNMFToFpu1hwiEestTMBxm8Wk8b5wQJyBhUyT3wwp34Xkz8E
 RvGFiwDF/otuf449aNAKZDE3WhsHuhA=
X-Proofpoint-GUID: UhYjDo5_8F5ZXljrCui54aHTvJItCJFe
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2160a0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9tJH_HAqCXgXZ5q4hMEA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX4yGUUFbIacRQ
 ejyAMKWuSsPaq34q8aEfqQOm06cb/ZP//a2Hs9Hq5rpUog02OPdoM1GywYZe/pq0kpr/QBSipee
 GeAZoP43jW1EX/RRnd0lj3LU8CsxeKoaJjUINw6ruWOYmfFUUBEMxmHdywJkqhbt0IHgIgHnk1U
 hmtaPKxxwVllZvLId0PznktJuzLmRY7maj62dd9X74Igt97wDcTCXwuFz1R3KlJ5AcvQqeEM/Vs
 6kW91jdPWGb8RG/spCJndNNFKr3X1g0N4ClXomExaZG/NZ+sjxp2j1G5bqKaW6iyWDF5n7O+O80
 shMlY6WlvzCyOQW3H5R5UJStMr0guXwKKIqSl0bQRLD0B91DpIHJxdfuFHw3RcwuzP/fOjOX6Wq
 uAMSnYfn1c+EFIVnbawWtx3yHdAeGoF1y32TVEk5tLdMKKGZWkvULfGAehqiwn8daZTHSVtxIH/
 zQkBFsAQmpYVQHtRvGA==
X-Proofpoint-ORIG-GUID: UhYjDo5_8F5ZXljrCui54aHTvJItCJFe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

In order to prevent further confusion, drop SoC-specific defines for
power domain indices for platforms which were converted to use
RPMHPD_foo indices.

Reviewed-by: Bjorn Andersson <andersson@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased onto the recent linux-next
- Link to v2: https://lore.kernel.org/r/20251211-rpmhpd-drop-v2-1-569e5e8ab34a@oss.qualcomm.com

Changes in v2:
- Split the patch to a separate series as all dependencies were merged
- Link to v1: https://lore.kernel.org/r/20250718-rework-rpmhpd-rpmpd-v1-0-eedca108e540@oss.qualcomm.com
---
 include/dt-bindings/power/qcom,rpmhpd.h | 58 ---------------------------------
 1 file changed, 58 deletions(-)

diff --git a/include/dt-bindings/power/qcom,rpmhpd.h b/include/dt-bindings/power/qcom,rpmhpd.h
index 92c8408dbc57..9f4f6100d793 100644
--- a/include/dt-bindings/power/qcom,rpmhpd.h
+++ b/include/dt-bindings/power/qcom,rpmhpd.h
@@ -164,64 +164,6 @@
 #define SA8155P_MX	SM8150_MX
 #define SA8155P_MX_AO	SM8150_MX_AO
 
-/* SM8250 Power Domain Indexes */
-#define SM8250_CX	0
-#define SM8250_CX_AO	1
-#define SM8250_EBI	2
-#define SM8250_GFX	3
-#define SM8250_LCX	4
-#define SM8250_LMX	5
-#define SM8250_MMCX	6
-#define SM8250_MMCX_AO	7
-#define SM8250_MX	8
-#define SM8250_MX_AO	9
-
-/* SM8350 Power Domain Indexes */
-#define SM8350_CX	0
-#define SM8350_CX_AO	1
-#define SM8350_EBI	2
-#define SM8350_GFX	3
-#define SM8350_LCX	4
-#define SM8350_LMX	5
-#define SM8350_MMCX	6
-#define SM8350_MMCX_AO	7
-#define SM8350_MX	8
-#define SM8350_MX_AO	9
-#define SM8350_MXC	10
-#define SM8350_MXC_AO	11
-#define SM8350_MSS	12
-
-/* SM8450 Power Domain Indexes */
-#define SM8450_CX	0
-#define SM8450_CX_AO	1
-#define SM8450_EBI	2
-#define SM8450_GFX	3
-#define SM8450_LCX	4
-#define SM8450_LMX	5
-#define SM8450_MMCX	6
-#define SM8450_MMCX_AO	7
-#define SM8450_MX	8
-#define SM8450_MX_AO	9
-#define SM8450_MXC	10
-#define SM8450_MXC_AO	11
-#define SM8450_MSS	12
-
-/* SM8550 Power Domain Indexes */
-#define SM8550_CX	0
-#define SM8550_CX_AO	1
-#define SM8550_EBI	2
-#define SM8550_GFX	3
-#define SM8550_LCX	4
-#define SM8550_LMX	5
-#define SM8550_MMCX	6
-#define SM8550_MMCX_AO	7
-#define SM8550_MX	8
-#define SM8550_MX_AO	9
-#define SM8550_MXC	10
-#define SM8550_MXC_AO	11
-#define SM8550_MSS	12
-#define SM8550_NSP	13
-
 /* QDU1000/QRU1000 Power Domain Indexes */
 #define QDU1000_EBI	0
 #define QDU1000_MSS	1

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20251211-rpmhpd-drop-f0294c41256b

Best regards,
--  
With best wishes
Dmitry

