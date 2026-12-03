Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316836;
	b=JBqwapZ19qajzh4ksbrkAkoWbUJIBKNRLQ9Tqczb4JqVREXhzWAo0OqUvD8SAh/lLSDT
	 sLjKqGWEaaOfap6ca/8rDQD7Xu7QLiDwS/TeAgafuZUkDQoR0czp87NIUB90emT61eMkL
	 3aYkhLM69JTJmkFfvfFzFjFZ3bNM7wqVrztFwbvwwym2jXbacEaPL+6WfQqgaRCZtnG3A
	 FCNgSCLRqz0T2vkraC3OhzJHj3gR94/xH2YpRLXogqLikXiOpoTPk5/JUHrpa6f3FhrRg
	 L++jZ9R+LZws8rgpUTjrspFwqpxbHN2RbtS1NkcwTsOMK+GVig7OYTIkORUE3rtlEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
	b=OUWOWZVwv0lMfQPV1FJqVpcfiREqy6sisikXMK9ddkhrmsDU90fa9O3yTTObe39H+seV
	 OLeGw8ZXu+bIcXa8omRcK+nH24oDdna6oJsRGLj7kdAlaMaCRXc7Pq8/7oCrsd/FCs//H
	 MbIMArTtr7+/VoAnpDUnGVVmqvsiBTjjWMqeuvUlx90ueJWUJKxzdBOfNUJ3TxRgsVFeN
	 V1goBcPmB8YtNe9Y0LqtauQcZq/W2O8v5nsAZZSFRxF3by34VxjU5lDmN68HFWZOLAOY5
	 hsSeqZrB6jFwpG3PXMrKwSAPqGYd3Lq7h8xjw0jDeySH4tLC2RxqtMbL/zrXZwk/0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKPqmBbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsP4ic+I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ABF60A380F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4ABF60A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKPqmBbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsP4ic+I
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmfCY3919257
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=; b=NKPqmBbACiPdKB8J
	JEoIjb8gEuOQ3DPGCFO9VWjhNJ2m0nlAOxtdOibrH3tPSgbUR9YfTfEK1ZG5AzAh
	uaLL2I5NtI3hcuYq7q5GRPIi/3Ax4YKkcfL6vUULCgeSFuNn/4QTFRO7cgHpQfaT
	eCl4En6dWzjbO+DqNYjIWhTugXNDO8C36K6s3G24q14dlDntAUJM8A9EL6bDIj+q
	eJ6KZVVgPjABqlfhPM4wiyWoyes4y8dkQPPOpKAJC64yJtZKjpauwa0zAq5VfDu1
	i3X8n9WwC17Bvcmt9UyEuDe3/pmRpLIskwciVXnW4HUucnYa1BM952EDVc89oaX0
	2MCrdw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq183h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:54 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dae63958ebso16154137.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316834; x=1796921634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
        b=KsP4ic+ITHMbNa2an/qrgWT3FW6TUbmyq4jHWqy6bwyxoa/uwrMxhPbibhtW/XE8ko
         p+zJawbPKbKdfTqRJOqoVWSrgymp5DmaA1VmpXRSI4b3Qis1T1WNfY9iAnoVqxKyVISl
         YOySBfCih3BYXI57V0oFbsdHfpAzD4eN+ErAbr7A730cl3Zqkjh0ysRexkiNEcEsMeB6
         4bVZRvBR6wvCGeujRtc8wOQD+jI3KccGSmthOp3X9CnqIydfK48uraK8E92ukkGyGs5+
         8xpebKWTP3zX8lha8pnqVY6T17t49xfAECAEMf3e+V7SeMY6iv+arsJe0XwMNJe/e84l
         939Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316834; x=1796921634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImwyBFQWbUwd0t6IuX9ZETXjo06rtL2tWGsBWX/ypLk=;
        b=0uYTIV6yCJlfvyQ3TEK/SYscdHh4Ens/L6E+f62kytwJwXjtlxLenTfEj98+ZA1xoq
         vfIyJBsgpzJyTCUuR7/m6wSQcTKD38VYjUxpnC0SSWFmjfN27dAPjhpwfDf83/R3ps3i
         DK2IHuEHLmHXXecr8y7s01HXlx6XrcdeHvfgdtb9wwlobeVXkwfkI048VVw+wJYXANQa
         HAs0nBCFocvgD0+VtA/AQcOSiT1kBZr8O5ggFQV7L+0F5cTscT161xy8gX4vVOYgxRRS
         ORv5O8VGCp1tRP7JPsVcaYMIV/xfytlMRvd88QdhAFsi7X3ZzkIM9VwCBnIrvrZTE9oQ
         RLmQ==
X-Forwarded-Encrypted: i=1; AL+hErE1xO9Tf1pS2uMga2ZpW/LS/OW9n2+Z8hr0TET50gZI3IxGqLaVIvtgct0eMbERl++dyB2scaJ4VJeW8T4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+theUl8k8vskgAhb1HXQhOxtmbZ+jqUHxqqwPuTSs+m2c4Qhzv
	TKFjE7hjntZCCbeV0fmoAOuHMWmmwCS/0wdw9PXWxG1mlB2IabJKEjFcb+dpwOH6KfzRbOFtPSw
	oVhNANfYvG1YZj4eO8NwjmOsQavcoCfpM5c2UKe63EIrT0EFoccDMcQAhaAnChxrNqN4=
X-Gm-Gg: AZFdTZfTcXtbwKZ4aA3Ulv/bfpazqffxzIq40r79CgNEXDKokqRP5lH4dagCb4ccQJP
	e8Vkj6GR8fl7zL51z2Gi/Jvfro/OD+wIcTTTWlQH0LGg2hzep7DEng2AJBgA9Uo6lPg+fADNUJk
	ObCRUrq/0PjrkJCISq7pECSRW/Y2NHv9oyUiw6RTNmavaq1wmIVhVF22X2y5ybmvGfUbi/Lk/6X
	xM+XASC4UMrCHbrnr+pptMAItH11zRakEnckYIkgyKNlRg7qUWGqCLS75jWbNVZxoWjkGPdq5OK
	7wccXHNMd5CodfC+7/gCZ47jmbn5BOBOho7vognv+7XJrnRBcV8Ni0/pLzZQgNX9IAt5LjgOnSL
	U0j7CuQc9AT7ooooHGz30XditygJqyZIbQpOJ8UXrrz6f5UtMqAsBDiHkxz5scQKsbEghJl9iwf
	XJpsfiwhe5RrMToQiUgP7Wsxjd8JlvrZYMvDpjKaHwWSkFBzj0niR2ljCqAPrphbbsLDUx2l9c1
	qJ530KoQpQWakluC45qxAnJxKBY
X-Received: by 2002:a05:6102:f86:b0:7d6:5e38:3418 with SMTP id ada2fe7eead31-7d72b361662mr25278896137.1.1796316833840;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
X-Received: by 2002:a05:6102:f86:b0:7d6:5e38:3418 with SMTP id ada2fe7eead31-7d72b361662mr25278878137.1.1796316833284;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:45 +0100
Subject: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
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
Message-Id: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX6axpiKW/kdm2
 o6mOlJqiVtS1QG6gMkGnfT1Cy6iqYr28eRijr6EdTyiQrS1Rj7qLZDXgAB8QQMNBv/2kCIlEiGg
 U26YZ0HbO1NZVIEY+YZpimgcMnm9xlY=
X-Proofpoint-ORIG-GUID: OrlDIo0J7DLhldQS0LgheYQs16G0NNgx
X-Proofpoint-GUID: OrlDIo0J7DLhldQS0LgheYQs16G0NNgx
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b119ea2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=govXUWdrQUeuwYonCxEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzwqqa9wUxmkF
 cru6Dy6Fh/AjrktfGiIbzarBGWRXhZX+I0HNzSR5OGJF7C/HuE0/u2OpikOw87uuJvqFGdBau5b
 iffOY7YB5XJXd8ig8VPj9D1jr+CBooJiMwKikDAx2HMqWnlFuhk1IXMTxn7td8s3pOvDYOvKNIa
 n4kry+SfrvUZ68AUG5Q+ByusooGZ6FWPmIMSvnWwNy/ZUuoIMXxflgu4BV9LFQ4mi1znuyVvQwu
 hFhiMnMvvUOSgR8naaEmVa9h6larFd2PjsqwZhZvD47sPL/GrdUfg87wGMYoBbf5JRQK9FaYswN
 9A6j7Q2HNexWhvLMlTDtYx8msSp3EzpwzzrUp8vumggqFO2wQBuvb3hb+xkgr6X8b+QGSYlUcZm
 jvFZUcXmp0W2yc//1I8aHIlu6eAv9qG+JGIhK1g9oy1yma3CgWF4gIW4SUcLebqL3e8iFsNKwnD
 K7HAnYt1Hn+9pyUfVKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The CSID publishes what it knows about a frame start and leaves a
consumer to read it whenever it next needs it. That is too late. By the
time the VFE handles a buffer done, the published state may already
describe a later frame, so neither the timestamp nor the sequence number
can be attributed to the buffer the VFE is completing. With two frames
in flight,

  SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2

BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
carrying the same timestamp and the same sequence number.

Add an optional callback, invoked from the CSID interrupt handler once
the SOF state describes the frame that just started, so a consumer can
act while that frame is still the one being captured. Nobody registers
one yet.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 15 +++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h | 17 +++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index fd53e854454a6fc9d7cbe0c946a852a6f009cab3..b237eb6a47c59626f33ed8342104b333dff98e44 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1400,6 +1400,14 @@ struct csid_sof *csid_get_sof(struct media_pad *pad)
 	return &csid->sof[csid_pad_to_port(pad->index)];
 }
 
+void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv), void *priv)
+{
+	if (notify)
+		sof->priv = priv;
+
+	WRITE_ONCE(sof->notify, notify);
+}
+
 static u64 csid_timestamp_to_ns(u64 ticks)
 {
 	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
@@ -1488,6 +1496,7 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 {
 	/* Read before the sequence number below, which arms the first SOF */
 	u64 ts = csid_hw_sof_ts(csid, id);
+	void (*notify)(void *priv);
 	struct v4l2_event event = {
 		.type = V4L2_EVENT_FRAME_SYNC,
 		.u.frame_sync.frame_sequence =
@@ -1496,6 +1505,12 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 
 	atomic64_set(&csid->sof[id].ts, ts);
 
+	/* Internal notification */
+	notify = READ_ONCE(csid->sof[id].notify);
+	if (notify)
+		notify(csid->sof[id].priv);
+
+	/* User notification */
 	if (atomic_read(&csid->frame_sync_users))
 		v4l2_event_queue(csid->subdev.devnode, &event);
 }
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index 4925ea714aa74081a2b602f08696734b1087babb..53c82b0546cde02b07ffc6f841ff02b8088e3d9a 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -168,10 +168,14 @@ struct csid_subdev_resources {
  * struct csid_sof - What the CSID tracks at start of frame, per src stream
  * @seq: Frame sequence number, -1 until the first SOF of the stream
  * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
+ * @notify: Consumer to tell about a frame start, NULL if nobody asked
+ * @priv: Handed to @notify
  */
 struct csid_sof {
 	atomic_t seq;
 	atomic64_t ts;
+	void (*notify)(void *priv);
+	void *priv;
 };
 
 struct csid_device {
@@ -298,4 +302,17 @@ void csid_sof_event(struct csid_device *csid, unsigned int id);
  */
 struct csid_sof *csid_get_sof(struct media_pad *pad);
 
+/*
+ * csid_set_sof_notify - Ask to be told about every start of frame
+ * @sof: SOF state of a CSID source stream, as returned by csid_get_sof()
+ * @notify: Called from the CSID interrupt handler with @sof already describing
+ *	    the frame that started, or NULL to stop being called
+ * @priv: Handed to @notify
+ *
+ * Unregistering does not wait for a call already in progress, so @notify has to
+ * cope with running once the consumer has started tearing its stream down.
+ */
+void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv),
+			 void *priv);
+
 #endif /* QC_MSM_CAMSS_CSID_H */

-- 
2.34.1

