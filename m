Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272521;
	b=RfglJz2sSvd/6CCpRW6tSW1ajkgunFBactDZgM3D1PUGumCSpTqwRBmqNeJ7IWxFon/w
	 V/SM6rSm8McRj/jNrwMp2t7OwqYweheec1hw13pNY/kndsd6565PayGMYNd7Ef4hujgpo
	 nh1fj7gNC2lpQwv72XvPCW/P4NjNwB0kV5UxO/n3e7CNt7zJ6X3Tvln3zJKoFFzphMAIE
	 gWiOli5TTA65nvbOZlzFop4hOsWK8BoPnI/2xBi3kKeGt0tCGds81vpQgDYEp243BTsos
	 LFYaBMniJKsW1VV5f2C+CB4gwRDSE75i7Lyo1ilPNfykw03hJf2GqvaPnMz6VXI3FKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6dfDYVAdmVOH4z9aSx6gHUINTNfhEPndc8+5CwJ5Kw=;
	b=SoOJopGhTOpzHJOFrjWoQR+xFme74MGTIqHdxob+3J7tRq9sRVJITzdBG4ltnJ4tgC4b
	 P9JjU8DGjsS6joQhL9AGFGO363LxojUqTjPpK+0xMcS13mpoU/WJhNos0Tx+8zgDd81uW
	 kyk4WHOblXS0+M2PNfoPHNSqyR3rkU4OlpGUHR5tGI+GW9WVVdvQaZC15/xL5LqUoXlFd
	 kgHPpldPuwTl6i0RkjlwXuquhw4jYeTjnwcPiaBRkdgYEGIVqA5Ve67bp0UTnhxvm9MoI
	 bu7nrVWKdElv9LEMFqW8ospywYpgw0Lqbg9GRYdu7TyLnur3VfLRWAajSu9Sh3IoSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZknBEdip;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E92606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZknBEdip
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68025ff7ea2so3069410d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272520; x=1797877320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dfDYVAdmVOH4z9aSx6gHUINTNfhEPndc8+5CwJ5Kw=;
        b=ZknBEdipS6GOoFejvkrqUzubYxOaKPVg6+wJ9zupyMfI5EHXJufFZ1++ARxNWAMbU/
         DOgIOtZnUCyO23UlAS76k47qP42QZbLr8RUE3PDaGHh9D8LpTaLZ2qjxqYj3AJuCSXtq
         sR7TZNTyRV4JzCBgYr66LzCVNdHHWm6UG11ueA9su2SQmmziERavvTqDdigiMekl8BBW
         7XUPurwn4yftTy+WGKmXtXsPLLi18r9ZO5t3/bCSi6tO7Fn+mCMGbpT/k1QcSoaL+1ya
         TLGH8IfbvMg5E37j8kV5Wis7l/ZbpcKFvdq+00ntrSNapytP1EmmJAlB/FnZB3cfNWAM
         2m8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272520; x=1797877320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dfDYVAdmVOH4z9aSx6gHUINTNfhEPndc8+5CwJ5Kw=;
        b=2WSRslq1XDbe29iXBUBgVptpAMUCKJtM4hr0wwwkXW8LKVahXAg71eOH5kLRht4VNm
         sQQXraY/9Gk75VESgS0n4c7OVMBiftnrVghrC+y2EHNAmmWn1ZaRJsezcKsugVR1XIQE
         S7nyuXBAfOLJhnoHw6XCtJO6wjY/B8wYcdHuFY/NJpqsMOH5nYUwXWdePLKPLinKkIkb
         fSP2ZwBSgGye+yuZtV3nlV7lzvQCgjIBojKJd1zzULo32/0mLkXEzW6OoEPZfnr1ky2H
         QH0dn71hOgbb7FxbAI8ns915xkKp2QcKcIdBg5MVVMFPtv2fW0fZVErBUuggOBTVKdkc
         qK7g==
X-Forwarded-Encrypted: i=1; AL+hErFquAGvH4bgd1y5sMUocSGIqVIZSvUEamcQ2D40aGsXGHFNM1gRfSwB7AN+QHMkuSQNEG9+8IsMVdtfcFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMeimCwvu3YDxEIi8uYivdrAjda/KexP6o8iIzJr16uIzGFoYi
	JWSx8n5jLv6HKob5gAkTSGlw04HcC2DpxvSFNYfmHqJNi7D1glU7py3A
X-Gm-Gg: AZFdTZcF4STo7iXHOmgd9nKUBoir+zZqMhJse5nS/b4kXU0f1xjmdjpGLb8THpuQ5kK
	WH1aQ4K4NGARyGIucXyESGpMl3p5x6vNeKyFTbZOJ7o8btKNYeLDIY7xXe8V1bf7ke3zMv/J3U/
	TufHE16b5BegdWfiSVefdBS3fIfWArmh+jacA8aa+uEU+uqQ/8GUK0xXVHtmjMervBxGE7kZrFx
	9gBJr9KpGjMRh81+jfgi064P/fEYsH1Pth8Xdj2jFsOK/SkQ3vwxIRb2P+j+MlT9XS9f3uShqiv
	9Shha6W0p7hjjiFRIVLiJvBHsS362mdRLyfEqCDGAO+UVKdCGhBsmUZP+LCF66W4KGru8bR8sU/
	vqjThZQr/dCsNV/R5AEPQ7Lkdifgr1CrPrffcVs79VGF2eArW5eEkyJphBfr3z/EZjtq0YJyyPq
	T3igbsfn4l711xYWB+gD3qUXhydl3FIgDBbIZJTfw9GpT8ivg1d9QF/wsooLqc++ZGRQ2bf3SbP
	PLe0odrEN2OEuE9kLweqbpxpRUvLOTvsM4poQFPJREMm7ESL4Ekx+tgtgC+1J+iFUbiG1k07DiP
	1bVa7L52XbTwyKV3ib1PFCUV1DohF14a5tXMOFKr0YnJi2yOPv0u7GGDAguFgqxr7Cc0XUU4U+o
	VhVqi+GHT8Awja2MAGZNbDLcseYAzMZqZ4J0N/uYzaORAN250yh3VWVKQ33k4IQ==
X-Received: by 2002:a05:690e:1c08:b0:67e:9b9c:e8f0 with SMTP id 956f58d0204a3-68064485c6emr2570372d50.64.1797272519694;
        Mon, 14 Dec 2026 10:21:59 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:59 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 07/13] ALSA: jockey3: Coalesce several packets into one URB
Date: Mon, 14 Dec 2026 14:20:53 -0400
Message-ID: <20261214182100.412414-8-fvdpol@gmail.com>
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

Let one bulk URB carry up to eight Ploytec packets, to cut the rate of
completion interrupts.

A Ploytec packet is 512 bytes, which is the high-speed bulk maximum
packet size. A transfer of N packets is therefore the same on the wire
as N transfers of one packet, and the device cannot tell them apart.

.hw_params picks N per direction as the largest power of two whose
packets fit in one period, so a small period falls back to one packet
per URB. The transfer buffers are allocated at the maximum. Changing N
only changes the transfer length of each URB at its next resubmission;
the ring is not torn down.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 262 +++++++++++++++++++++++++++++++-----
 1 file changed, 231 insertions(+), 31 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 8c205cb02c234..f4563a824775c 100644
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
 
@@ -145,6 +147,36 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 
 #define JOCKEY3_N_URBS 8
 
+/*
+ * Maximum Ploytec packets per URB ("N"), per direction. Several packets are
+ * coalesced into one USB bulk transfer to cut the completion-interrupt rate
+ * (rationale and measurements in re/streaming_overhead.md).
+ *
+ * The live N is not fixed: jockey3_pcm_hw_params() picks it per stream open,
+ * per direction, as the largest power of two that fits the requested period
+ * size, and stores it in struct jockey3_pcm_urb_stream's @n_shift/@n_pkts.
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
 
@@ -153,7 +185,8 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * @substream: the open ALSA substream, or NULL; @lock
  * @anchor: anchor holding the submitted URBs, for stop/kill
  * @urbs: the URB ring
- * @bufs: transfer buffer for each URB
+ * @bufs: transfer buffer for each URB, allocated at the maximum N; @n_pkts,
+ *	not this width, governs how many bytes an URB actually transfers
  * @urbs_in_flight: number of submitted URBs; diagnostic, must reach 0 after a stop
  * @lock: protects the fields marked "@lock" below; IRQ-safe leaf
  * @dma_off: byte offset into runtime->dma_area, i.e. the hardware pointer; @lock
@@ -173,6 +206,12 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
  *	jockey3_start_urbs(). Once it reaches the limit the direction has given
  *	up: no URB of it is resubmitted, successful or not, until the next start.
+ * @n_shift: log2 of the Ploytec packets per URB ("N") the next resubmission
+ *	will carry, in [0, 3]; @lock. Set by jockey3_pcm_hw_params() from the
+ *	period size and reset to the default by jockey3_pcm_close(), so an idle
+ *	direction never runs at a stale N. Each URB picks the value up at its
+ *	next resubmission; see JOCKEY3_PLAYBACK_N.
+ * @n_pkts: 1 << @n_shift, mirrored for loop bounds; @lock
  */
 struct jockey3_pcm_urb_stream {
 	struct snd_pcm_substream *substream;
@@ -188,6 +227,8 @@ struct jockey3_pcm_urb_stream {
 	wait_queue_head_t drain_wait;
 	bool stopping;
 	unsigned int consec_errors;
+	u8 n_shift;
+	u8 n_pkts;
 };
 
 /**
@@ -586,11 +627,12 @@ static void jockey3_capture_callback(struct urb *urb)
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
 
@@ -613,11 +655,32 @@ static void jockey3_capture_callback(struct urb *urb)
 	if (unlikely(jockey3_is_disconnected(chip)))
 		return;
 
-	if (data_valid && unlikely(urb->actual_length < PLOYTEC_PKT_SIZE)) {
-		dev_err_ratelimited(&chip->intf0->dev,
-				    "Capture URB too small: %d; required at least %d\n",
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
+					    "Capture URB too small: %d; required at least %d\n",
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
+				      "Capture URB length %d not a multiple of %d, using %d packet(s)\n",
+				      urb->actual_length, PLOYTEC_PKT_SIZE, n_pkts);
+		}
 	}
 
 	/* Step 1: Safely fetch the pointer and join the safe zone */
@@ -632,7 +695,21 @@ static void jockey3_capture_callback(struct urb *urb)
 			active = true;
 			substream = urb_stream->substream;
 
-			period_elapsed = jockey3_process_in_packet(chip, urb->transfer_buffer);
+			/*
+			 * No more than the N this direction runs at now. A URB
+			 * still in flight from before jockey3_pcm_set_n() lowered
+			 * N carries more packets than a period may hold: taking
+			 * them all could cross several period boundaries, which
+			 * the OR'd period_elapsed reports as one, or wrap a
+			 * buffer smaller than the URB within one callback. Only
+			 * the first few completions of a stream at a lower N are
+			 * affected, and they lose the excess.
+			 */
+			n_pkts = min_t(int, n_pkts, urb_stream->n_pkts);
+
+			for (sp = 0; sp < n_pkts; sp++)
+				period_elapsed |= jockey3_process_in_packet(chip,
+					urb->transfer_buffer + sp * PLOYTEC_PKT_SIZE);
 		}
 	}
 
@@ -649,6 +726,7 @@ static void jockey3_capture_callback(struct urb *urb)
 		/* Resubmit or stop, as in jockey3_playback_callback() */
 		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
 		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			urb->transfer_buffer_length = urb_stream->n_pkts * PLOYTEC_PKT_SIZE;
 			atomic_inc(&urb_stream->urbs_in_flight);
 			usb_anchor_urb(urb, &urb_stream->anchor);
 			ret = usb_submit_urb(urb, GFP_ATOMIC);
@@ -688,9 +766,15 @@ static void jockey3_silence_out_packet(u8 *buf)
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
@@ -699,11 +783,12 @@ static void jockey3_playback_callback(struct urb *urb)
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
 
@@ -725,8 +810,21 @@ static void jockey3_playback_callback(struct urb *urb)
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
 
@@ -737,9 +835,12 @@ static void jockey3_playback_callback(struct urb *urb)
 			active = true;
 			substream = urb_stream->substream;
 
-			period_elapsed = jockey3_process_out_packet(chip, buf);
+			for (sp = 0; sp < submit_pkts; sp++)
+				period_elapsed |= jockey3_process_out_packet(chip,
+					buf + sp * PLOYTEC_PKT_SIZE);
 		} else {
-			jockey3_silence_out_packet(buf);
+			for (sp = 0; sp < submit_pkts; sp++)
+				jockey3_silence_out_packet(buf + sp * PLOYTEC_PKT_SIZE);
 		}
 	}
 
@@ -747,12 +848,16 @@ static void jockey3_playback_callback(struct urb *urb)
 	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
 	 * yet, so it carries the idle byte.
 	 */
-	buf[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+	for (sp = 0; sp < submit_pkts; sp++) {
+		u8 *sub = buf + sp * PLOYTEC_PKT_SIZE;
 
-	/* Ploytec Sync byte and gap padding */
-	buf[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
-	for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
-		buf[i] = 0x00;
+		sub[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+
+		/* Ploytec Sync byte and gap padding */
+		sub[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+		for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
+			sub[i] = 0x00;
+	}
 
 	/*
 	 * Step 2: Safe Zone. ALSA core can't free 'substream' because
@@ -780,6 +885,7 @@ static void jockey3_playback_callback(struct urb *urb)
 		 */
 		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
 		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			urb->transfer_buffer_length = submit_pkts * PLOYTEC_PKT_SIZE;
 			atomic_inc(&urb_stream->urbs_in_flight);
 			usb_anchor_urb(urb, &urb_stream->anchor);
 			ret = usb_submit_urb(urb, GFP_ATOMIC);
@@ -947,6 +1053,7 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
 {
 	int i, ret, first_err = 0;
 	int n_playback = 0, n_capture = 0;
+	u8 playback_n_pkts, capture_n_pkts;
 
 	if (jockey3_is_disconnected(chip))
 		return -ENODEV;
@@ -972,11 +1079,27 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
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
@@ -1108,10 +1231,12 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_playback = {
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
@@ -1129,9 +1254,10 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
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
@@ -1173,6 +1299,8 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
 	struct jockey3_pcm_urb_stream *urb_stream =
 		jockey3_get_pcm_urb_stream(chip, substream->stream);
+	unsigned int default_n = substream->stream == SNDRV_PCM_STREAM_PLAYBACK ?
+				 JOCKEY3_PLAYBACK_N : JOCKEY3_CAPTURE_N;
 
 	dev_dbg(&chip->intf0->dev, "PCM close stream %d\n", substream->stream);
 
@@ -1184,6 +1312,16 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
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
+		WRITE_ONCE(urb_stream->n_shift, ilog2(default_n));
+		WRITE_ONCE(urb_stream->n_pkts, default_n);
 	}
 
 	return 0;
@@ -1318,9 +1456,62 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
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
+ * JOCKEY3_N_URBS completions. Until it has, jockey3_capture_callback() takes no
+ * more than the new N packets from each URB.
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
+	u8 n_shift = clamp_t(u8, ilog2(n), 0, ilog2(max_n));
+
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		WRITE_ONCE(urb_stream->n_shift, n_shift);
+		WRITE_ONCE(urb_stream->n_pkts, 1 << n_shift);
+	}
+
+	dev_dbg(&chip->intf0->dev, "hw_params: %s using %u packet(s)/URB (period_bytes=%u)\n",
+		is_playback ? "playback" : "capture", 1U << n_shift, period_bytes);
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
@@ -1467,7 +1658,7 @@ static int jockey3_init_playback_urbs(struct jockey3_chip *chip)
 	int i;
 
 	for (i = 0; i < JOCKEY3_N_URBS; i++) {
-		chip->playback.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		chip->playback.bufs[i] = kzalloc(JOCKEY3_PLAYBACK_XFER_SIZE, GFP_KERNEL);
 		if (!chip->playback.bufs[i])
 			return -ENOMEM;
 
@@ -1477,7 +1668,7 @@ static int jockey3_init_playback_urbs(struct jockey3_chip *chip)
 
 		usb_fill_bulk_urb(chip->playback.urbs[i], dev,
 				  usb_sndbulkpipe(dev, PLOYTEC_EP_NUM_PCM_OUT),
-				  chip->playback.bufs[i], PLOYTEC_PKT_SIZE,
+				  chip->playback.bufs[i], JOCKEY3_PLAYBACK_XFER_SIZE,
 				  jockey3_playback_callback, chip);
 	}
 
@@ -1490,7 +1681,7 @@ static int jockey3_init_capture_urbs(struct jockey3_chip *chip)
 	int i;
 
 	for (i = 0; i < JOCKEY3_N_URBS; i++) {
-		chip->capture.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		chip->capture.bufs[i] = kzalloc(JOCKEY3_CAPTURE_XFER_SIZE, GFP_KERNEL);
 		if (!chip->capture.bufs[i])
 			return -ENOMEM;
 
@@ -1500,7 +1691,7 @@ static int jockey3_init_capture_urbs(struct jockey3_chip *chip)
 
 		usb_fill_bulk_urb(chip->capture.urbs[i], dev,
 				  usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_PCM_IN),
-				  chip->capture.bufs[i], PLOYTEC_PKT_SIZE,
+				  chip->capture.bufs[i], JOCKEY3_CAPTURE_XFER_SIZE,
 				  jockey3_capture_callback, chip);
 	}
 
@@ -1703,6 +1894,15 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	atomic_set(&chip->playback.urbs_in_flight, 0);
 	atomic_set(&chip->capture.urbs_in_flight, 0);
+	/*
+	 * Default N until the first hw_params() picks a period-tuned value
+	 * (jockey3_pcm_set_n()); matches the width the URB buffers below are
+	 * actually allocated at, and jockey3_init_out_buf() primes.
+	 */
+	chip->playback.n_shift = ilog2(JOCKEY3_PLAYBACK_N);
+	chip->playback.n_pkts = JOCKEY3_PLAYBACK_N;
+	chip->capture.n_shift = ilog2(JOCKEY3_CAPTURE_N);
+	chip->capture.n_pkts = JOCKEY3_CAPTURE_N;
 
 	ret = jockey3_init_midi_urb(chip);
 	if (ret < 0)
-- 
2.47.3

