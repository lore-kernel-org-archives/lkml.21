Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126897;
	b=WxrgNlMf0n5ocYeFCQo+PyTNmcsUs/KEOVoSxA3yw0M3bvcrdLW+WXpOCIANYSi0M87T
	 JaVccRY4ADV4DhTqrDmq2CnjtYEBSX2LJ2LWeiJ7qfmrrP0IhM8ZZyuZNeJaJWAz4+wUi
	 IDGwZ1OezAPMWSz3OR7EMVzVaPK/1SoatkXhd0Vvh2HtkPECMrt23DER7xTkJ7yYNf6cM
	 jksIYP2bz4mMFZu2ZmoNu2n8zDT6LYkTAP/yfXgLwzEjVL3b9kwYm7lm6Rp6hRp0ATEL9
	 3w2Rc57DmbIImoxrzoXVaxA5OTBNnHUkvbTdNc477ZmlIJwNHSqE2/feZIJKxcTUrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
	b=g4VGUk3v7Z4LM9G40YxvojSPlEn2SVeTHQnfbLdh9el3jlUg8RLmiWz76JSbRIjy6YKZ
	 KQUAENd0K098LIiQ201Afd0bEz+HzoUfY0IAfUokBAuGRyIi+cyw23e8qf+xGoQG2TUQA
	 SRn/iYbdH9ZvIBfZTsn+QRZqTc6fN1fJQaUJeDYJQXZT31hHytKCO36KBQsXAm3NQhlPo
	 xJb66OyAKNuwPbYPM8QdLFX4bWCZcnoI1GqbJQyyAGQx8H1XbHoCfIJ5EGHEdjvSVxTw1
	 u4/pNi+MVnJii+MC2UKtZXMZySZLzlfl7LoEY76+BpuNcPgcrPk5seHG596idId6Qyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oQ/KWizA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98AEF606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98AEF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQ/KWizA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbSun4142492
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=; b=oQ/KWizA41Pb2D4d
	pa6pEIvv4ZVOKq5QhbqMRWMElhWwM+hFv93n6lKrZjBoKOR5AezfkLWCEpeEywDK
	T5WqICUWmlQOzCu1rxo1T6ahynwhB1NdKrOmctTr3ETNyJpbl2OAbKUZuK1FgomN
	svQHnWCGeJNM/Ayg+VEl3W2Qwr9dlNxG2vqAeOCFIEFtRRu4xcEeSDPd9chtXqVO
	HMGAuKOtzCtrhU+70ZpObFklfxcIZU52RFC/yXiQzub5OLK/25EqIvbEUgVeydoj
	CU75JMR3iR8/HTRpyA9Vk7+4ufP9NpssocuvEgfQKSvIBic036L4cYh3q5CMI8/d
	K5Y3Bg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31t3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so262040085a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126895; x=1797731695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=T1fgiajswxq6UANsmqg/6gSeOJEsmVpFdGXpNmsTGdYdMXtoMBqiaPyuLSXMvtflYx
         hj15j7JkJYWtN2ve/F1zN6unsw0Tny/fFbk5r9YaI6gKoMibV5z/W2CHLGewIiaBJlHn
         INr18u3vb684mh3k/w3msfbpkQceZpZS/NerD20n18iQOuw49f8XMDXZDk23UyLgbUEa
         vD8FYytouki9BgvB5GmcaR0Bydllnc6m0M1UxkwFkdJL8De8fKcIPIA4Bi4X2MyZmH7c
         uB/SXYr9lwe9A2wOv0B0jxhTPvhWnDDGj9tS3u68JekeM0wpo783EKhZBSZUsju6m+hU
         GiZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126895; x=1797731695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=cnSxPq2QacAXPyLN3TGXp493bKOPvvkjpQcALK/4vRfFWxU6FKh3juM7Cnq3lqYYqA
         Omr/cWqIHXgPeqRrz1LHJfJJOzh3LKCYNsriagPr996xuQhexVum/619EN5LhYaEuCfo
         mCdB8IoWfPm39tEZ15Q7cF6i28n1dPhtXYwNqnFpWvZhyDV0xZgORbNZIqb7Se6ft+56
         wShfDcjbp9viONxrEkw6JnV9Qjw8vKaHxvuSFs0KwkfC95gcl8i2eXiyqXyHkGLa+OKP
         fGwMb+HBlzZ/UonQ2UrVIn/ThHNPe8l0t7mjjn59ufvED+IFjOoWn0gbgGQEGJ4Fvnzp
         tKGA==
X-Forwarded-Encrypted: i=1; AL+hErHck+COdqrrlQaBi+x/7dQAtFy63kH3l7VQAM1EqMQ8JvqWsdv8T1WSY9UFAzT9j1zlf/piOgBAmZ2Ebwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Av6MCErL7WFj1uW9t+ZR/2NUvNzXXDyinFnyGE2a3f/gP5wZp
	2QKyDJLEelJqAXqpTu/dTo9SwbThGvG4DcLStEN4ezXgtE8uQCsZQWNl/PQXqWClCdx0NKi3yHC
	oF/IzDVvqOtmYBasgm9yCo2H88ks9zDVf/ox1ztfV7wC+QdUFvCG0Dcduh6THWy7Mq10=
X-Gm-Gg: AZFdTZfv2fn7IdT4zk4/9dJv/DXQ02ryQ5jcwVHAM1T7UJcQNK5Ev1HduoRxl3Og/rU
	IsDfxb/RgJbxp+4XIuEC1n5VlhJYyJQXJHRT2+/WoJQ3Bk297zPiW9qEhXsFv8D069KZz0GYgVf
	xunaV3isbJIicLNV+ERbpoUL/mulNVGcKvTYP/xJ6asH8kaN68sdTrFZVYyffZoysWNLxELusq0
	UgMYORd9jfwIJgmXB8nbvf4ZpknX3eqWNi3V2Nk2QtCnJQmLgYe8rsOvMvsX6qjYyedFoyzWY7b
	IlFsGupfOSnD+YpIYEnMHvC9z4PvB4jdKwoqZ7yNdf615Zmw9SC5PracPIIAIB3FocllxofP2RB
	gs1NgPcBWQWHMu3hpaLvUS93NsN3wRQcwNO7zbjWV8iao0MbDcd82N/4rK97lI3DYdB9s5hXZJG
	s2MXomqn4EEzQNTaX73XabWpSegXPbjrqWLBwqTQf3/OegucaGuGOmtQnQeHAsgw==
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr397003185a.70.1797126894902;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr396999785a.70.1797126894393;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:05 +0200
Subject: [PATCH v3 12/15] media: iris: accept gen1 encoder output at a
 non-zero offset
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
Message-Id: <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3069;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IJwGvUOPVUgwmYsztreUokSoTptOynGlO+9bbQjJ544=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq6RlVBbMXQm4fIdsV7mQG0qrILAI/jT5KSN
 M4FrAUB97qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36ugAKCRCLPIo+Aiko
 1caDB/42TXRpnusLLdWrpPzOMCRgdk8rC++G/0yJg48I/oEzRr2JGRwWZJCCQ9AX/YwaL7zpPQ/
 /BfGqTjM2vcSP8E/hJC/l5PVNcYnLeUSjQWlUZR7GP9C6DNHm9KzTrZLk4HH8EzEjj/sy9mGpcu
 L7tFsBK8GzdsXjP/0qvW9ACdqcdrLdpaghG9yfae7J06qxWEtI0x6YhzQHokbHQ/PjPffm8dToZ
 R7BN05S3HFJBMrBeDvTzVHESMiNEU16uiuxo2+dN1azR0bmffT4TV2KI9bJ4Bm2teq7gO43ZcEM
 rkOFlAMdDlkY6RE2OYE+QXANxm7ENq1t/lBn9e0IlPjFVyrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: rB9y3VU3oWpmliCCM1NfsBcmSFeSZ0Oh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8Sr9Je3LgcP+
 smoR0XNQu3ResYgfJ6cNXHbGmYZG5SYhVs5JZrkw4QVhBPqFpTHC97xZa9I9ZCH/2ziia889xuD
 vKCzZb/IArklKJlWE0RRSVUD6jkTAL4NVdQSnHmqnAdxD2Lj67JTcNV/mfK2m7PWBKN9V2rwG/A
 W/VL96IlWclYhVgAlujBa8g7ntUMuzc+9W3zBTtW4Ie6t9cxobpjLPoGLWD3OkyvmZaRCx1/+hJ
 PEMtD0s90NpmtUaxSalx6ICEc3R/sqGJASLrOz/phORfJ+w3dAs5pfFP39KGbSRhWNVObd5odxk
 ej6II8F6aYEWgNR7NGtmiHT0GDtNEAorxmJVvhxzFCw9SFk/L6zSw5vt3YcT4IkXuZyQJ0y2qRe
 4WIkNS8/hNax0v74DkjW1qLbE0IzMtKsBqf6J+Kz2pn8lWG7TQM8oXbREKn/tYvpItzw0WoY/Vk
 PvUIV6TF+nPHC5Nk4kg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dfaef cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EC07ovgzqpr7jdem8_QA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXzoQWT1rM2DeL
 288rjqiwF9lk/OmL9I4pdbYcRpJleewnARWWYSpl0ev/m4AcwqS5ojZ0hilzINxWAG/1BDlnef3
 FOPYPbe61Au8KoaSCpEZpH2Hx3py/XI=
X-Proofpoint-ORIG-GUID: rB9y3VU3oWpmliCCM1NfsBcmSFeSZ0Oh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
and by the offset it was queued with, which is always zero, and reports
the payload from the start of the buffer. Firmware that returns the
bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
every frame dropped with "error in ftb done", and the leading bytes would
be reported as payload even if the buffer were found.

Match encoder output buffers by tag alone and report the offset through
the plane's data_offset, with bytesused covering it as V4L2 requires.
vb2 keeps data_offset across QBUF for MMAP capture buffers, so reset it
when the buffer is queued again, or the old offset would be passed back
to the firmware.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
 drivers/media/platform/qcom/iris/iris_vb2.c               | 3 +++
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 5c0f76cbe828..7be3ca14c7da 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
-		vb2_set_plane_payload(vb2, 0, buf->data_size);
+		vb2->planes[0].data_offset = buf->data_offset;
+		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
 		if (inst->domain == DECODER)
 			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 8de6d86e7c66..4d4bd5fa92d0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(buf->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (buf->index == output_tag &&
-				 buf->data_offset == offset);
+			found = buf->index == output_tag &&
+				(inst->domain == ENCODER || buf->data_offset == offset);
 
 			if (found)
 				break;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 6638a899ea31..0b0d798d024c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -270,6 +270,9 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 			vbuf->field = V4L2_FIELD_NONE;
 	}
 
+	if (V4L2_TYPE_IS_CAPTURE(vb->type))
+		vb->planes[0].data_offset = 0;
+
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
 		if (vb->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
 		    vb2_plane_size(vb, 0) < iris_get_buffer_size(inst, BUF_OUTPUT))

-- 
2.47.3

