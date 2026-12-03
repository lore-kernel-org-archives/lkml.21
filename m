Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316834;
	b=fyeltxHFhZmMgDq+m6Az6kgVcY1Z+ldYP/orI8uYF7v/KjD+rX+vyEVLahE43aA+rTer
	 je/pKPsoUlZ0KUzhD2Iu+LCru4O/WsQP5aRfw9UO/TauAIn2w3/C28opU3GEojw54Z8Kx
	 M+UcE8XhMSIWGxkcxNX+VmkcL6vr0Hns9VxVU8302c4HwAVH3B2Xefs/U09bvy10QawHs
	 GE26bv0SNioQBv177RR7RqPQo+FiJ8Om7q5fYxBQVb4lK+fAN21Aq3O8AKf7mNcio3AlY
	 mKp7ynO+CM0YDpVQNjHFgIPJME8BaTB2r1e2/lFG1Zq8Qo2m9GftFqsurpucz46INdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
	b=rTi+o5QJSqSGWaVH5utuq3sTPg5Qu5eKVArUnNEtEcBMFxYvgLgEzKxYghOEyLk6nauO
	 lxfIGGPJU3Z8kOyaLg2OdLzuEoAYvAuHq3HYBZ5Cs8cUVszz4H3+/0iSpXadoXkxyw+ZX
	 32JOk/0GptWAzA3i9ggGQ7kxw74Y/CnX/VUUUvOIXR3isdYOtAUWiwPpG5XJBfI//Wb3A
	 e+Ux2znbAsH5/etI2LgJxE0l+tL1JCF15iIw6LTCVCo92W+KZhEAzGMx+zglvMs92Mc9G
	 DhtjAsYJe71mwSjfy6czAD4AjCkRsJ3BrOVPo888pgiUDv9a+Z2RFmeVsO5y6jaxz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJR0X8jI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SX7bNzVS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFBB60A3810
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFBB60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJR0X8jI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SX7bNzVS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Gr7981992499
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=; b=MJR0X8jIFDFY+pFF
	sDTrPQ9ceRuq+iQcjxjaITqYvnR7xP15BZapj2KIIeNsmn0JwQ1631Skv4YYWU4b
	auVFUe2PQ/1+UCGuwLbEPmEKbrorJHwHZAscawO74zdS83jdXX1zVcLqTXbme4d1
	9nz5ORGN+fnROrTqXCLnKF5cvof3bHFNBAC2utMjaluf8uZioZ2tNaCX7Kcly/p4
	xsbYAkxFRnqqmzwyV8VmxeI4BSYq85rERlAdu4KEDF3mM//zWlwg/lAxuB26Fl9J
	aZLX78CmNIKUrNNiwc02acW1QIkj6r8uw5pOVyHqtR/q8h4/Mp3zxl7XTsQR5t0j
	AEsz9A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbcbc003p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:53 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d8f1605f88so20444137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316832; x=1796921632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
        b=SX7bNzVSsJFO0WGd/Q+zypiKWhoMN8fGVhLi7N0Hmq2+y2QgZmjoUtfn+D2AhyuOrG
         2GxbAIbfoCLFbCLrecznAXJZGnbQWKk8hO1EjS513BKuq+werB48bhbkyLb5u3chcTXC
         XxD6A2y9g7Y8v4ArP2P8M8ZvogiDRTRFELFix3st4rhYE81osxOxaseOWwguu1HP0PVN
         +d2V41UgH3hLCGbU9X1lRjjP8EPSn/PYUexTGohwgBIbWMTTP6tvnpCYbEYf07bjmb2X
         r9fwUE8IlbIdLdtvC+vb0nzG/yR7TUEn1BFNbLvDCwWMlxtOpOATS1ydLqUhsSJAOQTr
         tyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316832; x=1796921632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
        b=lU0T/5Whs0oqi726oaCmj5FU34j9LHPBJIli09FHW4KCWGBRFd65qs49doQiZwYRPH
         Di4qdwe53b9Bvaiz2Lav3EgT6vSA2CwheSUAO8O8kOnABU2lgJ0xeXxAhKzvceEIKWXC
         eXSpN5+ABKUBClbIzT/OzLOrBomH+orOQ32Jcf9SmKLMfVQdFJdb+2QMTqFVtEM7/tyr
         cmUNEM1m1SeWdRYJxVgpZgpj6ifqJMXSCpgkMZwwhhizz5IirKblz4n7uVQX3LdHtN1P
         PglH/wv3gDVdKI/A105QHrxAwKKCMkNfeN/9pkLYFgt0pKO+Ag/TD23V0otIRvlkjB29
         PH6Q==
X-Forwarded-Encrypted: i=1; AL+hErGFbIC//hpePswoaD1bf/KihUAB5BkrlMGlncM2DhregZaYXkNSdP511Fd4MdVMbC1u3QHowgL9sInngOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XNcUusIILwMqd99MW0aIadrhGk6esnflb4NJwPx8a/gwfSX4W
	lWx1UHt7IBCGi6GAsB3fBEIgrmfkqsAHDkuOTdSxEdQ0cY8Q/oN/aif5bRVXe0NBFOwGfoNV3cn
	OZq9LLZhF7i90vWLwvWu0Pqo9kTwUch+CiImtAzK6iCU4uorfePjKLtFtrY8qzhDXA0M=
X-Gm-Gg: AZFdTZctRk22+T+tsN+NNA19wrgYXgV0mSyXVmOGShIdgeX5HchMthAce3QL/5mBYsT
	nUwpjPNmUWAaXEEhCVB3DyjmxEnzkqwslAxViQ03Ci17k83SxcM0Bh1EJoQhD/QOI9NXTXNUQLy
	TsZt6oy7Vj4w+WdxO/NoMKMMCC0x8NH3PgvtW+Omu4BDqJletmeOia8hnSlhxn/V63p/LFyY6CZ
	wiQs2mOibCOjRZrIzYqvc9XhO8mDzSOIjyyvPSbSIpCQNH9FLor8oowGwKhpvbBfsRXDMwn5IHL
	yDDL+P73kRFcp5MIyitfwkMJeUFIkqJPfzLYvlG2OySvS5pgj9ZnEHCkizF28AlOm+QCM86+N5s
	mCG6D3gBwqJOvqi4yrvRKGE3B5/OOjyE654OhI52HnK2coKwUNZZfnwWJr8wZjcGkmv5vDW6mQt
	Frp5t4rVFDVydK/8P0Rcay81jgXhNFzkI7Z0qoLsBKh23kSfb0f0Mrom64jx/Bo1QDpu8pj/n7+
	bz2KwEHiJFQjIy66KJ6dCRvPWr6
X-Received: by 2002:a05:6102:a52:b0:7d0:9587:1b99 with SMTP id ada2fe7eead31-7d71e344b33mr29413717137.0.1796316832417;
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
X-Received: by 2002:a05:6102:a52:b0:7d0:9587:1b99 with SMTP id ada2fe7eead31-7d71e344b33mr29413699137.0.1796316831948;
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:44 +0100
Subject: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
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
Message-Id: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 0uOHiO89crlTZie5T-meQGCQUJotyc7d
X-Proofpoint-ORIG-GUID: 0uOHiO89crlTZie5T-meQGCQUJotyc7d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5lru53U8FsiQ
 S4BBfb50/ywac3vs2aGvEjVyIascnfD0dK/q7rW25088Nmgxvr15HppwoSGdQFVK4pFGAsr6UHY
 yOF0+SSuAC1yK6NBfemrDidoUhSXWhM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1uDKdxVeUa7e
 WJbt3AhU/uB9D8DYNNcq/Jsupqw74KoBr0NjQaUVb+YmYDJDL03ExNLBFCCfx6la1CMtZRrRGF7
 N5ThWk0Xi2wCX9DAAlA+xj6X3oeJkMBAKmdtD7lJ6fge4DY4MqAF7HnuLNZhJZoJHS2Th+luWqy
 k23N6+Slik8u0HrQqyTLkinQW+1TJ5ydg4Ubp+btdose8YNOTns8J4XrGFBfBThg4ZuZp+zlCl2
 8HZBoA+WfURhFncS6R7Skc42aUdbEqvXO9FmKMar4bfcKdezP6pIuH433P9216wa+f4+P6LUhhi
 dHZe8SIWAm3n6q3zrHOE/VGOMvBBCVyDD2N2CleE/hFxMFhqRRuVnM1EQOaFVy9fNKaR8UZCSVk
 iq/jSU5T14tw2Oo2EfNMqvAvbslQxs3hp2kzzgNLdifmPo0OAxO4pSVbO2w4hqpmaWiNdpLoiIa
 XYTw7ppKW4qKJh7ac6Q==
X-Authority-Analysis: v=2.4 cv=F+/C5ahN c=1 sm=1 tr=0 ts=6b119ea1 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=uxdOUlAlRnt6KrNjghUA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

On the SoCs whose CSID can track the start of frame, the buffer
timestamp is taken when the reception of the frame begins, not once it
has been written out to memory. Show this to userspace with the
V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
offer, it is defined as the start of the exposure, which on a rolling
shutter sensor precedes the start of the readout by the exposure time
of the first row.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 ++
 drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
 drivers/media/platform/qcom/camss/camss.h       | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 5de6ff5ecc76a2863e536fca1c40ae6b2de6dc0c..4ce87527b9b984068f5c9a9cc3bbdca645cff1d3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -698,6 +698,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
 	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	if (camss_has_frame_sync(video->camss))
+		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
 	q->buf_struct_size = sizeof(struct camss_buffer);
 	q->dev = video->camss->dev;
 	q->lock = &video->q_lock;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 26e3f2aa3ef2485e0486eaa89f93b804926b6e32..e60aa29051e71cd70bd3564a01655251ba2f37e6 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4839,6 +4839,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
 	return 0;
 }
 
+bool camss_has_frame_sync(struct camss *camss)
+{
+	/* All the CSIDs of a given SoC have the same capability */
+	return camss->res->csid_res[0].csid.frame_sync_en;
+}
+
 int camss_pm_domain_on(struct camss *camss, int id)
 {
 	int ret = 0;
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 8154fab54f99b12456cb377dc4ddfcadfcf8278e..da1095c436323639bc0fda5ebac8026a09565108 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -177,6 +177,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
 s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
 			unsigned int lanes);
 int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
+bool camss_has_frame_sync(struct camss *camss);
 int camss_pm_domain_on(struct camss *camss, int id);
 void camss_pm_domain_off(struct camss *camss, int id);
 int camss_vfe_get(struct camss *camss, int id);

-- 
2.34.1

