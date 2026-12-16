Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390779;
	b=daaC5x2MQ3jqnpDbh1vOyUFCMn6Vgxt0k81g5Q3GAn5W06lQ5P+OSzC0o2vm4k/0RD9l
	 QDkId1ROsu0fTVDJiJiA2yYz5h6R5uAaoOmUEeM0J5lsacyfV9IPrTvLFmutWu6ZPy5gP
	 I4a1O4HW0JrgPAMFO5sc8iTjXZimPT6mwUtD0uPvzPp17PQpM08n8bG2KHUM2u3Gs5LCJ
	 sTifrRgF+Mpv7kFeTxqYlY/I2QvRASrZBGsXDLAXkQB+3WCzqMt8h/xQGOXhd6mTXDZFN
	 6sU1SG4bvRY6USXexgM3zSgq79FOIshiHw57PkqKoOGZZd/MIkmqDXNjftlrbOKt2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVex2n3xrwzpU+E6YzXan2h2q0SJ20ZggXptJP+0kQY=;
	b=IWqCGheN0eO+jzEdNpRBix+asPDUZK6kS58gB2MXWEyeVrTgTwE16ax4CHaOULU0D2RV
	 59IoUMrXYhk16+pvVRGgV7EaSKr12wLwbsssTBTjCNhpgVN4737rSNX/TFzJKj8XJd3rc
	 kuZlMAVA3YLurzmo7s7z/nWjKSuzfSyoPJ7C/iy3VLp6Q9H/ga5/ui4u9NLAECcKaeYKE
	 laAXT7UibiB/TV9oEKEWaliSxXXvPV9OP+ymK6fqZbStKk7a6GYUflkvvTaRJI3azbyCR
	 mjw0WzgQvr9K+tk0f99sGFGez021whWt3z+CGxDD2YfL2MSXKNcL8L+ysMUo2iI8gKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHRtvyUt;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0BE606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0BE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHRtvyUt
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b724a664ebso16618207b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390777; x=1797995577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVex2n3xrwzpU+E6YzXan2h2q0SJ20ZggXptJP+0kQY=;
        b=OHRtvyUtqW2/VuLvlmKbK3Xnwy7K740bIKWDorTPgsglMVJwj1tY+JGUGuoMzS4tmy
         eBLh1yK1UL/tBbTOso69m9aVZOBjbZvJdlLWrswP6+V5yLgCs8nkO/HemWc2EVdLJBPK
         U7CSUCbi/Ro83oBIPVzSjKGYXAYv+PgFySH3naS2IHrKzkgSybfpNQhHdafmcLj+rgn5
         d4AydB0e9AnE3u8Pd8cI83jI/V5Gys0+q/yNvD5BhqrlpEMPtY1oqzwdpwQhfMQ5+xDs
         m72twYWBafmwVyE5Ap3Si8IgwkATFDKPS/2z8QeRIfpe/U/yYu5HZ5e5LUKH2m0Fwp6t
         O2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390777; x=1797995577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVex2n3xrwzpU+E6YzXan2h2q0SJ20ZggXptJP+0kQY=;
        b=lOfjxSOoQ8TJ9Nvn3+JqkEyBQBqJgB0jRf8MPpkgKll+psNwAywe+/T+Drhhf7nPSG
         oVJGqUmzmugKiIG3a7mo05TNJhjUyjJtHoHxqh7BrtJeTUFVz36EiAH7cvl2anp8XXzP
         2W9AkExjtwAC9w0q5iGk+73WRXa6c64DmCJdCNx0wlpGOZzMr59BPLJfycJC3zd1P+9h
         nmDM2hjQnhGU80I+f0NQY9JoX3QofGaoChULoynt9qItciHFvDzKPzgSzoKObOQSTZMV
         9jv1SOehdhJzS5dU+AE92zxlvZ06CUpB9iclfGXCjWQ/gDzkqp4WNCHtsPsMpLOKnKYS
         VjjQ==
X-Forwarded-Encrypted: i=1; AL+hErENzNwxFYPtyKCyu6WHy3OhTo76Wgk61YkEXUPOlU1aTW/boRAt1D1+iqIsqyjWhHcZDCcdijf7hHXTxyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6O8rukAJ8MyfbOTdMjbt4BwJwarv+4pM7ZByNo58O8EzMsumR
	oaecBcRvssFe6XI/kBtBJfUSVFpqxSARWNpTge8SwBwv7KdFoj2yVmzM
X-Gm-Gg: AZFdTZfmxtxW/hOsC/1NxQRZinnl9918W8xIKIAaydt4q3lLZq+EToP5yt5LFxfBhdE
	Dag4VSHAj4rbzQeIGDWYuOxrk4KtM6ehhawXwmxUcoa0X3wsn6gHlFAyd74OjleZQhjocYxrr+D
	yooCE2D5FhuKcYDViSkc3WYRT3ojd6c3kjzItavONNS4hoYRLEoW6cC/FOt8PK4bhrLC51r9a4L
	BsdCmnuJbuy5N6qpfNSyjwFfO3IRIEMT4m7pdyrmBn9mRt+frTpgrdXdVH1j/AarVhamdrKYtTr
	ChlADqN85mXB2Ef/Dz5LTPdch+tavzlFmZYW5w/GUBxZbsBniuiQS7ga2tLkeStxpp+DrJqtJYg
	OJYWrx8bAxlfkuif5rfI8vbqz7HdAEJ6mSFgHKaEPoSLALlWiJdYz9uROvJN6cJFX+6TI0lo5W4
	hIH8kyeUK1YiDT2qjuK3yG8gQ8R+w5EP4pXvSR2xmMsISAnEa3Hp23sXMXyceSRFBoVM+CftvZQ
	XDHxLzgyApBg1eb7VWlEDnbegR9Oq/DoXU5TipzzjLcM+yE36NxgWHy9KG14U7fO6yWblf4MXXO
	R5CAQBTLAbyksZJG3/cQJ9htAExixCsajB9GTuuBSoEghZjaqiCgN3QVb1L4y8X8eYBi0VzjsdZ
	HjAs/O8AV6PdGRIhyy/rGbCZ1bX444JBtxP18E1pHFj7nsdp3NlDenbDfeICZHl03EahSVGsYtE
	Us2ySeuX38gYUSkbsXkCRU9Z8nj/7C
X-Received: by 2002:a05:690c:79a:b0:8b3:392:dc1c with SMTP id 00721157ae682-8b7bb1d9cc6mr4652697b3.36.1797390777261;
        Tue, 15 Dec 2026 19:12:57 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:12:56 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 07/13] ALSA: jockey3: Coalesce several packets into one URB
Date: Tue, 15 Dec 2026 23:12:08 -0400
Message-ID: <20261216031214.1454822-8-fvdpol@gmail.com>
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

Let one bulk URB carry up to eight Ploytec packets, to cut the rate of
completion interrupts.

A Ploytec packet is 512 bytes, which is the high-speed bulk maximum
packet size.  A transfer of N packets is therefore the same on the wire
as N transfers of one packet, and the device cannot tell them apart.

.hw_params picks N per direction as the largest power of two whose
packets fit in one period, so a small period falls back to one packet
per URB.  The transfer buffers are allocated at the maximum.  Changing N
only changes the transfer length of each URB at its next resubmission;
the ring is not torn down.  URBs still queued at the old N move no PCM
data, so a stream starts once the ring has turned over, up to 14.5 ms
after .hw_params, and runs at the right pace from its first frame.

Coalescing lengthens the playback queue.  The driver keeps a fixed ring
of 8 URBs in flight, so at eight packets per URB up to 640 frames,
14.5 ms at 44.1 kHz, are queued ahead of the device, against 1.8 ms at
one packet per URB.  ALSA is not told about this delay yet.  A follow-up
patch is planned that adjusts the number of URBs in flight to the buffer
size, and reports the remaining delay.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 273 +++++++++++++++++++++++++++++++-----
 1 file changed, 239 insertions(+), 34 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index a1a83a1ceb24e..8a6dfedbea59c 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -15,12 +15,14 @@
 #include <linux/delay.h>
 #include <linux/jiffies.h>
 #include <linux/bitops.h>
+#include <linux/log2.h>
 #include <linux/mutex.h>
 #include <linux/wait.h>
 #include <linux/cleanup.h>
 #include <sound/core.h>
 #include <sound/initval.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include "ploytec_proto.h"
 #include "ploytec_codec.h"
 
@@ -147,6 +149,36 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 
 #define JOCKEY3_N_URBS 8
 
+/*
+ * Maximum Ploytec packets per URB ("N"), per direction. Several packets are
+ * coalesced into one USB bulk transfer to cut the completion-interrupt rate
+ * (rationale and measurements in re/streaming_overhead.md).
+ *
+ * The live N is not fixed: jockey3_pcm_hw_params() picks it per stream open,
+ * per direction, as the largest power of two that fits the requested period
+ * size, and stores it in struct jockey3_pcm_urb_stream's @n_pkts.
+ * These two values are only the *ceiling* on that choice, and the width the
+ * URB transfer buffers are allocated at (JOCKEY3_*_XFER_SIZE) -- which is why
+ * the ceiling has to be a compile-time constant. Two separate constants, not
+ * one, so the ceiling can be tuned per direction if the firmware ever turns
+ * out to accept coalescing on one direction but not the other.
+ *
+ * Changing the live N never reallocates or tears down the URB ring: only
+ * urb->transfer_buffer_length varies. PLOYTEC_PKT_SIZE (512) is exactly the
+ * USB high-speed bulk max-packet size, so an N x 512 B transfer is
+ * indistinguishable on the wire from N separate 512 B ones; the firmware
+ * cannot tell the two apart. The buffers stay allocated JOCKEY3_*_XFER_SIZE
+ * wide regardless of the N in use.
+ *
+ * A live N of 1 in both directions is the plain stream of one packet per URB:
+ * every packet loop below is keyed off the live @n_pkts.
+ */
+#define JOCKEY3_PLAYBACK_N	8
+#define JOCKEY3_CAPTURE_N	8
+
+#define JOCKEY3_PLAYBACK_XFER_SIZE	(JOCKEY3_PLAYBACK_N * PLOYTEC_PKT_SIZE)
+#define JOCKEY3_CAPTURE_XFER_SIZE	(JOCKEY3_CAPTURE_N * PLOYTEC_PKT_SIZE)
+
 /* Consecutive URB transport errors tolerated before a direction is given up on */
 #define JOCKEY3_MAX_URB_ERRORS 8
 
@@ -155,7 +187,8 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * @substream: the open ALSA substream, or NULL; @lock
  * @anchor: anchor holding the submitted URBs, for stop/kill
  * @urbs: the URB ring
- * @bufs: transfer buffer for each URB
+ * @bufs: transfer buffer for each URB, allocated at the maximum N; @n_pkts,
+ *	not this width, governs how many bytes an URB actually transfers
  * @urbs_in_flight: number of submitted URBs; diagnostic, must reach 0 after a stop
  * @lock: protects the fields marked "@lock" below; IRQ-safe
  * @dma_off: byte offset into runtime->dma_area, i.e. the hardware pointer; @lock
@@ -175,6 +208,11 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
  *	jockey3_start_urbs(). Once it reaches the limit the direction has given
  *	up: no URB of it is resubmitted, successful or not, until the next start.
+ * @n_pkts: Ploytec packets per URB ("N") the next resubmission will carry, a
+ *	power of two up to 8; @lock. Set by jockey3_pcm_hw_params() from the
+ *	period size and reset to the default by jockey3_pcm_close(), so an idle
+ *	direction never runs at a stale N. Each URB picks the value up at its
+ *	next resubmission; see JOCKEY3_PLAYBACK_N.
  */
 struct jockey3_pcm_urb_stream {
 	struct snd_pcm_substream *substream;
@@ -190,6 +228,7 @@ struct jockey3_pcm_urb_stream {
 	wait_queue_head_t drain_wait;
 	bool stopping;
 	unsigned int consec_errors;
+	u8 n_pkts;
 };
 
 /**
@@ -583,16 +622,40 @@ static bool jockey3_urb_error_give_up(struct jockey3_chip *chip,
 	return true;
 }
 
+/**
+ * jockey3_urb_at_current_n() - was this URB submitted at the N now in use?
+ * @urb: the completed URB, before it is resubmitted
+ * @urb_stream: the direction it belongs to; its lock is held
+ *
+ * jockey3_pcm_set_n() changes N while URBs of the old length are still queued.
+ * Those must not move PCM data. They complete at the pace of the old N, so
+ * transferring the new N's worth for each would run the hardware pointer ahead
+ * of the device when N went up and behind it when N went down, and a capture
+ * URB longer than the new N can hold more than a period or even a buffer.
+ *
+ * So a stream started within that window begins once the URBs queued before it
+ * have drained, at most JOCKEY3_N_URBS transfers later. Until then playback
+ * sends silence and capture is dropped, as for an idle direction.
+ *
+ * Return: true if @urb may move PCM data.
+ */
+static bool jockey3_urb_at_current_n(const struct urb *urb,
+				     const struct jockey3_pcm_urb_stream *urb_stream)
+{
+	return urb->transfer_buffer_length == urb_stream->n_pkts * PLOYTEC_PKT_SIZE;
+}
+
 static void jockey3_capture_callback(struct urb *urb)
 {
 	struct jockey3_chip *chip = urb->context;
 	struct jockey3_pcm_urb_stream *urb_stream = &chip->capture;
 	struct snd_pcm_substream *substream = NULL;
+	int n_pkts = 0;
 	bool period_elapsed = false;
 	bool data_valid = true;
 	bool active = false;
 	bool stopping;
-	int ret;
+	int sp, ret;
 
 	atomic_dec(&urb_stream->urbs_in_flight);
 
@@ -615,11 +678,32 @@ static void jockey3_capture_callback(struct urb *urb)
 	if (unlikely(jockey3_is_disconnected(chip)))
 		return;
 
-	if (data_valid && unlikely(urb->actual_length < PLOYTEC_PKT_SIZE)) {
-		dev_err_ratelimited(&chip->intf0->dev,
-				    "Capture URB too small: %u; required at least %d\n",
-				    urb->actual_length, PLOYTEC_PKT_SIZE);
-		data_valid = false;
+	/*
+	 * The firmware fills a multi-packet capture URB completely rather than
+	 * terminating at one 512 B packet, so the expected case is
+	 * actual_length == JOCKEY3_CAPTURE_XFER_SIZE. Derive the count from
+	 * what actually came back rather than assuming N, in case that
+	 * changes under load or on other firmware revisions.
+	 */
+	if (data_valid) {
+		n_pkts = urb->actual_length / PLOYTEC_PKT_SIZE;
+		if (unlikely(n_pkts == 0)) {
+			dev_err_ratelimited(&chip->intf0->dev,
+					    "Capture URB too small: %u; required at least %d\n",
+					    urb->actual_length, PLOYTEC_PKT_SIZE);
+			data_valid = false;
+		} else if (unlikely(urb->actual_length % PLOYTEC_PKT_SIZE)) {
+			/*
+			 * A short trailing partial packet: use the
+			 * complete ones and drop the rest, but this should
+			 * not happen on firmware behaving as described above
+			 * -- log it once so a change in device behavior is
+			 * visible instead of silently discarded audio.
+			 */
+			dev_warn_once(&chip->intf0->dev,
+				      "Capture URB length %u not a multiple of %d, using %d packet(s)\n",
+				      urb->actual_length, PLOYTEC_PKT_SIZE, n_pkts);
+		}
 	}
 
 	/* Step 1: Safely fetch the pointer and join the safe zone */
@@ -629,12 +713,15 @@ static void jockey3_capture_callback(struct urb *urb)
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
-		    urb_stream->running && urb_stream->substream) {
+		    urb_stream->running && urb_stream->substream &&
+		    jockey3_urb_at_current_n(urb, urb_stream)) {
 			urb_stream->callbacks_active++;
 			active = true;
 			substream = urb_stream->substream;
 
-			period_elapsed = jockey3_process_in_packet(chip, urb->transfer_buffer);
+			for (sp = 0; sp < n_pkts; sp++)
+				period_elapsed |= jockey3_process_in_packet(chip,
+					urb->transfer_buffer + sp * PLOYTEC_PKT_SIZE);
 		}
 	}
 
@@ -651,6 +738,7 @@ static void jockey3_capture_callback(struct urb *urb)
 		/* Resubmit or stop, as in jockey3_playback_callback() */
 		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
 		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			urb->transfer_buffer_length = urb_stream->n_pkts * PLOYTEC_PKT_SIZE;
 			atomic_inc(&urb_stream->urbs_in_flight);
 			usb_anchor_urb(urb, &urb_stream->anchor);
 			ret = usb_submit_urb(urb, GFP_ATOMIC);
@@ -690,9 +778,15 @@ static void jockey3_silence_out_packet(u8 *buf)
  */
 static void jockey3_init_out_buf(u8 *buf)
 {
-	memset(buf, 0, PLOYTEC_PKT_SIZE);
-	buf[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
-	buf[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+	int sp;
+
+	memset(buf, 0, JOCKEY3_PLAYBACK_XFER_SIZE);
+	for (sp = 0; sp < JOCKEY3_PLAYBACK_N; sp++) {
+		u8 *sub = buf + sp * PLOYTEC_PKT_SIZE;
+
+		sub[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+		sub[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+	}
 }
 
 static void jockey3_playback_callback(struct urb *urb)
@@ -701,11 +795,12 @@ static void jockey3_playback_callback(struct urb *urb)
 	struct jockey3_pcm_urb_stream *urb_stream = &chip->playback;
 	unsigned char *buf = (unsigned char *)urb->transfer_buffer;
 	struct snd_pcm_substream *substream = NULL;
+	unsigned int submit_pkts;
 	bool period_elapsed = false;
 	bool data_valid = true;
 	bool active = false;
 	bool stopping;
-	int i, ret;
+	int i, sp, ret;
 
 	atomic_dec(&urb_stream->urbs_in_flight);
 
@@ -727,36 +822,56 @@ static void jockey3_playback_callback(struct urb *urb)
 	if (unlikely(jockey3_is_disconnected(chip)))
 		return;
 
-	/* Step 1: Safely fetch the pointer and join the safe zone */
+	/*
+	 * Step 1: Safely fetch the pointer and join the safe zone.
+	 *
+	 * @n_pkts is captured once here and reused below for the MIDI/sync
+	 * loop and the resubmit's transfer_buffer_length, rather than re-read
+	 * at each site: jockey3_pcm_hw_params() can change it concurrently
+	 * (under the same lock), and this URB's buffer must only ever claim
+	 * to carry as many freshly written packets as it actually filled
+	 * this callback. Reading a larger value at resubmit than was used to
+	 * fill would send stale packets left over from an earlier, larger N
+	 * instead of tearing the ring down.
+	 */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		submit_pkts = urb_stream->n_pkts;
+
 		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
 			urb_stream->consec_errors = 0;
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
-		    urb_stream->running && urb_stream->substream) {
+		    urb_stream->running && urb_stream->substream &&
+		    jockey3_urb_at_current_n(urb, urb_stream)) {
 			urb_stream->callbacks_active++;
 			active = true;
 			substream = urb_stream->substream;
 
-			period_elapsed = jockey3_process_out_packet(chip, buf);
+			for (sp = 0; sp < submit_pkts; sp++)
+				period_elapsed |= jockey3_process_out_packet(chip,
+					buf + sp * PLOYTEC_PKT_SIZE);
 		}
 	}
 
 	/* Outside the lock: the buffer belongs to this URB alone */
-	if (!active)
-		jockey3_silence_out_packet(buf);
+	for (sp = 0; !active && sp < submit_pkts; sp++)
+		jockey3_silence_out_packet(buf + sp * PLOYTEC_PKT_SIZE);
 
 	/*
 	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
 	 * yet, so it carries the idle byte.
 	 */
-	buf[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+	for (sp = 0; sp < submit_pkts; sp++) {
+		u8 *sub = buf + sp * PLOYTEC_PKT_SIZE;
+
+		sub[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
 
-	/* Ploytec Sync byte and gap padding */
-	buf[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
-	for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
-		buf[i] = 0x00;
+		/* Ploytec Sync byte and gap padding */
+		sub[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+		for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
+			sub[i] = 0x00;
+	}
 
 	/*
 	 * Step 2: Safe Zone. ALSA core can't free 'substream' because
@@ -784,6 +899,7 @@ static void jockey3_playback_callback(struct urb *urb)
 		 */
 		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
 		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			urb->transfer_buffer_length = submit_pkts * PLOYTEC_PKT_SIZE;
 			atomic_inc(&urb_stream->urbs_in_flight);
 			usb_anchor_urb(urb, &urb_stream->anchor);
 			ret = usb_submit_urb(urb, GFP_ATOMIC);
@@ -952,6 +1068,7 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
 {
 	int i, ret, first_err = 0;
 	int n_playback = 0, n_capture = 0;
+	u8 playback_n_pkts, capture_n_pkts;
 
 	if (jockey3_is_disconnected(chip))
 		return -ENODEV;
@@ -977,11 +1094,27 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
 		chip->midi_consec_errors = 0;
 	}
 
+	/*
+	 * Each direction's ring is armed at its own current N, which at probe is
+	 * the JOCKEY3_PLAYBACK_N/JOCKEY3_CAPTURE_N default.
+	 *
+	 * Both are read once here rather than per iteration: they are written
+	 * under the stream lock, which is not held here, so a re-load could
+	 * leave URBs in the same ring armed at different lengths.
+	 */
+	playback_n_pkts = READ_ONCE(chip->playback.n_pkts);
+	capture_n_pkts = READ_ONCE(chip->capture.n_pkts);
+
 	/* Every URB of the ring is idle here, so its buffer is ours to rewrite */
 	for (i = 0; i < JOCKEY3_N_URBS; i++)
 		jockey3_init_out_buf(chip->playback.bufs[i]);
 
 	for (i = 0; i < JOCKEY3_N_URBS; i++) {
+		chip->playback.urbs[i]->transfer_buffer_length =
+			playback_n_pkts * PLOYTEC_PKT_SIZE;
+		chip->capture.urbs[i]->transfer_buffer_length =
+			capture_n_pkts * PLOYTEC_PKT_SIZE;
+
 		atomic_inc(&chip->playback.urbs_in_flight);
 		usb_anchor_urb(chip->playback.urbs[i], &chip->playback.anchor);
 		ret = usb_submit_urb(chip->playback.urbs[i], GFP_KERNEL);
@@ -1113,10 +1246,12 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_playback = {
 	.channels_max		= 4,
 	.buffer_bytes_max	= 1024 * 1024,
 	/*
-	 * One playback URB carries one packet of 10 frames * 4 channels * 3
-	 * bytes = 120 bytes. A URB reports at most one elapsed period, so the
-	 * minimum must cover at least one packet, or a period boundary inside a
-	 * URB could be missed entirely.
+	 * One playback URB carries a packet count chosen per open by
+	 * jockey3_pcm_hw_params(), of 10 frames * 4 channels * 3 bytes = 120
+	 * bytes each. period_elapsed is OR'd across the packet loop in
+	 * jockey3_playback_callback(), so the minimum must cover at least one
+	 * packet, the smallest a URB can ever carry (N=1), or a period boundary
+	 * inside a URB could be missed entirely.
 	 */
 	.period_bytes_min	= PLOYTEC_PLAYBACK_FRAMES * PLOYTEC_PLAYBACK_PCM_FRAME_SIZE,
 	.period_bytes_max	= 512 * 1024,
@@ -1134,9 +1269,10 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
 	.channels_max		= 6,
 	.buffer_bytes_max	= 1024 * 1024,
 	/*
-	 * One capture URB carries one packet of 8 frames * 6 channels * 3 bytes
-	 * = 144 bytes; see the playback .period_bytes_min comment above for why
-	 * the minimum must cover at least one packet.
+	 * One capture URB carries a packet count chosen per open (see
+	 * jockey3_pcm_hw_params()) of up to 8 frames * 6 channels * 3 bytes =
+	 * 144 bytes each; see the playback .period_bytes_min comment above for
+	 * why the minimum must cover at least one packet.
 	 */
 	.period_bytes_min	= PLOYTEC_CAPTURE_FRAMES * PLOYTEC_CAPTURE_PCM_FRAME_SIZE,
 	.period_bytes_max	= 512 * 1024,
@@ -1178,6 +1314,8 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
 	struct jockey3_pcm_urb_stream *urb_stream =
 		jockey3_get_pcm_urb_stream(chip, substream->stream);
+	unsigned int default_n = substream->stream == SNDRV_PCM_STREAM_PLAYBACK ?
+				 JOCKEY3_PLAYBACK_N : JOCKEY3_CAPTURE_N;
 
 	dev_dbg(&chip->intf0->dev, "PCM close stream %d\n", substream->stream);
 
@@ -1189,6 +1327,15 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		urb_stream->substream = NULL;
 		urb_stream->running = false;
+
+		/*
+		 * A closed direction is not covered by jockey3_pcm_hw_params()
+		 * any more, so its N would otherwise sit at whatever the last
+		 * open left it at -- possibly a small, period-tuned value that
+		 * has nothing to do with the next stream to open it. Reset to
+		 * the default here so an idle direction always runs at a safe N.
+		 */
+		WRITE_ONCE(urb_stream->n_pkts, default_n);
 	}
 
 	return 0;
@@ -1330,9 +1477,60 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
 	return 0;
 }
 
+/**
+ * jockey3_pcm_set_n() - choose and arm this direction's packets per URB
+ * @chip: driver state
+ * @substream: the substream hw_params was just called for
+ * @hw_params: the negotiated parameters
+ *
+ * Chooses how many Ploytec packets each USB bulk URB on this direction
+ * carries, called "N" below for brevity: the largest power of two with
+ * N * pkt_bytes <= period_bytes. A big period gets the full coalescing
+ * saving, a tiny one falls back to N=1 automatically via .period_bytes_min.
+ * Takes effect without tearing the URB ring down (see JOCKEY3_PLAYBACK_N for
+ * why that is possible): each URB on this direction picks up the new N at its
+ * own next resubmission, so the ring turns over onto it within at most
+ * JOCKEY3_N_URBS completions. Until it has, the URBs of the old length move no
+ * PCM data; see jockey3_urb_at_current_n().
+ */
+static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_substream *substream,
+			      struct snd_pcm_hw_params *hw_params)
+{
+	struct jockey3_pcm_urb_stream *urb_stream =
+		jockey3_get_pcm_urb_stream(chip, substream->stream);
+	unsigned int period_bytes = params_period_bytes(hw_params);
+	bool is_playback = substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+	unsigned int pkt_bytes = is_playback ?
+		PLOYTEC_PLAYBACK_FRAMES * PLOYTEC_PLAYBACK_PCM_FRAME_SIZE :
+		PLOYTEC_CAPTURE_FRAMES * PLOYTEC_CAPTURE_PCM_FRAME_SIZE;
+	unsigned int max_n = is_playback ? JOCKEY3_PLAYBACK_N : JOCKEY3_CAPTURE_N;
+	unsigned int n = max(period_bytes / pkt_bytes, 1U);
+
+	n = min(rounddown_pow_of_two(n), max_n);
+	scoped_guard(spinlock_irqsave, &urb_stream->lock)
+		WRITE_ONCE(urb_stream->n_pkts, n);
+
+	dev_dbg(&chip->intf0->dev, "hw_params: %s using %u packet(s)/URB (period_bytes=%u)\n",
+		is_playback ? "playback" : "capture", n, period_bytes);
+}
+
+static int jockey3_pcm_hw_params(struct snd_pcm_substream *substream,
+				 struct snd_pcm_hw_params *hw_params)
+{
+	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	jockey3_pcm_set_n(chip, substream, hw_params);
+
+	return 0;
+}
+
 static const struct snd_pcm_ops jockey3_pcm_ops = {
 	.open = jockey3_pcm_open,
 	.close = jockey3_pcm_close,
+	.hw_params = jockey3_pcm_hw_params,
 	.prepare = jockey3_pcm_prepare,
 	.trigger = jockey3_pcm_trigger,
 	.sync_stop = jockey3_pcm_sync_stop,
@@ -1485,7 +1683,7 @@ static int jockey3_init_playback_urbs(struct jockey3_chip *chip)
 	int i;
 
 	for (i = 0; i < JOCKEY3_N_URBS; i++) {
-		chip->playback.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		chip->playback.bufs[i] = kzalloc(JOCKEY3_PLAYBACK_XFER_SIZE, GFP_KERNEL);
 		if (!chip->playback.bufs[i])
 			return -ENOMEM;
 
@@ -1495,7 +1693,7 @@ static int jockey3_init_playback_urbs(struct jockey3_chip *chip)
 
 		usb_fill_bulk_urb(chip->playback.urbs[i], dev,
 				  usb_sndbulkpipe(dev, PLOYTEC_EP_NUM_PCM_OUT),
-				  chip->playback.bufs[i], PLOYTEC_PKT_SIZE,
+				  chip->playback.bufs[i], JOCKEY3_PLAYBACK_XFER_SIZE,
 				  jockey3_playback_callback, chip);
 	}
 
@@ -1508,7 +1706,7 @@ static int jockey3_init_capture_urbs(struct jockey3_chip *chip)
 	int i;
 
 	for (i = 0; i < JOCKEY3_N_URBS; i++) {
-		chip->capture.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		chip->capture.bufs[i] = kzalloc(JOCKEY3_CAPTURE_XFER_SIZE, GFP_KERNEL);
 		if (!chip->capture.bufs[i])
 			return -ENOMEM;
 
@@ -1518,7 +1716,7 @@ static int jockey3_init_capture_urbs(struct jockey3_chip *chip)
 
 		usb_fill_bulk_urb(chip->capture.urbs[i], dev,
 				  usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_PCM_IN),
-				  chip->capture.bufs[i], PLOYTEC_PKT_SIZE,
+				  chip->capture.bufs[i], JOCKEY3_CAPTURE_XFER_SIZE,
 				  jockey3_capture_callback, chip);
 	}
 
@@ -1721,6 +1919,13 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	atomic_set(&chip->playback.urbs_in_flight, 0);
 	atomic_set(&chip->capture.urbs_in_flight, 0);
+	/*
+	 * Default N until the first hw_params() picks a period-tuned value
+	 * (jockey3_pcm_set_n()); matches the width the URB buffers below are
+	 * actually allocated at, and jockey3_init_out_buf() primes.
+	 */
+	chip->playback.n_pkts = JOCKEY3_PLAYBACK_N;
+	chip->capture.n_pkts = JOCKEY3_CAPTURE_N;
 
 	ret = jockey3_init_midi_urb(chip);
 	if (ret < 0)
-- 
2.47.3

