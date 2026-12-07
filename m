Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628496;
	b=H3XNN7QWB1X0zePFoR/WwVbqsuiwjQgwoPG8lhqS+PNHRzLdnrwYQXGcdx/oXghzoFUu
	 Y3g7HII9eIWcTLY3Dv9OsNP5OyMd7Ev9Yc41tG2X/4DB4Mp/soublGp3kZ7Pjp9+bRDOE
	 bSliq+mEB1r0nxz4GZtYCyk1LGeBbFAXsPWqV2T4Alj1e3Ww7euVX0T7WCOf0mZYhISSr
	 lhYfVb8Kf0bjbVJqcJNTDo4VHKnvNb9cUhVtU+Gr7nMpdc++x7KbKp2ZXEysZDYn7jCA0
	 bPbix3z0pLxx2Y/mrlfPP5hnGscaWo3+/CQEfTjr23KVLsVjOZoDwFqlsISvPl+HXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
	b=z7biQ0RD1KwC84bO8AmHqxpbV7JBdvS56ndA2p2yGGPysS2Wns/uY9ypE8xKOtXbu9C1
	 U43L1b8pKuHRMBNhReHpdYYx8MZdbq2R5CwWdbAdYnuEy5IXYIpQp8gEp2YwaVxhHCp35
	 8ohl6ZQQfSy7O7pkcCNj9vQTtVPNEo6igBggFAniV6/8JKlKVnHYdDdEGSgYwNrWixAYG
	 rCBwIQvWNf29eMiBKc+RvE9JnuOuQktveZ7FLgB3eaUPWairFZ9EJSsTxSGuQRNIovfU+
	 4ZPv95kz3Px8kBxYArYOTIjLNGLu7AvaFBY+hyU043qx+B/lZG+0Iwe2AiVKp1K76yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgfEYk+X;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC5E606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC5E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgfEYk+X
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49083b985d2so277653f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628495; x=1797233295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
        b=AgfEYk+X2I79BlPGqIqi9oUV4U+S+FQPfAnZamah2yO8mYQ6mQ0S4ATmSZ86rvRCvV
         TR4A+hbyUCDUNmylYWsHJR6c+j5zKD76tE+jZ/Tf191Qm4r5XoBTKF2MTUMOYMyCz0Wu
         6vjNLJU4HFXwC8vKqGfnA0uZeKvtqhjCW50eQduCGuifh6McRWFyW1frMIGN8BiW6KGX
         JZm0QZvNn2b4Ltwe8fcum+oLyYz0dgm5DOcY0hs8nHW++v4QyRnfwyD/O1uhhSKx0Y1U
         IX9Tg3mucT+SwQ1zaU9mojK7rgX227Yg5nAxZKNrn7O2b9F6ln9d2J8E7BIqCdfleQjW
         BckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628495; x=1797233295;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
        b=GLflXmC+ehAkLgO+pE6c8UN4N9XJbIdST6HqSiZ9fl9aQbWmXUJ+5+TTnfO3UkTJ3E
         0uEY6LP1oufl0dVMH0NOwsEYxik28iokOaddGCk9qpGJFI9ceEiwfRTqvdW6dpa/LX/p
         Af/4I16ZLAPRWXzgm5sCDlUX2j6CqzMvUUd+O8dl8yFIipkrG7mLs/aqGVpz7tfVt0ZY
         T/YQRJGwEDGS5hN2VLSnRlE2df+0ZqYWeuzIIPMIbXOt6VxAcLlItm9/gsSf7wO2HSb4
         ZFLQ4n9MZWU9po719Nb2cgG8oCoKtwPiOtb8OKePFQlkhC/sJmrxu4L378jGFWYHdosP
         qLvw==
X-Forwarded-Encrypted: i=1; AL+hErEm7ac7+k8S3xr8eW/8MOrRTcsX0MWWsirngwuZBez04ReJE3Xe8qKQF7mgoCeoVZvRYCaDez5mHZJxtns=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GlBUgqnQ2Oih7kdO06VW5xm250Mdu6x600fTk5R9Teplu2/OQ
	C78lH224YwfWNprdCXYld0LgIemOobha+CTNMsw8ZD36ld7ZEbyOwyF/
X-Gm-Gg: AZFdTZflMV1dTia/nhNRf4NJn98jqAfX/FeyHn/Swm4nzbV1n5VhpXg4T/Lj594OKIM
	+3uQrFhCpcQ+Jr3YOn09SnuLCszfbot315p+bje1ItTVdh2so04MgAGBz6KLaiBsg8D2YErpagO
	la+UKkPWZij/LVQjewOrnIwO0z4z57/IJJGg2gEV+edOeVxgnKfaHt1DQXKJ/y7ix+28bJfnP7S
	vEZsEmI+LZ7npyvQC4LDnnwb4FyqA85tMHPalo0g1273l2L8EpyYB3bIkeofutMGa4MqMTUcx2i
	hb/g6WQY2X8mRxh39saHN9s5EfEOGAIaOsNtadmPw0YO1Y3SJokjcZEG5e/vSylSq6xfdYLun1U
	MlzGjhRH26NO2T4eMJqWcK6g9+9/Sp/AMAbCoq9idP+mJxgMbYZjMTizIWyY+9vyYbSybn46wg0
	LYNWhfLO8KWzp0Jo5XVaAZFMqwjb5Upid5kZg3xMFQGkOz2+ypTHVUf9oP9XH8zkS0VQdQLTtkw
	ZGcbxi6fC7F1CnmnNT1l5+yfPHLqPDptnUT6F7hgpjKFhfNHH5k/VOhzyJsgfB1jIXGC0UV/rFA
	g2DGfrrIohTyWx0LEHWxJ/fQFoxPZ/gIUXfyc4I6Npv3DUU49n5Bt3pu88XlbnD7G884gFnF
X-Received: by 2002:a7b:c7c7:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbf10ade1cmr95935285e9.2.1796628494730;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm275458255e9.12.2026.12.06.23.28.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Mon,  7 Dec 2026 10:28:10 +0300
Message-ID: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

rtl2832_sdr_start_streaming() powers the device on, enables the ADC,
sets POWER_ON and wakes up the tuner before it configures the stream.
If a later step fails, the error path frees the URBs and the stream
buffers and returns the queued buffers, but leaves all of that
switched on.

vb2 does not call stop_streaming() after a failed start_streaming(),
so nothing powers the device down afterwards; it stays on until the
next successful start and stop. As POWER_ON stays set,
rtl2832_sdr_set_adc(), rtl2832_sdr_set_tuner_freq() and
rtl2832_sdr_s_ctrl() also keep writing to the hardware while no
stream is running.

This can happen, for example, when the device is unplugged while
streaming starts and submitting the URBs fails, or when allocating
the stream buffers fails.

Undo the power-up in the error path, in the same order as
rtl2832_sdr_stop_streaming() does. The buffers are still returned as
VB2_BUF_STATE_QUEUED, as vb2 expects after a failed start.

I spotted this while reviewing the driver's error paths, using Claude
Code as a review aid. Compile tested only (W=1 and sparse); not
reproduced on hardware.

Fixes: 771138920eaf ("[media] rtl2832_sdr: Realtek RTL2832 SDR driver module")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/dvb-frontends/rtl2832_sdr.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/dvb-frontends/rtl2832_sdr.c b/drivers/media/dvb-frontends/rtl2832_sdr.c
index 0330e7f08..6a92fc8f0 100644
--- a/drivers/media/dvb-frontends/rtl2832_sdr.c
+++ b/drivers/media/dvb-frontends/rtl2832_sdr.c
@@ -913,6 +913,23 @@ static int rtl2832_sdr_start_streaming(struct vb2_queue *vq, unsigned int count)
 	rtl2832_sdr_free_urbs(dev);
 	rtl2832_sdr_free_stream_bufs(dev);
 	rtl2832_sdr_cleanup_queued_bufs(dev, VB2_BUF_STATE_QUEUED);
+	rtl2832_sdr_unset_adc(dev);
+
+	/* sleep tuner */
+	if (V4L2_SUBDEV_HAS_OP(dev->v4l2_subdev, core, s_power))
+		v4l2_subdev_call(dev->v4l2_subdev, core, s_power, 0);
+	else
+		rtl2832_sdr_unset_tuner(dev);
+
+	clear_bit(POWER_ON, &dev->flags);
+
+	/* disable ADC */
+	if (d->props->frontend_ctrl)
+		d->props->frontend_ctrl(pdata->dvb_frontend, 0);
+
+	if (d->props->power_ctrl)
+		d->props->power_ctrl(d, 0);
+
 	mutex_unlock(&dev->v4l2_lock);
 
 	return ret;
-- 
2.56.0

