Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825670;
	b=TlVXQpgP6dEGBxa4+EN9pKMnk8eTdbs/qyW/QETnG1rMDyd5X8TUA+ClAhqzjCh6FvCl
	 QBqlYPMsiqhvMSZb82PgqWmz7D2Zo8Zrl5gRcpgqBXM7Ax/ZyyGMbiLf4PmHEcedlyAM+
	 Sp05pg3f4W/8L+szeGTBpm1zv8dxBmwgmMrr2TefIEDGJY+DyaDCSD+bybKTXbuVXbLCV
	 TNCrMUIamAPX03ewHPVY47ZnCG3s2zT4HYbPdvwfonTezgysmvX9ZIqQfCMyOPKQffBrF
	 zVhSM5cUsvG7/1TkLMDdUJO5xh2Wr+zUxMsomNP+M2DEgNrnQkFKXJ8kiMw2cISP0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
	b=W0c1pi1a72gJ3FAMExgufBhpzZqdA9KvOvy1nYNzKwza76FxZBg/yZl0HxYnfvJlFhWh
	 ncDGGBR/s2gL/JhNP2bpv572pkEPX9/y+ht046Wp1L2MqPmob7C9H+lOAqWe+SzzUPv9W
	 aNl2QH7RAbeZTSRpCJU5IXXDl8QEzAA9wiaZo6/4unNsdUfh8hCi3fMdgE5PSKOC7yOF5
	 0Jz7kCNeYgHIuy7BlRLB40Nqqot8TbOd4PmRt1bwpuwu/eRo2rPqIRx+rC7XcYynzC6bm
	 3+0vt7k0BtlPPeei6QIy7juZc0L6Gy9OZFhSJlWASE9Htbu6yGHfB41iY+aGoaKyg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHpjMJb4;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EEF606A6A4
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EEF606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHpjMJb4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30053735e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825668; x=1799430468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=kHpjMJb4uKoX6CWxNFv0ejSuBRJYIDWu9uPnN0WVQc4HfznBMRxPMZh/hDlxOMJBGv
         sEBtirInEJi1BsRlbiKQTfLb4s+3qtL8ht6JQ6emLjkwWPFUh3VfkeHo9ISpPzB6vNwy
         c0qo230KHYy9TGOUISLOUw9CbY4JykW2FCZerXDnKLq4+arGpsnSBRqGgBtGtBMD9ZKw
         5qeGz1Qo1M/ii4XtHy8WqCgYtLuean/xk0pWWrGdjCgstB5FnPTkwkcMQB5bs+0tdkGI
         u9mxOBX/tiW0iomR9QCkb65rNkj83XSL18HSIk/afW+8yLky/tDZ+uNqlYmW02cBjeG7
         U2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825668; x=1799430468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=0IjUZWJg93mqMAqQ4ELaln3NE5fRNfotIZ5kHkvEf3m1CtbAiHDqUvOdm9kgn9Upad
         feTLKRK099N2/JI2aIoeOdcsy3o2drGSq0n108f/BVq84ERQtSauL6VQVavO1JOqQcXK
         FVqR/OoWWp17301DkN7E+zFtq3XhV1QLpBxT4m4W/qkZNLWV/ow6cwpLqusC+uQsmMxa
         EpIHRQ4d1PRlQTcZflqZ2Lf67/XLuBWu872rtMHK+FXlaccDMB8coSN2+jvtFvjTC6M2
         zWRr51UBne3OcPqcIZEZstXCjhbfVsVmb+9gtIIJzHu7Nlrr/CSv120Q6Ri/k83stCAl
         HGrA==
X-Forwarded-Encrypted: i=1; AL+hErEwMKOjne28KokwNLFCNBMBd3UbeU5oC4/q9F0EMTMCdMU3wSe+YP0WBkt4/+mER2NvqazY/JVTgkIOjXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9qHGt4+oAxp7HseBSprxbAC9e6OYUma/oAHnR+9Dgtm6+lcPo
	gWx018jbRrtYKH9VwAf6VQV3oVyO14UoOuKkFeZ54+4eokTAEegv3r/p
X-Gm-Gg: AZFdTZczl2bar6fFLR4Kofdm8pbSWF3xqMSbi0zRpz5BI4l1mxuh5U4st4S+yVTtBnC
	8ZgjELiKv1FnogiK1fjjm/Suv1cgDhESzwnI5oGq6seSuI+0LqrBHd0/q7IebzoO9871BTH1TRq
	8LfQGJ7jj2eHhsB+EPDLa/irTQ8QkfGmw/ModVjXalO1veIkzVpbVhFUDd+EIuislLNqJ7LAj/4
	scIpAgvfbvoGalB+Ro4egqR4N7r90El/D2XLvQTqRsekRlKDgeYzquc7EkJwp2Pw4DmnvS5h5nn
	Jocy4DRvoohkiOrwzBvP6CgfvfCE2CzS4KPvOT+mfO++ycAIUcEV5w3lmlqfLH+9Rf/+/UCfR1+
	7U+P5ZH6BilePbdTHPRG9lzVUmjy2KpZ+fs1sBA3NYiZ02aLKKtQYVv+tnpyCBpcS98EXUnowaA
	Bdlqa1upQQVF+3lK/fB9iQ/2Fr6rDOpYJvGgZAGu0YwtTtcSNIV3TtBxVTjcQSn+wDrJL4+GteA
	2f55Ws42ritQcGvoyNbZ2lQiAAdUZZ6sTyuS5dJr+iZ0fTNi9G/6+z3T55B5GG25RanFJZdL4rl
	B1XHHWySfdg9gqwl+LnNttxXz/MrXgEFOhdolijXKgkvmifY014IoXWkywCDJZoFGAtuTukS4xQ
	ufAl5YE5aPyWEVposbjw=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr489715925e9.15.1798825667760;
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 09/10] media: meson: vdec: vp9: decode the last picture completely
Date: Fri,  1 Jan 2027 18:46:58 +0100
Message-ID: <20270101174659.883-10-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

V4L2_DEC_CMD_STOP waits for the decoder to be idle, then returns the last
picture. But the end of its data is still in the input FIFO of the
decoder, as nothing comes after it: the picture is returned partly
decoded.

Send 4 KiB of zeros before the drain. The end of stream sequence was only
used by codecs without a drain op. VP9 now needs both.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 10 ++++++++++
 drivers/staging/media/meson/vdec/vdec.c      | 12 +++++++-----
 drivers/staging/media/meson/vdec/vdec.h      |  2 +-
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index e49b259d1..908de0e04 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -698,6 +698,15 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 	mutex_unlock(&vp9->lock);
 }
 
+/* VP9 has no end of stream code: only push the last picture through the FIFO */
+static const u8 *codec_vp9_eos_sequence(u32 *len)
+{
+	static const u8 eos_sequence[SZ_4K];
+
+	*len = ARRAY_SIZE(eos_sequence);
+	return eos_sequence;
+}
+
 static u32 codec_vp9_num_pending_bufs(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
@@ -2291,6 +2300,7 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.threaded_isr = codec_vp9_threaded_isr,
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
+	.eos_sequence = codec_vp9_eos_sequence,
 	.resume = codec_vp9_resume,
 	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index 7c7c8331b..fd4c9769a 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -751,17 +751,19 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 
 	v4l2_m2m_mark_stopped(sess->m2m_ctx);
 
-	if (codec_ops->drain) {
-		vdec_wait_inactive(sess);
-		codec_ops->drain(sess);
-	} else if (codec_ops->eos_sequence) {
+	if (codec_ops->eos_sequence) {
 		u32 len;
 		const u8 *data = codec_ops->eos_sequence(&len);
 
 		esparser_queue_eos(sess->core, data, len);
-		vdec_wait_inactive(sess);
 	}
 
+	if (codec_ops->drain || codec_ops->eos_sequence)
+		vdec_wait_inactive(sess);
+
+	if (codec_ops->drain)
+		codec_ops->drain(sess);
+
 	return ret;
 }
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 978c5d212..d692da9ec 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -124,7 +124,7 @@ struct amvdec_ops {
  * @resume: optional call to resume after a resolution change
  * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
- *		  for flush. Mutually exclusive with @drain.
+ *		  for flush. Sent before @drain is called.
  * @isr: mandatory call when the ISR triggers
  * @threaded_isr: mandatory call for the threaded ISR
  */
-- 
2.43.0

