Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755405;
	b=rP0muoGIQ/MUVLs48aaZSEPU5B6WdPPjzvMH/RT25r2HbcmvgF8XDsa4wlHZ8rn7/sLx
	 E37yL0VWrR7nXSp2YxlM40dfQkPmO9gfvg8a5tMTBnp//wk5yB7sbCE3uXfqvoQEMDjT/
	 YcfJfoMMjMymBlSzQrCt07lj54Xdf/Gyrp6N3YiMSSjQOe/uB5W31gFCab1FJi57exq1T
	 4cpHh6/gojZbeimCjk0Xs8EPnKws2leYpPMSmTCmblnKNfkCD/9dnaksZ+DFBiS4EpuN2
	 EiXhiInmvBXNbrs1eDdMDpdBB16ZE734wa1ggw4ff+IrFWUneUa1OoP6qfKZjUu/pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
	b=kBmVZAzN639QS/WNqd4rwwOd04LBnrw+f6ieQfS3GxyW1pvveX5qpB6MfIXz9QUIQHf+
	 EcQq/rUCnwXIefWvP/BnVKmRK35O/dXO3Zy8ghx6otTZ+zQgPB89ePnvNOK87+K3n36Am
	 fZH32Vp/cGtvR/qKN8j3Ju32pzuiyRHgbMguBNy7SgBhqf0W2Yz7Uryr3YCQNfJn84fJ6
	 OL3p0/GgVhTNDpYd5UmN6RN+Dv3DbiVNFzPfBesJgcPOncHVFPNfoZTBRfYm6G9C9ifDA
	 OHwyoPW67NIh1qmGlJ4e2uOszJzQmTVBNvl88fUwh5j2NrRd/jm2ihRTZ7uyOQlJjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1335660A260F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1335660A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so109283f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755403; x=1797360203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=vfUo7VTSeWLihGC2aKZCC0mbUUnyVU9ucn9cqXdYaexldiVFh4Mugzx8scs6oHz2bW
         lpBvukQINBE5T02n7pr4WZmxE1sUCC3csxRwIZe61k84OQSWWznMo8ati8PFPSB3Fp/q
         0SHWdr95oteUORoLzorameYZ2DgJPm1nngBwRJhbTV4Nsu3ZyCvZEZDMZduY6MDv3hMf
         zY9PnoJ39TJ424nWc+DlV8orR1J6UJ3hZy6okahKm+IMK5jKBCFc/8OmV0mKIYe3dKRZ
         qClzgg7Eey/Neh/yQCoch5AL9DcU+z4sLUhwPhA2W795O4qeF4F/Hi7hT6bkKCR1rE7U
         BOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755403; x=1797360203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=uNooO21RWf1RP7noQm4t6epQQJmoYa3TLEkBcyH35Mf1BNQeItgHl63Rt1HmWFjwWT
         1S1jiWuXlitczkuuvwMAZyAXATGs2/wPGEuqta/VsUWYmd/B3q3JjpeGgsSXcoKcOP1S
         YvdQPxktepMVulfkh0q0+WG9r2qR0dRp+v9j0MYRv0CcIpidCVMvOvOywKGAdWTIBYCQ
         vhYW1nCXhp4NjjH1Q/ZOPTNThTgsn7wLriNaC1/p9FqeQCHXuiz1MwpJcwiODmFzTAkw
         5WJIPckAx/kUpeW3aEmIS1qisVNaewuuTNzdoqpnnk09RR1BmBJ4ABAX3prhRBU8r+6h
         hVrA==
X-Forwarded-Encrypted: i=1; AL+hErHCGcKu4sHW2rguWR5A6hFryr9l5xWf/U0XStrhGGzTiv+dPPHll/3SRIVUdE3BhrTjZzEHzcMczCtrvSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg/u0I+LIQHs8AOq51/5X81HFnyOt6rV0wtHuEg+TsTjT0reQP
	pmteaSvyIU+EKhWZ4lmNsxRgETjYbbGxKfKHAIvd3y91tGSziA2iibHC
X-Gm-Gg: AZFdTZcai7d8Uiyc2nKuCP+loRdXnvkUP7zTx9KQpNQR/Sh1PuNouTihYlROs69lVCJ
	J74p9x7qbDu7F2Xbb7RwjDwAbCULf/t4tqttZ1qqebeeT3MQZ+mL3DYUeXBFj9Q/VZNAwWFil1z
	fkbNRuWpivZngZivjbarxSnnBUQMRNDC6rJv7i7/AKcWegEMzYnmHdCErku6E6RQas+oBgOI8jG
	jrjJlx4ib6G6Co6Cc498Wpu+emfRr+yMhB6LP/q4SvRVANCbjq2AzJS9wpxwJ0NHd/uSTDan+yi
	bVVKnsyiDi2xDCSEOsEy+XcqrBuzJFsMTN3kuovpmiQ+S9w1XFwZp/pIz3PG8EMaFyi6vcKA14p
	TqZx2AsgLB5pcz+15nnc7TEumln8QalreQCrFzZAqjsCdjgyBCE2RuXrH/GdAUNF5FxlrodcrCM
	+6IDpgNm7ZQe8bAQ7VU31OdUt4LwleJKqu+4efUU+zNZDFfamLQqGKT4AdqQAtUeuuGpk5BgceR
	9jqpW4V4E4yraseHNaj08jZAnS4/xKtZHDolwtVgZ5mp4VLiInrfn0/mJ+LWUUqTnf/seO3H9mf
	Gjp/D9gaKu3l+aYyWXyKUyoeye+HvDYuoIzEstaxo3f85AZ8tLULyLmNe5/uV75wChDBGUsvSgZ
	8VKLKGKlUfDx4dHVofSC7JEpAJq5MQKgMX/zSVl7LNDU=
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr473129f8f.6.1796755403539;
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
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
Subject: [PATCH 6/7] media: iris: abort a pending source change or drain when OUTPUT is restarted
Date: Tue,  8 Dec 2026 18:42:52 +0000
Message-ID: <20261208184253.3579777-7-ramonjesusmiranda@gmail.com>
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

Restarting the OUTPUT queue starts a seek. The decoder interface says it
aborts a source change sequence and finishes or aborts a drain, and that
decoding then resumes without V4L2_DEC_CMD_START.

iris keeps DRC/DRC_LAST or DRAIN/DRAIN_LAST across STREAMOFF/STREAMON of
OUTPUT, and iris_process_streamon_input() pauses the input port again
because of them. The CAPTURE queue also keeps last_buffer_dequeued, so
VIDIOC_DQBUF keeps returning -EPIPE. A client that follows the
specification waits forever. With DRC still set, the source change that
the firmware reports for the new position is rejected by
iris_inst_sub_state_change_drc() and no event is queued for it. Seen
with FFmpeg's v4l2m2m decoder in mpv and Firefox: H.264 stopped after a
few consecutive seeks (9 of 40), HEVC as well.

On STREAMON(OUTPUT), clear a pending DRC or DRAIN sequence. If the
firmware paused the CAPTURE port at the LAST buffer, resume it the same
way V4L2_DEC_CMD_START does. Clear last_buffer_dequeued on the CAPTURE
queue and the mem2mem stopped state; without the latter, a later drain
never queues V4L2_EVENT_EOS again, because iris only queues it when
v4l2_m2m_has_stopped() is false and nothing clears it.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../media/platform/qcom/iris/iris_common.c    | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 62842c3ac220..c6b6aa20a3e4 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -46,6 +46,53 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
 }
 
+/*
+ * Restarting the OUTPUT queue starts a seek: it aborts a source change or a
+ * drain sequence that is still pending, and decoding resumes without
+ * V4L2_DEC_CMD_START (dev-decoder.rst, Drain and Dynamic Resolution Change).
+ * Resume the CAPTURE port if the firmware paused it at the LAST buffer, and
+ * let the CAPTURE queue be dequeued again.
+ */
+static int iris_abort_drc_and_drain(struct iris_inst *inst)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	struct vb2_queue *dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	enum iris_inst_sub_state clear_sub_state = 0;
+	int ret = 0;
+
+	if (inst->sub_state & IRIS_INST_SUB_DRC)
+		clear_sub_state |= IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
+	if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+		clear_sub_state |= IRIS_INST_SUB_DRAIN | IRIS_INST_SUB_DRAIN_LAST;
+
+	if (!clear_sub_state)
+		return 0;
+
+	/*
+	 * The firmware pauses the CAPTURE port at the LAST buffer of the
+	 * sequence. Resume it only in that case and only while CAPTURE is
+	 * streaming: a stopped CAPTURE port is restarted by STREAMON(CAPTURE).
+	 */
+	if (inst->sub_state & IRIS_INST_SUB_OUTPUT_PAUSE &&
+	    inst->sub_state & (IRIS_INST_SUB_DRC_LAST | IRIS_INST_SUB_DRAIN_LAST) &&
+	    vb2_is_streaming(dst_vq)) {
+		if (inst->sub_state & IRIS_INST_SUB_DRC_LAST)
+			ret = hfi_ops->session_resume_drc(inst,
+							  V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		else if (hfi_ops->session_resume_drain)
+			ret = hfi_ops->session_resume_drain(inst,
+							    V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+		clear_sub_state |= IRIS_INST_SUB_OUTPUT_PAUSE;
+	}
+
+	vb2_clear_last_buffer_dequeued(dst_vq);
+	v4l2_m2m_clear_state(inst->m2m_ctx);
+
+	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
+}
+
 int iris_process_streamon_input(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -64,6 +111,12 @@ int iris_process_streamon_input(struct iris_inst *inst)
 			return ret;
 	}
 
+	if (inst->domain == DECODER) {
+		ret = iris_abort_drc_and_drain(inst);
+		if (ret)
+			return ret;
+	}
+
 	if (inst->domain == DECODER &&
 	    (inst->sub_state & IRIS_INST_SUB_DRC ||
 	     inst->sub_state & IRIS_INST_SUB_DRAIN ||
-- 
2.43.0

