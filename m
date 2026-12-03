Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316828;
	b=5bxsPvO8HY3C/EaSvSbYiW8V1uXmUJJXYeAPB5agnb6iTE1c/yHj9r1XA2WUw9PmewPp
	 bqK4jnljO0B6ncuw2gAmuCNZ/wd7RIjV/HbEXdDrFFZF938YB1A2+hANk1/P9pTiiioaf
	 IBJUCUk75CrEttXrT9EUUfxMZUSKrcy6PB/nLhAh9ZZXzp7ngp3bsXWGB1hB8xscPoAur
	 hxHBhAobl/BVfbxq/Rv2ai1nz4ALkoK1Lbpnuxz3AYJgK7YQhNfI9dkyXjRmWpjVtpGtq
	 +KMv3A1UC23/IC9tBXe4Pa9HbaR4jFaMuR2jSk9Jk0ggrdUExoBR1OulRHItAaBcJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
	b=NQunSyw4mP+x6HSWk+oYpNbM90oqRQF1MzX23K/6DU0m55YK2huKf/ViHtBXWdH3vmdf
	 gTlVWpBhQZfuVs6CR5y0o472khnXa6GAB8LXM2XVAXRaiBfsULmVz/aMWTU14ZwWswpRg
	 ye1cUlUMQvNb8OdejsEwsJ1d4mkBAB8fggeE2/49QFndkBxnHkQ53VesZj09xCvP8BJyF
	 tAVdZBcPZvpdEV227BmBgQYuOmDkvt9Em+uuOzZsaYcdjuGCYbkzAXC5slN7d0fWA+uLC
	 AfxspQoVaXxXyTPd9R7tDWmcVfrMyV3Fy6u3PBtYr3WQEtkjpcdEhA/SwrTJq1Xj3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52163606A6AE
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52163606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmL8Q531608
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=; b=O58GNat3m6shBZR1
	/6SKvHG18pEZcXsR6fp/o8R5CoYzcyjZfo90PyHBfe5N2+thAp+zLH0o3mdbiapX
	Hnsjjl3asgh6KMR9bSmxFixaQl8Q6muG4deUGzll6QFH30T4uC6UQ4eftNpvESLB
	RJXO+Q9XB+LjSFnpy2c5n6l776HYxI4TTE/V57/kAzq7I/FB9uHZVYBDKb8GMZB5
	x5rwIIQ0lhgWAvWl5gzAE/GkSGT/7W2yHIIEygONcCZhXKLx1L09N6uHq05cIhYI
	PwN81K/4oxonGvU2kPU2yhmu1GtqE1MA7OCVRarJQbO7cUq0aQRdRDUKodsjMcEG
	FfiG0g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jnsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:46 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso22199137.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316826; x=1796921626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=NyYk5NHSJDQQz+WCP8wKdBYN3fTHwX/nzNduuOAJjOFrL4qEQSGTB9HnybZfp1+Q7B
         N6Tu3avqzFWDpaN500ELIfpYGyt++56xv/xs5rvmkgrBSNWBVVMHxI4D0lbIrgJdGx3C
         NbNIfX4a06w0nI5V/fDhWugaJTCpHKsJMJZUrFzs5lrafQ73LlUMVsFZZNhXpWY7IGYo
         drsdl5OMM/nNiyHa7bCfQRXDrg9rEa2+ixTuT8BAYyNcj0HZLqPMz0la9eaQ5a2RTJcy
         RqtEJT5KdF5SxtTgbqms5QKoYD2uukqAcJh+LuzNOHLvgZ/Dbess0X6VmUfwFO3eIXP6
         hQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316826; x=1796921626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=O0ZimgB6kj0AjOJ3yw0qY8R5oXTna+u/slsOag1ejfsOXfKlxyA5lGmdYABkG7NiG1
         VEbAOHK7a0jZJhUoKRwELiZsJxB+sy4U4PiZ+NWVy2L9wBjWgM+DS2ecb9SoZVKJlVCi
         qTAtNrzGFT0rOfrC+7WBT/QQ3ZUvW3NxIo0d2NyT9i8MRiVWV/fOpwH3CZj1NRq+BnZ6
         5TqHpV03nJtweUKOapR242zo0QxDA5oHiiYkzGf/bARYUfDm0SvDJVNljou9KsgeYt/9
         A2IcuGUiYB4jdYF5SjcVguks/mBJJhdP9TzRnW0kwOd+8Jq3TSfMav4XJzCGArHl8AXL
         rDhA==
X-Forwarded-Encrypted: i=1; AL+hErHk6mldbkkHfrn/qzcHR/3KTN6m4K2vMxyOgh75U2Ad1BFAOVZE2cZmi+NCJwo84jgnJO31emygIRANbQk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kthTmwhVi8m8Fod1YxTeDlo0WEEXf3FWZcnj2kuS2mQqi7Mf+
	XQZecnqBJGUHYeZD0rtjsDFSDXK7e+21EC+y4o0rQofNKJSjUBELORBMRvSndOHjGW25ZYYq8E9
	9o7/PvphxKa+WCVapktuUmNOfjXH20ub0H+XAcMiwaOhLOGUxj24/2VpwclqW1tkLAJk=
X-Gm-Gg: AZFdTZcOFYVdAfnQUD++TK+WAKuYEMD0JZ3yUG9wiuetMQHmFhZSj8p7cjRJ7N19Aye
	zOPZUGRQc/TsTrUYpfsp9RXPijafb1CKAzBu3sSk+eNLt7P2vopLgY7OuyNhZyRzoCeMFfkqcrR
	czCK/GuDigJEDvTI2Zutfin5F70MfeVjqngvXpKuroyX+AOOggD0cLOtkE0VSoJsv7MXIGegDoL
	O6oq0agnf3lVvKkGHsa2xs1qqI/M5HHeL5V+BHAQvmXbCvhtH5gExTmRC4tHtTD6KunSagDBgqI
	yOc8jV9k+MrOB6RBJYBYVF98At8dKDjb5+4Wwk0UpG1YZnbQ4/QNT+7gFYoKkoUhzOx9fV6VgF1
	D3JP8IYdv3UkjiZKzeKFsDgYgBZX2VlB2BUNi7exoolPMgCfe/Rj1Be5Jw/YN9+mYeCGu+XWoPQ
	p4o99OvpHXZdY565S4wPuhK+ZCzEGhIuzWhB6jI+vbG00Hmm7b9qYLIU9NjIJwwhVb3z9ZbrubJ
	WyOYdPp2cefP4EsuOr8p3Xy5bd0
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226045137.10.1796316825590;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226020137.10.1796316825081;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:39 +0100
Subject: [PATCH v4 04/14] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261203-camss-hw-ts-v4-4-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b119e9a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXxlfumExHmeaR
 skRvIqGuLN4Yow+NUTMFCRmBiQ8xrQTFeks4aDFPUFrJSI8Q8nGmbxpkArCZXUpbdPb1KvpqBIH
 lp/POod+Lw5/1eWVVTDzImB6cbbSkJBpSjRtuvBOz2iQ3FYS7p6MX89uHsIMFfeYYOm/kC9WeiT
 9rbQiiE7USs7+54GuGp4p7FDP075v89dStJJcdDlHq9RgedWMbLcbJLlT2t0eUIeSrlNZQ1Sawt
 9biY9J39XOOfx7wBzR3uGk/k76+op01AEkS0syeOc2XN2hyP9bcyNH5SlyIh9zXgT2nVNgvCX90
 TgUUVFI4Tei7EuiXiQP1c5R9MmWbAhXIrG4xUWRBpYxo+JEUZ2MlD8ETqAfm3puADvm9J6x6K3k
 5QaQvoN+Gd2NsVvXWIRr78Y65UmsuZTrWnKpcoO6CUFaVkY99mC0W7yZ9WyVAWutuWMpudVVrOj
 w/wnyQdpXhj6lOzs3QQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX26g5oIH7SUxF
 hDNlOdOkJFcZJvPZijszD6gv8JG6eROQFjZmXynTn2Ot0lIYJw3leXxcwtHKhrXWP6K1DMbNH6P
 A1vdKemdkzAFMfy+vYgDGol1r6iDyUQ=
X-Proofpoint-ORIG-GUID: 3yG13Ne4lZrR-Af8UYdyQcaHmE4f2knC
X-Proofpoint-GUID: 3yG13Ne4lZrR-Af8UYdyQcaHmE4f2knC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1

