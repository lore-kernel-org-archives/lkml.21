Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569111;
	b=E/mf9zpyDQ7kcM7ALcVIbxq9wXdTsqjrq7e5jmw1lrHzOdqr/bxB9KK7/h63ahhLUOcG
	 rQlCkR3x04KrDroTSaP6H8p/X1AJkdIN3OrosqZpJ6dLRgZz/DpClFhxEsXeG/3RPiWyl
	 WQstXWeBrpUTXJbaQc04PBCNKYpddY9J/QbI4qx97szJHeBqRV5P8GzUBlaxeREpIM5S9
	 SNNkodcC9VQvqSG5iuWUKzGRcavZ3TQp4dSR51QFxpba8iBw8SEMTmON/iyG9XqYYOZbN
	 DSKj5SpS2aJ5kQZ2NWzmVb4bFZ48XY6Dd+7BSzgqxHFVEQwMHdc/rLHmBFFhqBqIxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
	b=b7QJWDrtGUACzl6e95iMjIcyAHt74qfL6mUotmhQug4Z6q1NVu61Z6oGqYkCu3kTZUXb
	 hs5hFi749mTqFb1m/hvnssytGMaX2aOJJIl0wuATn4GVv2QXa8t2r6pBJM/SrGtBy7ycE
	 tHPLGLUGlKnGyeCuRo7Y2hnqhlhZEjlsDLo9nFhMW2yYi9YnVud2pT/+4cDXmla/M8Gdw
	 2b2yWLslUbg8k01YitPNBy+aiAAwleHOgQ8Sqir0fqNNk+YEjU3uu2iKDdDrNxw4VeYG+
	 LFzKV8rfKmX0LoHz4/k6PIbsmrppPsudF+PP/mArnPR8cw4dOmGSCPz5b9hFWDugtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909F0606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so19262115e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569110; x=1797173910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=Kbdexolm1JKOatwCdGxdmUlq7J9fJvpNUHJpxBlYB8YymDvIRZXsQLlFpr32zYyAAO
         LqGYbAGpUpKNZQ/gWbJJTpW7h60NrhbQDeKq9pnyqMO+JUBRXkW+b3b7pPJNA9cPBq75
         YYmAgEFBkzNhM/ckEMgaYt7setJY34uhD1x/9TByZKO26se7kQPoz1sM+KzoqVRAEQQx
         fXudzrPJbYlaqFgFG5dIHA+QqfIotXFhJcdjM2ztMKRYYeW1n3WMkCHqIKbBhotRA3UY
         vPXzUoiTtQg3fcBmegBEpXCt4sODnSWvwoGdxphyGLsj/chbR/f1kDKCfyDMAkOXRLJ4
         jk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569110; x=1797173910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=0VYQrAcP4anaR8MBVPgK8L9TGh2ZGEBgLHmunG8khm7QzOenySuiFiZUmTy7wv6jji
         IHSXTq5XfQmmPJ+2lhqIieB4/BjPWTsuOe4hqyapiM26b6g+xqV+QOs+7Npur1MwYs2N
         0IaZEieE8K7CUhpYv73amZlLWyXZINbTTKN+govdf3L9+u9sd3mxaMFkq73RCFBL0Wr7
         afWqKoQMKcZmq8SWtw1hU5CBtOGeQE4M3NwVM+caTYFbEBhaON0IJxCqUAxlndrNrS9O
         uxTmLZuHVvjBjlp8WG9p9t4kW65ZWM99GQc0qkis2v3j3h5PcENLvth7xyvCFC0evgTz
         Jk4A==
X-Forwarded-Encrypted: i=1; AL+hErH2HrCPnI3IocPWP1J46S6dOpI4T1sFL6R7wkNBxoxvA3ODy4iAAYhsZNLLpIq9t5JSJ/DAMo9d4sBXQSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EtYk1k942kNKKUcqE35AUfjtsLEAePI1tnoeIeplyvTVDvotY
	F+ZSce1Jnuwh04WftMU3Oh176iVVHgY/7evTZyop7CqEvtBAm2RT+tnq
X-Gm-Gg: AZFdTZeOjssyYGx4vkwDzRXugmgFSmvCLbrNKjNvxHCapZIma9VSZvYr8M5UZ5XNX+t
	Kc3kJ7SOY3XLR1N9loyuef+cLg6gMAFrTkcekFHsc94AbHzGH7CJNt4smNOMV53q/Eu89Ok3zrO
	obsJNRRFpaEsys3r+0p8hkU42dGfOg0CknwCKFLha7Ml2A9BXxJNWAN+mcTgIRIgWoh4vOIiQcN
	krAd3/93UWqFNeslWJmAtUzpFupbyHqDL/lLueXoe4Is2Dm0F/w7ecJzugeaB6UIZXFlOyRZt1e
	sQ2sHK4zAyUYjniWWgGv0wcPuF2eizoUGwkU+Cj5grMidW4aIF4dGahnjn17WQS9xQpz4m/Abml
	IbLIn70ahtn9ksut1wL5BREqf8wxtIvcfXl9HzNfJEYn0Zley4MlRQSc9SDZ3GqBvj3sIOH4xGd
	JL4pDGu8SpQ0a9XMPG1k8DJToMiVOG1ztm4XYNy1NMyH21rJU+rmDzrkXJaojRTVmZlu62FM6Ba
	S401e0ZcSxSaWlznKJJrOuJecuKVExgYYh/iUpYloSkngptVqDYgIPN578IqhR2pW3GA1tKCiMN
	/+fV+fORFOffIippJi453BHJTSTsum5lmxUCMdsUcfc=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr28558595e9.24.1796569109981;
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 7/8] serial: sunsu: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:44 +0300
Message-ID: <20261206145751.25751-8-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunsu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsu.c b/drivers/tty/serial/sunsu.c
index 33e2b11f9d69..e15f36f01ec9 100644
--- a/drivers/tty/serial/sunsu.c
+++ b/drivers/tty/serial/sunsu.c
@@ -26,7 +26,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

