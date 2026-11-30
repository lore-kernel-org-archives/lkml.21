Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060493;
	b=Kgst/H2ccA2q9lDLmCqUKsXdenjq8tmij/V6FqRBvkzW0CuB1qewXbxLJ9hZm/hSEcKV
	 YNg7wTC9IeIgAiLmhkyfptrNxJJgJ/cEX6tNJztiICv7zSk9P9tDX158szsZnlznKuMbz
	 E3WI9oaRoLjZewIGOZCBFa/lwdsQs0+tDK/m5gMlq/G0YHiVcFQ0+gaAe1rTByIvW5dq4
	 bXpHeeaS4I/Y38r1x2uDtQpWfS8QyD60c5lrbGGOPKIFlDBjWrpVPEZV47i2ny+Pua6+o
	 tIPT/gnVZ+3cRn5WT9LLk6YxX8soJ1xNrR11Ufg6/rBFHPLBvZLcPZzdok5coGTG+4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
	b=alreyj5vNGPICQ1EMZAEXU4ecDJ/5UJ6Bk/6xNR71hgP7LPb1T+zUnxYEc4n9sWM1lAa
	 ino+SGbSRXwePNkpB/HWxVQ/oGqQZbUbgcN5kAR6TbCyZrbRWqfxuD5s+01moVrsQKnZC
	 Kfe0jAdkXOqCaRTdQXacM9Z7ZnYrmm5HApm5uh/lQxKnyrv/mZTq3oWPw7ygatDTyjCki
	 jfvReAsHy/Y84zUYnkncXvoibfLjogBfuosx0c1jlf/YuR2/Un/kVKUtHFVCt/ghvdqZe
	 AUllMg3EN06tdABmVFHsux4XiGQaqusdARIy8VFe1rutCjofyVyn4yAEJ4X8S5fL5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O55Pq98V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHvdDjQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E725606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E725606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O55Pq98V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHvdDjQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuON2556645
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=; b=O55Pq98VAZWGaJEp
	prFdQO38GQ9R0PO07z1dlCQBiTWbZlPj7LT2MP3huU4ccSKNv1fyavF+bIWd3OSb
	68tY59yKMpFItQvUsAqi/L+GGbE0xowtJItcwmSOhOX+vGSJBFDfeyVvWpoc3tp3
	Zy6Qx3zrra4ivA4QJnbHmNcUijK158lqCenCsxIgXZV9LDKUJljuNdMjitXj3wsj
	vUQSc8UzaJ0zUfi9sX4FHKUyRo2+ffdA7k+JBnbIMbQvaNr+rTag7Qf/LI0qs6ye
	4b0QK0AT/zqqEFQtN7VKr3F9DdmFroXQ0z2OJFuO79S8tKYNo0N3ShCcZBGQHUFB
	JOI1gw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wftf87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10655082eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060492; x=1796665292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
        b=kKHvdDjQnXJtpu+SSm+UqgEydqBwyC8G/UCYXo0/5PZE0+XOyzWEnUoxHWTkLb3hso
         NQtoDgw7n6pTB9K6owT0vVo497avO+oewmJjRHz6BLnx53ZYepbDwJNVl9GiAV+EqCz9
         eJBbg2PF73OfqLBZ7sKrNnFvQjfryOJmX5/B2pxzoO3ZSuhRk1s3RMDKKalS3JKV3Gvv
         GEft3FJ8TSn/QPDCqvB9Dwymecp965jDrTq1y60LiUdm8b+9DOtL+/Z7vmvmGMV1muuy
         NGwDQ4y1MjbPRTo42ITHWNp45RpTG0mZX7M5txhe69JZHq8KkU+UrqvBDoZy0lFeJq77
         DiUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060492; x=1796665292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
        b=zwFA4kY+2oMfnU6/gPKOZjWk4WmHVRuR0TYuzw4PV8o+4WJ8ckSb4TYiO9UcJ77M/B
         IJDnjoj8fpp2gBc2a4/NxVfEzNqh8scZHqeyhSkIN765wdp0HeeFsVEF1sgGf/RTJtvS
         CQ8YSJ9mohFXhdo1vYGcl9+gqIPgFD+bsYE6FRYtb5zCPmOU6gpNMLIh/wd0tjxBpgyi
         Nsw8QZ8eEi3lEKfxRGCATnojZm1rcZIaXSIfmkD5+FR8eTNyY+2kAt3JFxQxP/b/IUf8
         RhZAPefZcG8avYG5Hnv+WSKwQbiixPqvLFdRRM8iNFUt2EC7qOrBBXer2F/HAa1QTTaI
         d1Aw==
X-Forwarded-Encrypted: i=1; AL+hErFG/hZ9u2ahmURqiWwHZawi7DRVlS24ILXAT8Pmhu+IzKuG2tinl1c40Yl2Ntti1HPGDnbA2mwsGpAIKCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+WqHNdNGU2xqNTTWMZ+D6neqnSoljDg/ax1/kA/tScvQYgvM2
	kHowZPAqwxooMw1lr6nDtIbyjPFlO6UaL8RTGY21o/TS8eFdCWVD8K6BY9AELKj61Q0si08xjoX
	AiunhjzmNPHyQmg1rtMipsTXfOaQSGHtmBuh2rCFTykHyxSLzWHaT7OpXVsTFTGCHgdE=
X-Gm-Gg: AZFdTZd9n0EsXJVgBGm90W6QciqPwiEM+w70OVsw1ikSodvkPyft01RKsY8j8anW1BF
	NfvGZoSNiVpXOVdtkzMpbPKRoxmJ3UZjbhDKEDv37kCTwMgAa969KMsFzJ6gjO8C9ACLDICSQLR
	4B9TThzmnaJhPSO1GHDalSjWktJxP38PX1yYTBmyDSds1CyT241lGmJLqPjftyM2+XfHHHlnWOR
	1/k19zI16c+CnzhPZT4406h6Dhmq/rITNSuJ2EqJOUULFzHoOPR9Nsm/XwvGmX5cieYFnebgVZz
	oeiETTQ89S7X935v1PraPcOJCOalDEZhsVCuYwBdp+aFFrnocH6pP6XWXR/v+n9mBZTsCQ7QBQa
	LSFwPdq1/speswysObwgclywTj7gi4lVE38jo0eYhcdc0aFJpkIPjWfJX1TAsh7owmDj5Dw3QYq
	Pl4rDkgMW+0BNO+fqKRLl1B6AfWJB8XFz1a4Vj89DHoqY=
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr22942312eec.38.1796060492028;
        Mon, 30 Nov 2026 09:41:32 -0800 (PST)
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr22942292eec.38.1796060491525;
        Mon, 30 Nov 2026 09:41:31 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:31 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:11:12 +0530
Subject: [PATCH RFC 1/2] usb: dwc3: qcom: Refactor DDR ICC bandwidth
 setting into helper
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
Message-Id: <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=2177;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=UhbTCmp6pFde0Qx9ib+/9dpHPh9SjPXKeLm1XRu2/B4=;
 b=U2XCMPP4H4LwaInDp/BamVA0jquusMU6dLOzQwKTa1gppHFa6QgcXcOEP1LMOWHmd7ZeYgcj0
 GSh2ADJjcSzDEUsgpQiaa6D8f6U0Kt2R1Prg5e5yPE4XtxpopJNopIG
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX6ir7csKKRgHb
 mZFxNyV4cBZJnBabJytQT9CuehHlzuqPmq3mEHRaqIe4r++Eovm/nJAbLCUSTX2PCdsHlZH3+Rq
 B9/xJANLkYtc6Gg9hmCdwiRiNJKZ/qk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0db54c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4vb95QTPhOayPOp286oA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Pls2JGxXXQm3x4C2IrCOFCHIfGrwxPFp
X-Proofpoint-GUID: Pls2JGxXXQm3x4C2IrCOFCHIfGrwxPFp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4SQr28F/iq3J
 kTKxkn60cwjrHlCSKTb/X9kdRSPeKVjJULGgYJGtUdEiTupmk/x2qlfGfkS8QoxbOp2vbfsqtaf
 /LuVZxPSFS+uQ8vK6pTLBraJAnS9RgVeDjcEBLLC31x8NmfEietk42nlerousj5yqxs8YlGlc4l
 EjUS/wnOfCU0vCr6kxnU39ypHKKhwkOt+tgPQZ+uu1g+FL0mg/LpBlTNi+40WNEyZjsEzFhRXGq
 PwM5KqVJvCBTBgihAD3JEHNTiiV5WFYySBWH2Vxoj7mekqZOectWTqq3fZQoFgm6agaRS1CKMPh
 k6Ndsvxv2kq9ljbWoE2sqPb8fDN7JxJSwcJhViSjbyoxmWfb8SEEICzajxiXIUbTgLXO0DrJC8d
 V2Ud83QTAmeZ+8G49g1cTG/f2idYSGpgukWPLJ9+gntYLKSD76PAKJPYJ67WiZBZSzFGDA12YLz
 +Sf1vc/0d7uyAa1t92A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

Extract the icc_set_bw() calls for the DDR path from interconnect_init()
into a new helper function. This avoids code duplication and prepares a
reusable interface for future callers that need to update the DDR
interconnect vote at runtime based on the connected USB device speed.

No functional change intended.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 5a68025ccea5..52ec7a0709ef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -159,6 +159,24 @@ static int dwc3_qcom_interconnect_disable(struct dwc3_qcom *qcom)
 	return ret;
 }
 
+static int dwc3_qcom_interconnect_set_ddr_bw(struct dwc3_qcom *qcom,
+					     enum usb_device_speed max_speed)
+{
+	struct device *dev = qcom->dev;
+	int ret;
+
+	if (max_speed >= USB_SPEED_SUPER || max_speed == USB_SPEED_UNKNOWN)
+		ret = icc_set_bw(qcom->icc_path_ddr,
+				 USB_MEMORY_AVG_SS_BW, USB_MEMORY_PEAK_SS_BW);
+	else
+		ret = icc_set_bw(qcom->icc_path_ddr,
+				 USB_MEMORY_AVG_HS_BW, USB_MEMORY_PEAK_HS_BW);
+	if (ret)
+		dev_err(dev, "failed to set bandwidth for usb-ddr path: %d\n", ret);
+
+	return ret;
+}
+
 /**
  * dwc3_qcom_interconnect_init() - Get interconnect path handles
  * and set bandwidth.
@@ -185,17 +203,9 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	}
 
 	max_speed = usb_get_maximum_speed(qcom->dwc.dev);
-	if (max_speed >= USB_SPEED_SUPER || max_speed == USB_SPEED_UNKNOWN) {
-		ret = icc_set_bw(qcom->icc_path_ddr,
-				USB_MEMORY_AVG_SS_BW, USB_MEMORY_PEAK_SS_BW);
-	} else {
-		ret = icc_set_bw(qcom->icc_path_ddr,
-				USB_MEMORY_AVG_HS_BW, USB_MEMORY_PEAK_HS_BW);
-	}
-	if (ret) {
-		dev_err(dev, "failed to set bandwidth for usb-ddr path: %d\n", ret);
+	ret = dwc3_qcom_interconnect_set_ddr_bw(qcom, max_speed);
+	if (ret)
 		goto put_path_apps;
-	}
 
 	ret = icc_set_bw(qcom->icc_path_apps, APPS_USB_AVG_BW, APPS_USB_PEAK_BW);
 	if (ret) {

-- 
2.34.1

