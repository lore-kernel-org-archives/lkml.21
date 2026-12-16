Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390790;
	b=wMEOXU4MoFi8rvJBsAaa7Opxd9uGDwC+s7NwDPY9W6jUkwwD7X2ckzyaYa5xgM+Y40p0
	 KSHrFiwiaQaDXnUrmm+Lpts2lAHJaSbaacBWAnnCVlcLQlW7viCv17LgdTQ1uZxSvjM2D
	 mG/qGZZlNkz3e6lcDEayVikCGBzDFPmTMgccH+Xkj6owEImsZW/vHkXEjyQruL9n3/1ua
	 kUhRf4B4PIZvIIx6/cVlTNiqzvfB4bjOuitdupk23sSsdq9Pnv353eVbWuU/3N81rVNr6
	 ZzB1Gx2GMooRo0kNBZ/F/1+2gwKUeKOzTQEaLyqGvV9JVPhddjRrqVvMBwyuPBLlnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7sLs28stiUyX/VTV9FFbh9YMJYfuYzroD02b0CSMlHw=;
	b=JGaNcqCma1hy+mV0xYbzIZCEzDATSOhtyALPiFa3h2smET85Qiiq/ckY+7yYoTUTzdy0
	 cd4Uk5xIyA0jBoSA/KvFj6azQVkTqjsslAnSgnFKE9HBkA7+2G8zBTgOZOM/i3eyyzCrL
	 Vxl157ZgrAzJxzZK54OjLnjo0KdMwwJPGzGN6zaJpuejCUiADRuVXTxX8rTaKkk5aMzrR
	 14Nokd4qV71cHE2Z/hF/choRnn/m4q5Nk5FYPSs1zY98mompmhyvgu1YowKmy0KhSGVRd
	 lrQyqN6rMxpZAmlnacZvc9e5kP7E/sNXjs2fQxOOkVLfeEh7mDZQh7ey5JGm14DO7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9w62QDq;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F08606A6AC
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F08606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9w62QDq
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b360828905so15131477b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390788; x=1797995588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7sLs28stiUyX/VTV9FFbh9YMJYfuYzroD02b0CSMlHw=;
        b=u9w62QDquhBNI3Gb0djfzN7ugj0cUBrU+uDxw5heBhtnNwi3JB6S6gEVTE8xBCsLRO
         Psc0V5EbBWNK7Q88FgoYWA5aCtcNerwoxZBYyuwusfiQ/m1P1YfsYHFoeLVsedOoqGLE
         4xj4cfWO9wXr0SM/q6URhzdOejUBqDk+Yotu8YmUr42wnhZ6k1BH7j3GeXH6ahpLx/tv
         zUA5r6Fvd0o3V9Lwan+yCXcaWLvoNPF+fYItHeopUfGN9qNHJBq61Zo8sbQ6jVRC9Rbm
         ktsaAEaGv1xBrUBsF5gHAMrW5lu3lD1bYo/HoEx+nLsq7eNoTw5hOmFASvBRfS8kgqLG
         abEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390788; x=1797995588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7sLs28stiUyX/VTV9FFbh9YMJYfuYzroD02b0CSMlHw=;
        b=Hkfzyvhm9myRFlFf0PxfrdQv9FXbnHYcU8shdAOX/B+2bhp3eztx1cFuyFO4Z3CiCi
         bTSg9eksvA+PI3qn03fTetIqeXXuU9a5QkVOPKU2k8i5sqn7A8OHs4JiTCqssAg8SsBd
         u59TnBUkzaORRcrTgW0UYPN9/zWTUPk/z30atMBYBncAdBVygNCVHZ0VesB3HshwRRuW
         LOKt6W9zfSyI8EKDJc3Warh4PMMTcQgenzfYDjNWhvk+9x2PSzWm6NeKPPZHwN9iPWjN
         d6tdEA/KKM/TTASuJ5j4IGl/uHncfT3a01DgA0CmYBOj6TaE85qs3JgF4rdobSnsciJy
         t4QA==
X-Forwarded-Encrypted: i=1; AL+hErGKUoRiZOfbHWzMUGXGVegK50vAM7kowyybWUuuBK/Q4XK7p5ZAJExptx7F5SLrEz/lsbx+GqiHdBLVVqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV0ZEqgamhzNjLGq4kAQJwCJkjx/Y5W4GCAF2eUQB2RfM11WkV
	k6lMsj4PxvEUSQI57iFMXDaIjUW8F+bqUVuU7awv1Mtest8vwkIcateK
X-Gm-Gg: AZFdTZfXM5AR22lfopvpE1rEKtSatNEjBx4zZYzFFzpqPyJoXIjXyTkMLiYDpwqbFEN
	x4ZWQeR6hJb1QUeU7Zwy23UfI97NWWfV7g29NULdSGMnjmjOQcdE8lxuPkx0vTCUAdXC5G4DGud
	iKZXnBU6VuljW6EzDaWHCb5Ce8+nDeGQEsn16dVS4rqZTb63vOfmplw/ahYnbwC3Bky939Ke98C
	+UGb1gNipAJ4WF2p0CB4CIN8kAkEI1BKOg6FU55L4We6Wsyerw0ej/d/cRb5nKCSei4D6KwwMdc
	iWvdbje+YC/DO5JwMgeQQ6snKFA18k06zVd8cecFUJoLgIFiwzCU+23yTZZLYt4pCXIVSaeD/2i
	dW+i2uWPd5XUGjcDZWHcU1n7pQCUEDSlp54drDQbxklU+SvHAz++6kyONcTfd64nDn3SUUg7QFL
	SceJnKqFNnp4DCp/YCJdmbXEtbzsalnh92KuyFh8obGPZ1bYmusgayrfCsQcOQIPH8PyMUC0U+K
	9GiHHvyEmIV75RPbvy5ijgsYwDBy8kf/oP+7nSM5kQVrc13jOYwWq5sFyLqSX3Mnp7W9B1z4bKG
	SEOmjQ5yQF6MYJxRqbWU6sXTz7Ucjqq31u1YtOYM4Uqpbdwok23DwNE3732Tgp0ytRFqN7PCD/S
	gPVwHvut6Iv12RBslqcXkTVN1xCPzopPz6zB3/HpyDRzXp41M9I9Y8vKarkWTgY6KoeoFaIDaC9
	Wa6LEnUMc=
X-Received: by 2002:a05:690c:e650:20b0:8b7:afc9:a319 with SMTP id 00721157ae682-8b7bf240bc9mr1802277b3.82.1797390788095;
        Tue, 15 Dec 2026 19:13:08 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:06 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 10/13] ALSA: jockey3: Add MIDI support
Date: Tue, 15 Dec 2026 23:12:11 -0400
Message-ID: <20261216031214.1454822-11-fvdpol@gmail.com>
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

Add a rawmidi device for the control surface.

MIDI OUT is multiplexed into the playback stream, one byte per packet.
A leaky bucket holds the output to about 2500 bytes per second. The
device communicates internally with the control surface at the full
MIDI rate of 3125 bytes per second, but the control surface stops
responding under sustained traffic at that rate.

The device does not accept and handle MIDI Running Status, so
ploytec_midi.c expands it before the bytes are sent.

MIDI IN arrives on its own bulk endpoint, which has been polled since
the transport patch. The completion handler now strips the padding
bytes the firmware inserts and passes the rest to the rawmidi core.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/.kunitconfig   |   1 +
 sound/usb/jockey3/Kconfig        |   1 +
 sound/usb/jockey3/Makefile       |   2 +-
 sound/usb/jockey3/jockey3.c      | 245 +++++++++++++++++++++++++++++--
 sound/usb/jockey3/ploytec_midi.c |  81 ++++++++++
 sound/usb/jockey3/ploytec_midi.h |  33 +++++
 6 files changed, 353 insertions(+), 10 deletions(-)
 create mode 100644 sound/usb/jockey3/ploytec_midi.c
 create mode 100644 sound/usb/jockey3/ploytec_midi.h

diff --git a/sound/usb/jockey3/.kunitconfig b/sound/usb/jockey3/.kunitconfig
index a562106b37b8f..a9681c891f096 100644
--- a/sound/usb/jockey3/.kunitconfig
+++ b/sound/usb/jockey3/.kunitconfig
@@ -3,6 +3,7 @@ CONFIG_KUNIT=y
 CONFIG_SOUND=y
 CONFIG_SND=y
 CONFIG_SND_PCM=y
+CONFIG_SND_RAWMIDI=y
 
 CONFIG_USB_SUPPORT=y
 CONFIG_USB=y
diff --git a/sound/usb/jockey3/Kconfig b/sound/usb/jockey3/Kconfig
index cd81bc9904e3e..2061ff10fec34 100644
--- a/sound/usb/jockey3/Kconfig
+++ b/sound/usb/jockey3/Kconfig
@@ -2,6 +2,7 @@
 config SND_USB_JOCKEY3
 	tristate "Reloop Jockey 3 support"
 	select SND_PCM
+	select SND_RAWMIDI
 	help
 	  Say Y here to include support for the Reloop Jockey 3 DJ controllers.
 	  These devices utilize a non-standard, proprietary Ploytec USB
diff --git a/sound/usb/jockey3/Makefile b/sound/usb/jockey3/Makefile
index 381f006134930..3f339608f4d23 100644
--- a/sound/usb/jockey3/Makefile
+++ b/sound/usb/jockey3/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_SND_USB_JOCKEY3) += snd-reloop-jockey3.o
-snd-reloop-jockey3-y := jockey3.o ploytec_proto.o ploytec_codec.o
+snd-reloop-jockey3-y := jockey3.o ploytec_proto.o ploytec_codec.o ploytec_midi.o
 
 # The codec functions are not exported, so the KUnit tests are
 # linked into the driver module rather than built as a separate test module.
diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 7b99db67474f3..39bb491c0ffa1 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -22,10 +22,12 @@
 #include <linux/cleanup.h>
 #include <sound/core.h>
 #include <sound/initval.h>
+#include <sound/rawmidi.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include "ploytec_proto.h"
 #include "ploytec_codec.h"
+#include "ploytec_midi.h"
 
 #define RELOOP_VENDOR_ID         0x200c
 #define RELOOP_JOCKEY3_ME_PID    0x1019
@@ -147,8 +149,8 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * The three spinlocks are never nested inside one another; anything that needs
  * more than one takes them in sequence, not nested. They are the innermost
  * locks of this driver, but not leaves: URBs are submitted under them, which
- * takes locks of the host controller driver. rate_mutex is never taken from
- * atomic context.
+ * takes locks of the host controller driver, and midi_lock is held across calls
+ * into the rawmidi core. rate_mutex is never taken from atomic context.
  *
  * rate_mutex covers the hardware rate and every stop and start of the URB
  * rings once the card is registered. jockey3_pcm_hw_params() takes the USB
@@ -283,6 +285,7 @@ struct jockey3_pcm_urb_stream {
  * @intf0: interface 0, which the driver is bound to; read-only after probe
  * @intf1: interface 1, claimed explicitly because it owns EP 0x86
  * @pcm: the PCM device; read-only after probe
+ * @rmidi: the rawmidi device; read-only after probe
  * @rate_mutex: serializes sample-rate changes and the URB stop/start that goes
  *	with them; process context only, outermost lock
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
@@ -295,9 +298,15 @@ struct jockey3_pcm_urb_stream {
  * @stall_work: checks once a second that both directions complete URBs; see
  *	jockey3_stall_work(). Scheduled by jockey3_start_urbs() and cancelled by
  *	jockey3_stop_urbs(), so it runs exactly while the URBs are meant to flow.
+ * @midi_in_substream: open MIDI IN substream, or NULL; @midi_lock
+ * @midi_out_substream: open MIDI OUT substream, or NULL; @midi_lock
  * @midi_in_urb: the single MIDI IN URB; not anchored, killed directly
  * @midi_in_buf: transfer buffer for @midi_in_urb
  * @midi_lock: protects the MIDI fields; IRQ-safe
+ * @midi_out_acc: accumulator for the MIDI OUT rate limiter; @midi_lock
+ * @midi_rate_divisor: current_rate / PLOYTEC_PLAYBACK_FRAMES; @midi_lock. See
+ *	jockey3_set_current_rate().
+ * @midi_state: Running Status expander state; @midi_lock
  * @midi_stopping: see jockey3_pcm_urb_stream.stopping; @midi_lock
  * @midi_consec_errors: consecutive MIDI IN URB errors; @midi_lock
  * @playback: playback streaming state
@@ -309,6 +318,7 @@ struct jockey3_chip {
 	struct usb_interface *intf0;
 	struct usb_interface *intf1;
 	struct snd_pcm *pcm;
+	struct snd_rawmidi *rmidi;
 	struct mutex rate_mutex;	/* serializes rate changes; outermost lock */
 	unsigned long flags;
 	unsigned int current_rate;
@@ -317,9 +327,14 @@ struct jockey3_chip {
 	struct delayed_work stall_work;
 
 	/* MIDI Path */
+	struct snd_rawmidi_substream *midi_in_substream;
+	struct snd_rawmidi_substream *midi_out_substream;
 	struct urb *midi_in_urb;
 	unsigned char *midi_in_buf;
 	spinlock_t midi_lock;	/* protects the MIDI fields; IRQ-safe */
+	unsigned int midi_out_acc;
+	unsigned int midi_rate_divisor;
+	struct ploytec_midi_running_status midi_state;
 	bool midi_stopping;
 	unsigned int midi_consec_errors;
 
@@ -387,11 +402,28 @@ static inline struct jockey3_pcm_urb_stream *jockey3_get_pcm_urb_stream(struct j
 		return &chip->capture;
 }
 
+/*
+ * Publish a new sample rate.
+ *
+ * chip->current_rate is protected by rate_mutex, but the MIDI OUT rate limiter
+ * runs in URB completion (atomic) context and cannot take it. Rather than have
+ * that path read current_rate unlocked, the value it actually needs is derived
+ * here and published under midi_lock -- which also gets the division off the
+ * per-URB hot path.
+ */
 static void jockey3_set_current_rate(struct jockey3_chip *chip, unsigned int rate)
 {
 	lockdep_assert_held(&chip->rate_mutex);
 
 	chip->current_rate = rate;
+	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
+		chip->midi_rate_divisor = rate / PLOYTEC_PLAYBACK_FRAMES;
+		/*
+		 * Restart the limiter: a credit built up under a larger divisor
+		 * would let several bytes through back to back at the new rate.
+		 */
+		chip->midi_out_acc = 0;
+	}
 }
 
 /*
@@ -866,6 +898,56 @@ static void jockey3_capture_callback(struct urb *urb)
 		jockey3_resubmit_failed(chip, ret, "capture");
 }
 
+/**
+ * jockey3_get_next_midi_out_byte() - pick the MIDI byte for one playback packet
+ * @chip: driver state
+ *
+ * Every outgoing playback packet reserves one slot for MIDI. This returns the
+ * byte for it, through a leaky-bucket limiter holding the stream to roughly
+ * 2500 bytes/sec. The hardware carries the full MIDI line rate of 3125
+ * bytes/sec, but sustained traffic at it makes the control surface stop
+ * responding to updates, so the limit sits below that. The idle byte is
+ * returned when there is nothing to send or no budget.
+ *
+ * The caller holds midi_lock, once for all the packets of a URB. It is held
+ * across snd_rawmidi_transmit() so chip->midi_out_substream cannot change
+ * under us. The order is safe because the rawmidi core calls
+ * snd_rawmidi_output_trigger() without substream->lock, and holding a driver
+ * lock there is the established idiom (sound/usb/midi.c does it under
+ * ep->buffer_lock).
+ *
+ * Called from the playback URB completion handler, so this runs in atomic
+ * context.
+ *
+ * Return: the byte to place in the packet's MIDI slot.
+ */
+static u8 jockey3_get_next_midi_out_byte(struct jockey3_chip *chip)
+{
+	u8 b;
+
+	lockdep_assert_held(&chip->midi_lock);
+
+	/* The leaky bucket; see the kernel-doc above for the rate */
+	chip->midi_out_acc += 2500;
+	if (chip->midi_out_acc < chip->midi_rate_divisor)
+		return PLOYTEC_MIDI_IDLE_BYTE;
+	chip->midi_out_acc -= chip->midi_rate_divisor;
+
+	/* Handle queued byte from Running Status expansion first before consuming from ALSA */
+	if (chip->midi_state.has_queued_byte) {
+		chip->midi_state.has_queued_byte = false;
+		return chip->midi_state.queued_byte;
+	}
+
+	if (!chip->midi_out_substream)
+		return PLOYTEC_MIDI_IDLE_BYTE;
+
+	if (snd_rawmidi_transmit(chip->midi_out_substream, &b, 1) != 1)
+		return PLOYTEC_MIDI_IDLE_BYTE;
+
+	return ploytec_midi_running_status_expand(&chip->midi_state, b);
+}
+
 /*
  * Fill the sample area of a playback packet with silence, for when there is
  * no PCM data to send.
@@ -912,8 +994,10 @@ static void jockey3_playback_callback(struct urb *urb)
 	unsigned int submit_pkts;
 	bool period_elapsed = false;
 	bool data_valid = true;
+	bool resubmit;
 	bool active = false;
 	bool stopping;
+	unsigned long flags;
 	int i, sp, ret;
 
 	atomic_dec(&urb_stream->urbs_in_flight);
@@ -950,6 +1034,13 @@ static void jockey3_playback_callback(struct urb *urb)
 	 */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		submit_pkts = urb_stream->n_pkts;
+		/*
+		 * Whether this URB will go out again, as far as can be told
+		 * now; the resubmit below tests it again. A URB that will not
+		 * must not take MIDI bytes from rawmidi that it never sends.
+		 */
+		resubmit = !urb_stream->stopping &&
+			   urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS;
 
 		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
 			urb_stream->consec_errors = 0;
@@ -975,19 +1066,26 @@ static void jockey3_playback_callback(struct urb *urb)
 		jockey3_silence_out_packet(buf + sp * PLOYTEC_PKT_SIZE);
 
 	/*
-	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
-	 * yet, so it carries the idle byte.
+	 * The outgoing MIDI data is encapsulated in the playback stream, one
+	 * real (rate-limited) byte per packet: jockey3_get_next_midi_out_byte()'s
+	 * leaky-bucket limiter is calibrated on @midi_rate_divisor, which
+	 * assumes exactly one call per packet interval. Calling it once
+	 * per URB instead of once per packet would silently divide MIDI
+	 * OUT throughput by the chosen N. The lock it needs is taken once for
+	 * the whole URB, though.
 	 */
-	for (sp = 0; sp < submit_pkts; sp++) {
+	spin_lock_irqsave(&chip->midi_lock, flags);
+	for (sp = 0; resubmit && sp < submit_pkts; sp++) {
 		u8 *sub = buf + sp * PLOYTEC_PKT_SIZE;
 
-		sub[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+		sub[PLOYTEC_MIDI_OUT_OFFSET] = jockey3_get_next_midi_out_byte(chip);
 
 		/* Ploytec Sync byte and gap padding */
 		sub[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
 		for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
 			sub[i] = 0x00;
 	}
+	spin_unlock_irqrestore(&chip->midi_lock, flags);
 
 	/*
 	 * Step 2: Safe Zone. ALSA core can't free 'substream' because
@@ -1032,9 +1130,10 @@ static void jockey3_playback_callback(struct urb *urb)
 static void jockey3_midi_in_callback(struct urb *urb)
 {
 	struct jockey3_chip *chip = urb->context;
+	unsigned char *buf = (unsigned char *)urb->transfer_buffer;
 	unsigned int errors;
 	bool stopping;
-	int ret;
+	int i, n = 0, ret;
 
 	switch (jockey3_urb_check(urb)) {
 	case JOCKEY3_URB_STOPPED:
@@ -1058,6 +1157,8 @@ static void jockey3_midi_in_callback(struct urb *urb)
 				"MIDI IN stopped after %u consecutive URB errors\n", errors);
 			return;
 		}
+		/* Transient: resubmit, but there is no usable data in this buffer */
+		urb->actual_length = 0;
 		break;
 	case JOCKEY3_URB_OK:
 		break;
@@ -1067,14 +1168,32 @@ static void jockey3_midi_in_callback(struct urb *urb)
 		return;
 
 	/*
-	 * Nothing consumes the payload yet, but the endpoint is kept polled: the
-	 * device is only ever run with all three bulk endpoints serviced.
+	 * Compact the payload in place, dropping the padding the device emits
+	 * between real MIDI bytes. The transfer buffer is ours, so this needs no
+	 * lock; doing it up front turns the delivery below into a single locked
+	 * call instead of one per byte.
+	 *
+	 * For different devices (firmware revision) different padding bytes have
+	 * been observed: 0xF9, 0xFB, 0xFD, 0xFF. Since the device is not sending
+	 * any MIDI system or real-time messages, we can safely ignore any byte
+	 * 0xF0..0xFF received from the device.
 	 */
+	for (i = 0; i < urb->actual_length; i++)
+		if (buf[i] < 0xF0)
+			buf[n++] = buf[i];
+
 	ret = 0;
 	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
 		if (!urb->status)
 			chip->midi_consec_errors = 0;
 
+		/*
+		 * Deliver under midi_lock so the substream cannot be cleared by
+		 * jockey3_midi_in_close() while we are dereferencing it.
+		 */
+		if (n && !chip->midi_stopping && chip->midi_in_substream)
+			snd_rawmidi_receive(chip->midi_in_substream, buf, n);
+
 		if (!chip->midi_stopping && !jockey3_is_disconnected(chip))
 			ret = usb_submit_urb(urb, GFP_ATOMIC);
 	}
@@ -1933,6 +2052,90 @@ static const struct snd_pcm_ops jockey3_pcm_ops = {
 	.pointer = jockey3_pcm_pointer,
 };
 
+static int jockey3_midi_in_open(struct snd_rawmidi_substream *substream)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	return 0;
+}
+
+/*
+ * Normally trigger(0) has already cleared the pointer, but the rawmidi core can
+ * reach close without it (an interrupted drain, or close_substream() with
+ * cleanup suppressed), so drop it here too rather than leave a dangling
+ * reference for the URB callback.
+ */
+static int jockey3_midi_in_close(struct snd_rawmidi_substream *substream)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	guard(spinlock_irqsave)(&chip->midi_lock);
+	if (chip->midi_in_substream == substream)
+		chip->midi_in_substream = NULL;
+
+	return 0;
+}
+
+static void jockey3_midi_in_trigger(struct snd_rawmidi_substream *substream, int up)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	guard(spinlock_irqsave)(&chip->midi_lock);
+	chip->midi_in_substream = up ? substream : NULL;
+}
+
+static int jockey3_midi_out_open(struct snd_rawmidi_substream *substream)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	/*
+	 * Start every session from a clean Running Status state: a writer that
+	 * closed mid-message would otherwise have the next one's bytes expanded
+	 * against its stale status.
+	 */
+	scoped_guard(spinlock_irqsave, &chip->midi_lock)
+		memset(&chip->midi_state, 0, sizeof(chip->midi_state));
+	return 0;
+}
+
+/* See jockey3_midi_in_close() for why the pointer is cleared here as well. */
+static int jockey3_midi_out_close(struct snd_rawmidi_substream *substream)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	guard(spinlock_irqsave)(&chip->midi_lock);
+	if (chip->midi_out_substream == substream)
+		chip->midi_out_substream = NULL;
+
+	return 0;
+}
+
+static void jockey3_midi_out_trigger(struct snd_rawmidi_substream *substream, int up)
+{
+	struct jockey3_chip *chip = substream->rmidi->private_data;
+
+	guard(spinlock_irqsave)(&chip->midi_lock);
+	chip->midi_out_substream = up ? substream : NULL;
+}
+
+static const struct snd_rawmidi_ops jockey3_midi_in_ops = {
+	.open = jockey3_midi_in_open,
+	.close = jockey3_midi_in_close,
+	.trigger = jockey3_midi_in_trigger
+};
+
+static const struct snd_rawmidi_ops jockey3_midi_out_ops = {
+	.open = jockey3_midi_out_open,
+	.close = jockey3_midi_out_close,
+	.trigger = jockey3_midi_out_trigger
+};
+
 static int jockey3_initialize(struct jockey3_chip *chip, int model)
 {
 	int ret;
@@ -2070,6 +2273,9 @@ static int jockey3_init_midi_urb(struct jockey3_chip *chip)
 {
 	struct usb_device *dev = chip->dev;
 
+	memset(&chip->midi_state, 0, sizeof(chip->midi_state));
+	chip->midi_out_acc = 0;
+
 	chip->midi_in_buf = kmalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
 	if (!chip->midi_in_buf)
 		return -ENOMEM;
@@ -2238,6 +2444,23 @@ static int jockey3_init_pcm(struct jockey3_chip *chip)
 				      jockey3_capture_chmap, 6, 0, NULL);
 }
 
+static int jockey3_init_midi(struct jockey3_chip *chip)
+{
+	int ret = snd_rawmidi_new(chip->card, CARD_NAME " MIDI", 0, 1, 1, &chip->rmidi);
+
+	if (ret < 0)
+		return ret;
+
+	chip->rmidi->private_data = chip;
+	strscpy(chip->rmidi->name, CARD_NAME " MIDI", sizeof(chip->rmidi->name));
+	snd_rawmidi_set_ops(chip->rmidi, SNDRV_RAWMIDI_STREAM_INPUT, &jockey3_midi_in_ops);
+	snd_rawmidi_set_ops(chip->rmidi, SNDRV_RAWMIDI_STREAM_OUTPUT, &jockey3_midi_out_ops);
+	chip->rmidi->info_flags = SNDRV_RAWMIDI_INFO_INPUT |
+				  SNDRV_RAWMIDI_INFO_OUTPUT |
+				  SNDRV_RAWMIDI_INFO_DUPLEX;
+	return 0;
+}
+
 static void jockey3_setup_card_names(struct jockey3_chip *chip, int driver_info)
 {
 	/*
@@ -2364,6 +2587,10 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	if (ret < 0)
 		goto err_free_card;
 
+	ret = jockey3_init_midi(chip);
+	if (ret < 0)
+		goto err_free_card;
+
 	jockey3_setup_card_names(chip, usb_id->driver_info);
 
 	if (card->id[0] == '\0')
diff --git a/sound/usb/jockey3/ploytec_midi.c b/sound/usb/jockey3/ploytec_midi.c
new file mode 100644
index 0000000000000..3ffb7b1696c3e
--- /dev/null
+++ b/sound/usb/jockey3/ploytec_midi.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ *   Generic MIDI 1.0 Running Status expander
+ *
+ *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
+ */
+
+/*
+ * The logic here is generic MIDI 1.0 Running Status handling: it operates
+ * purely on a byte stream, with no dependency on USB or on the rest of this
+ * driver. It carries the ploytec_ prefix and lives in the Ploytec layer
+ * because that firmware is what requires it -- the device does not accept a
+ * Running Status stream and needs every message fully status-prefixed.
+ *
+ * Should a second driver ever need the same behavior, this would be a
+ * reasonable candidate to migrate into a shared kernel library rather than
+ * duplicating it.
+ */
+
+#include "ploytec_midi.h"
+
+/**
+ * ploytec_midi_running_status_expand() - Expand MIDI 1.0 Running Status
+ * @state: expander state, zero-initialized by the caller before first use
+ * @b: the next raw MIDI byte from the source stream, in stream order
+ *
+ * MIDI 1.0 allows the status byte of a Channel Voice Message to be omitted
+ * when it repeats the previous message's status ("Running Status"). Some
+ * MIDI receivers don't implement Running Status and require every message
+ * to carry its status byte explicitly; this function expands a Running
+ * Status stream back into fully status-prefixed messages.
+ *
+ * Call this once per raw input byte. Most calls simply return @b unchanged.
+ * When a data byte arrives while Running Status is active, the synthesised
+ * status byte is returned immediately for the caller to send first, and @b
+ * itself is queued in @state->queued_byte (with @state->has_queued_byte set)
+ * for the caller to retrieve and send on the next output opportunity, ahead
+ * of consuming any further input.
+ *
+ * Return: the next byte to send to the receiver.
+ */
+u8 ploytec_midi_running_status_expand(struct ploytec_midi_running_status *state, u8 b)
+{
+	u8 byte;
+
+	if (b >= 0x80) { // Status byte
+		if (b < 0xf0) { // Channel Voice Message (0x80-0xEF)
+			state->running_status = b;
+			/* Determine expected data bytes based on MIDI opcode */
+			if ((b & 0xf0) == 0xc0 || (b & 0xf0) == 0xd0)
+				state->expected_data = 1; // PC, Channel Pressure
+			else
+				state->expected_data = 2; // Note On/Off, CC, etc.
+		} else if (b < 0xf8) { // System Common Message (0xf0-0xf7)
+			/* System Common messages clear Running Status */
+			state->running_status = 0;
+			state->expected_data = 0;
+		} else { // System Real-Time Message (0xf8-0xff), do not affect Running Status
+			return b;
+		}
+
+		state->data_count = state->expected_data; // initialize expected data byte count
+		return b;
+	}
+
+	/* Data byte */
+	if (state->data_count > 0) {
+		state->data_count--;
+		return b;
+	} else if (state->running_status >= 0x80) {
+		/* Message is complete but we got a data byte -> expand Running Status */
+		byte = state->running_status;
+		state->queued_byte = b;
+		state->has_queued_byte = true;
+		state->data_count = state->expected_data - 1; // already 1 byte queued
+		return byte;
+	}
+
+	/* No running status expansion active, just send the data byte */
+	return b;
+}
diff --git a/sound/usb/jockey3/ploytec_midi.h b/sound/usb/jockey3/ploytec_midi.h
new file mode 100644
index 0000000000000..ea88525ba215a
--- /dev/null
+++ b/sound/usb/jockey3/ploytec_midi.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ *   Generic MIDI 1.0 Running Status expander
+ *
+ *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
+ */
+
+#ifndef __SOUND_USB_JOCKEY3_PLOYTEC_MIDI_H
+#define __SOUND_USB_JOCKEY3_PLOYTEC_MIDI_H
+
+#include <linux/types.h>
+
+/**
+ * struct ploytec_midi_running_status - MIDI 1.0 Running Status expander state
+ * @expected_data: number of data bytes expected for the current @running_status message
+ * @data_count: number of data bytes still to be consumed for the in-progress message
+ * @running_status: the currently active Running Status (Channel Voice) opcode, or 0 if none
+ * @queued_byte: data byte held back when a Running Status byte had to be synthesised
+ * @has_queued_byte: true when @queued_byte holds a byte still to be delivered
+ *
+ * Zero-initialize before first use.
+ */
+struct ploytec_midi_running_status {
+	int expected_data;
+	int data_count;
+	u8 running_status;
+	u8 queued_byte;
+	bool has_queued_byte;
+};
+
+u8 ploytec_midi_running_status_expand(struct ploytec_midi_running_status *state, u8 b);
+
+#endif /* __SOUND_USB_JOCKEY3_PLOYTEC_MIDI_H */
-- 
2.47.3

