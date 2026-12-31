Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748997;
	b=mgAi1chFmnSUqSL71xYvXu7ZfYTBkIjS/ZHYZAKlyYo0IXZin9QkJZI0BhGPyYDt42og
	 mFU7CXg6DWWd6TjUxZ7JwtWbmnhLHyfMV/RC3Pk+DMwJOsCD8oxSOe28qpIoIo2AXvLMw
	 mwTgj48/4YaFbZqNbDf82Pfjmt4p6oigwpeiG2I8MXs/aJ6ijO34oEqn2/rAPTD+RmtTl
	 UTc1M1uC6oAbseE23o7BmmRBxnhl7LcNpqnT4FLHf96pWEkBiKKy9oF8+NkYMkgs/ob0E
	 ZDiP6hxHVnfz0oPm9egUDx1uy+d8xTX/DG7xtmc88wS8lqStB6eVp5i5tgUaEtvptQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
	b=NUYasnN9eN+kkLBrDBn3RKr/BuScHtQC8jrqUKAU4WUI2jHh3TWWC6S2Q24itW7wRLgt
	 k77imswyQTAoA4w3/nv385bwCw0B8f1xGnai6N70yvdcMaoLeg/yvzJThOYQoGLHwkhbc
	 YCbYvKXA3SXeZsMcmLFHdic6QOILfJrvZ2ONU9QUKpeWfZNXiLPXQK4YkJjr3L47buV5v
	 BUZSttCIPI9CUPknGI7RAIOJZvHvnYJF2H05v3stZ0RWHY9I3nX9jW3AoWGilwfUJ/369
	 LpR8QdWhpl0KmjDkyLOPx0aVLnx/4dDjfzeLELJz+0wClWOQ4DJsMOGCcJ495levhGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iI/cdQEN";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE6E606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE6E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iI/cdQEN
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so5464728c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748996; x=1799353796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=iI/cdQENuuyShBX+h7fvvPVViyfkErACf4PPgbK0MAB1niETw5yfsQTRG3/ERdK/Ue
         vBADG1FhgjC+/qTeogkUaz2d67YtTYSM6UoZzxTgbR6M8aXSDS0759ZCtPLzJQrgoyH3
         tVOaVF+xy+DejJMPQhsSGj0FIqDaLpFqcwkPJQYEZpkJvU6mSjK3Vwm1KaEcByDd6pjA
         jw+/hom5YPtUaxrvHjn6jNpwGrmlt8WXp2ZxsRYTuCHpZwVjixEH67f1zMKOPIrb5PWe
         czyzVAJt/0CQnPVcr/qnUJZLOHpEd1PjwQdXjJ4E+TkON+CrEFDhrvHPXgQM9A/celpG
         ALUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748996; x=1799353796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=UJhWbr50h3rFimaT1z6UIoSSBx4/BBW8+I1PdqgiW42j8sy/vRXwU1t7NSAsfiBAyN
         BI323OLmcJKyOsRU9Tr51QoeKBLLsdeiKpdqj6/qL9yesifyEYzHata87r1wR5Jh9e1R
         kpBtJfw6csh0VCIiQrcyjL4qBANMweDEUe7IPITlFglt8MoRW6OGfYt1ylIwlQbdjYWR
         0Yx54bCUW5L8Pd8mV237j8OPPL+L7i1rfftCsUFaFnHVEVDOBHnPucGqKGxKZUbWTf0a
         uC/pzKUzz91VqGlU8eJBm0QpfcslTAr7u/+ajwLxw7PvwxYBCviVHjBl1b90YHcE5KkP
         wNDg==
X-Gm-Message-State: AB4q+uEVjgYeyv5Q/y5l1YgcaXWTiamwNMlCpfE55GWUkAnj+utzdT2s
	uqlQh+E1PZgGnFMSWFv6fhN8dQL623CBLBAxEO5kiyKgnUX0ayvLmGeW
X-Gm-Gg: AZFdTZdmmkwGljqQrQg1GL69Ah7J8sNsmL0ben1rZ21MSbIrf3bMs3wG5i5JEdQ2RLn
	IglkHG1V9dclDyWUkLAEO2JuKdQZ8URP4zZlsCkM0l42VKene4YXJVZmbr4P0ava34vmczlHFJL
	LF79nkE+HYOo5DpzVe8RPCmq5HdsJbrcY3eb1Be5ZciC2HftAJPL7G604Msy/pxqNXwZ5MWkpYK
	llneufoqjRM5Qf4yGcs1sMSkDvByZtuzLdNjI8avslwjfu4NrlCGh7A5pF0fQP0372U4x8WlUpz
	1q2+u3lFeu56GjyYrbnDH0j9+T5uUZl3qK53mr3oGZOu9uDedOwCjOOiZ9fvfEyqQZ++CrphiZc
	PikyK+0ufkQJ8lGg7ON+h2ZJedtWodT3Z3Jnqagq1Sx0FR4aAbrlrR5gmWO3awUJPZxQxII6YR9
	Rl1APjTFdpicXheDZOhRaR9VNfw1yQOrpXN1H0jIMDpvAd4u/lyArvzhAR08vTdFqtY7wz31UMX
	wjamP6xtAydIerwMeZ7N5XzlMlWPFaRB1GTjLj4GtN462OAWx6l46mKOiyhB++F0i/c9ssJFxXH
	marxiANHBhBEEk7N6IUX0I49nspMR8D/8wo=
X-Received: by 2002:a05:7022:ea32:b0:1b6:2693:9d05 with SMTP id a92af1059eb24-1c9b7db2b2fmr40345966c88.16.1798748995681;
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109952354c88.1.2026.12.31.12.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vt: initialize SAK_work once instead of in vc_allocate
Date: Fri,  1 Jan 2027 04:29:51 +0800
Message-ID: <20261231202951.3226637-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vc_allocate() reinitializes vc_cons[currcons].SAK_work every time a
virtual console is allocated, but vc_deallocate() never cancels the work.
If SAK_work is still queued when the console is deallocated and
reallocated, INIT_WORK() overwrites the active work_struct while it is on
the workqueue list.

Initialize SAK_work for all consoles once during console initialization
and stop reinitializing it in vc_allocate().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/vt/vt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c84..fe1a270 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -1223,7 +1223,6 @@ int vc_allocate(unsigned int currcons)	/* return 0 on success */
 	vc_cons[currcons].d = vc;
 	tty_port_init(&vc->port);
 	vc->port.ops = &vc_port_ops;
-	INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 
 	visual_init(vc, currcons, true);
 
@@ -4114,10 +4113,12 @@ static int __init con_init(void)
 		mod_timer(&console_timer, jiffies + (blankinterval * HZ));
 	}
 
+	for (currcons = 0; currcons < MAX_NR_CONSOLES; currcons++)
+		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
+
 	for (currcons = 0; currcons < MIN_NR_CONSOLES; currcons++) {
 		vc_cons[currcons].d = vc = kzalloc_obj(struct vc_data,
 						       GFP_NOWAIT);
-		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 		tty_port_init(&vc->port);
 		visual_init(vc, currcons, true);
 		/* Assuming vc->vc_{cols,rows,screenbuf_size} are sane here. */
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

