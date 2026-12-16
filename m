Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390803;
	b=EWysL6/HPRh1hGFQjmBj2e45ymmBes+N5HIepSo+o12LXtxwsOCQnneZsjJYGJUzd6hU
	 xMKXmwNs6q6gZflUT0TAEXwNBZfHwVUcC/C+nrpdTmvwCklZH0V8tUV32vKYSRZNAlPIZ
	 JaLAfYZEale7lk71b7vMBORq1YoYUKjbWSjqC74q8DWmJ0gEMQnWBzFyRyuXFK2KDLRUE
	 GqBVJ7QjZyu1Q/1f90j5/VxNRntJP4TEGpIfMuocTPsOFIvOquikklTXPSMQ9ackT30EV
	 WHs3nVM3N3cprQqXBbR1Wd3wrFVwnDAyFw6UHIlDXl6A/WWi7AEQaRVbbk+aBjOjbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
	b=aeNpxmS13oYzqFLxJsVFV2ZczPX0xPrSB3qIUYUuU6TJN48yiOBmiZTj2VnOYa3dIw7k
	 GrfgxMJJUK6Zh+RXM4KZ3jVN9vFEoakk/CTbEr4XLooeI45qvcts0mcIXeN9Uqm9bh+At
	 PTxTzWozJSTEjmPnWVr1jW/k1k/Ro+oyiSCj+C6/Jo51pNjCRkDYG+KiNIK/SZ6li48SH
	 zrJhyMGGexTQFqoZamndbhfvdftRCKZHE44aAaozHfeL46v288Rk6hIhjarAyToXX+5nG
	 QLOzZZlWbZ5j9EowwfDPgxLo53jHLljh8KzlDzKZ7sbYxipv9oSPt08WZxhDZxDmJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysrg4vEW;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1385606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1385606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysrg4vEW
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2fcc300so16589837b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390800; x=1797995600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
        b=ysrg4vEWnkXI17v/AgBNdw1c68LuGupH9QtOJKG0M7JFlHr49hY9SYPjs3fP25eoTZ
         +HCjb66tFD9PztkiQzg/j/KxSXQhMwmSMx7dmkUtDyl7hGSRjp2ptLQmkalOWKfXPrNE
         QMdDDKtzFcEMl0zKeT9c/z+tK5XE4C13xKTo6mtufc13TjhHEY7sbYnLPhTqI89yMIg1
         pP+i9dH3bK6ilcLPCkossWeuuVZGRjsi8ll6qAY4a2RBJOgRKWSkIVwBJemmKfA0J62c
         1emOjRrq9akcVCPTaY4IcM3njE15fk9ymWzgbgWqsP3Hb1IZEc+O9RYZ+VNdsXVj/R8y
         2Y/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390800; x=1797995600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
        b=HZcUclYKaM+1ycoq9lubfein66Pc+fso0lWdLbQgpm/hY+DD70T879vpGhIZ4gsdQ6
         iF7elvwExXjknpigASx8thOQ8bLwx6+Y2bFcrB85U8CzxUtXtivCaqGeY496EcELuZTu
         67ImLMwZIE2uheDpbSa9bQpmJkdYMpZDtI9rDhktCCqWLfawIrU3wi6506aXzZ5g/O+G
         TDBuLTUmhh2gCNObhdiGZNL2hV1W5gWRMGNqzJ9SyYP1kbPRri8L9hjG9jHt1saMxszi
         +JciCzeU0S6EitEdSgIl/eHgBDmlqNSZVpZrFi6mvriTQRVICPXS+UMVleU+JeTPKDeh
         TAHg==
X-Forwarded-Encrypted: i=1; AL+hErHVk3Yjho4epcpYgqRQEAfgm1Ir/6eAEDcuOdnxzUYXuFkOfW2Rwzgg5S/jEhvdr+0pLiwFrBLcwg50MBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf01NtPUupodlxjbwHbAWJ8SI3vbV4H/IPVWE5+ULD1PaWYvFn
	mELfPzTaFesfZhspLTSADFyLZ6yl1U0Vvktol/6UBKVRKaPOyCGYE6dK
X-Gm-Gg: AZFdTZeultxNoTi9LOBqXGxifIMt+e9VWkXPVSa9/F1/1wTrgQQyRtmjqRPOoRjWfWe
	VNfOOE5uf7IR1hAxwCdnXSiD66HJhTzhsS/TQ+zDsWdKkYVqy9o8FD7emWgzSm2JCPJ3ePp/QED
	WnqPvcYLNiS/9iiEJ7RjgGMRO4gYSc437c6Oookr8+7S3B96HHaYI0SlJJICsH53N3e587L+03K
	Zy71au2NMbvHBn+tkf/8WgmGGis5yKAbvKDzucmJo4SdD33nRaNAYLCQDqMP3h6032juYCsEAnb
	qDdJ6gdq2bqspsMCA7IJqsBz8evPGchapfESqfRCh/wdSOCmKHEVkvWCE1z7rIi3fnFuW/xzO2E
	js7KJmwUifGwfHAjOt21KW0GK17MjteJibA3PyWO1k6Qc4mVKS1+XGRhGN87ljjpgxYZyryhnNJ
	/vj1NP/oUyUvFMaqiyIJiynXJ6dM4Li+99ONI/W/v2l+iEKqv+8Qkte/IrJVqpu9kljPktmpcLO
	IF2ags4tKuGzvJ5L8wrleEZkrD9/ojLv0F2nBMZlz4p70SK9QPu5SRxVYhdyhMxR1H0ZyTxJedm
	c2XvVB7v1jlA0mk2K3BHJTWpJrB7/DDmlSIeDpslZypYU3kK6I7FNpw6adXpPO2hrbKrwhulvSQ
	YkSpJec0KKrd+RMxLwHquUjGz8QfrvTo16k7iANxtDwiTthtbpJ5sL78hh8ezE1JaxsjuKTNjaK
	8xVt6zaUE=
X-Received: by 2002:a05:690c:6f82:b0:8b7:a7d4:ab6d with SMTP id 00721157ae682-8b7bf2485b5mr2780537b3.19.1797390800469;
        Tue, 15 Dec 2026 19:13:20 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:19 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 12/13] ALSA: jockey3: Keep the card across a device reset
Date: Tue, 15 Dec 2026 23:12:13 -0400
Message-ID: <20261216031214.1454822-13-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216031214.1454822-1-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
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

pre_reset stops the URBs, then reports an xrun on the running streams.
post_reset brings the device up as reset_resume does: the
initialization handshake, the rate, then the URBs. A failure there is
logged and the driver stays bound.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 55 +++++++++++++++++++++++++++++++++++--
 1 file changed, 53 insertions(+), 2 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 3e18eb05c9069..6424f04fff6ad 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -2704,8 +2704,8 @@ static void jockey3_disconnect(struct usb_interface *intf)
 }
 
 /*
- * Bring the device back up after a suspend: the initialization handshake if
- * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ * Bring the device back up after a suspend or a reset: the initialization
+ * handshake if @init, then the rate, then the URBs. Caller holds rate_mutex.
  *
  * Stops at the first EP0 step that fails, since on a device that does not
  * answer each one waits out a full control timeout. The URBs are started
@@ -2814,6 +2814,55 @@ static int jockey3_reset_resume(struct usb_interface *intf)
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
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
+
+		/*
+		 * Running streams lost their place. Told only now: a stream
+		 * that restarted before the stop would lose its data as well,
+		 * without a second xrun. One that starts from here on gets the
+		 * ring post_reset() starts.
+		 */
+		jockey3_report_xrun(&chip->playback);
+		jockey3_report_xrun(&chip->capture);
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
@@ -2840,6 +2889,8 @@ static struct usb_driver jockey3_driver = {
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

