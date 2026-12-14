Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272544;
	b=3HHKLwQLcJxiSw607VfyIyTTemQ3tF783C5fxyML9pFlay7CVyRdpuZ//B8BxNMH0/PH
	 Yy0UFAKlsRnblX4MBfwJOez/+3mZoyHRT0A4DJJwN8Oub8pVWG7M72LX8sXFZKd5K+new
	 p6jX5PI4bjY/A5ZP13uKdZ+I55Wzj2FMqtu8QNrwbqiqmjfpr7IGatVUZXgdM9JXAat9L
	 FpVhj0YCgLkJG/ZltiI+HKgHDK1ikWofsZ/44dBIucv3ROrJ/FD2/4y7pLwePtfhP4mt3
	 z/gPMtSkQ8/Ozyh/g1oi08+n/glKTvaemchtE8ZcrzaWjVU5d7cv0VNJoCLEUQEyFnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
	b=ciFCPXlUPGuhr2BkE8XOnlwe89dt7QkeViaeA99OuTxfK8HF8iXdPDD2WyCP9Xp43Req
	 0FCbLhKFLLzz7cgAoMd/0+CgKCMv7FyRlAQENgGglMRySs6kk73bk2QKk6fbbV6OlAScv
	 FE17saqupJkeGJxK04RlF85S3oIdDje59o6ulo2TYz8FG40hAVYdnpo6w4z/IJnn5NGJm
	 MZSGljhsJOa2SXsehO9qu5C+eIbxZdssQGXKxv3uBHa/1pDgkxtEVMPAtY6sSlO8pvCCq
	 rZ8LRVdvoTOvApVbDwXBzPvOYmO1GI+M6pn36zWhbBxSam1rwXWEhTGV/+4FpTuwT9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="frq/yFST";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AB6606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AB6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frq/yFST
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-68048ac7992so3450655d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272543; x=1797877343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
        b=frq/yFST0qOFcZGpgnxAKKoVEvy8Cjl3TzRa0BneObZYzBmyvAhvSUfNKZ3Wc/Ygl+
         FrHtlBEuzd91wD/XW2kJZ2yLuOeaBh5YuhCKTQjYguxONX62fNL7IS7aTGEkOjYAwQWS
         ArBIwj5RTSkvXbbNShVQ/M02yeER23lzrftk9DQ3CNhGWJAraaX1DHZKUAGKl/0ldVae
         Mi4YfRx9vptpimZHCrsTW0PJaadWSajefSqRBhH2svp0jCJkwWf16ohhyB2sG+YWl8gh
         NGP75j0TqQu5fGJ6O6PJbS2BTfvqYmsLV4FEtlOUlqvH5Y8m89GMUaI4D/Y7GzTuA007
         gYcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272543; x=1797877343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
        b=Fz+L2p3BbYCfjjMyCq+IUWQ+VHMZ6RYnsLLg2q7dFfqizkzP1aTJGkqz2iGO5SoE91
         rUdd1fkUnzLMx0cs0+UXLbKwnLZhpPb3mXBvHHGf40b/fn0/gZoqc5RgkCN4Y5G81rbh
         PswCcf5HsHmOEjATBrpmfok2a4bUlmGUff0YNy4Zfe1qi/1UANL2CYRe3K5MRgVqQ05L
         q/116MLHGTJy2ECQaM1LKqa5rWUPn+feBykYZ8UbT5ONOd6K3ChiUY+oACoc9W1zkWbN
         FtinzxDYiR0hwTXXcdirQa3m/yk9csy5HxNz5L+TnBQ6mzyHIip9mquge+3E7fWOI865
         POag==
X-Forwarded-Encrypted: i=1; AL+hErHcz7fYs6fcfwALzuqYSlRrbcRS3H++fRaBkG/zF56C9LuD6LWM3eQYMszAHJzICqna9GZhSVEm7BcQyeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOi/vD+MgKuX+p9J22URWleF2hnCq00k+lp/ITvWM7HXRzd1xZ
	71LQ2qxKljwDcW1qVe49a1KzjAjZ941A0bRXUaV2+kkXCPsonLVHV3Hp
X-Gm-Gg: AZFdTZeGdkWIsW6i5jYkoA6MGS89Efw0KO8LDY6UG3jdF48x6DWBx9OUcOdP5hnr4tF
	5ofNhBh7Z/bdcJ1IVveaZuvxpxO9QWNfOlCnTUQ1xllexTAou7Mvtes++raK5AV/GEGdEbI4ibM
	dVDCJ+WIPjGp3aQyUf5AoMthDHzqEaYcR1Wmof5zIanlE8z0U/egySOaX3TWi2d3qQR39j67qx0
	DNwxHKsuyf8iZmz4Sf61DUCGRSRVQHc7Xf6Gc5EX9DK+9iBQ6fHY9/S9MycAhcIs7C3mpc/to4+
	RqU+YIoNGVI1r/Br/p+N0HkZ9Pzz451j8ttQQZpe5ttyZSnUkb4261ueCF9rTEW1CmbK8dVMRZ1
	PTpEW0E9rEcDG4madCKceiN0DXC49yhyfG5oguCrWKecj75kpw7LVWiCeJIk2moaUl0yr+7o5rr
	YIx7dIiyn7MxVUS12Iz5AtnQGC+Nx7ITOyCtBzTjIOd7taBXHsKLYr2oSOpRvunZNNLMi4KmMx+
	i6GzPDsV4Aaom0rC7xmbyPI6ORzoXSTscGPiqYQc7f+UUe42w0uYsXyMiWCUi6zOt+W20PJ4Dm/
	tKwnaKemYFmfDtiPkiWE/PkYRJIy1FaVA0Zo+W8MhrJ+UWlFQek3GDAV/9IoMKNJQU1p3SZsqfP
	uaTbsBFsJY+c9+hFp9evEcyCBCziyvPrhweipwRsJ/OAqlNMtEzhQCaW2tXtYUw==
X-Received: by 2002:a05:690e:d82:b0:67d:b7ed:26c3 with SMTP id 956f58d0204a3-68067cc7c0bmr3261513d50.1.1797272542901;
        Mon, 14 Dec 2026 10:22:22 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:22 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 12/13] ALSA: jockey3: Keep the card across a device reset
Date: Mon, 14 Dec 2026 14:20:58 -0400
Message-ID: <20261214182100.412414-13-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214182100.412414-1-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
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

Add pre_reset and post_reset callbacks, so that the USB core keeps the
driver bound when something resets the device. Without them it unbinds
and probes again, and the card goes away under the applications that
have it open. The driver does not reset the device itself; this is for
a reset started from outside, such as usbfs USBDEVFS_RESET.

pre_reset reports an xrun on the running streams and stops the URBs.
post_reset brings the device up as reset_resume does: the
initialization handshake, the rate, then the URBs. A failure there is
logged and the driver stays bound.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 50 +++++++++++++++++++++++++++++++++++--
 1 file changed, 48 insertions(+), 2 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 5a889c44f90f0..6fa7e73a0c9ac 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -2655,8 +2655,8 @@ static void jockey3_disconnect(struct usb_interface *intf)
 }
 
 /*
- * Bring the device back up after a suspend: the initialization handshake if
- * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ * Bring the device back up after a suspend or a reset: the initialization
+ * handshake if @init, then the rate, then the URBs. Caller holds rate_mutex.
  *
  * Stops at the first EP0 step that fails, since on a device that does not
  * answer each one waits out a full control timeout. The URBs are started
@@ -2756,6 +2756,50 @@ static int jockey3_reset_resume(struct usb_interface *intf)
 	return 0;
 }
 
+/*
+ * A reset of the device, which this driver never starts itself: usbfs
+ * USBDEVFS_RESET, say, or another driver on the same device. With these two
+ * callbacks the USB core keeps the driver bound across it; without them it
+ * would unbind and probe again, and the card would go away under its users.
+ *
+ * rate_mutex is taken and released within each callback rather than held
+ * across the reset. The USB core calls post_reset() only for an interface
+ * that is still bound, so a lock handed over from pre_reset() could be left
+ * held for good. In between, the resetting thread holds the USB device lock,
+ * which keeps jockey3_pcm_hw_params() off the hardware.
+ */
+static int jockey3_pre_reset(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		/* Running streams lose their place; tell them before the gap */
+		jockey3_report_xrun(&chip->playback);
+		jockey3_report_xrun(&chip->capture);
+
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
+	}
+	return 0;
+}
+
+static int jockey3_post_reset(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+	int ret;
+
+	if (chip && intf == chip->intf0) {
+		scoped_guard(mutex, &chip->rate_mutex)
+			ret = jockey3_bring_up(chip, true);
+		if (ret && !jockey3_err_device_gone(ret))
+			dev_err(&intf->dev, "Could not bring the device up after a reset: %d\n",
+				ret);
+	}
+
+	/* Never non-zero: that would have the USB core rebind the interface */
+	return 0;
+}
+
 static const struct usb_device_id jockey3_ids[] = {
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_ME_PID), .driver_info = JOCKEY3_ME },
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_REMIX_PID), .driver_info = JOCKEY3_REMIX },
@@ -2782,6 +2826,8 @@ static struct usb_driver jockey3_driver = {
 	.soft_unbind = 1,
 	.probe = jockey3_probe,
 	.disconnect = jockey3_disconnect,
+	.pre_reset = jockey3_pre_reset,
+	.post_reset = jockey3_post_reset,
 	.suspend = jockey3_suspend,
 	.resume = jockey3_resume,
 	.reset_resume = jockey3_reset_resume,
-- 
2.47.3

