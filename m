Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126853;
	b=w/mnfZxMrnJQv4zrqjEazUBDwpsvKvwn3UtfcKUCWWgdlbXrpH8X4Pg5VU2CcywYzl+/
	 Z26vuuLgqU0+LIJ8IbZLTaDj1pMgDWPyx/pLWq25s06UcAQ1s15dDoClwrXhZtVk8tqeW
	 jS8tfJ7+U5qNm8uH690x//KxRkTCqb1g2d8YkYVOPZnI9o7FpYYYaBw+K5Oh1/vFKqZm3
	 cbyToDOpkBM/VO08RPoSC7Bkzy+7egj6ejMHy+AR9V48xWofyF9Te3e8r4TGOUodZh+Dr
	 ujseQ1R0oYWZB1yoYdZtBJUzPIhCaM87KkCm9IC5aEAyuxIKjUF0BVxNEK4fsLgNxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
	b=XG3/YCtDw8GCVNbhqn2bFQYZEXaec05POzugKW+UcG2Iq8HOn9mZQ4uCTuqe13m1dCRe
	 Cl5UOIdrLWNmr8qUWFQV0ulYnikdqh1nBw4lyQbOqk0ELxI2W5K3TjLYwQ2y+rSDRzFSZ
	 xxqh9d/1+CWl2hvPuAJFK7F4kNY1tPmBz1o+aSsqFO+Qxdf5eqnwfdp6LriFcxCPMtdBk
	 +eg8TWl8W+aCED7lgDAOPwyOD+G9VRsEVpmhJ+K4NN6CSgpI34ctqF/T7hGJ/gZgjyezT
	 b2Q9bYU7OmrBP+3h5Hrf60a6a7SwB6HGEzGG4nBlxnUNAPIFyeEPdLS0Gb21DrIcDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lYO/7gBE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD8F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD8F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYO/7gBE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIak6Y2190240
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=; b=lYO/7gBEK9vkp+3k
	PLfjIHTvglU5dyiPpRLS+xylQSW0Wr+ULlIjPyHuUTqaTUcY5swqAGIrUuEa5Mby
	uo0hbIO9da1+ETfo7kIr+k6JmtVQj2gFdOFWR74NVV2/l1AS2Fhoy2ScehhcYBC3
	TPP8Y55BDoTiX0XCVUIUY+qeK0wdjphkMdiA+Pw9CYuQjFJ/Bl757HCZ97Tw4enS
	4SIXJQLNORr3cDfMq+vGiIugXo+Kn/EvMIpimLOsFmihLj+TrlVySfmbheYabpWx
	oov33tHy9OrdL8ICgFNmc/SQhngMdIy27PloBLBKPvqJiZepY41F04EgmtZkUxNk
	X20+9Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1tjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so418840585a.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126851; x=1797731651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=KLqe5U+g/9mlV3TVelMrZb/sxY3DiDfD+62u/qFVOGse1Zv3SxBzrClxuEGbFIs7gf
         QpT9TUIv9PtQH3msaq49XkEyeaeAdEXlw/5TOyB50YKzHzgZvbuMdilFUTTcdzDnJ/tj
         q5MCMW51Qacy7pfYVrPBiQjmSGvSQD/cA8FAiOVwpV1ki0o6YWmBj1puenOXmh9OY/Bc
         0b6f6aXOxpApxdNsGeQ8F2XAidsWbern952QYMZ3mqgQpOyhbkVr21MgyyfXaxhO5MYh
         rdRAp8LNp8kC1KBJFxX0++LqPfuO86WcCi9gJQilg1sj9gi7Q3/9GyFUE90xkRX4po4r
         QSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126851; x=1797731651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=tUcavMJblQGIohvqmvNgOFUTAGXBpfaXeBLvzMxO5WkpY+9g2XHg5IiuQeDCQNFTfO
         IjM+SJQRyTVTDAse3D3B5zfeRhogeXlxxkP1nlU3PD/P0R9CUKKuZfxMlAWAakKvaD44
         Sj29KGn3nth+eLiUN4ymr589Iu9jR5hHDoeOhnxsmunbtRhrhGUOAKjveFomz56VzOXo
         hyAki3jTE2/ibJ/K7NvKYZVxsDqfy7h5bOW8CTEPPLhDySAclLUs7SqtBI0AAXi0roPz
         wtUAkKHuDTCgQdTD0BLVd36sMr1VPs1SS38ZrK6aImg+Ng3afpKnnNI9KAvsugLYGE+7
         uZwg==
X-Forwarded-Encrypted: i=1; AL+hErHgU1jrC4q3zovFw0/196lccModQN1+0cCuxlphke3XBNDbYjvx+pEiJYhfidlanr01I+xkXUOwUg4Ea78=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s2t0U9O8zDSp7f3XNb32N2tcWCjtjVHGv2Od4OuiSYPMSd8nh
	hMFXr6LC6RFtu0RSBuPTNNFzfw2NuLZKSqsWIe9YZP4hvE4hRgDpxAMKbTM0l0a6TzIpJejbRCf
	RtEP+aCNiZfeTh4ya6GXPi57+GN+TKXHNa+0zCN69kIyo/ewJReMOZVFo6VA8zwH1AqE=
X-Gm-Gg: AZFdTZcSwXxOHlvfIoOmW7IbfRNp1pe94Hyh4D/HgNjFTCVoedeYD1/7dFZRuIrjaNj
	nidWuY/wY7r8r4vYTeERYnBwO6fLFIUPBNhg8StzeCWWeqO6uYbnUU79Q6lGsPa0ix8DWyS0Yv2
	AnNOX6urgoCnGKhQA4pbz7EZtGpSDHcCSw15fPjs//A3Pq6Ucw6pw+iqBI1px3u/CtHhFNZUI4l
	m6T+Zt6w1bOOnLWWyrEjaGS62t597ncaR4AsYnB0PD+pNAjKky/KLixHN4h43yDaVHcZyj1axYu
	kJWW+tO1WCXQbmKJQgxi2J+O428e5NW6uhfe/7cnH+lRp2kF2Whzi4jxxmgWAkDCZNhru0exsau
	T84Fz5DVrtWX8wfpNZx1gdQSEaxbqBfC/+bj2M2WXSTGl7bVdEmGpXiNMxBMYUKrlJjUqxkXZpX
	CQ4WtRQxUB4IZUjOPo32eqWecMbFW0FZGIKlZrmazjJzNEPtE/cPbBKh8kJnGyLg==
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126192485a.3.1797126850921;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126189785a.3.1797126850403;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:54 +0200
Subject: [PATCH v3 01/15] media: iris: apply the capture buffer minimum in
 queue_setup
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
Message-Id: <20261213-iris-vp8-v3-1-5ad9bb1e08a8@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3776;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0TVVRqJHWA7Qocxo4Qmp04oB5voukhvipuZExoQhdsU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq0Fy3i57L1b17jh7lJXgnrgW2i+j6/yiw+O
 uAy4D9tiGCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tAAKCRCLPIo+Aiko
 1dNYB/4tuzzDYv2a6sDKWpe9/bD6nO3NFxb2NpFtX5O/ZuXQDpIdncBk8hJ9h+K1Vd38pSJqCMe
 x5Cwl6HzF4i/pgeyBrTXcKMnlQenpWKo9OVDjFwN4RHCP5ttNSy3/DsAhkDduvy8r68PyfTjPmq
 rofOQzycErh/aOyjDjdRLjyPmHEKZSylBnMbKkZV27h/43Z5tH1rKmUN7wu0vtzyRGDmhgjtI4B
 jSWOzo01yUaL2k85auFJH4zg9tbzPcPTH5UygwysypCTJuZibvbIrYZNOB/oSWQoGdDG28iCbHf
 dxTBMZT7B7DQ4cLpVROV0eSino11KVlEIH8XpwrUG+ZRvq/N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXwo/HmEN5Lmcg
 fMbkItNhU14zQ0A4Yzhh4vt/xlsDCj3MM29aCzr/z6NwCfEvxhabOecDc/Qm4+3iEIm5/5cSCGD
 K2LKhZYjbC3qF6XQB/ILo17AHTAOuvueOgWY0TGYVQNZr7ES/PAWY9QysCE0gjlcS89mkUn6kyx
 G0nBezSwivr4f9BjaL1YzKlCHL+oX9hOUsqVzVvCq9/QPS9nOebhke7A4HuEaygxJ7rdgCs4mF2
 Jhuy47P8HR44+OQUzi1bpfIexA0WPL4Wnb/QB7xrmQZva19ah3F68sYOi4n4N++PmcirmXdzYxL
 bUaHLCo8jC0U8mBD+7YrZ5NZDWwCNyWJr5zNOkcbYKBiOp6hnK9f9lU+g6YWLQ9YfxKUwN/PFVa
 EXJGCU7qrT5zhkDWVlgbII5Yx8i4nknQ5tRQ3ayRDe0aI+10OJUwC1uXLAIDlFf3/Kzs+j6WWj2
 De/q3ADueqj8YDEuWBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2AqQe1vZedI0
 GxON+wGUphNO3NgEzb2UHMJqxzTVt+QRhNaDdNFJDO/pX8islx0s+AmfXFIrRyxEfW3LlnkosOT
 30OTEoCdlBDxe5TlcXx980EI/mkmAmA=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dfac4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=-9yjMmHvulDaJydWnA4A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: pApdWm4HJGaH5esw0z8ZegdQv6o1K5yN
X-Proofpoint-GUID: pApdWm4HJGaH5esw0z8ZegdQv6o1K5yN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
first VIDIOC_REQBUFS on the capture queue. The sequence change handler
sets min_reqbufs_allocation on the capture queue from the firmware's
buffer count, but it runs from the HFI response path without the queue
lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
request with the old minimum and then checks the allocation against the
new, larger one, and fails.

Leave min_reqbufs_allocation alone and raise the requested count to the
firmware minimum in queue_setup instead, which runs with the instance
lock held, the same lock the sequence change handler holds while it
updates that minimum.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..a1167ce524ff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct hfi_bit_depth *pixel_depth;
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_framesize *frame_sz;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 	u32 full_range, ptype;
 
@@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e..69d5f0639fae 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	u32 video_signal_type_present_flag;
 	struct iris_core *core = inst->core;
 	u32 full_range, width, height;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 
 	subsc_params = inst_hfi_gen2->src_subcr_params;
@@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..2d5052782975 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
 			goto unlock;
 	}
 
+	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
+		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
+				     q->max_num_buffers);
+
 	*num_planes = 1;
 	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 

-- 
2.47.3

