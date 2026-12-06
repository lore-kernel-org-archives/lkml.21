Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525113;
	b=NfQH0AIO7DFBPt6EtRPa7M/a/iUljdpCEQ0ZsTmYXQ86y1XC0MEy7eegr+ezjnkdlApl
	 C0CWfCBrVRAmUIlJjYGhHwccgzV+/6vXoIV/CTb+Wvq3ooOGIBMzaIaDuvnNV1uZQ1M4q
	 G4tm92k5IV5sSaw1C1FRXpbYie5sWvr55DOrcg849ZP9fDXFQ9K2hZO0qA8bV6qO+CPwU
	 /EScDPGce1ZanjAcHx/VR60HoXOwYd1N+DmUB0S9UZjeobNZpzjrutjiU7E6QytJUV+v1
	 IMhpt/dMCwI1JRXvoliAgxVOlw5mI2KBnTKzzY+Yc1nxt7XKScvWUOox2ibDyTL4rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
	b=t+dujm0TmqZHZ1UizuOi5snJ1MGpINOOy/McaUX8sotMC2cSlrFVnWeikq3Ww6JQgdAG
	 k/CyhDLVwi9Oyq66CdPsfitK7XC/H+TnF5vkj1wJl9qo2wwwWM0aYnE/HFykmAUYf34rQ
	 C8uOpWm8h606JBk9MrxjSDSW9kmLghqdLrkpS0s7SUprsEV4Oly+1l/EvBQqvqdbEdkcX
	 5EiXxMShHRDronApXWErA6/SRz/YaoL1t2rn2ovV5J2tdC34egpvzMwKI6Xxl4IqBOL4w
	 Wd6Zy1V0K9enKQUS8t4Fm1KxuwCdeE/LoylOsuO1cuLdqbZraHS0MhCUiQmSGHkKQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NmSemUu/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D3E606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D3E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmSemUu/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso3628288eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525112; x=1797129912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
        b=NmSemUu/V6Q+bDUQrfdw470mgT/Led/kDQ1Z/XJfTluPm3+RK/Fz2mO9z+nIJWiJJG
         8G2m66gMGSEFQfwj4pVYe85wwZPjiYeUz8/fZy0a4wLwGvHODRgQ5pwzlCxajDkaounm
         n4QxylW/5ZHQ26SpKFgRym2MfljX/jdg30JGL7i+eDbBHvzTTHfgP6N45M1+j+XVajDZ
         iSW3IuSgNHk2wFl8xClp4voM7xqQWeGdA0ccuudJnkg1nxk3k/64NAYlOdnEc/MQW3yi
         ZTat0WM2RV0WPvS3v/yetqIw4ltJv5sz8qyH+HhpyHHQ/+GawqL7/aIw2YDsjSVBRtsI
         ygZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525112; x=1797129912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
        b=yY6NWeZdXPzczsiEH2YQqwo8Ph6XneFxH9sFZ/4GJYkashM7l7tqybG0OKlIyI3wDj
         9J2j1411RHxovhPD/lAye0Azka4jUsVrw6gDWBf+6kmY9kjdKHry/0UqQl9ffJUrQvXP
         wbctIy9NcA0W0f2BCYBxmituTlutz4FaKIb5BD6SKgoi2FuFW6VhaXEmqR/8w/pt96s+
         AheYj6nj4/0UfKxUF7txTu9asevjU2kmWymcB5p12cxNaxipArZqW0XZzHxgLjTedOHK
         3J8SvnQm3/DqELnz/oqiQvK2+cADNWNzQmb+zOvYTrOWpRGiOZAU1siPqVuSXvQQyuuU
         52Yw==
X-Forwarded-Encrypted: i=1; AL+hErGFNpDAsw2qqdihEpXY3ax15DcCgRDLtkN0pvk+vBSlHTUNZoP9n9wsG/jyYT8xIX5j/xGS8tz9c3mIgoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE164eQ3OeNCwPL+jftis1BTA2X56yAgcBXq4uReGFoIfVx5uF9
	59JIt9U87HX489m0Vsxv1LGdl5rBLhBIPKXfS+b9Tl3StoJSMKWrsV++
X-Gm-Gg: AZFdTZdLpJbqdt2FQ2/EoAdZ9Ckp9UoQgAqibKoC+h8MnczNNWdaMPqvstQowPQlPF2
	mxtcV/f5MakzAOhxUYI5aaQ7IgIgHa7aKmu9UvZGvUbyjr5RVRFcpVNrIVW5ol2iy9avPlSE78p
	d1o/lp+cHDQaDRMX8nJhZNc7C6p/KTQWSoaGCKVupNldPhpoK4zqPpxghhljM1giY0SBVa4atRh
	yPNnl+5YNdD6RFLwNzYc3DM8zCDEsG9GKuVN9kdIwYARRo9V5hFn+UY47oNKhM0MniIQK1/goBu
	+1dotianj097sB9nCMcotWTnLA9HP7qCBjo1GxLamceBgHIIHqEfixQDrfJyem+gH7G1RaAcnxW
	x64F2sZ8mC4TZCsuD6b9u3nT6j1MbevMrgisDv+qgChYihVikwMU0C/bqkQQ/eRpiwJJRb5nz0A
	+G3mVbJwuv1SYMWsteFFpQ6UvO+8v2pYrDQ91/6rY5/kCc5+UsjT8tFPTdEZPvd+nsx5i2SDere
	SbfIcRvdalRRbebPNTD4JB+ldb62e30vrt+eDQI3OAC7VGW1Ll8uLcDQrgHMxMG5A2xpn1UN1n5
	eoQCftS7zdKaFny0jhz8+svCulhTKmY2G9Y1YX+15dI6t6jPnijoXjsOcJpZLnweeZMG2OpaegP
	4WavxJKlEUuy4YF4/hcY5FBkHRW9UbGZCkm2aPnP0oVkTXXxyK4i6xxWyE/+a/NZBQMEjNL2hNc
	5exw==
X-Received: by 2002:a05:7301:188b:b0:387:4814:2c64 with SMTP id 5a478bee46e88-387521c3639mr6851738eec.24.1796525112221;
        Sat, 05 Dec 2026 18:45:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] usb: apple-mfi-fastcharge: Use POWER_SUPPLY_TYPE_USB instead of BATTERY
Date: Sat,  5 Dec 2026 18:44:48 -0800
Message-ID: <646eafedd084ed43b2ccc078d9881b52c7121342.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

This device is a charging control interface, not a battery. Using
POWER_SUPPLY_TYPE_BATTERY would confuse userspace.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 9ec4bac60395..63ceec5c2c3f 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -178,7 +178,7 @@ static int mfi_fc_probe(struct usb_device *udev)
 	if (!battery_desc->name)
 		return -ENOMEM;
 
-	battery_desc->type = POWER_SUPPLY_TYPE_BATTERY;
+	battery_desc->type = POWER_SUPPLY_TYPE_USB;
 	battery_desc->properties = apple_mfi_fc_properties;
 	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
 	battery_desc->get_property = apple_mfi_fc_get_property;
-- 
2.56.1

