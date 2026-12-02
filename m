Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235017;
	b=ZGGVIKB4qby6ptOh8qSS1Xk8ctDqYN+SmAsupWY3iw2UMxhAAQOuXXjD1+dM7skr73Kn
	 zK6tCB7Tc7+yZvI+dgXJ6R5jgzyZSwldvSfzBzC48se1iznBSIpB7ZvrA3moopqFaECZO
	 05dxqp+frEdAyGZP3vspGq0z2hLCt9Uv9S8FEdXaOdylYmkzzx4YaEHg+mUen/kW0Ug3R
	 5jfFtPXdWsDaTikDziTzlwUX8AAZmGc2g6S0HQ797YrLBi7BS09fdf+2njgVkd3i7T35Y
	 HIgHk0+609zUXJFuN1l9qgkzxNbI1Oadmj8SpJNDTJB+w0q4/LmAQcytPiEYXCyaDxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
	b=jdfG2Lrkr0Evqtw3GVKf3fhkfwKm/cQYxDx702BeTLtqAyXmc7qbgpf52BGDVOQi3t0D
	 iejmMGWJ1zWd99FALq6HDR+FJ7ocSThgxitUKUg51NRC1nQ0w6vkmCjSdGcXXJx3+LVCH
	 SRXItRfepARRLv4vFZA6N+ZSxsIc96ohKFvE0sSy2HnmWiGgw/BG0twLX/tCSZ8hiynRr
	 dvdXVKLU/AH4Igy4QCOgLNfhN2qNGd/76DY8PxK3tiHqTjFDutVMMUDv/BZFmZuwRWBw3
	 +oSzrIQPQwmvi+HYvQngKzWOQLXaIFWp3dBaHZGiKkOnYiXCRYBUonXoM8IIFrrkehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLzaQ9gb;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640CD606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640CD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLzaQ9gb
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso3582894c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235016; x=1796839816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
        b=bLzaQ9gbxS0qz785D7PMs6s+N8lzxmBqTexmlgaJQDHNhXCubj8s/nnWmHYAyYdemC
         +KE789DaHELg+IH4KnTilwVFLZjfKcxoqh5eHKjeSBg8og2yaOsz3pj2EWDa252af57J
         8nu8jJkn1LWy/UOCxCKq4xWQDSYkChF80i7FI9ONa8uCUVEhBQeqaZO9vxOeYayaoPgB
         HAtuJHmVnbYncY5Z30kksMBzew7sNLrKMTVsl0R8vnt1yGDAJOZxe3R12flSV1ufWd8u
         nJWTdDbAJCOhg1O52YlSiHfNC3FFRdrfAWKBvPPA/C6nfuuebl+Zwi9jRaUcdlp4z8d6
         lIjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235016; x=1796839816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
        b=Cg48GddVAAFEa11PpVpKqAHWVdJFn6/ALQs1CKckEruRvNfvWON4rPeeiA3lAh1V4u
         5sHUtjT2FwUgoTLFFccGRpVNEHLrTHHDUHO7hc+HX8ozc3Afzg5Lf2CfdOnOoSgb2oEC
         tE5+IWuJqCqG4kJltbdXY8v1k4vIuStmF9MvCP7GFwfzms0dpCLVt7fM0rRmVDDIlTtk
         d1Shn7EAqrJw3uE8jMB6kul2878tFB0lYwb1uORSwHlc//ckW4SmImwDfITfA+btg5h0
         9YRzI5cY+y9wL8ivCfbTWddTQbVRmWMngAX9LeXVMcXH1mIgDF47eKopqtTzxaMvh6+B
         zQdg==
X-Forwarded-Encrypted: i=1; AL+hErGwk7wFQe/UrdJI3AT6ljdm4CQlm4UDBCeky4bDHgHJFwqZuwqtHHZnEiWGNfR0mJp/GkQKTYOw14+s0JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z87fxYXC7FUamE7F2/+Q6y6nOpKjBvsP7pNR+E4gHtPBJSkHSMn
	A35F+38bjKpWSJcL5EguZ0JOctdIC+oaFPPXyO/CTBTMwXpO8jPLbuAe
X-Gm-Gg: AZFdTZdp3gT4CW57iDChbnRX2lw4t0Jl7rTUC14/BlVZszAyRszpw9zlLuTwQZK6mLI
	hcznzmnVeZVk7K6kJfvc73D3hR/aQVusltjpTGSnMoQkOa/g+Ct4uYNage6mizMiMUIAM9UuKEV
	22oWA5EZOC8o3W0gCIHymB2JXcEqO8izKG5+1mgbL3y1EcHZQ5/sEh0wNnCfL3Fi+o/HbBi9iuk
	pbhuk51p0/mYlBgj7gwM5K7VLeF32Hqy/OfOT1GHvg28+Etdpz6ELIDzA7tVq3sUeNUa4k2U9NI
	4BPGEy+3hBMC8v/2uH+EPLuJ0l1RBfgMipfCiB5eaFai0+hvV4DE0Zr13jzxh1jbIwWYrwLUzEv
	+GSl+LxggI+KQyoWm7xO+TmqkuvJgUawmidrkgwHettlpxD+7gblJ9icwMXmz0esZvZQTLhzYKT
	OvjCrZajJG91wlu6MNoWhSkP/loW27fK5I+RAgSN4+t7+9PNTf2+a9OVTMnmuKYtIka8z55QHe3
	rCeXl1jCwMpDd7XYmmwhkZrBThz+pmTOGxTOCc+LowJVGfQK90NyKTWziXhDr+kDh4GGJT8GHLm
	46vfuHznRZueAr9+TXXFzEjEs52ybtk7clhyMaTGNK2NO0o=
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id a92af1059eb24-1b55689f73amr46593357c88.7.1796235016169;
        Wed, 02 Dec 2026 10:10:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm91695179c88.4.2026.12.02.10.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:10:15 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] leds: rt4505: Put the child node reference
Date: Thu,  3 Dec 2026 01:10:10 +0700
Message-Id: <20261202181010.3742460-1-congnt264@gmail.com>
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

rt4505_probe() gets the LED child node with device_get_next_child_node(),
which returns it with its reference count raised. The driver never calls
fwnode_handle_put() on it, so the reference is leaked on every probe
return after that point, on success as well as on error.

The v4l2 flash sub-device takes its own reference on the node, so probe
only needs its reference until it returns. Declare the node with
__free(fwnode_handle) to drop it then.

Fixes: d9dfac5419d0 ("leds: rt4505: Add support for Richtek RT4505 flash LED controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Use __free(fwnode_handle) on the child node instead of a devm action (Lee Jones).

v1: https://lore.kernel.org/r/20261125130318.2590336-1-congnt264@gmail.com
---
 drivers/leds/flash/leds-rt4505.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/flash/leds-rt4505.c b/drivers/leds/flash/leds-rt4505.c
index 6a47760645f1..111cf80cc937 100644
--- a/drivers/leds/flash/leds-rt4505.c
+++ b/drivers/leds/flash/leds-rt4505.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/led-class-flash.h>
@@ -341,7 +342,7 @@ static void rt4505_init_flash_properties(struct rt4505_priv *priv,
 static int rt4505_probe(struct i2c_client *client)
 {
 	struct rt4505_priv *priv;
-	struct fwnode_handle *child;
+	struct fwnode_handle *child __free(fwnode_handle) = NULL;
 	struct led_init_data init_data = {};
 	struct v4l2_flash_config v4l2_config = {};
 	int ret;
-- 
2.25.1

