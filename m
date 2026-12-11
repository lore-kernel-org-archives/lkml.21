Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958005;
	b=EDcfVRdKWzE9ob7HjVS3U0BvuC4VHfUMnyWYY33fcHnuAqKhJBPmr183lm2FrC9t+ti/
	 Wemab81rA5Hw5CUiWLxcJHydwAWqQbepUyUiIzk0MowtGMJMHI/ri1ZcqqGBC7ueAXkDp
	 hLaO2QNibiHU2prWmDK+SaWBvMH9IK/v5oaWBCDSCfnXX8Bp6Hr0jOPd/Yib+k6rHH2t1
	 rKnqug5am4DsdkZVr4zLIpQZypnOkPAh/sD3/sPdR9GNyOLly7V9ME8LfF9casrGLAl4Y
	 unNs6zFpQi7NgxB8KIzsRplRYf+5OIhw1Ax5JDA8f/74ChAkgP86U6zlKH2BXo1BiBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
	b=hRmH+AqRjenmuz7RicqaFgVLjgOj+POVervI2ALaKvZ9W8pL01s6rNDVrmtu3qflLnz6
	 suKcxdpziq8t2fIA2UEsVR0szRS0sXzfdA8R+aOjA9QlA0CpFnwHsJmsvsYEzSb2oQ+Vk
	 X1JAVtOF9nqbTui+RmjF+AzZwEomidtOLIqfxNsN/qbydIMRChaV4N5sTydzwCf3av6oG
	 BXvTaOoG6JuSDeUiY+wAr4JzPFj4M5p9NhCdXQddAC/5I1cDqXOLcNJKMw79gMv8KXKPT
	 fVgI+7iQrNaJ6Cp/QfA/mtElSP8dmPZHJbBPWsYW5g3DJSWW41gGV6TMBAl2OSonUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5zqkOFc;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81BE60A6F5F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81BE60A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5zqkOFc
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50344a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958003; x=1797562803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
        b=l5zqkOFcNXuU2/Yj5LyYI7lK1iBydopVPfhgJ8U0LrOLNc9GtA2b7iyil0mqV4Knkd
         RiAblS+4umevooCVRhDjO/PVDdM4Vss781Zo9X3OM9yF4hwAYtIuUeKfCfPj7dh5Qefz
         Mg4s5UiNbBghEMFmTWU8bYRUg8heCxmgWwFe6d0DPiIz7qYBhlKi/ToAVnVmeqej6rRY
         6KRrBvUTki0P/uwxRQv4CHD6gHfNYtAMvGs3Ur1HcvxAenV9tQctD+g1E+pKcY3h6RgK
         rsRHLWbH4feMulc2jZU2hMf2kaf67xJmgZHcY5ef7nG97lerrxZcTj7NLPu6uaRaS9+v
         w3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958003; x=1797562803;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rs/HYdym0gy7uZQtc3CLi9R6zareHjCOfulRpsMRrKI=;
        b=hiyVQrpHKKW79Htal7qhXe0/PxOotpsCLDk21CaexfqdtOvVUzLjBC7pmk/UzfZm/g
         9DPUpi9Xb8P0yR9fCvr4y8Jxe5KF6scbAexknNj3pgp/ZPpvAloVfGIOAMd+/4B+N8jE
         pngjz8kLdw5qZgzHbZb4slzwLX164aMXsJdPF77hxEJGbQIZXux9Wx8/2uYhBWyjI2xs
         xAGbPxBHcHv83CsoBicDt2WxXh/HhRIyOa8zmwirruwrCFebXE8feMpqqpm9Gabc8ncZ
         MCVJvQI6r2aEgOs3/0EwzNAko86rpJB4MSHcYqnBLKTbk3i4ImMsmDKPbLePt8tcvbM/
         NyQA==
X-Forwarded-Encrypted: i=1; AL+hErHteQIzthmMWklCMvvP2qu/1nIseXXVDscYp1xxbnNeFhLhjB3gtHu9GwXdZnQ50QbmmIWSiMXW1KGon70=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuzQz+ckCL7kyOjqq5voa381hFa1tvIon2DSdD1lpZaoJ+XAbF
	F5Mxar33JVMQhSWCWguqJX29G6rk+zTdw/wT2Whv4sQHEdhNTSSl2n+q
X-Gm-Gg: AZFdTZdrG297Ks2ePNyzAaFNetrnj9QChbFXrzN2zOf4WVhITktSWuQlkPqkPgs9ab1
	SP2++mTRgSCJGu2+QjUkQRWn4vgy3YVaVRXOCRH9onUlHJmI0ac0mJbb2pu3iw1hLMLH4k2dt+c
	adaOxa2lwedXe8+tcSIBv/HpI4fwmh2Caall6PHrBOmIS0Fv8wsVa3LgedgxXxtJ8ARqTbiRX7+
	WiWeShVOabnxNS+CBQPhHXWipUBlw2McFNIxsbig4XUL4Oe6eFlabKRl7ioOzU/kn9UMJaqTRQs
	idqFpmOSJgPeIP/A5rPeNVxCSP0Z2Xibz1S8n/YmNSiRkbME5NusQLUoTVjr5jUNlsThvC2Vzzc
	akEX47QLzHCgR/TJgsO//Ln85M0ZE0CK/yrRLOurS+ohOS7g4kvXQXosEihW4LHYxxL25JsHwqw
	bB8PxiasQ31dHIH1B6+z64Ynmf7FdFGXFm/ap1hOpsgmgIgzN+hmOmbuhNskCbm83OSCx8rw+an
	QFxnsrpodUlZqPxjNbW63r8kdLkKbMrrjWcEfnp+1WhhLBthz5ifRAjngFfrVTReyl5jXY8t1Pu
	6we1g0HzknmUTEatMX1imZ2fctJuETZgHYRrmno91BhlEdZzwKx8WKiHy/PgYpJpWvsnCjocXQ0
	N+Aiidq8=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr66035366b.0.1796958003159;
        Thu, 10 Dec 2026 19:00:03 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:02 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 33/44] HID: pidff: Factor out request_effect_upload status check
Date: Fri, 11 Dec 2026 03:59:06 +0100
Message-ID: <20261211025917.2662277-34-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Move it to a separate pidff_request_block_load. This logically
separates effect upload request and checking it's status.

No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 72 +++++++++++++++++++++-------------
 1 file changed, 44 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 0e892d4426a3..1cb21bb3d7ff 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -945,51 +945,67 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
 		 pidff_get_safe(psm, 0));
 }
 
+/*
+ * Request BLOCK_LOAD and return status.
+
+ * Returns 0 if device reported success, -ENOSPC if the device
+ * reported memory is full.
+ *
+ * Returns -EIO for unknown response.
+ */
+static int pidff_request_block_load(struct pidff_device *pidff)
+{
+	struct pidff_usage *bl = pidff->block_load;
+	s32 status;
+
+	pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+	status = pidff_get(&pidff->block_load_status);
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
+		hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
+			pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
+		return 0;
+	}
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
+		hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
+			pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
+		return -ENOSPC;
+	}
+
+	if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
+		hid_dbg(pidff->hid, "device error during effect creation\n");
+		return -EREMOTEIO;
+	}
+
+	return -EIO;
+}
+
 /*
  * Send a request for effect upload to the device
+ * Returns status from pidff_request_block_load()
  *
- * Reset and enable actuators if no effects were present on the device
- *
- * Returns 0 if device reported success, -ENOSPC if the device reported memory
- * is full. Upon unknown response the function will retry for
- * PIDFF_BLOCK_LOAD_RETRIES times. If still unsuccessful -EIO is returned.
+ * Upon unknown response the function will retry for PIDFF_BLOCK_LOAD_RETRIES
+ * times. If still unsuccessful -EIO is returned.
  */
 static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 {
-	struct pidff_usage *bl = pidff->block_load;
-	s32 status = 0;
-
 	pidff_set(&pidff->create_new_effect_type, efnum);
 	pidff_hw_set(pidff, PID_CREATE_NEW_EFFECT, false);
 	hid_dbg(pidff->hid, "create_new_effect sent, type: %d\n", efnum);
 
-	pidff_set(&bl[PID_EFFECT_BLOCK_INDEX], 0);
+	pidff_set(&pidff->block_load[PID_EFFECT_BLOCK_INDEX], 0);
 	pidff_set(&pidff->block_load_status, 0);
 	hid_hw_wait(pidff->hid);
 
 	for (int i = 0; i < PIDFF_BLOCK_LOAD_RETRIES; i++) {
-		hid_dbg(pidff->hid, "pid_block_load requested %d/%u\n", i + 1,
+		hid_dbg(pidff->hid, "pid_block_load request: %d/%u\n", i + 1,
 			PIDFF_BLOCK_LOAD_RETRIES);
 
-		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
-		status = pidff_get(&pidff->block_load_status);
+		s32 status = pidff_request_block_load(pidff);
 
-		if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
-			hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
-				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
-			return 0;
-		}
-
-		if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
-			hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
-				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
-			return -ENOSPC;
-		}
-
-		if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
-			hid_dbg(pidff->hid, "device error during effect creation\n");
-			return -EREMOTEIO;
-		}
+		if (status != -EIO)
+			return status;
 	}
 
 	hid_err(pidff->hid, "pid_block_load failed %u times\n", PIDFF_BLOCK_LOAD_RETRIES);
-- 
2.56.1

