Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755395;
	b=qf1jBG8/Pu7ighojLY6tvB2sWAIv6viyt4OdueUt7rCJqc0t7Oi23o7lY/LjFoOVSA9v
	 0kjZQf94mtKWFsz5qOuyySCHgzN4FmWrzro6VBdw/UVXWDWOjbt9MoMPigNUr6Y81Iqi3
	 QbobCZwrVC3HwPoxTwWDycOTpdkP/nRYEsuju5p05XuxrfYQjXRL/XYLH9CQc3c29+PDF
	 ncPxyloxkbHVJ5b//j1mhehGuiFLD69QYAHDRkHcY/2zpLmaogDjKqdvJ6vW51Dw8D+7P
	 hHcn22NOriWmVJSpAbLsNYoIugn7p3wRSvc0e29w8HWdcARiN18fqavOgdHHOez+rEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
	b=k72wxfgLseqrcpG/D0Ot8OT9NsfX21oQIYzje6PeOkRuH17isCsqQKISJ7Amg5u+FsZO
	 Pc/08JmtfQXApEQPRMRqrkwmo5jAw7kpQVi6/obobVlBNCvIF7WVxdh9u7YC0O+sq9vgA
	 AD8PDFdgPwbzVdGpx5hx4EOkcik2KcuLGJvPCjuwPNNzWwctRpz6pZDsnw/1O9yS+Qt9l
	 AmZ0Gppb4Ug2I5mMTEoR10xcHronZbxfR5d+a2M7/D95p8u87+AoFaK4WJjdRP1mESIS0
	 RTjaCjI3fRrWkOFvJJKZ6aJ7cui1zH/0i4NQSLJ6aKEx3Lyr+OU8mqkvMCRHYmpRKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F32606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F32606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so140059f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755393; x=1797360193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=xUhbovxxGUaxG7eUyUUM4FEpCOLCKJG0pyXt1MQoKdrGJuiVYt+hZGxTK+kUI/RTqv
         dowMBWhusN8kwOQ+g3BMjH7wjUGk+IPao0aooLztYp1lS+Wbf7vIMPYExLks0BpBWsZr
         epKx42XQZXkOjP/FDYnbAMcWYq4skay6zB/m/IMHw4E7NxO2zbQKQlojpKID0KGs5ktt
         2ejelv11cK7i2djl4rJksv4IY0cCHHPx/974VH2syqWlbsjwYUAoh9nK2i4KTUp04qR2
         rEhprrN+hbyNt1rQkcjZjnOqfkpy6bHhHRm4EtubcqBiVua4x5/32Ksv9lfS25pMLPtb
         i1UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755393; x=1797360193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=q1jAIFMlWOhdRJv5ibkHzp3U47909EP85vO4hPxC25roj1dkjLjzDxGZnXHuNWR+J3
         d1H+6J2ddkJgqYCX34QhSfYI3BLdUrvS2nnsTvhXobiMmj1ih4nuxv9ZkmU+/t1CYO87
         rXS+z2wGHlQxESAgmhX+8zutgveUIczhh8TS1w9hmcUXX5EzD0pyTqH2Q5gmkbyN4aSB
         mHaumphw5dSgRutOZgme9iODgcRSDOhWMgyhthrpiYahuPqj99gaQxUJnkzFAJ+O85wW
         LAvOmhg5Gf9I2qoqCikvUIvD1XeQfFhVRlyZm+WEA8eQEaL4esyTge9Fye+HpRyXkzq8
         BBwQ==
X-Forwarded-Encrypted: i=1; AL+hErG8ihQ32uEoh5SQD2PP4X34voFndEKhPUZ9pq239YCTah8Qwlhzgdntd+0bK7MPvj7EIEEjCjyEJHSSkvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIZ1KukjCR5pbMRpGiS8KespHlqfN2Bs1q5cdSSfnW/9wlD2Ye
	uzAPTY1SvWprg84KG0wO6d5XpspXkgPOdaUAWsNcDkD7zuNCwZi3m8A/
X-Gm-Gg: AZFdTZc59UIVybPSgTb847tX1u2DljIyiXpQ4uyQ0KUoomwMBRq/Rz0EZxepdiJwJkW
	U6Fe136AHSFhqVuMBGA0MbAEhhPsqca0JWsj2GCuaoVPkF8eZCK3EUb6a+ztfBwE6o1lQa0gdLq
	dcQKvA/Ts6EGGbXkBZCrj1yzRekJURqCkPt+S0zpEQzNy7tI2AiISSzZJT2sGaE+WkxFqMKIkGp
	cjopjE9UZHb+MsKT9mQvY+0i5bfbK77Y0ttATVl4D9/9pPFbYlOUdTejUgKhyJyWAGG2QDnyMcE
	JMdJZpioU56AeEB9IzpOwZap0fXliQ3wee/yoC88Spmf0F3KotA4eJe3YQY5B2jqpmiz512858i
	ugDBF8r4q6uzhAFMrEOnRB+gwH3M533LiHXqYyuj2bOHT83q51ucs+n+iYA//ykksQROShYgMp6
	acYi8AQUrMp5qBga98nh5+IeR/XG0NM4Gz1MbYMbPGMsC7JTS8IYgj24ZSgWBADP0QCdXvw1FU6
	RLZuInyza8mpjKdZMsTYrtwE/+inAgsNGiUY5XIp7JX0FdOgl4+l1tbLu7UBAzABxdzI21ClMSC
	sclqGHkEb9IYnQMrRV0BIe2LeMDjekGo3EN3tDfA2aJykDiMvR1H4ZxRdPYVuP8Bihg05F9Bh0k
	baOfKf7ouR9AMGzgNyTPnAfG4R4a8rHhuKfB8Xznrmpc=
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr537288f8f.27.1796755392817;
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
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
Subject: [PATCH 2/7] media: iris: send V4L2_EVENT_EOS only at the end of a drain
Date: Tue,  8 Dec 2026 18:42:48 +0000
Message-ID: <20261208184253.3579777-3-ramonjesusmiranda@gmail.com>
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

The driver queues V4L2_EVENT_EOS with every capture buffer that carries
V4L2_BUF_FLAG_LAST, also with the one that closes a source change (for
instance the one the firmware signals again after a flush). Nothing has
reached its end there: decoding resumes with V4L2_DEC_CMD_START.

Clients that take the event as the end of the stream stop right after a
seek: FFmpeg's v4l2m2m decoders return AVERROR_EOF, mpv reports 'video EOF
reached' 13 ms after the seek and Firefox jumps to the end of the video.

Send the event only when a drain is in progress.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..c1b0384e740b 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -916,7 +916,9 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
-			v4l2_event_queue_fh(&inst->fh, &ev);
+			/* only a drain ends the stream, a source change does not */
+			if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+				v4l2_event_queue_fh(&inst->fh, &ev);
 			v4l2_m2m_mark_stopped(m2m_ctx);
 		}
 		inst->last_buffer_dequeued = true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index f3be4cd35ad9..0b0ffb666878 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -325,7 +325,9 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
-				v4l2_event_queue_fh(&inst->fh, &eos);
+				/* only a drain ends the stream */
+				if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+					v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}
 			inst->last_buffer_dequeued = true;
-- 
2.43.0

