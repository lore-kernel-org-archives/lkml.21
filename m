Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429938;
	b=aLo6PmyVtDT6X6clErxIdoOEU98lmC6oDowr/nC1ET1eaSJIR1tfgWwHu/jKn0MXAFqW
	 ZPiSeXeNSK+RLBIHrYAq0oEpjgspQQC0EYxfAK2K+pA5hhV41dt1zN0F878v2blYSOe6g
	 rUN32BCRJ3BhZI3U0NKnvlYKraiwcEGzw5SWiWkHM1Kn9/HGDy8JcGVNwrUCfi72ImvQI
	 +zwjSv0uXaFRofHB+YJQvRbIcCcD7DEkxiX+yBxvQnjTJo6KHecOFgwn66WNoqil4CyA9
	 8rg0wOEQxH08ffv8Wq/xVrGI4mvEYkUW2K3eCDgthinbTw7DC4QIS37dYqurPBnLFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
	b=tM4VlVuYQPCSespTcOBLzam1ogumw3iEvGKOUvfGN74t6LbjKe4PyGgGN6VU1knwbmbb
	 RecxXA8RO/XP7T1rqiRERA5j7t4vpWWLVzdvE0we48YSi6Ihtp2OnhVcSABwiNSAcYk+B
	 Z1tsODtQMatgU7bYgA2DYrt4vww1U8Jf9LBsViqg1DKFSsxtbvGrMp+KpuaNamLNDsRVQ
	 kfn/IkFR6+vCCR9kAuJ26X7YGi+OlHlC/yZ6/uS5EWt1prcEXbLJHJszotjkqfp/1d7sR
	 0bi2kTXjxBzOfse3Iux07IulZGsWMIDGsKtH+rLGJRUgrON7nvz71sRFvkDKHtWkz0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndeUdxg0;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006A060A261F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006A060A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndeUdxg0
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866259bd6eeso223504a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429937; x=1798034737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=ndeUdxg0yBpSGfEkFjnMYVZHLa7p31WC9poueo0O0TPBR/w+WFWJSUW1PL7j0gFNg+
         DjAeTnfci1aOFW5Fku0B4Z+x0QxuElBI+K2QY1IlsKuN+yv6RePoWCEnEwdtjI1MHlsz
         AMUaGLW48B9uju9Z1yIC4gMi6sdJPLXRTZ/S10vwmgcxaHpVXJG0ODNCHjHxQ5SN6lxb
         XdOVHSmuuDmhOnjHF5Gn29oRDKtRy2oq99aBWWYOo6aN1wUDJgYq48pNdu2RTSBUeOak
         gskcsKhs+pxOVWwKKiINrrRrK7m6qwObuxE2m/iOScxVyxCbC5jZLl6a68lgk00LhAr1
         eH9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429937; x=1798034737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=CkFg6m4ancW6/lSWAdDCTZEok9GGeCNDw1Gfh307MvoUzUr96wAX827GhY1JyF8KhM
         l1DRJjyNZ4FUafywYp9Ds0WEbW5ZG2euSfOofiHjC1/LAPgdMVha9ov7LEzhM5DGumv1
         zGA8bf+AXei0qLXueF3oDqeFTxH5BwvrYjbCTe88oFQp6/zomrhDgpqc8rBjo/zr9gKY
         HehqAAVHKHVqISnkMrwfy7bBQ9B8ZjjPoZbbYtnRqXyWbsJwr0XT2qwYUwzPQMUeTdSQ
         2NHITq4Zl6BL4VwZ6ck0hTsLrwM4NwUvVyn5gyzNBHi2DiJilnFCxYhEyiOnHhWqbk+Z
         2L9g==
X-Forwarded-Encrypted: i=1; AL+hErGj2CrTTQgHIqbaqycYALJroeuLTymeTSIdwDrloBBA6BDqiWockLlhC2tBWWwcolRG83EOLXv0Mmkpv3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuhV3eiwUSFQHfxaJEC+rUCTZ7UC/xu8ddqFEX4CgCpvwjRHnx
	lWyi1WC22X6ULDKCy5UFtZHYmmpBx49p32dP1aJy37fgjKe7q+HP4lgX
X-Gm-Gg: AZFdTZeqIafKcmT5douy6qUgr0r9dfo9fAsulyHYJOMdw09sb0g6ZhgveZc2fEeAvoH
	sJz9igVYjqMSMPP7p3Y8x5RvVENmmdAoEk0867FBDv2clA9g0R4VGD5tALUp3msycq1OZIzQbXg
	wZlGhXYGpTtBOUUSEr0WWrI6u46D0shoNbyJgNk/0TbGDBieGyLf0eo27Qd/uwQIecllVctldSV
	Auh4gWS5qkppWRcieSnmOtUAeGzpdrTPsa3HrPQgQSDijhAoCJiukO+yEtutJKL6STdoBUH8hYj
	B6X9Gy5vHWOkxJCqim51FzpPyr0cdMuTcKftqcJjnL9gnTl9qNlFbItJnxHQhd1yW5Sdt246yR9
	WjbUuvjXTKzNv/7GCmMiWbvF1YpH+xoINx64FxaNB4aZAngSvzM1FXCSSyK2VQGEX5SHQDsoW8b
	0MrUz8xqZaduN5/PCEpScUSBCr1FEVAsVmqOUaQ4ZiuklF5XIGcvMIh7lPkDwB+UuqC5CmYvMbm
	Z7rJBLUhwq0J7Kkfqyo7wA1Kfao5tZ5lpT5OkvdEFBfN024h6EN1VwD7nkpxt95WnuQ0Xx2IdvB
	ABZ8AyJrkakgkcdQpLHP5SMJjaA4B179HdjmymaJf3P6ricj4UYmJrlKZmYgeLQk18o=
X-Received: by 2002:a05:6830:2684:b0:864:4b22:cfff with SMTP id 46e09a7af769-86619749dcfmr2730029a34.30.1797429936902;
        Wed, 16 Dec 2026 06:05:36 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 08/22] ALSA: mixer_audient: Add length check to USB transfer
Date: Wed, 16 Dec 2026 08:04:55 -0600
Message-ID: <20261216140510.908450-9-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Before this check, a short read returned a partly uninitialized buffer
as a control value, and nothing detected a short write.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 63714d00592c7..1f3744a7c10a7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -244,9 +244,14 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
@@ -258,9 +263,14 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 
-- 
2.47.3

