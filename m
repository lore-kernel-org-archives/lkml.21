Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837361;
	b=LpxSKS7k6AWvtznlFOt3IluxvRCnEn392YL2ap7IvZ/q57eao/59o0ZFNYYJTpytAUmq
	 pV/r+qOCl+cnlU66THvMttItlkcOfOw6HS2PcnOcpcdfL2zGsNiDs+ZWuVMdQuO3MZUi+
	 qyyIBuOVWT3adyIDAwuhAislC1bFnHy7mDRqWjsCVEM9Lzx+CqR0OoCDT3PxCD7uWU9A7
	 4V/pc4MXsp1mqxExYh7oz/wx5KJaWAx+YxgGDOo06WlrJAIF74obbnYQKTE5t9633Gtv2
	 Uh3zuYhIJdujpQ6JpSDdgfGte7BPiZQm9NQcxzvPEEjZI50rDvg19/5YWEvFwXwYjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837361;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P8n/jt/QFhNp2h4OEuKw69a4Py8+DuPNP0dLUc5aOoY=;
	b=clzx/sNo39Oo6RU050HEfA0pmuy9Pw5lHcC0DQvY4Mz+EuXkunqLKbExyi8c5ehKDEDA
	 5CmXtys6GqZqVU3O7zX3egKOwDeqNOdYMj6Xk9VkG7O2yRbWrIGNT0MhGbP4cbEjyzhHe
	 /HmWvmNMXyzirnR6+WjBq+QkmgzAdld0SgnxbMh1WWWFayai53MD9rU6uKQoK36kWgW2L
	 yAyQT2Ebwy2/A0fOZYYxxatxNJVq/klLbF5XM8tbvKPhlbummw9MO/oBA1S6p/2VP2hQ1
	 68CFs+FkL3MMuP1KeS0d9m54GScWM+2XtNiOH/jYNjmyhmJeeJQcHek8oGhFmSZ1esA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0080606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0080606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so857486f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837358; x=1797442158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P8n/jt/QFhNp2h4OEuKw69a4Py8+DuPNP0dLUc5aOoY=;
        b=kRCs7L06zsssWcoTrahBOVHvd/F4uHnqm6SHy7RfMHDE4yF58VCDvxMz0d0SEOJhYa
         qKC9zTXf87DWG5Vgkz6SuWSgRuhRSDA4Y4UOa0LcNTs8e/bHfUOboqE8TyX8bKF+pHQk
         ++VgseDusyzlp+QysUbrtj9RSAoTQUY/cW4O+dznRt0m6ra3U6ghx6Z61vO/7bki28nT
         ucRFcFCD2s6i4i+7jHYFMlOO49mhIWpzIU8845rDNCN0EglWoI7AO2newdLl2YcrPx47
         m9mXT+9vu70AHgU7JoWzAxbGjsJXMA4HPokHqKD1SsLR+NmFadKCF6vB9OSw4MBzi+cK
         GWig==
X-Forwarded-Encrypted: i=1; AL+hErEeE+K/OLr5CJF18z6V3mVwEUvlBd7hI3Me3m0ZOyA2yKWy/pZIpQsa0l2I2phl0jo15dgM5qozBQXvktI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR0Gtep2KvwiRzaV/L2YluRKBLO4aSPj91xl+71BJt5t7uIwNX
	oiYzaB/FsTQEAq3lM3fvqfSc3wPFBPlM4Hli1u78mdwrK8vpjTCgwEJg
X-Gm-Gg: AZFdTZePddEGtS70tExjj/rZdnD0v7skM5h11Faq722SobTUwpANEhXc7LM7hiPX+sa
	2NKAwbtprUQEFAZdRivaU+5H2GTQGGH1zwwdZUK6/7LlQJS3ZGNMEG4HVGMX5BYUqMl0QjdNI3w
	tvkHYb2hzjVp+Pp7Skvt/DItzGofQQmxT9moFFZGAOdoAa3e/g3ArQkjboiflS/5aA4tpCHWHeG
	01pgAzR5yDnE501QSbzuViHs9KrY4U69o1MYpD4yfxr6PkzWFJbHoOetxJzN7CYYnufZRpSk1mU
	Nb63lQCdV/SW/+5Wpv/+hesLEaWynjSuWLa/bGv9wWYNXulu6ItdJFSI7kCr9Eo3Vmm0wg7d7qQ
	2rE0k1Uj2PmQp0X2H8ArHG/rZ6fn5U41jObH+E0mitDCsllTJCC1HmGa1pfUHoFy638D4Jo2Nkl
	Feswe9oZAVROVAWle2Bhny3OD7BEpdZzmrjZuaqXWnqB7sEi2HKXts1EzWlzYODASllTDuQfClG
	qi85XSEqAVhw2M1wbY5p/zxdrosTrP15VvUgySUFW0dQLMhJ28rD44hSLnnrOEbKcOGKrDovctG
	82X0rIFu/1aQ1/Q7uV1hSXeU1pcvrMdCf6GdoRZFJlbgf8pKhRQTXM2Zfa4Ysu9VSV50tSVOJdk
	QCpSNgV/pqAFLC11cX0q7RoVByf76VnXE6BM+27KJ91bnBaaaxLsQ
X-Received: by 2002:a05:6000:4b1e:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4e04c02125emr6655752f8f.30.1796837358308;
        Wed, 09 Dec 2026 09:29:18 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm7545440f8f.59.2026.12.09.09.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v9 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Date: Wed,  9 Dec 2026 18:28:58 +0100
Message-ID: <20261209172901.61994-6-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172901.61994-1-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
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

The device loses its registers across a system suspend.  On suspend,
move the card to D3hot, let the PCM core suspend the substreams
(applications get -ESTRPIPE and restart), then kill the session's URBs
before cancelling the stream work their handlers queue.  On resume,
re-run the cold init, replay the cached mixer state and flags, and
move the card back to D0, also when the resume fails, so that control
and PCM calls return an error instead of waiting.  A resume that
follows a device reset goes through reset_resume instead of a re-probe,
so the cached state is replayed in place.

Autosuspend stays off: the driver does not set supports_autosuspend,
so the USB core keeps the device awake while the interface is bound.

Co-developed-by: David Fredman <davfre@gmail.com>
Signed-off-by: David Fredman <davfre@gmail.com>
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro.c | 96 ++++++++++++++++++++++++++---
 sound/usb/babyfacepro/babyfacepro.h |  4 +-
 2 files changed, 89 insertions(+), 11 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index a7c33ebb4..ccc8b6d53 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -3,7 +3,8 @@
  * RME Babyface Pro / Pro FS - proprietary-mode USB audio driver
  *
  * Core driver: USB vendor requests + cold init, interrupt-URB PCM
- * streaming, and the card lifecycle (probe/disconnect/module entry).
+ * streaming, the mixer-state replay after a resume, and
+ * the card lifecycle (probe/disconnect/PM/module entry).
  *
  * See babyfacepro.h for the shared device state and register map,
  * and babyfacepro-ctl.c for the ALSA control surface.
@@ -198,9 +199,9 @@ int bf_pitch_write(struct snd_usb_babyface *chip, int pitch)
 }
 
 /* The cold-start init (cap_coldplug.pcap), verbatim from the user-space
- * reference (protocol::streaming_init).  Run at probe, where the
- * device state is unknown; a session start does not need it (see
- * babyface_stream_start()).
+ * reference (protocol::streaming_init).  Run at probe and after resume,
+ * where the device state is unknown; a session start does not need it
+ * (see babyface_stream_start()).
  */
 int bf_cold_init(struct snd_usb_babyface *chip)
 {
@@ -267,8 +268,17 @@ int bf_cold_init(struct snd_usb_babyface *chip)
 	return 0;
 }
 
-/* Re-apply the whole cached mixer state to the device, whose registers
- * the cold init cleared.  Caller holds chip->mutex.
+/* Units probed since the module was loaded.
+ * The SELECT selection is not in the readback, and the values alsactl
+ * restores right after a probe are the ones of the last alsactl store.
+ * After a boot that is the last shutdown, the newest there is.  A later
+ * probe of the same unit (a usbfs claim released, an unbind, a replug)
+ * may follow SELECT presses made since, so bf_panel_select_put() needs
+ * to tell the two apart.
+ */
+/* Re-apply the whole cached mixer state after a resume (the device
+ * lost its registers across a system suspend - TotalMix does the same
+ * re-apply).  Caller holds chip->mutex.
  */
 int babyface_restore_state(struct snd_usb_babyface *chip)
 {
@@ -729,8 +739,9 @@ static int babyface_stream_start(struct snd_usb_babyface *chip)
 	/* A session start is what the RME Windows driver sends
 	 * (cap_audio): the trigger pair, the URBs, the arm.  The device
 	 * keeps its mixer state between sessions, so nothing is cleared
-	 * or re-applied here; the cold init runs at probe only.  The rate
-	 * is written first: hw_params only re-points the speed multiplier.
+	 * or re-applied here; the cold init runs at probe and resume
+	 * only.  The rate is written first: hw_params only re-points the
+	 * speed multiplier.
 	 */
 	ret = bf_clock_write(chip);
 	if (ret < 0)
@@ -1597,7 +1608,8 @@ static int babyface_probe(struct usb_interface *intf,
 	card->private_free = babyface_private_free;
 
 	chip->dev = usb_get_dev(dev);
-	/* USB autosuspend is untested: nothing in this driver holds a PM
+	/* USB autosuspend is untested: babyface_suspend()/_resume() don't
+	 * check PMSG_IS_AUTO, and nothing in this driver holds a PM
 	 * reference while streaming, so an autosuspend request could race
 	 * a live stream.  Disable it explicitly rather than ship an
 	 * untested code path - full autosuspend support (correct
@@ -1865,6 +1877,69 @@ static void babyface_disconnect(struct usb_interface *intf)
 	snd_card_free_when_closed(chip->card);
 }
 
+static int babyface_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+
+	if (!chip)
+		return 0;
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+	snd_pcm_suspend_all(chip->pcm);
+	/* The URB handlers queue the work: kill them first. */
+	scoped_guard(mutex, &chip->mutex) {
+		if (chip->streaming)
+			babyface_stream_kill(chip);
+	}
+	cancel_work_sync(&chip->stream_work);
+	return 0;
+}
+
+/* The register state of a resumed device.  Caller holds chip->mutex. */
+static int bf_resume_locked(struct snd_usb_babyface *chip)
+{
+	int err;
+
+	err = usb_set_interface(chip->dev, BF_IFACE, chip->alt);
+	if (err < 0)
+		return err;
+	err = bf_cold_init(chip);
+	if (err < 0)
+		return err;
+	err = babyface_restore_state(chip);
+	if (err < 0)
+		return err;
+	return bf_state_apply_flags(chip);
+}
+
+static int babyface_resume(struct usb_interface *intf)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+	int err;
+
+	if (!chip)
+		return 0;
+
+	/* The device lost its state across the suspend; re-run the cold
+	 * init and re-apply the cached mixer state.  Suspended PCM
+	 * substreams are woken by the core - apps get -ESTRPIPE and
+	 * restart (prepare starts a new session).
+	 *
+	 * This is also the reset_resume handler.  Some hosts reset the
+	 * device on resume; that needs nothing more than the cold init
+	 * already does here, and without the handler the USB core unbinds
+	 * and re-probes the driver instead: the card goes away, open PCMs
+	 * fail, and udev's alsactl restore then loads the mixer state
+	 * stored at the last shutdown over the current one.
+	 */
+	scoped_guard(mutex, &chip->mutex)
+		err = bf_resume_locked(chip);
+	/* Back to D0 even on an error, so a control or PCM call fails
+	 * instead of sleeping until the next resume.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return err;
+}
+
 static const struct usb_device_id babyface_ids[] = {
 	{ USB_DEVICE(USB_VENDOR_RME, USB_PRODUCT_BABYFACE_PRO_FS) },
 	{ }
@@ -1875,6 +1950,9 @@ static struct usb_driver babyface_driver = {
 	.name = "snd-usb-babyface-pro",
 	.probe = babyface_probe,
 	.disconnect = babyface_disconnect,
+	.suspend = babyface_suspend,
+	.resume = babyface_resume,
+	.reset_resume = babyface_resume,
 	.id_table = babyface_ids,
 };
 
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index 18bc7f005..bd26ff8a8 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -12,7 +12,7 @@
  * snd-usb-audio quirk.
  *
  * babyfacepro.c holds the card lifecycle, the PCM stream and the
- * mixer-state persistence across re-probes;
+ * mixer-state persistence across re-probes and resume;
  * babyfacepro-ctl.c holds the ALSA control surface - the hardware
  * mixer.
  *
@@ -401,7 +401,7 @@ void babyface_pcm_stop_both(struct snd_usb_babyface *chip, snd_pcm_state_t state
 void babyface_stream_work(struct work_struct *work);
 extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
-/* Mixer-state persistence across interface re-probes. */
+/* Mixer-state persistence across interface re-probes/resume. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
 int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
-- 
2.56.1

