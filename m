Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810574;
	b=L1AsdK50o5bwYGw7jxzwUFov8of+AUj17A0Jv2B6O9bQqrcD38bhr5xTh5nDmUkEdMP7
	 mprNhgYFz47BOC8E9PwxPrnQwnYqGsvJWNKGh3vhtz7PGlRZyyvNzaC+Yvj/KozFsg/xB
	 OYud1gY5/np1rfSz1+l0k8KaZ6cppVvNrADU8nn6cR05QppfI8BvxLcAFOihJ3nUXI1pp
	 WJOzbprk0OrhY56H+QBo3QTEC4c6ZrvRYZkLrEkcGnf86Oe/Oh+1FTqGAAc4nS0U5OT7J
	 7CtoAQO91PckkzcgAMFT+wNvEb8CqaJFKaORbiyrj7jzHFfBiww8S4mbx+cB+vKpBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
	b=r3VogZBgBmE//i1yZlc+KP+6N6D4TlrtrpMcBtPRuKcy3FZOCSzRee6qXO4efVfqB/E1
	 OcrxrfsUBkemKfW3WcL7Wh1bHMhoZNyAyv3z5jDywJCzGL8l/ypLOl7CRiw5Nctcf1WEa
	 AcDCPHmMNxHpjaRTUejLp+vNdPy5UZWN7IN0ypUYA1A6bp/uJJtYkonWYzNQbmrrQLmtI
	 6zccIqY9c0+RtalffZDfxsJQiM7vcXh496wXiWEV3Yg2eDRgp3+yhykBQiuTKQN5UPzc0
	 C+lGJfXJH/euTP8W3YgBkN0qE0JOGONoaR7HprcseH3SWedXYARXdEGY2/oQYTEvH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VeXOG3gg;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88960606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88960606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VeXOG3gg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso53164825e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810573; x=1799415373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=VeXOG3ggrGoSarLlFYhvqRq2roHCyYNlxU5G+SfPUeyR/tqvl+DHWyjBgS3GzuEsR3
         AlmAeNQW84nZi6JENQUMoBYxYO8qtVBBFdvarPi93UbiJoPqMoQqn4s2CB3jnI177J/J
         4+pqkkZFyBBvM4p2PanrmwM6C+07H7TIHQNgCnglSkyzLdkgWxTPrkgzHWU+VV9o8oAt
         Bqz3wtg/+6GlekAtI+qwDvR1RDnWjx1xXKm2DeMcktlip6gwB9/ISf5W5NHw3w3B+Og5
         6pt6Ugl/bkkcw6xJsNtlr2iEJZUF9w1c+4qQuHDODkdPNKdCWpFdbq+VpRwe+wCVpVnf
         ViSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810573; x=1799415373;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzWWiE9e8Jv5LvdUtq38cTwk83IqI1wOTLj59JOq3kg=;
        b=hh7+8KJsiBQhYwEoapHI/G6krQTgOeUcBnXKj1qszEp8xDmeOrFniKPK2BJzbdZ8Th
         cKfaM33ETstoK7rfW0ERlAX0XZfeBxW46dqSTmJC+T9rcPH1tSwuzc+8CuQEMazcCZM1
         ihXynhxfMAexzK4wlZcVhJCdjGwgj4UKAYnjcL5ts00vpvDJL+iwlo1h0p1HArmL9REv
         XTm61NUv81h9DgaE/bhyKiQBE/ryKwGDDT9JW7wV9oYWkuBrRvROIJkWy39ap6HDDlCV
         oDOHlHah+ciuM/h/V1Iaim5vfmd/bIPCWbwnW9HU5kiifQaH3BTF55SR70l3UGxDneAt
         S88g==
X-Forwarded-Encrypted: i=1; AL+hErGJODX9T8ZC4isZBb3HROYL2fAx+ZrlwETm+YWSgdChx4nwoIFiZUDvHs4VquYtjjBEwxLOea9sA+uXGAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE003/vLXdgFSXE1X0sAcLBxraooCHeBBFl+Qy49JB1jJLRk0ny
	Droc/Fg8l2QYhMCDP/dX7POJyjqPhBVQYaLqwLjwPyNoOPm0pwRIIrd+
X-Gm-Gg: AZFdTZdqsxdXQVLrRKSGLnlp+0kNZIA0dYWfgkHHspW4cLe+iC/6JXtz9QP6JmeBDzX
	vTH6atJSwHGUitdlgozbwdFMVUmEOR9pMNPjQeQttmzF9mTT4CBg6XKXMiG53hBR0ZXS/AmdvY+
	00M7ZlFLpEBwwXCr8ipz6rfOyhgBQdnT1ZDDtGFH5j+xqpvYJ1OYvxkiXtextF154I6TCXG5YHy
	FdsyjXRUp7xByC1iGReFgHnaQl1ky3rXOBn4w8dnjI3KRcrwscZ3r8syEQ8j/gGJ6yxDOJFv342
	DtBZMZ/BRhufcZE4wcerhncArXPFzSdQcFkZdnK25mNY9pf3F8DRK10im9llqGDGbPl2pDePdu+
	O7LKIearHn76k+eA7Vwmdk1qJC73HzDNUdR3gSUji/xd9wFAqixO/p8acSxMgbOZ2RY/51Nhf2q
	ayFSDL/AyM4nKy6xo+jBH2P67yt5VnpfptgliS+Q4R78rDtKQd4cn1B0I0oZx6JALWRNV54nAKJ
	Na9Bmx+nsvVNQaiaNn8booiWgNS8r0gu+puCrOmTaFFu6Vcpt7SLa/Ehv7c4/kRHvhfyhKVXS88
	71e85J3S1+A7g6QB+fM9e51K939YZVH2XO95OfJ2vF4wKuw5NC/05WlZepFVbwvaazvB/Fs1Ghg
	9jKedvyevACCBCsvPYp4=
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr465285425e9.19.1798810572735;
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76961960f8f.1.2027.01.01.05.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:36:12 -0800 (PST)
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
Subject: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 14:35:54 +0100
Message-ID: <20270101133554.1956-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

vdec_poweroff() waits for 50 ms without an IRQ, then the codec and its
buffers are freed. Nothing stops an IRQ from coming after that wait. Its
thread then works on a codec that is being freed: it can take a CAPTURE
buffer after the last drain and read sess->priv once it is NULL. With an
HEVC stream stopped right after a seek:

  videobuf2_common: driver bug: stop_streaming operation is leaving buffer 6 in active state
  Unable to handle kernel read from unreadable memory at virtual address 0000000000000490

0x490 is the offset of a list head in the private data of the codec.

Give the IRQ handlers their own session pointer. Clear it after the wait,
then wait for a handler that may be running. Any later IRQ is ignored.
cur_sess is still set until the end, so no other session can start before.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    v2: After the automatic review of v1:
      - Ignore the IRQ instead of turning it off and on. In v1, cur_sess was
        cleared before enable_irq(), so a late IRQ could reach a session that had
        just started on another file. Now an IRQ that comes during the teardown
        is delivered and ignored before cur_sess is cleared.
      - No disable_irq()/enable_irq() on an IRQ that is already freed when the
        device is unbound with an open file. The rest of the teardown already
        uses freed data in that case; this patch does not change that.
      - Not changed: two sessions that start at the same time can still race on
        cur_sess in vdec_start_streaming(). That was there before.
    v1: https://lists.infradead.org/pipermail/linux-amlogic/2026-December/032576.html
    
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    v2 was tested on 6.12.122 with those patches: 107 HEVC streams (1080p and
    2160p) stopped 0 to 600 ms after a seek, and about 1 min of sessions started
    while another one stops, gave no oops. An added message showed no late IRQ
    in these runs, so the new check itself was not exercised. With v1, the same
    HEVC test ignored 2 of them. I did not reproduce the oops with this test
    before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 21 +++++++++++++++++++--
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..e2562d132 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,14 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: ignore it, and wait for the one that may be running.
+	 */
+	WRITE_ONCE(sess->core->irq_sess, NULL);
+	synchronize_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -343,6 +351,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	sess->status = STATUS_INIT;
 	core->cur_sess = sess;
+	WRITE_ONCE(core->irq_sess, sess);
 	schedule_work(&sess->esparser_queue_work);
 	return 0;
 
@@ -951,7 +960,11 @@ static const struct v4l2_file_operations vdec_fops = {
 static irqreturn_t vdec_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	/* Raised while the decoder is being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
 
 	sess->last_irq_jiffies = get_jiffies_64();
 
@@ -961,7 +974,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 static irqreturn_t vdec_threaded_isr(int irq, void *data)
 {
 	struct amvdec_core *core = data;
-	struct amvdec_session *sess = core->cur_sess;
+	struct amvdec_session *sess = READ_ONCE(core->irq_sess);
+
+	if (!sess)
+		return IRQ_HANDLED;
 
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
@@ -1048,6 +1064,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..ecca719a0 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,8 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt
+ * @irq_sess: session the decoder interrupt works on, NULL once it is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +93,8 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
+	struct amvdec_session *irq_sess;
 };
 
 /**
-- 
2.43.0

