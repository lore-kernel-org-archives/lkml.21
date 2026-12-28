Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435711;
	b=g7DbcSCumPuzW1EDE28rTzTH3pIzkfBPIS0eyi0fSOIuAtkk5lm9RaSx6Vm1HdM1xUmL
	 qBOMHZERWlwIRF2Jkc3FZqMUvG/i/veuhu+69mcF1kl8tglqh6Y1+CeLUtHrM8bDV0Vkj
	 6uLhi+sJ386laE1/NQC57dA2pIAnsSqSRB0017UB3cQae/yYkdgzSFcXYz+KzlYdDyoGL
	 mIy97Vx0RsyEjZLRh+iS83L7N7fGAdfleoDZ3k84nzC1OGxPKOJGiMn8OdeJuK2vsQ2AE
	 zZjURvjl9J6RZEIVkGRjSmE38BIA/tlMmIUpALSLBcIofqjnXXWSdnBOutnYf+ONMUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
	b=l/arnGvTP2d+ozKmv2OjdnvpB3v2euwSFL5w5tUbZQIA1X/7TzE7ibaRrPgNmzh1bvh+
	 0xogl2Rp6SQs4IIWJf0Yh/DS5ITNIE8NwFRnh4syJfKB9X0uhvfUC8982QOkwCx13IZCi
	 pTIcFzjcPiBZ6kUTkZYOG+sJ62tJCCPA7SKF2j2RPTGsGXxu+ae3zgMpdd+0z+44fCArW
	 bKibFt8FOy2JEXGIS7KTQQrOAN3BH7eo7boDIv1fRhRBHQtkKb33KY+5BaQYbaYDLaRuZ
	 TxQVZ8eQ8DPrEUXlXY1TkZT91qZSsYfqwbAsKIpf2Bha85bGrzBzBluPvJjr0wnDTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kxM/+ElN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxdhV749;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2048606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2048606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kxM/+ElN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxdhV749
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pI2V3817561
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:28:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3p2TZauFndMMlN7qiHFudk
	D46MQzLammJc08KgJWdDo=; b=kxM/+ElN8cfoOGd9rl8TN9/n2XRJaj2S4Sz2ZO
	RsnOqplrFNxAM/SVvPfpsfynEiq8/6Rtvi6vXP3kXjun/fEiFqGKaNuIbztmif/i
	qhkFY0z3xJGQDLtvyyZxHiUqld0Iz47pE1HHIOVULUgvMxTmtvGFS39zFaI/BAFo
	OwC6dj2Hbl5AyfRaszIqS96erxUKt+Y8nCDSArgY6BQJT/eYN3PLqpzD1KRxgZrx
	sjFDKFtsKn0TlhVU/2DiETw800yezKaLlUd7mYl0ixnTRCKHl+OI/M0usTj75HBX
	8/20MQKMn3kLqNEF83orUd8aiqWZkctDuLf7SFEwPFktht4w==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym0sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:28:29 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46788f14fe6so1537811fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798435709; x=1799040509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
        b=MxdhV7497zZQN+bTGxAj8AEiSRuMc75134lQsxf8SPeTqvLVjXqWGzCUCyWmsgnBnJ
         KsPph+QXGSl+jp5yc5xddaJI7qW9toDt1/LN39K4sb+3HoFasTuEN3LoK3mpkd2lhXHF
         yX4ucDpdhkYQCfaBf+pbX+U2RLozuz4FiKG5aCCxUXL0rV1owrjhY/AQB1ULyPE8W7QU
         AeK/eOiz/N7xhy7g5MKb3WOiP3+kMFH8bH8LRFbPR4H1Wfj/zBQGDX+dtdsBi9J66UW0
         wxAxKjED2alDwPsUmO+SceZRq8Zbg1qR8l/1mEpC2knHYhAJECRzM6R2RDZa12CZ4Pmf
         YGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435709; x=1799040509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
        b=wHjj2zT/cI0YxGCByikPR8s6aXMWqRyvr/PjI/KIbo9BFQBunQO54B3RO0GgNbHKnq
         4LuJFR5L+pUo2aH7UA/2SqH31d3HcNzDK/bbx1TZOFeqHkPUk86ivRIswhRgTqK8Ywss
         FAA2PqFVlJ2tXFlCgjIpvzTd5Px048FYR4IIqYjyBk2V30n4fhP4sm0DvSB2V7WkMelt
         xGwG5SDS+JRTiDxGHpdEP8YldC7Zh1odOT1Znm3t107P9+mfkI3qb1itrahgS2dyk7+t
         m+AeU0pfkEYJh3Q7mhgKRh76ETqGW6Paoyhqj1n2GhhKF16dmN8h7Y/n9FKvd68A0rFp
         NX0Q==
X-Forwarded-Encrypted: i=1; AL+hErH2apRrx4YZKZXMi1ZNhkG/ya7dIesglZbOw4Ok8Mf2UcxprWg5aHMvMt5YgDfKCj0Os+9jyagXacKJAJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHufJGEshPxAhFeen5OSV26yilS/+gYQD8RIvepFqbiaIPXIx6S
	NSt6INGHEWwev6/cIaQ1SyrUsTDYujjLpxJVqV4aTWqfGjF704oosVGfzfeN/eFe2cEJINjmt7U
	berTEmrWbhpD1eJgt913ZVRk+wmzsVcdY1JeRnBWeR3Rs5+JiLW6jDW6diTAzM3W/seI=
X-Gm-Gg: AZFdTZfqEHvpfkt4VNGKOtQA8n631jyDZRslCU5HN6zDrxZJroD5rL6acc1N5RnEQj0
	UC2XzrkYsp/ng8jGXs4JJnLNleZyyYiVvw0B0B5bP+mtjJ7Nc1d6GZPn5qIb63iGC7O3OqD3Vtj
	ypsvmAKdqgjiXDPsXwWpZq/4xMsFNlEj6JvZ1bdPYhEdty/n/sEyjBdXaP8U44ormZe6byWlbds
	mm2UzZ4YpaBcWfhXXBpXPywIarwOWcSz0THmDh7xIhcE/q22qRoloY1AAFtNBcaJDby7IOTnZxU
	sV3KhWoIUkrw4ZogMtdrWdANoEBf0lwcLAfjv2WLXwOQs0M1xSLqKPpV3PHSkG8WkVe7Y1c8d7Y
	qK7yI0VSEo6XxKqSWzHXEzRzo7cuzk8i6cKqUeknN/E8DjcLS14r67jag3yTHc/l9RtCKHAHFbe
	gWhU7RmyHxumhkidePzgDlkx7fwYpweuA=
X-Received: by 2002:a05:6820:3383:20b0:738:33a1:8a01 with SMTP id 006d021491bc7-73ac3381e51mr16098904eaf.1.1798435708762;
        Sun, 27 Dec 2026 21:28:28 -0800 (PST)
X-Received: by 2002:a05:6820:3383:20b0:738:33a1:8a01 with SMTP id 006d021491bc7-73ac3381e51mr16098893eaf.1.1798435708307;
        Sun, 27 Dec 2026 21:28:28 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm20971747eaf.3.2026.12.27.21.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:28:27 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb_qcom: Use driver-local devcoredump
Date: Sun, 27 Dec 2026 21:28:18 -0800
Message-Id: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHLzMWsC/yXMQQqDMBBA0avIrBswoyj2KlKKMROdQlQypgji3
 Y26fIv/dxAKTALvbIdAfxaepwT9yqAfu2kgxTYZMMdKI9bKrFHM15O30S+qLLTDyjVNbUtIzRL
 I8Xb/2s9jieZH/XpN4DhOfrGmTXEAAAA=
X-Change-ID: 20261227-btusb_memdump-431f26f997d4
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX2/JGgrEXxMep
 nhwG484QhCsfst6Y78Ebq992tkp6BmWPt+5D+ygXDENuqV+1j3UmaVUd8QeR72iCHgWizbeivvI
 4hhpx/VDzsMStuK6x9ujtGSNbBoCs9o=
X-Proofpoint-ORIG-GUID: hQGex-82PVBS8AHKwm-7_V1-u9mWeKSn
X-Proofpoint-GUID: hQGex-82PVBS8AHKwm-7_V1-u9mWeKSn
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f37d cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kw5KG7rRAv2t7fhY3FcA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX5N72ApzrVxTp
 qA83yQ7owVTnOB2oX73vv+kClyiBmalBYBdFQbmXLKSOtjsfJUi7f+9LguK2MOWxA07hOPuC5j1
 lu8MbIx4fSibUHn3T01cbmuDniTwwRY1MV3c9cgoxfn+5/9glfcgNKweSMVoXAK5CMpGQ1uN5GC
 3Tn+q1TLay3gOlLKoyT6OgqZB2sImugpYUZCVeX6ClLtJnj5KiZ/tLp3zwjXzMB9/7eK7wZjtVB
 Ue+q7jS+/leNBlVOskB8ZyAGjsEtY7DrgOYaLKLMwCwptUI+3wa2ae5UGWwouH21OQ/cHCOElr0
 UaiifVHM652hjfztuHKd2G459ugbymfMlU+ElVvbCDmh3ohAdu4JZB0fCDuofVmPcAQCwuMlOv5
 iG/aGljKBV/bR2pipje+xOvPaFhzjrGfR6VPnKc1SunM3L21ui6czhXtuX4tjohKhut2ogVvfYc
 7vSjcizbvVOZu7JZCrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020

For memdump, btusb_qcom handles it in process context after it enters
the stack. This series implements a simple synchronous driver-local
devcoredump qhci_devcd_*() to fix issues and clean up memdump handling.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: btusb_qcom: Implement and apply driver-local devcoredump
      Bluetooth: btusb_qcom: Simplify memdump after driver-local devcoredump

 drivers/bluetooth/btusb_qcom.c | 665 +++++++++++++++++++++++------------------
 1 file changed, 378 insertions(+), 287 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261227-btusb_memdump-431f26f997d4

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

