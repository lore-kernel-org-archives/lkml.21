Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293360;
	b=XyRjW6SR7NDhCSM8O1hOWG54Tq7KdmYjP6bBFnY0QsYg+/Z/9M0ew2QllOWw1VEFBy/5
	 hBzXYvHJTK5b3AGl4kEw6CORbzoAqB19x6/dPJG+Gx8RxotwavvWKJx9i9RY+VTDEbiqH
	 FI0fdL4PKYU/pw53GeVyEzLxlPw8lp9zSR8oTpqLkxChWOXXWeF410V/c/hqkSoErKolu
	 Yq0LXVhl0rkLsmk3Vy2UG5E3ji634kuje4Y+UKFKCqAXRJh5QsB2GN4/lvFDw7pMifR/G
	 nGwJT3BWED5Eesp8/tLkd8EMVaZQjnihyQw570z9QOjc2BrbSgjaWm4BsiTI7x1MIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
	b=M2yauTLftam0bVUbGXwlVpHwHJpUJmxs9vdrbWXhkG5zYMGAvKJuIEJCdjpdm0t6h6d1
	 XOgelIjOVBPPGPVqf6swUTqW5VnSZ1/vrieqVSY0/4OKkl2DQSgOVKdBI9ggK/iu8U7hy
	 CSfS/XM0bn4CqmtBou7EC0GFdFGcZYXc4fJHPuf/hUOAuc8x1weMR08sUaFpF/sbzNp7m
	 0RMcQJgs9FUEvUGMhFyxbSD2CSE8fzpi3I5yKgdYrchegTXCD0yAdu0oeiLGQMCMw2aMv
	 bjRe/6ZYDPNU/tUkvPzB91C9idOmFkElN2EJy6S4tWh8ljpLSobj9fVH5ZN58149J1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9D8606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGV6Z192064
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:22:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=; b=ORoJGvEnzu4qqO8c
	kLzVYQO2quW8MqY28py7o54UurTlUhN3n3VnU5IceCUhRC/X6jFM41S5MYUlfI1I
	oqdPiEb4ur6oHubn5corsRFzGqFHfxxUh8VD5h+Xo/lL5fJf9JzkSXTGwrbT5afc
	9tClJDSpUTXkiToeF3/ZPoom2Jh4chf5+LbcKgFKKsMT08CVl3uV7i+hfI9uBStP
	T9Cp/B8Ba0k2Y0c4aYJT2zn2PY10QMa29+xgEuXHfkuCRlLG2iaBSQ8o6bWFh3cn
	KeGjhGNSEZGDe7eW6Yxn72dZMkFEZC6m/UGaTY31GtHvW7kcLOTolfdkpJr5adok
	0I8w0A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnr2a2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:22:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso21574535ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293358; x=1796898158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=dn4Mxvy1eKlaTGAAt0s+Liw27AmFKc6RLQQEcgHmZbwaW87egf0Ll6Uu3iMw+sXrNb
         bd3qdBxGZ3Ea/40Dzw7kXsHh61iT38BaAsas2b260ilsXmKz5HzdbGPU3NMMs+32oTl+
         nUhrOO1N0bBbMnxn5eNJB0Orw5L1onW5UGgfmh+pMxltwcB7hczb0CXlpwkPQURGUq31
         cIoPS+eKXyHRp1hCIOml7l5aqX8R9EwQ0BK9La9dWuV34IUtwCIzG2Tt7okSKOqsTQlX
         q+HW/whMXSxoaH95bVD2mjeCrLUWzmwG/QvfkgriMHvqK/vqdtW7eRPfjsAK0g3fIeS7
         JCrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293358; x=1796898158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=K+qggQmrl42PZTgA6B8lA/tHIUnikeIF2LpyU/zlmhnAvg8cXVc41DlO02Pz4kECUm
         6wNTLCzxoSvpw+iEA4UES3fydm4Y0CjxdqNHDG/FAILIjP23KDqjbaaLAKjfI1p8D0/H
         DaVdfWqRjqDOd38j0+98UD4TOi1924aZlkj2QDNBcPylU/cLVfvg5PYV9ZVmtV39MNDG
         BXsOv+zYuKARbRac7jJ4zKzmb62C/gOP4DoWpZwYGCz0XAMsfdGHi4ThzpxP+hipZ6y+
         wF5GgxMtbA0GBR2KoDrRp4NH3DlB/jIQCksdPvYp+s7FIPE9SObGZm8xua1duQqDyoaB
         /TeA==
X-Forwarded-Encrypted: i=1; AL+hErEKxBU+nj+QsVHRlqn30EpWLUHNb5T+WbScF25RuOOBa3KLJX7ncfiMRznlDON0ZneLYwPlS81VfTAgGbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sI2xutGUzVak6iv56ACav4617ZSPpOx0XVdZ0tiVwE6tvEd17
	JAUOyf7Vw/OGE7uqCvtKP0Cv8hzJrJCYWwEnB8z6/7mca4r8rG75CqhewZGBBg0LVGtcTkxGuxR
	Eg4PzGbZMtUbsf0eI2TPmlGSuxDKiT3WX89pdekPmYVxJ1wgV/u+7nUZk7GxqlhMiF+s=
X-Gm-Gg: AZFdTZcAjbQy+/h12HE/+HFyJMS0zH91uFPxtM0EPczoK3dpv8Y79/x5Bs4R1UyhWTu
	9iGYTcIflrodv/YxmAmQPUN/KrtInZTBwAUggE7wOjM5V/EgU05nGHfoIGOKY3nVTC0eosMBgHB
	JEf2aqs9OTSWEBdDr+g53QNCuK8A2mSPRX9hgFyWoyuif4X3o+ANS8F8usDBYB4dV4lgrQ1Kvj3
	Dc4kgZ5zYqX0FIeeykS3myIXRd2Xbxo1veGUwOxwo1R8rE60Ib5I0+N3+RnblclYsYklxxzFzLj
	/h6/C2++aWqIr96ssCI/hlXprtFFsGRGBrbqUXeTuqP19PIQJB2QQeHufVQQ8wj8SBJ9ML1LY2l
	Po2zEQNmpYVWGIlxT9GgGf683zfbaP/fum+j3ehufeGjUfjgp3XZ5vftxaw+9xMDl5cA5z5gAL/
	CZvCZf
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296285ad.50.1796293357592;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296025ad.50.1796293357111;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:36 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:06 +0530
Subject: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=3226;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=01HD7BIQ/5SD/E+CTQ/GKZnLnI78GQb3oIw5c4mX7O4=;
 b=6Yb4aDOXzMEV4LXL/O+GiXCs62NmGL3wtV4k/ch402/WwfL3YA3Ly+iLXkAihQGPxiwDl969v
 fSqXJeSOnNkC5NEJXfVS25VJ1SGnS+NetGHZ0BRmCou87r9gTdqHxfB
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: XrGYdmceaTmuUNnQH9pD1jVYGgKFEjME
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXwbJB3dIF2GQJ
 DpDKCt4bU66bJmB0QjZPNzcPMyCD+pQxP/ahZ0/sT5ZO+0ZYfHaATgo53LL/KZWmLpnG1+1oOXH
 kkW5vcAOkPYDKfTdcAQGwNVqr1bI0Pg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b1142ee cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VtKO4MR3aCKEzW1EYd0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX6ATCJ1FnHpqo
 nYR8mwnNHfaNoohNDopbgSo+H3HaBL8gRXwmuZb2FmHBgz3HdN67LYtrLXkO8Wejr3Evndn/KNk
 61/L+oTIOe6hiKkcl92ydBcOWRgJKf7OyuvwAP1WUZebCqk54xc6keerpeyOQEJ/eFa2X7EUXrC
 Rfk/08z1X/KMo/nNH70Z6bqrNQaFPkHWH2OGfXiIC/c4Q4gvX8t88eCOILV8Et3lrFqgobi8jkW
 SkqwvhA9MIY56kCmymEDfoPxB6k76pSFiuKxcJ2DAVuURu0o2J1jPsp5MlgFC3opwXsAySYsuDJ
 nom3bHsLz3Wd92rID0AvX+/Y3NdTi7Yjxx0Iq6xSAgDeLshmteloo3Jls6W8eYP8EFu4p28Etg9
 +afwk7TUc28qIpws1DPaHAemJwNou2zuYC3lZFwYSlUQig0EGraW+HxFjCNAtto7i1TUarjRbgA
 ebTibV04P+++RCNoGEA==
X-Proofpoint-GUID: XrGYdmceaTmuUNnQH9pD1jVYGgKFEjME
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened. The open error paths also leak
memory. If the instance init fails after the formats were allocated,
they are not freed. If adding the session fails, the control handler is
not freed.

Return -ENOMEM when an allocation fails and free the control handler
and the formats on the error paths, in reverse order of setup. As open
now frees the formats, drop the free from the encoder instance init so
they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 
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
index 05aab6e3005d5..b99375d7138cf 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -221,20 +221,21 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	ret = iris_add_session(inst);
 	if (ret)
-		goto fail_inst_deinit;
+		goto fail_free_ctrls;
 
 	inst->fh.m2m_ctx = inst->m2m_ctx;
 
 	return 0;
 
-fail_inst_deinit:
+fail_free_ctrls:
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+fail_free_fmt:
 	kfree(inst->fmt_src);
 	kfree(inst->fmt_dst);
-fail_m2m_ctx_release:
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1

