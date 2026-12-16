Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462956;
	b=xkYVIds7zomLYRDmd9b2aGV2yi+Usy3uHi9LnTwGOoWGsjcNVEX9PxfJuTyBvR2591N+
	 5UterZKLgcVZBxGFzzSO3WOGOteWs3nQXgUGakZMVZuTRISYQP6u6KZMZwPkN07o/ycgI
	 hHjYyFrpT+WDbHwRdY9hb8DiQb0/PEUJKCNY8+Qnen80tkDTZcVHW9o7CYUYpl2Saaabt
	 4JNVBLqCJx56eRtb1Yc+gPCFxFEUBGyTzZchVt21TeewD3HTPfAn9dfg5t7NH3juhIlm2
	 3vmyVPG0dwmpkdn7pH+xZOd8hR8bZ4g5OMM/J79PAwf7N1l/fSxZFI/wXB9ae5QRvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
	b=WhPpzudmObNSjz8NO+BflGbHLX3B39XsTbAqdICozxyRFTG9polLYsq0Wpbac/GC0Xgg
	 x02GyOqEbduvKGGTElyc3aHX5Oof/z/Bm1tTh6zfglxCBlXgYTBbYBabItgRXq7RAnfTr
	 fJEp5mPYOqlfk8pT8QVzpM+OS2f/hm3Qf+qfRI5yW89x4pqKW0pgfzw7j53p+oV/gyFU8
	 HsEhfGbcVmYsSNfK0caAeX819BBSYjoqG46qMfkAWbLGev+z3W70chaUnIledUqXpIlzp
	 iBoIrugVKa/sq/Ysxx4N3G5DEIKb/ixwEc+FWuh2LIRndi9PXEbS0+LkhobyuydRA2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19919606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19919606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6V1M3467102
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=; b=pMlvnIHmhAKT86m1
	RcO2yjPS41zau6P2xdqmy51q1IYW8zBON6thrH/wWPCaK/RZHdN+tsHzrvooewbI
	/Nv04GtOtIKr8EGg2tHthbWB3legg1rDSwLj1rhCW+RJMv+IOnJkGVm4976+kRnH
	TrWb8KCGjlm3XAd6xOeSGXUMORRpFyyWTQ71pocXuCC9zpULgpGq8QHaGKG1FExK
	o/RTSDgR4ASDdPU2+l3cpu8FRM6oST/7wkr2MPL2C2DGdw5D9Mhn3BIPQ5+V8NQX
	vshUfYiOoVmy7tOTDnyJo2BNEQ6mVouTLleIzzg1uVL7mZgArrzcVx9ZS+VU6Lvw
	7uyHQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct66v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso34020685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462954; x=1798067754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=HcbwrQYfk2/kxGnd222U5Y/0X7rzX1+K2f50/a3BI3aBurFhr+XZ9Zsb0aOrsciAGJ
         QsjuOcTD0cW+YnK1e9l/68FPFdXRyhZebrI94epP3Sjwyf4OIFocqa1QObi+kdmI5Maf
         J/8b5GACvqYYspZheqn+l7uPC7nZ2UkNh23iLIL9ekH8xytJ1n1gJzwKZG0AuwPNP3Cq
         faya6F2ykdySim8hxzWdBSy3Fydb4ZEse4xJ2wpX8C6pMl6wp2avFCfpJSQXdRYdqsJR
         QHlFRFp6rFeKGJ873mA8ToR1Yv682fS3F8GMAylR6BdmWEd4pR+SB/Si3F5m4Hh3X27H
         Bw6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462954; x=1798067754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=M+X1KkhTrbk6CzCFeonLepeH6z0AzD5J3qvWSZ0tHXtztbHR4SBvBs+0vCQty/mi/8
         h/38+VSYy6SKJysCPhfcyOwFeJfCU7heDXCx5bYgC3CAm54b/+5pEEhBHAhdL7ClJeqR
         tpEKprkCAv2rAWMlBuk86tln96bDsvipKV6zhmEYqq+u/Xhll1bmL5BiQFOFEiLStWod
         YJJ4AbVp5ivqbNe0YQQSWUa/1Vab1hqDFZ8ZXDfTuJifySE+lyxM7jjEMV3WzsDS8yvF
         zSbUxm1DHBFxA1QTHSrImIsYfDnRWNMOi9a87nMV7y3in5mjFO14Ait39vlbX9CjNvqW
         HoIg==
X-Forwarded-Encrypted: i=1; AL+hErFFxXCRtPQZJjGTCgmdYByfYIQtuoXlPWWcutheczRstDIoCyz9ZxYLT7cd0HKhVMUJ5lZ8swz55VdeJls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYWZNhuQURHJK3eCXi+6YdQEv147D9cZRLypGK998+d319nAK4
	SU8ogjzJVH/bncUWOjBe7wLLH1GlhEiDjALfh9ThcdotTxZYoJB/Md6BIe1/hiQbXM0yR137k1o
	2Jv29rCkm8yMABt6tLZcp48adk1ah5xeOIqsoYlQLUrcLusypOxBjchqfD6T1BhSkpwNzDQ9GX/
	w=
X-Gm-Gg: AZFdTZdwvk2AXOEJPOvvM7cnum9ZwjXbiuL0q9bf+3gqte5n7NhSgEutJccwDaI6Uz1
	TSEvfIPI0Iu6DR6YV0NBRlkSCTbyzYDspk0D0jG+R6MBB216Xf3dR5LbDsg34KLBkebOG4H8EUy
	aFYSaGGV+eaVaFNt1OcLUAxK/HJ2DBbTWJd3PQXaSXWOcCSZeJzEyQiWsVLNXsik77jqDnTitz3
	KPornPMh6IIm8L1v+xQ5Uy+LUUsPZJjwDeBHl7bUHbimoWASG4gzprfBrzKv0qa34BMPWyCvVsD
	au65ytkvv21cbMzWtvENkLFOu42F+8lJvV4T4Aka/WMDpo/444YOzFGfSOusr6pl6yABZGpBC6T
	PkTH6E5UT7IraZtC7IdAGlODeoJB40ggELshgiIjKfKEoNnR5FInPqr0x+bfdk8g1a5bRAhwkoB
	CqwH8oJCIUYQUd+Aj8vS7rhmiqo++68AHRUG/HOkiHtNYeSGYtsOAB1lDrQf83+/m1JLS0TN7m
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77871285a.47.1797462953979;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77862385a.47.1797462953363;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:54 +0200
Subject: [PATCH 23/27] media: iris: release internal buffers before ending
 a Gen1 session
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
Message-Id: <20261217-iris-gen1-fixes-v1-23-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3618;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2sXJA44XaAE2zcx29fVU6M6JczLH7pqGMEiC10tQbY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydPEvt283F4T5hE6oma5xl0VwV3+QTPahC5nm819pz
 s5XM2HqZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE7imz/49SNX/atjNdUPHB
 ZOHbpfEHehXOn9wvsy15WX9l4L2jdtvyHy7e+Fhg80Gm9wvWKipzWFl9r0qbWy48v1X5WuulWVm
 XpvfLNTJOYGOMnpGc029t454avHvJ/wdKE2WP6WV2WGl4hAiZqC0K7ar3nTj/5e6KsNKsZiGWNw
 1/ehILve8bstw42zZ7cqPlo48TVmhIrJqwLiskbXvVl9kLsvs+SjBZSC3hTZvdLRKUHRW1rzOl+
 2DNrEt535klG1Iy5/UrdKdrTrxVsF6mpzdC43rFZ451AtY6FQF9pyNfGM9SD3eV/Sxft+bH2VVZ
 /2e8Tcpc2K+xpSrFOu/g2Tf76zWvnU/MYjiWc+Hfo5s3AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231bab cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Rz0lQbsa2VGvP0_A61gA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+jjOq3zjbVsB
 VbeYW247lfB83CFZ6/gLfPY4aMj82OEp2TjCJSmfWP4S+74q+ktiukd7zEr7lG6Y66S81jrrE/N
 ZPD/Y6Z5nGmMOnXG3hunvl+X73ZnxhY=
X-Proofpoint-ORIG-GUID: pyUyh8QmIu7nexd_-Q1zejfrOgc7najF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1ICUvI2uE87R
 eGW5Qw+WjR9ja+0+MePkqRI1BP1molEHYyIfBEkJx8NB2siIBbg8nhM8QrwV0CxZx/5BpRMbKCU
 cIu/y3TwJBPulfGsFUCNhvEc5PyCvjGXaIn00yL0qPLQNg3OQg+0eiXm958iblerJyt/mq5Lq9S
 FQSqG2bo25Xk8e7JRwGgE1mvJ192v0STx6rDe9O4U5fsIuBcY8xZdO6bC7jqxe222y4gyUGugxO
 yxYUMXmZNtrFeeif8xaEXONQZ+uA2dkd54c9ZldaKb2520UFXl/uy7UYwbIbc9NlvzvHNfN6Qr1
 pA8TZjXSfTj48XdnRNZY7c9Z0kSXeaUGjwaBgu3N6n+xSBfloMc4SAKF4ND7iL54MavI5c5y0Lt
 0styGlIM4xhICTGQY3q+ibWl4KfZ807rdl9Uv54TZ5LEYYpXqWH7WYidSB0X5r/58xH6NWlYr3o
 sJErcmu/GAmgHkx+84w==
X-Proofpoint-GUID: pyUyh8QmIu7nexd_-Q1zejfrOgc7najF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 23 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  2 ++
 3 files changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 949b7fb7fc69..73d9212ad020 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -746,6 +746,29 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+int iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++) {
+			ret = iris_release_internal_buffers(inst, internal_buf_type[j]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return iris_release_internal_buffers(inst, inst->domain == DECODER ?
+					     BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index a2e90cd05dfe..996cd38fc800 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -114,6 +114,7 @@ int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
+int iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f26a68973eff..a84c16fcdb6b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,8 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

