Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755408;
	b=bHlcGIcr5ddYOQDHOJrHJkNZV4j0lUozOMItWYgE/yTg8tkIdpAIk92R5138pfK7FhHQ
	 hcVRdFrTV2EBjDOv+gAGfa66H3KpeoC8zH/NHHXSn4OIb0vJxiRFbJskYG18Cmw3ZQKhr
	 3lHItqUb4jK9zM3DNi2lXkkjbxV666Q2arEF6qiauB5Xib1xlJLVY+i+SdNZ0r3669DY3
	 8O8Nj562czJP9ZcgWJo2GgRJqk2P/OztuztMjEgAhF2P5XRv5m4Oeog2IxkFzZJe90OG0
	 B7bwpQjg6rt0JP2959zg8pJXtBUYcbQjw1syFtEHXcmAqaHwmgCZpuKX0Y3zp+G2OdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
	b=XZMbWc5g4xsi7BhVaFfmft/SZBYGBHztLefN/usY+0i0cVQwm9h2xyOR+srDS4O0WBXV
	 C9XNnx0/YUnC7gMRlaTdzwNVDMvGpUj/RCz/rJBgag15i7L67oTccfZa2Yk7X4OzPIJlL
	 QcL8xgU4R9NQ/Ycsj/6o1ifl0jPjt0S7iwLR4gcmu2VLtxmCMoP+sTLLPRfhN/xfHBF+J
	 rIEejCX8NSbGakmX0BmFwPePpe0zjlkwGMwy02LSlMwii0MYn2x9xGg7uHE0k+P/ehTVv
	 QmKCfBwK9vG0Fx2K6TiHiQq0iyGeOBKuRG/oPL6aGzMNZ2s5DTuFdtkQ6KWYmH8vq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93D960A2625
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93D960A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so303405e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755406; x=1797360206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=SVG+a8qbaWXxQVGw0uHy8Uvud/6y3goKkarPFxWshIyHXONO3bNmjO+msnrlWNEPpf
         vxtQfczSYT6Pxv77cqWPF9C8s0JBEF0Kr2u2MUkhiI+mWXfD1LLtC1F9P1vQ7jUXu+wq
         d3ubGkCEOO1B5maAS+FHQtTTQW4WT+P60hKfKKdZoadgJiBb8RYGkRdGw22du3TA6Rrz
         D/gSDB/CmAJp0cTHluEHvWv6dYm/wi24MvVwhD41cy2jefN+jHtZfLxIX0DCEF7Pc4dz
         yc+m9u8x8JG7WjC383L8Y3eUX+Wkyvtqx1OyGNj9muSeqpzwXAPLdxqSpwrkjT9EbMM8
         PLZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755406; x=1797360206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=2ryg5L9duea+wvRhR5kDIrKCMgBsIZox9gJCZT1DSL8J9g8Ov2O8ZR0bOxmBVho9HM
         wyrAJEqVkCZ1lJYHvHJiYwlC+kjahbmdzyvG67aUmJyiLGz0HMlEpCuhqWAjVD1vSAsk
         Za4fGq/YAqlOIPKlY4nYaNf6nbx4L9DO0KztWq/+7wPvbExP+1ENnZ26uPJNJkElpmZr
         syPFsfRI9C0Xg1wN9xlPZuUwX+N5dpDeRAl646QXqteZP1HtagU4VMC3vBhcdTHB+Plx
         JfmS/lFdxnIuZ9XY9/3bHybEh1o2kwowW6awkX+zz9Iav/tfLNbqLd399dpFrsL+/Qy2
         iHKQ==
X-Forwarded-Encrypted: i=1; AL+hErG3e6bilInQrMADLg3vtDieHihQ355oUX2qsU61jUnIuYCSxbQ30Ii9BxZRbmWUaLOIOKru1CpOwjcSCOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VrwyKRn4EXg6nhV90o1DdDk0c8xU0PKNt2dO/vQX0wqeSjGp9
	QXVaU/mEnQu7KEFPeQbNWGQ8jJsQZGfEm5YpN1Vcc59/PoR/K3lXeBBl
X-Gm-Gg: AZFdTZcwp3aYkVfQRgbmMpWzMM90SMxBiRw+kIvvniBXfJNuGYTVluwoSBLTxOnX5QV
	Iwf4PkrKulfYd17gqqZqyG9sW5gH2xRTG4jDiQShVKSPB+KD74yaWCM2Jd17fNiNGhqB+0P1gpW
	iOWiPbFi+EPH8HBQBiuPd3xQh1weYmytqvQGfMokImKp2JqV3FrEqh9EMI5qMRD/NwitNgNZPh9
	YCAFNKPhBYh4hhb4EbawfZ0DHj0kl9QhaW/1Piqe/MgzzAh+Moi+ynUICZfvZfvBNf8elr2ecRR
	CC7A1an3IuXbTPptTNNI8ZYmcWDx/hgWtkuenY3fWWjKgVXewOpxoziYh8Sm6AUrWmDft1+5QAB
	KQub+eb8gsQoF3J/LXZOU3sm1+dhyazdudKF9070XFS56Hzej5Kni2+tF0WrIBiwKYisOhqS+/z
	qaEnuO21gv44UM6E2IyIJOHNciVfkGH8nzWS1A2oOsu3fzLp7Aou9/Aan9E5HeQe9TKN47eprUr
	I0joxVm7t/ckhJa6tb2cAVJrISFF2fcKmTuRcMLDEDBoL9i18gWW+qSAbo9khz0d/+Iqz1a92Bi
	KovmH9WVzdUBgugrmoyC0uWQYeZl29PB5t9DRgr3vqQ65XFylEqFDud+oizLLhOFZ6UhUgaHYmO
	7iAg7kqyZ5n+1irU0I1To4gW1kux6WsZ/apngvu0a6VU=
X-Received: by 2002:a05:600c:674d:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc0ecc4345mr4945185e9.1.1796755406058;
        Tue, 08 Dec 2026 10:43:26 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:25 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 7/7] media: iris: do not lose a CAPTURE buffer that carries a stale LAST flag
Date: Tue,  8 Dec 2026 18:42:53 +0000
Message-ID: <20261208184253.3579777-8-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_hfi_gen2_handle_output_buffer() returns early when the firmware
marks a buffer with HFI_BUF_FW_FLAG_LAST or HFI_BUF_FW_FLAG_PSC_LAST and
the instance is not in the matching drain or source change state. That
happens when the sequence was aborted by restarting OUTPUT, or when a
second flag arrives. The buffer is then never marked as dequeued, and
userspace never gets it back.

Drop the flag that does not match the state and return the buffer
normally. A buffer left empty this way is flagged with
V4L2_BUF_FLAG_ERROR, like other empty buffers. Keep the flag when the
same LAST was already announced by a session info packet.

The session info packets HFI_INFO_HFI_FLAG_DRAIN_LAST and
HFI_INFO_HFI_FLAG_PSC_LAST have the same problem: a stale one makes
iris_hfi_gen2_handle_session_info() return -EINVAL, and the instance is
moved to IRIS_INST_ERROR. Log it and ignore it instead.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.17
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..d37e942b5dcc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -215,11 +215,15 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_DRAIN_LAST:
 		info = "drain last flag";
-		ret = iris_inst_sub_state_change_drain_last(inst);
+		/* stale after an aborted drain: not an error of the session */
+		if (iris_inst_sub_state_change_drain_last(inst))
+			info = "stale drain last flag (dropped)";
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		/* stale after an aborted source change: not an error */
+		if (iris_inst_sub_state_change_drc_last(inst))
+			info = "stale drc last flag (dropped)";
 		break;
 	default:
 		info = "unknown";
@@ -350,20 +354,29 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
 	struct v4l2_m2m_buffer *m2m_buffer, *n;
+	u32 hfi_flags = hfi_buffer->flags;
 	struct iris_buffer *buf;
 	bool found = false;
-	int ret;
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST) {
-		ret = iris_inst_sub_state_change_drain_last(inst);
-		if (ret)
-			return ret;
+	/*
+	 * A LAST flag that no longer matches the state (the drain or source
+	 * change was aborted by restarting OUTPUT) is dropped, but the buffer
+	 * is still returned: bailing out here would leave it queued forever.
+	 * A flag for a LAST already announced by a session info packet is
+	 * kept.
+	 */
+	if (hfi_flags & HFI_BUF_FW_FLAG_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRAIN_LAST) &&
+	    iris_inst_sub_state_change_drain_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drain last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_LAST;
 	}
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
-		if (ret)
-			return ret;
+	if (hfi_flags & HFI_BUF_FW_FLAG_PSC_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+	    iris_inst_sub_state_change_drc_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drc last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_PSC_LAST;
 	}
 
 	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, m2m_buffer, n) {
@@ -388,10 +401,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	buf->attr &= ~BUF_ATTR_QUEUED;
 	buf->attr |= BUF_ATTR_DEQUEUED;
 
-	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
+	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_flags);
 
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(hfi_flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 
-- 
2.43.0

