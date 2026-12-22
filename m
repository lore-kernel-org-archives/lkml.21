Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922488;
	b=QwXnWV7PzqWr6IN+uazupmtEZ31aGwmqFE/EyAJFqau9qxfgL14nVw7UnoGUMa4IAcO4
	 m3nYCysWy+RywVZGTiPeJroeg8+3grfUkY8kYQbWguQSv8OnmwJ0IX2JxgsVFMnEFX9V+
	 JLWwLeWB2aE02ieCnC8aCofLK9A2f2vmkyxqVHdClJWFv/XMcuzHjwnrFPnYNbfj9Th+1
	 b63x6J4Gpr6rjSK2HAQWTgWcJL87xEbWaDTqMyhg32s6L1ar9WDy1jt2kdAWE3izuLMDn
	 OjSoH9nzDwE/WiS3d7RA4WVq7ilEUwrak2kln11UFYcq7uwkY8QIigfiK8crABGNHFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
	b=WCDz6x50+Ie+4gNeaXiL7UU1DiptESsKK+nsyeRzQo4VuPINSVEVPmedIBmmpHpKjtqV
	 hZtOhi+O3cBeK2aJ0hCQP9xt4D20X/art9em8/r0H8PI3aG1iDwX5JLxMH0y61B+bTvfH
	 3zszic4ura3YPUD/uQ4eEso2okRO9vYdjArJhQgMQj6bkjlzPOJp4dYr5+Okatl/icOJB
	 giFYUh3ddJLcoZZd9AdrrFZkw/+WZfD0fSGm872HquDj/PKqaDkcH7YhbyIMRzBlHF3IH
	 lCPc8qD2j9p+Xbnnuc+9n2k2e9L1s/qu4UNJGhDqgiepWpwn8ZYL5K80Ak+PRPv4U/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFED606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V1wW2756379
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=; b=oVK+dbyMQ1BczQms
	0OJguF/3HPztP/W46mAJJpGoB4kKmNSN/aGo9Z1pYf2F0ggmsthSeaT5E9ZxxdzF
	ztEhWwKNGCi5NpUW/B/5r5nTqP2408XdwUbZRRuPmG9q8GpdeOarpApTrgXmTmhL
	nH+TkXDiA0oCv58NZTYyCTyC59yKPx1jNxx6R3u7kyaby2fbFOku1II+klTFEg3l
	juOngRW+2QbF/H2NclIJm0zEmXgSbMfKFOJ6L8UC/ZLNFxXlM1PN7u2iVPacU63+
	Jfpjmm+T1XpujCdjmrfFwo7hBeZl/BY5C8DKCj5hYfLXerY2PiQOuo0V40OP37zB
	JBAh2A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug9j8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so723967a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922487; x=1798527287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=jPC5h3505eIbP53coXtsXxsybVkcw2ihTz+j4uQWoEfPTjpAuHw69yH73F2Wec8302
         Epbq8mRPvO6la/7XYttiHqwUxy3WW2vkBA6vYCqWfwgkAhIXir6Nq4sC4zED+aLVBC2k
         zq+M5QXuM7vQK1Rfkin9WrI71W7ziyyK958qa1cx4GLE4cl1AhwmCXTz+6k7M+o58GvA
         1wTYTW9w+iO/5gjjQsDHkt2bSf5v8cU/pi9sidqSZ6YTVm4fP6ngG7Il525kJGLLcdhN
         QbdXYhAfg08MJjwu6SR5GJ0p/S0lGYQHbSDXmapyMBp4ihpZcaiNQAHN8lOhhgE/Tciw
         1zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922487; x=1798527287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=1Wmyyguh1C/3OyUWe+2QZsW7EZSgxscjXqiJmDRAzXutIoxGn4DmrW14Q4YPvJuC1e
         jNHBOEyl1o+lTcV8yZ0JhcflwE2L6h+6Uh9oHlJbfhNzG6XnoF9o1059T+Iy4DN5i9W7
         oxAjukXNUMpF5/SBtdSpGcbdcf4AMicGSfQrNLpUm4JlzkFG8aktJ/wD8q81KeUfQXek
         DWqSsiiK8xH5G9Q0RNK2yWWGL/qViAwF/hEMpnnSzLnFITrFPPN3Ikx7Rd5BXTqmeJrY
         YPV5Vbp1fCtZhzYtRf8BTqKAlNbRZpNxnCs2aqICKa1+XdcogYINrLh55oZDIhwIt2ev
         rPsg==
X-Forwarded-Encrypted: i=1; AL+hErEZpJWUM5g7SQka42vH7So/IwcdX98jUaXJVjAF2vQEMfrr0EFkRuds7WfrclVFGZoaQPffMKbmUBj05Jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ePWlMlVeqzF4cU3wSHpz1ER5aBzD4A+fYTh/41l+kKXYh0XU
	Ijn+8ZO9JHNaSxjUM2utzro+hdRvJVTw8lIRAcVlJikJOvhGbi6CwBiCHoMf/m1Zb52dzA6YSV8
	ONfhWo2gFACQngHUd/7RkCSjnWs/Byqk8qSUNdcNQs2+utQu84Oue3xBPpzR3Jon2LZY=
X-Gm-Gg: AZFdTZcoAJY/zp5kJnHLIaqYbr4hbFXd5s6vJkv4sfx8YKOxczI4iYBoDAbYeUPcmSe
	pwES+thFUyclLyQpCZFC1ky1TshE6NWyoem5ZvCVHwupYN4iNhkNrHSYbEzbdADftr9yjKXart+
	zYRvXC+0NkNSqZ6rnCXxTO7AZ1OY4xgrNINvGR9Cm/GYmrZzi3uB/iEtXKG/Nl5G/+eHolPKjKG
	l64JVQv9A4WIndr2OR0H0x2wWWmYT/IzgOiLB/vnp2wln3veTplr6EOIpJLmQMhtji0TIxhpQ5m
	R5DMYaumOqJZgYRJqwmF0mp3DxuBcoqukMlzYrHCxfjxin06caqjRiU2ARRGPuWB4rnlIIpB5wm
	PHcCmTOyRyeNdiu0oZk1r0XN+1vnIUlVRbqYZb//93eD+5yHDPUqqVrtZsOg4BcjQzE82DlbAhd
	1vP0GECS3ExI0g/Xw=
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063322a91.35.1797922486627;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063309a91.35.1797922486168;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:45 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:20 +0530
Subject: [PATCH v2 2/5] media: iris: Fix leak of the formats in the
 iris_open error handling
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-2-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2050;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=p/pzLC0Sjt4yzyU9y9AyUnf1BBkP9+TPMCqkYZHiSMM=;
 b=gzEiNYtFgnK37HlPxOxOyDJ92aibY6BHXwtCpP2oEgpRMK3pwKbJRjsxJfwow1gPYa7nA/AA0
 KAjGbIsmtPhB4zrw7kVC48wYQecquOXR2tnEOy5Snartu0WZJ5ehK/k
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-GUID: pPzhe106_SCvMEASjPmzqtDMDSxORqaK
X-Proofpoint-ORIG-GUID: pPzhe106_SCvMEASjPmzqtDMDSxORqaK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3c0TLDYBxO1/
 1vj9r/CRnrqk10tc/+bbHmGb7t05yZtMJlXk2CVzjb2PbiQQN3YbTN/VEzy7w2AaXrRJ/Ka/FBg
 gAw6kmHippGaPlei2qGY2HbMDCts1I4=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a1eb7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tFan6HMktA0eQjW-PiMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0JUFhswTdIC8
 tVw8e9dOqps+T7skfYBQ1mbsFzXFNMxHaCiuEzwEZIvHYXegUvEH+LO9ikiX2gJpi/E7F7Qa2F2
 8uxbis96d50XYjdzUE02NMNHggASK5/edb86MD4J7tPcJKOKUu7mL/atGQC2RO24wJFFIvhhAk/
 Vrf+tg0Yris7eePfcZ/ECfNOZCW/67GpTNdCgUZNDv3tv/4cLM4KMZs/ANTpqwUXq1XI62jK4LV
 7+na+/VOzgCG0VYcgWJEAPVyJDnu8wBs/7ZTnlKzvZ2rb5K2100kulP72Bdlckb+n50Z4Xl+0MV
 MfnzzCxHYKmrW74Hf3TkQjcy3XR27OspeymSaAu29ehVeIWUHWdAHgZlxmtG8eDULYRES06XqBv
 1C/qsn4OqR2xgGkfi+FrAf0nyBFteO7N73dnj3oZPqjmnzv01CKzXGGOgHHfTv6F4c8OhTyTUlx
 qAri6mVDnGaimjjn91A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

If the instance init fails after the formats were allocated, open does
not free them.

Free the formats on the error path. As open now frees them, drop the
free from the encoder instance init so they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 6 ++++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122c..0be34d63ea022 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
-	if (!inst->fmt_src || !inst->fmt_dst) {
-		kfree(inst->fmt_src);
-		kfree(inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
 		return -ENOMEM;
-	}
 
 	f = inst->fmt_dst;
 	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c45055..c4a311bb522fa 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -220,7 +220,7 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	iris_add_session(inst);
 
@@ -228,7 +228,9 @@ int iris_open(struct file *filp)
 
 	return 0;
 
-fail_m2m_ctx_release:
+fail_free_fmt:
+	kfree(inst->fmt_src);
+	kfree(inst->fmt_dst);
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1

