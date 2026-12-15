Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330314;
	b=AB9HUNXrijcmJW2mtpKmrafZGcdp6Aj/W6k6NLD+L7sr6d2zLh/WB0G2p3OSjbJ8wm7N
	 Eo3toaRdItwWrJpJUQvMmcD3QREK0OzH8qjuIWfYtNzybkjthQiiXc0q95+/vxOTFa9Sh
	 y8PkuGK8ktI2LrPJwC7U5ZTzonoP8js69JsbnmJC/xZ7DgUPY5joBhVixe0NQFGGICHoC
	 15TAhRhzc8EhYahnA/S/S90qLRd1GZwuyPb7BsvbBqTtrXr1cTlNIRnTFPa7Xl75aYyAG
	 9eBmdheZGpV8xaYzvUEYoo10VX+H+rf986jAd7E2GapJZpUDFLm8KnDgr6yiqKUiZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
	b=lTCQHSoXrqelOMXRAY6qaGDo4AXM2Nm/g5N/FoWv5L6eNZpHgd44Opumt0+y/K3CAE8M
	 Tt8wQCsz6ablSoTRFImj7htlHAgtD9+7zIWWCYqMkGa4Vfd1jERhgHWQIuVn/YHY/XmKK
	 oeLjpvnl8pLkhBQ2PaOXbOoWUnZI5r/1LxpEcxA1ZP+NSEpucNhqWyHxL1bhxvdJpmKRI
	 AUCjjPABQFzJnf16n9u6BPXMZYntoyQ8vQ9D83hm+F7G+NGlUAHn0zR1q/twXxnRDBpF1
	 63kwgVxcGFtc438jHMT7atsb7DlZ5J++Lk1EFO5fj9+YTHcDqkERQDtwpkAccZTYrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53E060A261B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53E060A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cwTd3917762
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=; b=kRnLZFvmmgACZRQm
	eLnIvJrKlMc/EDV1JGAoowkdlNV5lYuBMxw3E9PPUygEZ939AxzvHxEZ4qY4OXSa
	jRMyPTyjCc68ztce4XH+VAX4ddomlEhQ3SI7xB4GZYGnFgKNP6LC0ngSKVeuHtdB
	663dQLAmPkgWxlx57OHIjdEAVbdblqftfoTWL/Pb8l0cETqlktYkMkUKsmgwJps+
	z6L4mGCSIj7+5jAesej/pX2W6Mz5dP06D1pjL0i1/CMI+3ZOf9/YnO8kLVdpD0tB
	Bfg7PzngfCFmNOiT21puVXSF1Qi8pfoqf2ZaBmZgxOlRcxmTFNIp3wCUN/n30bg4
	sV+E8A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrsec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:12 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso9021021cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330312; x=1797935112; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=DEi+SStPxu5ix7m/38P+k0iRPGSoQVXfvGhUrwuLd67/5PhBkbmksBagvyruitZDeE
         QtJViMsFWJ7zsjbLFSRDoecpcrzVktsvDGjUcr02+eNXOinZkVV8JG7P7d1WmTNYIgLD
         6RSVjkq7ADFnywXgvM2oB9GskioxpoykaA0Rwpflby5V57VC3LjriWkQV348HCKel7vh
         p5OeXAmH5EJPVgA09afCqVAdrHJy7husEPbaqytgGDrWRytdSkW8lOJD5f9pzakrTKei
         zZQmbQvkpe3WMODdqsyTWQGegE6zcOLbTZwMR3Yk5OL8BP2nPevJ9e06YFMHUZ1ArtsF
         daKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330312; x=1797935112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=vMkDE8NpojtatLZpKzCVoI0+AssN5kiApAiTnr73oXoj5utzfbj0fHpN1fu0nnel0I
         Ku1g5MnqxpJcdP/8lBEJdzWTKQE9bTT+oabvLjd4kflb+/fsH5OkHGOn4N8Ai2ZczoDc
         fyBVDKwWtqaBMqqmY77E2pACTWa6rdMsvrTm8SxSD+4FLz/VPqbV91YsP717gzuxLGO3
         Y5UOatyf8SHwH+eKoKDacx2xAzjMDHYV14v9yCuboKPNy31DDQAvDuckLPxZg+NlY2OM
         E6bOrOQpp4ZMMQppkVjOdtWEyH1ObJNAhEgZpApsqcwOzXHWXHAq8HvvJb2nrJQNVAS0
         rGGA==
X-Forwarded-Encrypted: i=1; AL+hErGMMAMjF2tvkMr5DgrdatwgLdY3sItCsfxPtFsu2BKPowYMkz5fu9z88jKWoItOnS/BtRB//dVKrf6i3ZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+98NswkXTy4pU3Q0s97vaupHwzjB8TKVrA/sDOTWWqkeOU/bKk
	u2wjA1nXSpYmYy+4K//TvHBwPLevq+OjjNu6QbAk1gagbV8s2BHlBGTKK2VGqbJ02bbfBMYZcxz
	15XQqGX+k3rYnmTQGfRryHqHuD4KD8B8uR19g8I8qzeeIABiePq7ntLGEM+EFaGQWV3Y=
X-Gm-Gg: AZFdTZeNqoFRHmK40ITq3FeZUHTAoGPbGPAeKqfHHRW+UJ0sK+yvOht9ctk3wU9HZN5
	UnmBiN0sJZ6Judp/arqVUigkvopHHcSWw+NjkSmhdKKpxPq8GuSaP+XChRtvQgRncZG80e8fwk2
	LLwUptXgDCr6PXn6bw/1OTNw7D1Lo0rKZs+LrHAqXETG9Slx6e7f1GR8PUNW6JQy+01MBRA7UfF
	qm/ADgs/hb4E0oJSXTt22798ZGSjem0QJMAANonGpvQv2/80ebMlz95YFRhpyK5XgaeD3S9ksXa
	I/+zuOuUbFu2VOL+VUVDZ0ijO11jc0qVf1yCoiHf+HGhUe+8pvoxwrguOjXfiUCpoDYHthnLGOT
	kRrZOY9t3aB3AJxtpY5k9VRHfA3s1ohf9mqKPb3LtGPq9C1FVGvVUdwYFilIrxD7QKTnxiyRxjj
	J4o0LsRqzsD/eD7LsPp/1KrP178iRFCqkFvOZiOHSo6GIuKZOUv+m6SLAswxsJ8+8uTcLerAVuq
	JM+NWQ2xbWSCJosdlgfC9oOO363DQ1PsskErUM=
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308761cf.77.1797330311917;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308461cf.77.1797330311190;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:59 +0100
Subject: [PATCH v5 08/15] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261215-camss-hw-ts-v5-8-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: D7l2LUls21cAgZKx79Qh3B1McHMA2GWo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX8goEW2WJUTNK
 +4mAPGNnjykhfNzoaba50PfoH+VVdGVUGjMz6SeBaNrNoMEI7SqFrWeEjwIy4VsjstbEK6Hu42E
 uQIIxKkLSik+4W8UuqgXK1reK7OGjzc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211588 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX7w0ArWkpWoIQ
 TQFy60vuGErWyFMenlkw2JnbJRMfkHlfoTlfhrOI7ZWCW3AQ1iy+CndfvxImCI5rBTjJoMvLhT8
 t6eDdwpKw6ALD0Ls+JiQxUaL+QIYKDVf2Kh8xnqVxTrNMjjleHvIgLNxShS63ZOfD7CqHisHAzy
 wgBjkqXebh504ensuEqA66xQo/TltJhvdDDJX1uBpl8uwuzG6H9AVN5RSE0z5WMJoPihW7BwKwu
 iY5rWs6Sso0O03tpoHj84WDWzAarXDsVp2zAWCEUDE23MaJT+DYiLsbDEtNs0IRd4kmUyl0YqJg
 yQ4C/+Zt801Dyzon2m/ulaNBWDguT46/Hxf0LfR7Jn/fHFBxO/YKxXonb34OrOKhgEgiSZC+9uw
 6SiNEwM2bZXx0eCQKA0SEzQY2CJjQqSiFgwz1Csc4tY4QgLjHmNVQd8Ez6AOQIpzlJeRJ16bIaN
 RarMHKnQVONqL3h48zA==
X-Proofpoint-ORIG-GUID: D7l2LUls21cAgZKx79Qh3B1McHMA2GWo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index d5777b93cca97ab6643ab15a9d4627e09cc50208..ac110f399efb7d503f25b674fc35057e0322a65d 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 9b95a64e1b578797162db5b7f1a33c23d6f5e968..4e0a75f5652e6a487ac1feb0747b3a5dea29efea 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -438,7 +438,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -456,11 +455,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

