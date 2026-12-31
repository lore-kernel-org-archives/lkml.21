Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693119;
	b=JUqz0ajOhwTuKB0Qh/zY0P67glPC2RcQoKDrpcBoO+eBKnQnMK4nHaYQyZJ9VoT9xltt
	 6t4lW5cprgyOGr8wY+0cPNdM/Kb/rpwBV5oTJ3GpxMigT05x6zuzIZU7jnbHsteXo43zK
	 /iVoVv6Y6EPE78bydeGU/6mS8p8/LbwYBGJffZ0Cn51Ibl66n3QmpDZAOEJb+LTPuI5DQ
	 Rm88nueZ1ZpgPPPW9VYBvNQdO+USFXm7ye7tLCMPNe+NTezUw8dBBCllR7T6AEbMHaZXY
	 jLx0f6HuKzpvdOUrzurtEuKqpkNNzo4Q+xv1RKX2M7CrAtMDwRnMVphRCaCQZ3lQoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
	b=1jTr2zj7M41X0xQ4L7GwHeb0zahFjOZkisxS5/xC8Id3nv3c3C2TI1ov6fp5049bkBX+
	 wmT9fCwPtlopkzLBWAmVLrzO1eHFITkHYFtYSIxA6BalaSA3uhe43JyWm4kIsfCtZxnbu
	 xVI39ojOwUer5FIWiXLvDGnWD302Mz/PpqSvkJip5IDWu3U0mkAeGFEpiyaAtRJFdReA/
	 b6uxqD7kb6hfeEZHVevahZkt+B8DwpHn/6++Uusm8S2cTvrL7v/yPMxbsAp2x84RtpI4O
	 VlCE7tNJ1QpI3rtrkch4+9TLRgDyh1GHHQm8Jk6wCZXLmu3lQ+ykqAlOj8eLoy0LzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4RBuhNG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7A1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4RBuhNG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso17192090eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693118; x=1799297918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
        b=B4RBuhNGfXwal7duO/cpwtqAfs8zT9t1M/rYMt9aQ6FGiZjG3odNzCYJO6GFoN0Adi
         K5iacsCbuFtPND0RwtAfseyMxRP6j18J8UpkYvQIcKTO8gxnbqsgMkD/1IJKzHexEXDD
         v9DEINRLAMrAEp5qCaNe5FMn/XPvHs/HRRF1OjBp98MN46xQmWrZPur+GJKSY1ldU6QK
         AA1wZ8ciwOxoP6cyMC1P9Yy3NkbJY8Y4QhLgbeKnpvn5jGWKG6+KkfrQ4vKu6fpHOKBY
         0Tcu3+V2CJlnoeMPNBUVG9NZfnqjXTtZ/rbjyxcNO0SnC7D4V5cUTNCKyXA3Xob+8fU4
         dCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693118; x=1799297918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
        b=LKAIJC2aQ13OZi6PKW8dw8F8Fu9PwGdZuewnS1QQ88qKDM/uXB3tzNOOsPrlCqmxef
         tIBBR/nwyErR+fctjHAPVwEpeI4cCGCi9f66OaKqMjG+q5qsNbyqmtLXpXolxiBQyJiG
         XmGZr7/aucAbhIdFifcXkIPMN1V0wSLg1VaXV9wDpVNOd2DqvymPveUMeQhwjLVTtii7
         RWBlzh6OFPGh1ypo2ZlBdRRv9Sm3Wg1SpCvoKn7zP02AYoKIu6B5H4O4mPZ8Gt697gUX
         +w6fmvoRd5Mn+N4unX8M3lUchaGD55WL3lx723t/vM/DCsV5o30xaCR6Is0OgvuZN133
         ffKg==
X-Forwarded-Encrypted: i=1; AL+hErEdbIcVJz1ZBxx2ruN8dWHkgA++OdnIaP1uwHaXgK3UGM7wPpu/4Uxi/C2AUTO/yj7dFxEmVbeBoDLIXgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuZ6zYlc/e9IFAYZwj2ZNPHxQjp8RQOwRXHSot301yFDbXDScE
	evLZxvScLmAp1Q0E8sWmZe36rYgZbxhLp7X628e/s2Dqd7yTpfnCVyFc
X-Gm-Gg: AZFdTZemHD40FOG6IA7KdcYLy370LeDudHuNdtrvo9ZllF1uT/UuHt8fciT+5TZD7tx
	9689wJ0oeM9d0m06uESIBgKYwePhNBWNjgz2agpzXqiDtLjYg6LOuEWz0RmevXgcWI+HJkHzm/J
	qUNgZTv6Tz3ijfueuqjaL1Qge7bzmMhcQCW7CtiU+wZ+FoZbXPMz5UtQ+W4k1Anl3OwtrcaV+sy
	kLA7nyPQ4vL9QZO+5k22R/IdQCfGq4Owi5nLoVQq/iqa08JWJxB/L7++xeUTzuSGkSC8t8Kyh5s
	mYO+NQJzbpLWin2I/zXhOPOxI9SbYtJqKzLdHaL1ppPW7vXusYinMgnOl8bNHEGouF3sxONyBdI
	+mfDjPME878oMmehxuGNGGfmjLX4tIZQ4Gg+/TcDnKrWfi4evgaglI+XXR6cNpCgH5wp9Nl0E+h
	oziSq5F7pScy+F29KP1/PclcBtb3r8zGbmy0yjJBXreoX49xCgc3SmVX2NgTz8d8BURVR83CnfI
	A8DHDCz5eJZNR8QDurYdS9l63CqtXZe2I5G9F6aItw/DJw/ADpAkDx/05kcJuyR4WxS2CHs+Oyd
	bXA0Sc5TL5z8DwZ6t/9uYS2ZzgOBCNBX8rmRNFympK/2xA==
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr27014621c88.19.1798693117824;
        Wed, 30 Dec 2026 20:58:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm109122968c88.0.2026.12.30.20.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:58:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: slip: handle negative return from tty->ops->write()
Date: Thu, 31 Dec 2026 11:58:31 +0700
Message-Id: <20261231045831.535518-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sl_encaps() and slip_transmit() pass the return value of
sl->tty->ops->write() directly into arithmetic on sl->xleft and
sl->xhead without checking for negative error codes.

If the underlying TTY driver returns a negative errno, sl->xleft grows
beyond the remaining buffer length and sl->xhead moves before sl->xbuff,
leading to out-of-bounds reads on subsequent writes or buffer
reallocation in sl_realloc_bufs().

Check for actual < 0 in both sl_encaps() and slip_transmit(). On error,
clear TTY_DO_WRITE_WAKEUP, reset sl->xleft to 0, increment tx_errors,
and wake the netdev TX queue.

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/net/slip/slip.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/slip/slip.c b/drivers/net/slip/slip.c
index baa205a50826..da136c012a6a 100644
--- a/drivers/net/slip/slip.c
+++ b/drivers/net/slip/slip.c
@@ -407,6 +407,13 @@ static void sl_encaps(struct slip *sl, unsigned char *icp, int len)
 	 */
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, count);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		sl_unlock(sl);
+		return;
+	}
 #ifdef SL_CHECK_TRANSMIT
 	netif_trans_update(sl->dev);
 #endif
@@ -442,6 +449,14 @@ static void slip_transmit(struct work_struct *work)
 	}
 
 	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		spin_unlock_bh(&sl->lock);
+		sl_unlock(sl);
+		return;
+	}
 	sl->xleft -= actual;
 	sl->xhead += actual;
 	spin_unlock_bh(&sl->lock);
-- 
2.25.1

