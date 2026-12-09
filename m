Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826127;
	b=DDXhgFWp3luDPcEn4+SVoOmQ3QjyxPUZ/yzRArMeLkCSEFMrHsCv/eqzHfWM7VJ68wGG
	 J2vzKLfs4pP/Nr7M/Z+nsNdkGPq3En4U/3IJ8CNwudQRbwufbxln8A1JT9sGYqQjA1EuG
	 QgWyM6voAf0/X9VrmyqVsSE4pDjsPm9QK7W6OpVSiEiup4O7Uae0OZ7gr8hLlssKBxHQS
	 iBBgqj5siK8Uxu/SU6DUHqY7ZyqjY+O5N2S39ILrW4SSEqU6Na3cySrb1IABSZuZqz8NO
	 ZA0zYhEC0a6UzkKtvjNmZ8r/8dnFhQkj9mFSTzRBZ8E1XYtUzCeaFkuBBC3q12z3WOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
	b=YWyHWhd3mmd6gO+9ppTDlWmDMA+IO5m1STmLQtl56nd+rMTZ6de7URT3ulhN3MkWJy1X
	 mOlFq5DYF4dnRczRApu8seTBeS7mBbtShrAOhjlBpRf3KeJBkA2u4FBm1RHY44R+laSAw
	 iGL7/XKCZowZS7H19fvRlEjxhW3bueKVvKfXsNTK+2Ske6EowER4LRDKfodz3/VHnOVIz
	 4OD+cpvww0NAr9cVU57tBwTvBlkgRiFpk1ZfWcJoipcJp6CB5634eEHFPbM6zPnP9rsC9
	 SB6LPGU8KsJ5937dpJDAbMHRUfWxfQcyy+8UzM8EHpZEScLaazDaeUktN8hSkGUAQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D79606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D79606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkVK2234391
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kW6YYG+EM5a
	hF9/BCfmefFfV2cm++xvxn4PyznfGbZY=; b=SFlebRI19jyKLc8OHi/iCnJHqok
	EyFqKcw6fUtnQ3P010IyUzAQjLduRWA2CB/1/AB6P8RaUatMQHgQxfj9quAOLGMV
	TrXp0Ig/bt3ao+7SKa5VayASmREI890p1S3Flqwvj4bfjmYatej+DBkcmz12MhDc
	jJGm8gMdLpKfuqvE7mh+eDiDQ96zCQWL3SrwpXaTJyclB4jOs4dNMVchYIklIb1Z
	BDsehCsG3m7/WIGqjrobZY8QwvYRLSOGldSDyAKbdIOsj1+d9/uowoJfD3/tIt92
	VDnGgXy2/53A9m+adixSRDREVebsQtCs6bk3MrHT5oDN3pct2nEYU/A/WXA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:05 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so6230665ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826124; x=1797430924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=CrmQBLsxn3ZhD55eVUX8F+FTwZLpE2xbRUqhpdIZnijCQnp1E4lnZSvr09q67fb4lf
         E6wcjLtYKWHsdTKWCAjGuhDLkNtuWw9IbLNJJCmCZKGs6+rnK8U1/o/8DeJ146wSnkVb
         HZJjx7jBINXoo9zN2neoqLYq7MwToZq0IrnQ/GZ5kHiu4ZAdEkEkpyCRgifmR+ZmlDfg
         VmX14Fql58w8MAd8VWG7l/thktKrz8Wm+njhzfUMEFYiMB/T8tuiNza1ECwJxEyRK9lf
         +udq8I3IHjSMbz8o3OoCMrNKVwLmdfiLNz7T2xVwGn0GsMzxsbPRvLsnO7nVRwyyT/pk
         wkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826124; x=1797430924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=MMaH19unA2bUwx6mk8SeWJza1+AR5nSXi/j6fm4T3vZ9VntRKy5IEkn2PEM2PNbgTN
         /XM3AlurvHqACSiF2rsTgawwWUzUJjqRFcj3HAUOsb7W9cqlr2tn3zYsMOeWwqtlgF6h
         NBsaTJ5SmRu6Itf+emVO/EHo+cQ3DDoFkJCjkNjLt0ItZrCseWIdFKWjp7+kUgbIZ/iW
         Y5bu/1MrnqhSGYhHFbUEwXvPDDf/hdpjS+HR6joPWXyupZ7vG2ZWAUoany3o1YkFkhFb
         btcQH6Hc/I+4Ddi3uHO580/QtwqAla+J+4hVa/+/97I/6s/Q3Ye7Xv5d7IlLcv2e+NRR
         vEMQ==
X-Forwarded-Encrypted: i=1; AL+hErGtmRdwQte9G7Z6QkiLYB5XiPyYd7cK9vGDm9DjSng8tipFnU8IkeE0KJuNbDaqmBLcUW7PDr6KDJbOeGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+fJX2jy24/XEubwNqvIdYtM8sPpnzOJH4tiw+Yfxo+HCP0iXo
	pPW8DPViohpCfNS3NMX/2NdC+RllEM95f7NyLSihDU0lnqtSsALNFIEZBl+hRSCgniaL3vPcMi6
	V7Eh+ch8ZsnR9LmhmFpT1iwm1M9PmX/EqrPMJ029OIr3nocxYTRKCD8RxN8VfTcgxhJ0=
X-Gm-Gg: AZFdTZctlu/C+2vaE+Ll+Zr6TSjqQb5esNkhSKYHHGn1tk5V2XsIgRa9GN0UGckri+m
	fxevqhKxtZeXAL0khSRY0DtwwZK4LFjYAAh9YDhbkR74W+ibd5tFgkzkHlSonms4jZB/ckv339H
	B0QTXpJ0GmM6DYGNnbv02AbEsGIIM+nEFORem44Gfm45BwxunvCGhMLsru0XLDr6LZ9vuN316Hi
	DInqdsIXId+/w2/vO9oVbt2gvBNofyFPF0FZB4vek1NZks1DrbZSozYkJcabaCsZBWYJXhTTBAK
	OmwxrK/9FPq+Sds9d1RWYtFkjnO7jjE1jZmgs2X9ibCfJE1yV1KunkvD4nLMHde7z0gAOPaJ42T
	CRMzZ94OLvxE8x9UkkfVXyHABlqLn/rSfmEt907jkC/eouzSZnPVLgRfzDNuxgJalCdI+F2dE1R
	0vJFOXPA==
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014195ad.11.1796826124301;
        Wed, 09 Dec 2026 06:22:04 -0800 (PST)
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014005ad.11.1796826123856;
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 1/7] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Wed,  9 Dec 2026 19:51:46 +0530
Message-Id: <20261209142152.3389756-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 1NgbIq9BrNye-0uruS22VMVJbkkWXj4_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXxEcgGRZ8oce8
 YgjIzq46may6bu2hkUcKNz1A9Q798xFCW+lL0iF1PJKTz7Gr7TByKTSrKWTJP8HPlw0mCaeIFF+
 kmsnaz1fTSQzAOtn5MTP4zRbYdxWVA0=
X-Proofpoint-GUID: 1NgbIq9BrNye-0uruS22VMVJbkkWXj4_
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19640d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX4ef69vSBoEIn
 SlUpagaIAX51k+4XCtGo+AIKnVUEE5EnTmTZuLfnLZTEy3PuthZW5TRdU5OKe4oJ7qht9h2QAjk
 ByT5Kkw2J4VZOS/t6GFO6em+D53F4cF4rwl95OCzBC1J92EmclXn6H2AlykqmLs7P+SMHLvxOdp
 l5R8uP8aRa4Jr5lfPP7bpBlo8V7sujOw/fIsBevfme0rHKzUugZ2XoIGtzsK76hL37y6o8cC2GD
 xH6QqSoB1xVXTmg894Yl+bDXOjJkMH3Hh6M7IG+CYdZJmFmiFWF/S7AtZo0QuNBsKEfhKjn2pZX
 QtL30gZroe2q10pS03vTf3nKIWz9Up5R2bOsgUtgkk+EmlGLyMhiWxwvumtNTB5cnIZ0Uw0ESY+
 1zM12ioATuk+fjgjjZGbWSp+lQ5wuIIyFHqbeEUnvYiOjw9nnDl0PBIzCtzQrDC3TqSeNGjj7cv
 B5DxRyF80DEdDTQ/zUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced, and the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6..9caf4608bf3c 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

