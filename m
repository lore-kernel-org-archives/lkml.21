Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755400;
	b=Do+NlLLwWGunCOeuB3x65QIOwxErYMfpSJGTajA0yodf2lqRbTLNEpq4o37MmcesCqZo
	 NX3W4zKLT1a4AHNw3zFwspKV5WK0/Xdbb321AL+cKKCrgJm5kNkWFXmyM1J0oO3MMxmJz
	 Tsrg50EpPKyhxv3e0NgB1J6wpwtEI7nbBj54oMDpZIfLJ2tUsXaJA6jN1SB4D/FLK3NLY
	 /iHS+5MYrl2z83qHm26WENxO+UuDaeOcnDXkWnXGFif5uxHd9k35+1IHCnQo/5SpDGnXx
	 YSrMUVf64wgclNsx8LkBtomyqJ7vnCw/2acl4O26MoDjPtjZRf2lF5Dx48K68kkhbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
	b=RVAzrDxwtNA/a/iUOH12N8FYPCHuaIasDiyeRwbOxmgalsh8JokYJAqRgFsEzmi3H3WL
	 XgKl4/XvQ2RHivNgGtmylwMlyIUxc5kH8TtQaqNmIw+sh7OWcoNISRAfkOlhRPEJpJLZn
	 ZmYgsY66uj+IQCdiAjtuIks9BUALKgjYpkQ6SVX9YqSl0nRU9oC8k/Ect68scikQMW/47
	 qA0MKugmBii0GyWXdbOGDBBU5Eq7Dv71SwJR4KeLi584jI9fEgHUCgH6UfIPNLx/dubY1
	 b6RueDygzo00qwmT1E5lbFlN+YYH+O/BklRSfPc+vw7sAnHdR9UYXSGd1bk2+98yY/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3B60A260F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B3B60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so109786f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755399; x=1797360199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=ffn58TcMRMnsiYX4iLW1UV7vLxk5ekmI/KQ2gmg7q0+W9zI6+vVzPNx5GeXmbU4ZUV
         SxsMsvyqXui0Zwqim8LYT5o6lzfh3pf3fjg9JPTsCoi5OO5KQ+Ao/QgKWIr8ayXWCEdn
         PVNqnY/UkHiJGwYhMmVRWYVy4EDDsO4DOu4cUqbnNdNZI22MAbyrsrfS6CbZxT/FJh+h
         TB/YM/MfPnneC5jaIaIW65GkuCkGIJpG6llS7wqUhv7qCCRSVjQZnDNK3poUSsPcqG7V
         1BOMKIODobhau+pV9flSnkmB6szvhh/TMnVM5No4re4/FVAnj/RMLTApBz5i36jcdU6f
         sjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755399; x=1797360199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=s0nw8ViRh7iJze/316SPbGjK8YiV20Mq2Rho3VP60vGPeeS6o5a5UNKTvEqicqQRio
         AqxXux6abvLJ7rhp+2rG4RpvXsBRjr+zSoNschr9l7CJQosk2Kz2iskdl2DX5VNV5aBW
         S+vl9q5E2anWqSB8qUva3INbYxSt+cl856dZuUY4cBYJpr1b6rQlZlj2BclmEPNZerJS
         Ezw81li6lc2BCgAJs8I36RyQFpMxiLRXlP+upaIRHWzQbSbWBU+HH5TEuhZMJeV08P3r
         5MbshK33eOgGaYuHoVnYoRXTCzJfaqr0kRI1CHAaRA6ch9PSZ9SVKYYO+ylD2brxDvmW
         EOVg==
X-Forwarded-Encrypted: i=1; AL+hErEQbVPdmPGTqpGa9YeAsPERrAO0A6ZQgDLpsejP2IHA+c7K7rgQG1BxpWkst2vEDEx6XPLzKrI5PKjv3Yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/L5YsMCCNlsdRYqVI3PdwU0ra8+Mvf3BDUM7vVNzJSPwQliZuG
	PswwbjemZQ8UKPTG+cLopwp11kYASK1M7nSHM5JITRk6f3aYqU58j/tU
X-Gm-Gg: AZFdTZfbbVee6HMGaM1sfD1AHHB5vBdXq5ghUUXcQxLt7rbyKQ7o0WQZrjmqjK4MDzT
	WAo6DaaD0zAMDib6ErzY0xkJbYC75Gz+GCdaDj8PGkoNFTnGuoBC84gt1Vl67Zhm90TyfUnYx79
	K4kO4SGGGOGDlu2ebJD5jcft4gbxTcVRtgcNYmWYFs7D8hTFSD2JgYXXk46dWqIUFfU/Y1qtEih
	YAxOBzsXijWT/bl5L1TDSIZKJdHlXp9KGbm5vqPMITRAN2ucKjjWEyYyxg4K0f5z1tfdAf3UNDO
	w5a+hSzRE0cFT3V1IIGrjmeDcPkP2SZ0TK+SPQBhKLAQxyyxusF+MfpbCw5ocoiys4MNBTgAP03
	ueOuggzRu3VrB1Qh0vMFHl6vpQdl0n6JQmRU4SQiaANnQyX0ECdkCMbQTjDZutgPtx/Loap6XNd
	xyr4VCkrsyPg5fncjOG226/NiBHXbA1nppVdcFNipyu8ZHTFnNyzuDtCB+OzMR6yxbaCDW8Urah
	jlcVd9UPPIK8vA4opL4MLJ8R/vnseeuW4HNMWoPzwICf8hBu3IS2J7ZwtJ/vcXrge/cvrcQhiHu
	Bu1I2br0tocOsHJDA+jYsdisn5sQzh97fGD8M+NVtkGh7lkqj6vRF651/5YYybDh5l9KieBlrJg
	RFXM+FD7jZYUiePkynZqshcOYPWjxBUWrV2U0RXm74Zw=
X-Received: by 2002:a05:600c:4fd4:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc0ed3a664mr5054235e9.11.1796755398740;
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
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
Subject: [PATCH 5/7] media: iris: complete a source change when CAPTURE is restarted without LAST
Date: Tue,  8 Dec 2026 18:42:51 +0000
Message-ID: <20261208184253.3579777-6-ramonjesusmiranda@gmail.com>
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

The decoder interface allows the client to resume after a source change
either with V4L2_DEC_CMD_START or with VIDIOC_STREAMOFF/VIDIOC_STREAMON on
the CAPTURE queue. iris_process_streamon_output() only completes the
sequence when the firmware has already sent PSC_LAST (DRC and DRC_LAST
both set). If CAPTURE is restarted before that, DRC is left set, the
input port is not resumed, and iris_inst_sub_state_change_drc() rejects
the next source change with -EINVAL, so its event is never queued.

This is not only a race: on X1E80100 (Surface Pro 11) the firmware does
not send PSC_LAST at all for the source change that follows a seek in
VP9 or AV1 streams (traced with kprobes on
iris_hfi_gen2_handle_output_buffer: H.264 returns an empty CAPTURE buffer
with HFI_BUF_FW_FLAG_PSC_LAST right after the source change, VP9 returns
nothing while 16-19 CAPTURE buffers are queued to the firmware), so a
client can only resume by restarting CAPTURE.

Treat a pending source change as active on STREAMON(CAPTURE) whether or
not the LAST flag arrived.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_common.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..62842c3ac220 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -102,8 +102,18 @@ int iris_process_streamon_output(struct iris_inst *inst)
 	drain_active = inst->sub_state & IRIS_INST_SUB_DRAIN &&
 		inst->sub_state & IRIS_INST_SUB_DRAIN_LAST;
 
+	/*
+	 * A source change may also be completed by restarting the CAPTURE
+	 * queue without waiting for the buffer marked LAST (dev-decoder.rst,
+	 * Dynamic Resolution Change). The firmware does not always send
+	 * PSC_LAST (VP9 and AV1 after a seek do not), so do not require
+	 * DRC_LAST while OUTPUT is streaming: otherwise DRC stays set and the
+	 * next source change event is dropped. With OUTPUT stopped, the
+	 * sequence is aborted when OUTPUT is restarted.
+	 */
 	drc_active = inst->sub_state & IRIS_INST_SUB_DRC &&
-		inst->sub_state & IRIS_INST_SUB_DRC_LAST;
+		(inst->sub_state & IRIS_INST_SUB_DRC_LAST ||
+		 inst->state == IRIS_INST_INPUT_STREAMING);
 
 	if (drc_active)
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
-- 
2.43.0

