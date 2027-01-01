Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762601;
	b=El1NJZHFrnRHpAoXtzD6PjOZ8xh9haIISH1lYBF7El9wFsZLe0MV7jqa/xsZEYx8RW6M
	 7H/i2zaQ4hYgWdY3a/QgTm6xR4LxkePj3glSdZMUy2G3dCwLo1M+CCgiHcDOgHyRvh92A
	 t4HOhfHAtiOnKeaBv1q7EDgRyj7oLBgiagcXrUk45tatuxkmwuHMf8/4YeGSm+URa5kdR
	 3M7gkc9JmE5vByyavgdm0igUK9vfG8z5Y9115/5DC6kAMtdDAFwvSMc+QMrrsmniCxpYG
	 htkJkJuBX6Q/npTu8YioRkesiKVxoTyBqLFf2nlvr1yW6n91jcBOGmx7KYP5yRpvlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
	b=BfrBnZT/Ke/hCPaPgHHeHB4po1OtezcebOJbMnPdJwC572jwIFLgdbAOE4jLb+h+/Kc0
	 Qz5I9vuHp1P+5qlx4nBvqJwBKws8I9DjDzgNKzRPFtL8RRRZn71D2u9VVoIXhiaEYVEdD
	 OrkXCpObox/Em572ZMnnvM+LVAyIc5MQwKFFsUU3yerFOTgvYyQDmBwGoSd1UxqkNRtkT
	 iSW2KZWDDo73TInfPyAZeODvGflkBaf6Xq6GvOj+tBkljt67YTQuFHYCfwY3l5DKBP3zX
	 I4m3THQk+VN2qSbU0Y/RcQBdS/XuPUAIJJzIxj0NRoeeJt07zpvaUeJRB1OagFZW42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDkX9DLQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DF0606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DF0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDkX9DLQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so59147495e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762599; x=1799367399; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
        b=fDkX9DLQTLWnPOq6zolUMJW+flREi7m6+hVSVNId7IaT1SE9svT9/Hv+6K8tTpWZxX
         arg8ZZh8Ywk0D82hV5FIa3YGRvjUka/h0e5srMwET9rEGkztosIqgTO9co728cw3+0Np
         /9Zbrc67OD7pihTxSGtyVsvN4h+UEaFbrn9eRKrskpiXHAYSY1lAwR97oMmdkXCYyxmJ
         nePR12z6Ile9BXxXxOC4A55I1/7PgSH+XWu1Y9hoFxVQJPBcTe54Ppi9/PhbxyjvDb77
         ZmnH0ERVMUkovrTi2B1uvYdTCGKyGko8hTWpsYtwg76WkrQu7+tBB49L4ugPIV+3VLiM
         NvZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762599; x=1799367399;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
        b=foUclMUgBxsPAUTwjZhmseP9RIACXtUWpeYpcsPbB/xLtdppBL843OeUWPEt3+4wHv
         oMAQMzKWduMde+pnjzMplHoJZhz22Lp9LyEMz9zjweSrXs8n1CFcr4Rk5sB2BF5+9ans
         gh6Ah9Msh/oDIZwsrrwInsUlixHiPA6a7UjS89tr6Cc+u+NnSXCyR/OqbR+YHUHYONvo
         pRVW4LwRIwGzjlwUN/LESwWv42H0C1gAjoA914wT2JWxuxGtahehxRt0jL+BkcNRRCy7
         vsnyz8F0/uKJWAC547y9vBahhVCS08UC19GA54OW+a2ZB84Wi1yccZZxbW1TkvFn3LAz
         NTww==
X-Forwarded-Encrypted: i=1; AL+hErH5PEa+zeY1bVJsGzIpvgbXx0a3H0EVlZVe0qwWx/ZXHVXb+BpPy8Vc+lHIR6lLLnPpSrBexPEllywmqVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeshQheNnUkZBlaL7eF63nBG5WDxfVd6RRIosAQ2svFXoBETrH
	U36jgTLLrbVPWfPOpIFILXBO/Fbhrxd3ejcQeS7UBFi0g4dTw6ci/DHNhNymyeOI
X-Gm-Gg: AZFdTZcnPv3st95B6b9cNYjMPqtG1i3DK2ZbDWXLJh4FNHEsFWv3n5S4i9MHkutzZpM
	XTeAuk9bpFmsO2h4LmVsfT1OdmKaH25WEmRQDt6Jj+WuwBDBhzHgSZnffLyl7q+N6D+N89xWyyV
	2M0T8vqjo9/86NHfiHJ/OAcnaoCbj7QeupvIIunrFXlBSjMkgkmUiT+cCB1R7wNHG4OSmEoQHE9
	H989I8Ox+7GJ+DRmV0EnZBOi9ka7NWPC+328pA5ac4/YLETBnDSLfmCXjgmrwDfMQ/8GCHODk0e
	SJTG9Ub3ptrg4kRi/krVQNS+ZnKHnkCrCOwj15noTKEviiQi+TXhIltDYjir4fm+APtFkdanyA1
	rUR/+5M4dTajyGZGveLki7YX6RBGnRaOK0hbjxidVne4CdfrDgRmW+MdCmtF6zkYlg4CmDEkdQA
	wjLw9hXDqjPCpSKX22SpBW9HdI812PgK3FxTgT+nOuchJBYvuj4JJnYWrpSkQyOIiPpAz0sa+/W
	zXdyQNixaCcAFTD3TBHJ/8lpGXdsr/Ct+OwzmM0T7R2XXSwKwv9VPH3HmmXwt6pUquqymzn17qs
	IJk27l7kz5uXmXfBaASJhmZbyl0KhPKNvKwWnrYzqd87sPK/8IT/rxcz8A==
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr504589195e9.0.1798762599259;
        Thu, 31 Dec 2026 16:16:39 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm937980445e9.15.2026.12.31.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:38 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:33 +0300
Subject: [PATCH] ALSA: usx2y: Check p4out_sent from the shared memory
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-usx2y-shm-index-v1-1-a0b2b3c39bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAyF4atI1gZsZ3DhVcRFbaNGsEqjUinef
 ToKb/Mt3p9AKDAJNEWCQCcLrz5DlQXYyfiRkF026ErXSn8qPCTqC2VakL2jiL0y37zB1cZCfm2
 BBo5Pse1ey9HPZPd/Bu77B2LffI5zAAAA
X-Change-ID: 20261230-usx2y-shm-index-b1a41a4fd6ac
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762598; l=2053;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=xH+XbFphUCw3yJ+5qRrW/ZUh6wP++bhDha+CAX3pzGA=;
 b=4QtBFruGmlX7MpaAqFBfRpc/hBZUJrU2h85k+gODGWtO2K5QzGYFiBTlQusxWwtX2igFth+RX
 SfYA8MvlJTYANH4XukltED6z8bByKKk5QgsCabq91NBda9+JPQENtXS
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

i_usx2y_in04_int() picks the next US-428 output buffer from p4out_sent
in the us428ctls shared memory, which user space maps writable. It
checks p4out_last against both bounds but p4out_sent only against the
upper one, and N_US428_P4OUT_BUFS is a plain int, so a negative value
passes. The interrupt handler then copies from before the p4out array
and sends those bytes to the device.

Read p4out_sent once and also reject negative values, as is already
done for ctl_snapshot_last in the same function.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Follows commit 686cb1ecf76b, which checked the playback head read from
the hwdep PCM mapping. The capture head in the same file looks similar
but is safe, because the comparison with ARRAY_SIZE() is unsigned.
p4out_sent in the us428ctls mapping is compared with a plain int and
needs the lower bound.

Based on current mainline (f69035c81d). No reproducer was run and I
have no US-428 hardware. Build-tested with LLVM=1 W=1 and
SND_USB_USX2Y=m.
---
 sound/usb/usx2y/usbusx2y.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2y.c b/sound/usb/usx2y/usbusx2y.c
index c33ee03755..a44023ffca 100644
--- a/sound/usb/usx2y/usbusx2y.c
+++ b/sound/usb/usx2y/usbusx2y.c
@@ -231,8 +231,8 @@ static void i_usx2y_in04_int(struct urb *urb)
 		       us428ctls->p4out_last != us428ctls->p4out_sent) {
 			for (j = 0; j < URBS_ASYNC_SEQ && !err; ++j) {
 				if (!usx2y->as04.urb[j]->status) {
-					send = us428ctls->p4out_sent + 1;
-					if (send >= N_US428_P4OUT_BUFS)
+					send = READ_ONCE(us428ctls->p4out_sent) + 1;
+					if (send < 0 || send >= N_US428_P4OUT_BUFS)
 						send = 0;
 
 					p4out = us428ctls->p4out + send;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-usx2y-shm-index-b1a41a4fd6ac

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

