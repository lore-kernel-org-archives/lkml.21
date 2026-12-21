Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867106;
	b=aEai5Lc14SCRSYAfgAzLRiH5mVDPZCtIYydkRApbCTIHbJptAF79L/jzjKs9GNWe9obL
	 S4dMMB4QH3bWq5SnThmrV/1RIYq5GcIkr4O/Ro/aTCGAhy8rH6tz0Fs6XGWvoc0+1Fwj9
	 ZijIP9NOZ5djS8ogyrg8DPAWXeaHDeu063BMN345djkJfH6YVu48OZMG/OJ2tRXklAWAD
	 xr4cHq9+gdDxhkPS5nboGBfzm2kB9QlYoRP4jwD8laN5Sj9bE6pzrBoI1tZ3vr4F2xxRo
	 NQ+klDG9D5SI+I830CG6VSf6Rlka++abcRszUIDDBssO7SsRef8tXtgghyLjBhB2RKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867106;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=u1aoObESqiiIgHNuvUqb2SR2fge8C2nSY5QP2J9Hmr4=;
	b=z8scyXvG1wK77ixcYAWaqXc+Oxkubj7sDiq/CttILpUWw04xYPkr4dmySRMcL/QQ4JSg
	 WqjhQT/u/PHN3d8HyVrIlWy+DRCIVA9mvhA3ar9j1lEEtOpC43nGysk6maSggk2XbOkMm
	 guDxmYElMKjyg0raKioOqtcefr5xpklqBRJWP2E7Lrqs1ZZccht4/pOWBYWWG/J7Iqdjq
	 TcZRut4iVejpbykTlvIFqWvYgymwR+3mAWRkmZm2oYRQoG/St54tlp+7BMFnAGfRPsfs/
	 ccKCQglb9J0Hq+7JE9pX4jVPaLsMBisLzdNXASwWsgWECOHdxzibdoPvosyej9ALdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA98606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA98606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so31501435e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:31:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867104; x=1798471904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1aoObESqiiIgHNuvUqb2SR2fge8C2nSY5QP2J9Hmr4=;
        b=A2J9+BCB2k8CbompOAO6ptco7qyZrKFWPo05f8XiH0Z9aM/UNnSrcpwBtb3ZrX41Pi
         QaBY3cbdKXxJ4uPUOLi5sNCvE73rtxl2OrWtL6twcB5FMwoSRu7IufZZaGZctphvVdA4
         XnQuiUQrYP4SIhFJ1iVveKwCM6+Y9csBOjpGZVrNKG7ZjBhKRrMFqJxzV99HZXNmBMEB
         Y8ZR9Pwo14Myx+0VywxjkF1Grt0fFG7+FSCfsGNMO20Hzi09toG22I9x3ZtB9ckm2/2i
         hUTGfiEJJni3ff/R1yLqj4MrVePNXrEVCBYYb6a4m0qkuogCHmQEpah/4eBrYHZ+5q0y
         juzg==
X-Forwarded-Encrypted: i=1; AL+hErF/khuwZyijvF4TY3ZNQ20lkmu8Hx9qbKFEFXGcSsmPHovtPXUuNXwzN7ZuMRYNIMDP/7lnIY80jhyN9+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFrncI7rAco+XWEzS8JkhkuPjzZKBD747bP8uDRUkSsl+MIvEG
	laoOIQbPhTrJfKV5JYSDjqF8+R7/7JIvTJF7dbu2m7x8I2FDOTIqP1OC
X-Gm-Gg: AZFdTZe66wcELiW6T8t7kcs/nQcHBKo37Rcf8b+76abq5QjF7HjtdUWxxvWKJqostRf
	1TY4ReSuAp1SssmZ5ayPohulKeWZqxP7EM1n614ChvjNsQpwrFUkrcJfvkDHWVrQ/Qin3NOiNJU
	98eNO+lLfW1q80EzZTgNlR6t76mNtELvZdKo+higexPk3q4McocfCIEiCxkaThhg4bl6DcSkE8M
	E0VR4otbyUzPQ0q73QSINWTHto27eS71o9Sdy7CZoIgaSIeLc3WEZq6nYiRMJeRiF1XP0+KAbJv
	0rUS2L+JLyMW1q3TM9ZElEl7XpjFaD6w/8rXv+A6/dPAMI3MH4zR1rcjsxiX+UbMjdZGveK6aZD
	H2csKuQJTaAomGXHuaSN7bS+z5rWULilvdNQffSZ6CariGOmUnPAreP5Q/FawXivrLe6w+LZ/UZ
	vd3SWeSDiKQo1sUVTQDbStseVHKs4jOi1O+jEZG3Os/7CEg+jzlZfFlXIs2LkPVb5JugIQiUUKq
	DYcdGHZZMG+HhoX9sIL5bCoM5PaQ9rvLsTpcdg75xPC/ZNmq/54J9kYU8/G7V6F80qRUSnLPdxI
	s4eWqB9G2AQTNdEpF5bMhuqwitL8SbS8RYL2ONwQuFDVcWTJbAx4BmCOtAq5NB3rsgdaWggfGs9
	8ILJcQgLJqFcjqR/WETTxi9Vy97ni4Xlh3imXowfXe5ps8/Xd++pciAUGgvJR//e1x0LCXklhuS
	zeINmDEEQlxJ7EDUBI5wDGyg==
X-Received: by 2002:a05:600c:4e0d:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdb7308528mr113434165e9.5.1797867103624;
        Mon, 21 Dec 2026 07:31:43 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:43 -0800 (PST)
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
	ismail@ismailbahloul.com,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v10 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Date: Mon, 21 Dec 2026 16:31:33 +0100
Message-ID: <20261221153136.355620-6-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153136.355620-1-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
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
index e474e56b3..2446787e8 100644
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
@@ -742,8 +752,9 @@ static int babyface_stream_start(struct snd_usb_babyface *chip)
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
@@ -1604,7 +1615,8 @@ static int babyface_probe(struct usb_interface *intf,
 	card->private_free = babyface_private_free;
 
 	chip->dev = usb_get_dev(dev);
-	/* USB autosuspend is untested: nothing in this driver holds a PM
+	/* USB autosuspend is untested: babyface_suspend()/_resume() don't
+	 * check PMSG_IS_AUTO, and nothing in this driver holds a PM
 	 * reference while streaming, so an autosuspend request could race
 	 * a live stream.  Disable it explicitly rather than ship an
 	 * untested code path - full autosuspend support (correct
@@ -1878,6 +1890,69 @@ static void babyface_disconnect(struct usb_interface *intf)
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
@@ -1888,6 +1963,9 @@ static struct usb_driver babyface_driver = {
 	.name = "snd-usb-babyface-pro",
 	.probe = babyface_probe,
 	.disconnect = babyface_disconnect,
+	.suspend = babyface_suspend,
+	.resume = babyface_resume,
+	.reset_resume = babyface_resume,
 	.id_table = babyface_ids,
 };
 
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index ab9ea2352..2f2402d4b 100644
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
@@ -387,7 +387,7 @@ void babyface_pcm_stop_both(struct snd_usb_babyface *chip, snd_pcm_state_t state
 void babyface_stream_work(struct work_struct *work);
 extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
-/* Mixer-state persistence across interface re-probes. */
+/* Mixer-state replay on resume. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
 int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
-- 
2.56.1

