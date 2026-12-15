Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319897;
	b=NRuu0kjB7zDz8SVJgh/RJbxNNp87Bm+w7+cJcWDfk46saLrPQXBpRNmqWrhACQT6POI8
	 osKlrCbvn1jvqyjVFweMaKln1FbV5FSMMnlEj/dNAgZ7yoCfaY1q93L1/jlEOLamJgFFm
	 t2xmy9HN3wEWs/Q4+wNSw9eI403WPdRHdwp9Fd10f20Ctd7bNVJmglhL9DGh/4pVejP/9
	 1a/xBsmMV2+E5CdcZSIUEREIIgDEQHaNvQyh3hz52R67aI5BHe68Qw1ebWTwO40bPGwsy
	 q7b0byn0uMDL4ZpyDqwu4mYfI/xBTz1Nz7TjVcKKKEa7gFRZ9Ke5ktt+DYyFxZtis9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
	b=K3GbawVZhuXd+xhbwWJ0mq2zJaHVz+FTJ/6GtT31kQrZLUHj2T6PaOa563i+aPgxGd5E
	 7VOX1BG9VPfoySLfK5mjdMQE/eji5dComVxqNRTO6CVyDc0wl5BUI+b1TByXUwti5QUXV
	 T+96egRPq4feVAJ6xTfjCVHVf891DOXaPwfO2EzCWtmaymlH8AN+4I4IwWjwGFRxQ8O/s
	 PK5DWzZSPVMIbLUCzZriwrkld5ad/bz4fkN+KpSZym01FRudZcwOj4P/pppVS+dQyTaRI
	 nuSqkIY9M656fEMOjA0BcPM+SonCfKSt83LC2HI83SB1tb52jWqS5d90O19/GzpThtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A64606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a18d15c4cso599011eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319897; x=1797924697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=TcsUZj22cnpPYg7Afz5Q361qn+p3HCmiRHdKRAyTHNqNlpSk8H9FbAPER4z0Zr22zh
         qAr0s28xGt8cHLxxJgeyOGw2fNThg9UnHpb8LF0kV2ieL1Z/y3unlNAwKnhK3dzqzi8M
         CmNR3bBl3da56Jo+0NRPL8NRB91dZP7Ygp+EXRetbEKjvvvRZrQmgGIZIIIY7oW7iC7Z
         3G/fDUqstlltXm6uR7pteGhsurIq+ePW453VBQ0VXC+XKaZvE5/XFVOOv3NUL3ebqPKL
         Bh8U2fuW0QpSKO8qzWNqXCtspqR55lZRTMavlUoYCNvxaBCIpdUZiWaCEYwy7CH1VPlC
         /3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319897; x=1797924697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=tNMa0xeGRXWJhVjJSCI6vjGehNA9mBY13QmxzCPNvbyhHn8tW/FACCFzy46kmZMIpe
         JshAoi85RgpT2G8LoUGR4HBIVPeuRQ60/Wyegwe5xxbtFw0Ohh/qvnolMXbqnmGkKerA
         lvskD16yQi0KAfsqNeTAdUE3gnmNuvb4r9Xjyouw/D3IQncfxGTDFNPSAe9ALH+n0y1t
         WpcVUepmqOMCuQQyI7A4xdMtLaWCDpMAMy7wUp4RqWicA4u3nne9Xquzds8Zd7g3yf/g
         PIShf7hUHUD82ynl8WskNWwPPatcDNn58kPu8xl5K6LUsBcy95JLNfIlcDwRHScbgC9M
         ORbA==
X-Forwarded-Encrypted: i=1; AL+hErFTKDOulYkjGaTVXHoEoKwg+nM7Q2oMc588/5bA8+t3hmZ7RyLOTWJZRsqzIDvvGuFZxB/jxHyR7OEb8nM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnCfblpgVvPzotn8qRcrzdZPQ2Vdiu7LiHtcpqGmegs+s7Hf+x
	XrFTQGLd/a8iTFZrXtRJtTYWR+SOUEq3nRLYFLXoPi2ENbrDCKkZHmGF
X-Gm-Gg: AZFdTZdxhpFhygDK8kWT9g2vpZXYQOJdlP8mggbex6fpxHBCr6QIkXEzs1DoUAwBE+Q
	xJopH+0ah5JKGWYkBeqxRCEay5ipSRExA9if8z1UrzAgyHbvziKRxOKW3JZPEZKc5V8/UXN9x3f
	dSUcYRlkAOzSDN1vYfzZ4Fu4RpHhpR0T9nbHiU7a7YcvUBA2oqE8gfZ6WiAXcfcJvMzSs3z7zBI
	QPlqtKDzZ/+BU4PQ+5g69eI7miitZfHegzkzKcsX/M+d2La/ru7MZAdbrgj5tGg8tjsXuBw6tf+
	Tz+D/xKUCBy/dfmRfHR28HxK+Zn5+Ll88JSQTMaKRoyXBQgjcJNUfBPjkVHRg/A4Iw05/keSOT1
	jeVuNieUtwVv5A3J68k7Qdv4H+GgQlqX05uX9637FkHGInlk1U9htuNFVRj4M2ohvF9G4GrAD6x
	Dc+Z/pGns2uZuBX+WFfe2LrOKgv8rLJ6e8FGwNo3772I7Q/vBzxw6uRgLxPc2qFsO6oTXDCjPsM
	icawWIUTxofcmSncmjHtJsNubdGDC6d8MD3JQEvArBA+6R+oYVX0EN16YEzpxXuvenI1IkdfnJw
	9mMYINnfnRrQFxswAR6nXDafZHy/JkcKAdhXay6vUFc7imGt8Vue+O214Sv/nJAv72T4FNdCiwu
	Q3w==
X-Received: by 2002:a05:7300:2146:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38a40b6a3d7mr1732596eec.21.1797319896557;
        Mon, 14 Dec 2026 23:31:36 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:35 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Tue, 15 Dec 2026 15:31:20 +0800
Message-ID: <20261215073121.565149-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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

is31fl3236_cdef missed brightness_steps, so it stayed 0 instead of 256.
This set max_brightness to -1 and made is31fl32xx_brightness_set() skip
the PWM register write, leaving brightness uncontrollable.

Set brightness_steps to 256.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..a07f853c3b0f 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -490,6 +490,7 @@ static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.pwm_register_base			= 0x01,
 	.led_control_register_base		= 0x26,
 	.enable_bits_per_led_control_register	= 1,
+	.brightness_steps			= 256,
 };
 
 static const struct is31fl32xx_chipdef is31fl3236a_cdef = {
