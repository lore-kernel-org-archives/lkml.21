Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272541;
	b=TYw57uFkbFCr5hqtxnrdYNkV2gsU9VxQGuKzmMJdhWRN6wupqztTiJ7s5ooRFw2dYxVJ
	 Z3bn0m+reBEs72Lo9yHpIvXEUw/yk5H9IjIB4FJFSBk0tzzyqwqKE0eUYevfbXzobZTs4
	 qZp/zbs68pPspinaY2fa+yqM3YjppGl3Rs/He9+2/YFHRuMUUXu9LqENas/6ZAWrNo7Es
	 hYnGt5Hv9sz8yIln3FZQHVi1XQca76z5AzPYhUs8nyYqaw3u2k+Ie8+ZviZbjMntJAa0Y
	 UK/VrCWcso+FYRDy4FvP6NO7kWlQjScFgxpcnKCz5nJNK8FHALoWvZVRTOwwQKOl4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
	b=5CCq9NJQ4A7i7sEImQWer1/Jvbg8FowfoSAZwckSdUVUWhrG4K8jkMMpnZfo3eRFDm9H
	 7LZIHOcrsh2lJSw7NbwPboPn3pPgb1LRTXiyL2eAqORu4yjuPhTAjHj6nhrf6RrPa4FZT
	 BtQYKNIvQAEAPtldJVkTkGo3dq0FzBYsNOeLw+X+9CJ2Z/PYSDSciyJngO3R3PrthgnCm
	 U1vtdlK2vodSC5mneDRSXON9WvdKNIfwKV7w9/yBgMATK/FnFrKnaxLz+KwyLzHadwRjz
	 rWMXqTMCeyEnvncw3nZLAb3RoA152jnouhFnKmEJgVks4ikJ+su1QpRM0/m6DbvD2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3KYySKw;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD07606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD07606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3KYySKw
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db1f6f50eso3362224d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272540; x=1797877340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
        b=o3KYySKw4x88GK2cLXhRP4ist3uOsY9boeSchq0WSSa77JpxIc/gEtzZn2zCD39epb
         +kxKriTzg26ifPhwRbNRxWGQzPfFvTA4EKT4z4zgY9OGMhBbcmcSQA99wRB9SDchy+i5
         JKHvjFYGW7DFuRUVe9NY0+BM/hFnEDtqPCuBWOUbycwLm45J73tdy1/VCI0Ex6lXZh6J
         57VOi/KoYPXaxJdMHnRRlbRdkrmDLZL+eXB1j7+TYFj3E2p9vYJwHPKdK96C1HZSSpDf
         LkHAcx701WUCBLxbcbOCnkVk+8gPlDD+xG44XNE+/ueIuMGi+1s5SJ+WyTe6o3ZV4Nd9
         Mfyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272540; x=1797877340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
        b=gKJvugL0iHkRpIcWY+L8imIh4FFafQrAe4Z2HLJE/OJDKeFwTWKaEh2XFnatpXGRJt
         iGpPM6uYTeomkOn/VrkQ3Jf/yTnIHDRdx8DKLiypgEtvJdzCubxDX01FqCkf366qlaE/
         yFDuBqN7N7OpbmErNK6VTw+SyKOetqubmN+qwSSCDW2n0NZyKBaNSjwI/PfTW4zsuma9
         7tPXSV72W07idzYAGjea6i4kADd6nTk4CevgY3e00J2n8BZbkul2uthV2L+4071iBrF+
         vVwIzIMHh8kLcFgOUpIu4ZHyOWc3Rcw8Vu6Zj9o1pTcGVZjN8vZuC8r8LPJMeP4SkPnu
         EfFg==
X-Forwarded-Encrypted: i=1; AL+hErG43Ur67Sv2uGOItP4pfCcNtBCO9igqLl4nJZhPZI3ZBld8BaVyA1UfvC6C8ZCDvexg27b448VXI1LCkIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmnrV/WdwOIR2PWYaf4MnuyRj8zWJL2yXYSJFMZV/k+h6goUha
	UCfHgfNDwiux3hjrPhqabL0WRzkWs9+LWkuHJ9UsD33UEAmoD3/EOq4t
X-Gm-Gg: AZFdTZdX7B1fPACO7ZuXQiVo8zrNf3UH1U5u3jrj8X+YPSZpXTQkxvNDKtMxCb7oBks
	fkiAPMKTlydwTSRjUeYgBhKcMQa0RgRcxPDahXVx3hZr3CxiGXcqs9rLABQUHzapE/mkXLE5Uxx
	Tt1sP1U1/hOfb9idPFJYChArDYrpm0BPokiMOzItUhjpQlYbzA7HWr/FH7CFbZhYlT4I0ZdtN3n
	WNdXdtqt87PgEC13bWmqX2MSlzraUaQQZvNdrzzzQ7+zP4CKYWA1HucUzeUD2YOCbMbCS0JzMXK
	uKt41xVSkkBkEOV5Fu2Pjg+iFkpQ9bH2LMpSGsjpYplwywkEutWd7+zOFmcgTzIr2PHyuY836ZD
	46ZwAu+8KFNn9qJf41d4jvQ/cdVNUHOvvLF48stOxR1OqG/ziNp9ceh2SWb9vEceL77L/Flfsgt
	GXXS7oG1ejUW9NWmrZjikfeSEEcaP6Q8Put+pfXSpqvQqkr/DIXuHZO+jK5d2T2Vt9JKNuvbR0+
	go+4/7cRzNNC6yodJi/85sG/u9e8XHT3bVBfE2tvmfiqLYPrxRHgasrWY4Dsxd7dVS2JPcvm+ep
	vJf6EtfuP7LcTichGfIWjHy3030DJFnqs1K3c5JKVC5H/12c0v5yM6DXuQZGka7Tk0vih/0Ollk
	1umrIaUgsemUx2WIRvgD1JvFzg+OOK5XnU/qRX2pagPNBzKApQ5pKCr6PpaGpnQ==
X-Received: by 2002:a53:ac98:0:b0:680:4dff:f4c1 with SMTP id 956f58d0204a3-68067e506fdmr3308673d50.75.1797272539929;
        Mon, 14 Dec 2026 10:22:19 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:19 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 11/13] ALSA: jockey3: Add power management
Date: Mon, 14 Dec 2026 14:20:57 -0400
Message-ID: <20261214182100.412414-12-fvdpol@gmail.com>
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

Add suspend, resume and reset_resume callbacks.

Suspend stops the URBs. Resume programs the rate again and restarts
them; reset_resume also repeats the initialization handshake first.
The URBs are restarted even if a step of that fails, so that the stall
check reports a device that did not come back.

The card is set to D3hot for the duration, as snd-usb-audio does, so
the ALSA core holds every PCM ioctl until the device is back.

SNDRV_PCM_INFO_RESUME is not set. The device loses stream
synchronization across a suspend, so userspace has to prepare the
stream again.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 110 ++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index e076fa6f62c8b..5a889c44f90f0 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -1545,6 +1545,10 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
  * SNDRV_PCM_INFO_BATCH: the hardware pointer only advances once per completed
  * bulk URB (a whole Ploytec frame group), never per sample, so userspace must
  * not assume a sample-accurate position.
+ *
+ * SNDRV_PCM_INFO_RESUME is deliberately absent: the device loses stream
+ * synchronization across a suspend, so the ALSA core should return -ESTRPIPE
+ * and have userspace re-prepare rather than issue TRIGGER_RESUME.
  */
 #define JOCKEY3_PCM_INFO	(SNDRV_PCM_INFO_MMAP |		\
 				 SNDRV_PCM_INFO_INTERLEAVED |	\
@@ -1782,6 +1786,7 @@ static int jockey3_pcm_trigger(struct snd_pcm_substream *substream, int cmd)
 			urb_stream->running = true;
 			break;
 		case SNDRV_PCM_TRIGGER_STOP:
+		case SNDRV_PCM_TRIGGER_SUSPEND:
 			urb_stream->running = false;
 			break;
 		default:
@@ -2649,6 +2654,108 @@ static void jockey3_disconnect(struct usb_interface *intf)
 	usb_set_intfdata(intf, NULL);
 }
 
+/*
+ * Bring the device back up after a suspend: the initialization handshake if
+ * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ *
+ * Stops at the first EP0 step that fails, since on a device that does not
+ * answer each one waits out a full control timeout. The URBs are started
+ * regardless: that also schedules jockey3_stall_work(), which reports a
+ * device that stayed silent. A device that did not come back at all is
+ * NOTATTACHED and on its way to jockey3_disconnect(), so it gets nothing.
+ *
+ * Return: the first error, or 0.
+ */
+static int jockey3_bring_up(struct jockey3_chip *chip, bool init)
+{
+	int ret = 0;
+	int err;
+
+	lockdep_assert_held(&chip->rate_mutex);
+
+	if (chip->dev->state == USB_STATE_NOTATTACHED)
+		return -ENODEV;
+
+	if (init)
+		ret = jockey3_initialize_ploytec(chip, NULL);
+
+	/* Unconditionally, as the vendor sequence does */
+	if (!ret)
+		ret = jockey3_set_rate(chip, chip->current_rate, true);
+
+	err = jockey3_start_urbs(chip);
+	return ret ?: err;
+}
+
+static int jockey3_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB suspend, stopping URBs\n");
+
+		/*
+		 * Holds every PCM ioctl from here on in the ALSA core's
+		 * snd_power_wait() until jockey3_restore_device() sets D0, so
+		 * none of them reaches the hardware while it is down. This
+		 * driver does no autosuspend, so every suspend here is a system
+		 * one.
+		 */
+		snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+
+		/* Notify ALSA core to transition state and unblock userspace */
+		snd_pcm_suspend_all(chip->pcm);
+
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
+	}
+	return 0;
+}
+
+static int jockey3_restore_device(struct jockey3_chip *chip, bool reset)
+{
+	int ret;
+
+	/*
+	 * The URBs are started even when a step fails. The USB core only logs
+	 * a failed resume and keeps the driver bound, and a ring that then
+	 * stays silent is what jockey3_stall_work() reports. The first error
+	 * is still returned.
+	 */
+	scoped_guard(mutex, &chip->rate_mutex)
+		ret = jockey3_bring_up(chip, reset);
+
+	/*
+	 * Releases the PCM ioctls jockey3_suspend() held, once the ring is
+	 * back. Whatever the bring-up returned: left in D3hot, every PCM ioctl
+	 * on the card would block until it is unplugged.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return ret;
+}
+
+static int jockey3_resume(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB resume, restoring device\n");
+		return jockey3_restore_device(chip, false);
+	}
+	return 0;
+}
+
+static int jockey3_reset_resume(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB reset resume, restoring device\n");
+		return jockey3_restore_device(chip, true);
+	}
+	return 0;
+}
+
 static const struct usb_device_id jockey3_ids[] = {
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_ME_PID), .driver_info = JOCKEY3_ME },
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_REMIX_PID), .driver_info = JOCKEY3_REMIX },
@@ -2675,6 +2782,9 @@ static struct usb_driver jockey3_driver = {
 	.soft_unbind = 1,
 	.probe = jockey3_probe,
 	.disconnect = jockey3_disconnect,
+	.suspend = jockey3_suspend,
+	.resume = jockey3_resume,
+	.reset_resume = jockey3_reset_resume,
 	.id_table = jockey3_ids
 };
 
-- 
2.47.3

