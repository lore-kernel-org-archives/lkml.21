Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568427;
	b=KekJlrqeYDwkMJ8rEr7Ehctp6ImdZdhEATLuRecMlZaYcM+BinuwQDcS6ygtJ02jZ2V3
	 mRk3fofwCWLlDkUSnxhvaZKE2ZDW0PeJNhUJmihP5batvC4gIBxUNlMsFCHrrvKiRGGfl
	 3Jiif3Fp0MTb5BGfx0UbM7TEBcK0vPSKGupcB+qCZT0KotsUwagbJ1XwYDffvgoSxFaHQ
	 4pP27MSDjkIoj7XSFRREDzJBQhM1tbA3f4qA2zqk62dAYNlj8+CmGfyFHiPjISWDSBAwR
	 0PkCgrG5fSWADeD1qME9/kR0U33jUlvdWD4MOjc9cJsRfou2OSqo78QoQ4AywLXvptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
	b=GyK8mC4XjcH/BU1M7oyba9yEsHG/vUjrRgnXN7XFkRp8r0wPvy/Z0W/oTVmjrt2F9hXw
	 utGg1C0ZGXnw6W4Kho9aI16hq/47kkJ+P2h1YiWQtybFcSh1Ac1X5EAI5CYkSfCKkG7Uz
	 oTu5JHndaiu8SQn2nQaTCrfiOoUOQAxfkHPRPUTERb2bA7SXl2gtlUJNQzHhHfdo2T4RZ
	 MdM5Nf8TVoCdxO99Wl15OeZdF3zU6uEYe/RUxo4wFcKGlXG/EwD8EhE+GK5iWDFOeFD2s
	 SZHeCD0dkqvJ6J/4RjkNLX2ShceFAreuWMMUJgnEywVv17U4AVGGWUVhqFqXKebO1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E278606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E278606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so8738075e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568424; x=1798173224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=bnu4n7hvjISMHueF2JB0eKsyoI0V0vME7LRDDGmfp6d6f8eu1/OjZqvkLKb4YBfdIv
         xrzkPk9M9HZXlFr3jyI3jjiXTUKF6GVCVDluaqbgT6o/onKVkhJ5hM17949Po9i0Sotq
         07Go9fvgpm+nAtnyyPvRmmFQ3nUfprePnZO4nIiXu8Mv7Pdaxc4K/7ow8W3A5t2nkA+D
         XMclTAQUBO9tc0/vUHttqgYvqu92Hr4DyMk8V9HagXozmUz1xRqBX41U5TuzleDOtYoH
         QI43zotZ6Gs+tgad6Ahv/N9ZxEo3b4lk9/yn04IrAHKyyXgNThCfJVRPfn18mO+7JNvD
         psdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568424; x=1798173224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=n/Et83I13IMMMxdQ58SG87y0CI7O5P6+ktcmOJHJgeLOcXe4ICUAmUfWoB09gJ5WBw
         cd4XiBv+tl5wBMDrS2OMGc6B+TKDHFvKT11pvqFI5A7j8W01oUmdkHtuVjbQiTMzmH08
         Az7PnxCK9lweQEVi+RCdfUeuhWHWDc6wLKaBGQVwt/LqnYCFl/DFNXevBxGQCKGPXzZM
         fjcEMV0UKA2BBa/1sWQ/ojBs0QleZ/Ckqhae1Pgi0ENXSlu9nB9GTT7IuDE3MpP9Rzx3
         FkOCvJNLEEzFr8wFi9ItF7TWNE4oWBnNCj9joEdPp1WPek6aBvFDeTXN8oFPdIXmLMFQ
         QbJg==
X-Forwarded-Encrypted: i=1; AL+hErESdx+sgcvYJCqgZUt4PCR54n0UUa3tAxDYmlNnhYeyZU+E++emFExo9o9/8YSTBjM/1OfMX3VDxEwHBqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmHPh6NoMWvj2TLno0LsJMueCSMdmClElGC6UGndcFiztJk0qm
	dEUKdPo1wV3dWerM0ENuY+zs8aNvnvs9E5twe2Hq7iaGGYZUxbdluOsTNfatT6Or3ro=
X-Gm-Gg: AZFdTZdCHMfWN/KuhegmxxSDr8ll60LxeZK2MHY/nORzAvOuDDdxMYKEMemAJS9fz0C
	/QCHPTyPkiBFZEgZYRuMjndo95bx5dCZw3Uo3CnszKrcuVIK6CuyhRBwFjgZPiW6L6vuqGQcku4
	IWU//zsLQuxweybKFrt4863xpvby7VAKvLog7IhZGBXbuET796ib8Cg+7MTNR5yJabhdw2dYc5g
	KMyKC309P8CjuO9pg6qXZfK1Ucwz/6Px5fthr2bjaRU9GHF7IiAtXiTHAtDUU5P37PMzb93De1i
	o/hpshT7bFBIyBznreZySJRgqL7VZtd0XnEGhoisPx7ucgSxKN03lB6ICn7xdvDCBJz67013MiA
	c23MgtXXbVX8gNQbH+zsMx/foFwp8t9oqAfksUNQMPwdQ0NzsSC12VLy4Oe4Q2ecJmLxTZWREkY
	NnBMHVdkBDcF4F6Lmcp080cMdqRyTnlX0V3iP2VdIo+ZCTEdY4uSs45GMAYW6AkkZxpa8wL0z4k
	D0Pa9z3VU6tVKxkTko/Rareyy6qf5T6QATx0drsCzM+Vm3Y5W+EvkfbeAD6E0htI3GcXM2sD6/d
	s3JCHPKz5Ydh66FDvl5wIWBzsIKOm0DWX3aIlPB+GFMIEmRe2I0O3Br2oKGzoKoe14H0E+tUS1X
	B98nT04kzjJbaDbq6VNE8gnzQldVvOcip2j9KBdXHur95LUHmneAk2oCW4YNMvkX2cEhpLF/Es9
	XQDf0pW7bEfwMIg+DaDY0zLQCQM69QHQkVtwIfL9V8t5zc0mGnhOQMYkI18gAn86Iq/Zn5DT9nD
	RlE4TnQCZfGDq4Q4/zAkKExkJCMUgI=
X-Received: by 2002:a05:600c:4e15:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bd9e0efb50mr63432875e9.5.1797568424512;
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm250701045e9.1.2026.12.17.20.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: emux: Fix dangling SoundFont zone on GUS load failure
Date: Fri, 18 Dec 2026 05:33:43 +0100
Message-ID: <20261218043343.53670-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

load_guspatch() links the new zone into sf->zones in sf_zone_new(), then
calls the sample_new callback.  If sample_new() fails, the error path calls
sf_sample_delete() and kfree(zone) without unlinking the zone, so sf->zones
retains a dangling pointer.  A later SNDRV_EMUX_IOCTL_RESET_SAMPLES or
soundfont clear traverses the list and frees the zone again.

Unlink the zone from sf->zones before freeing it on the error path.

The failure was reproduced with a QEMU kernel harness using an EMUX test
device whose sample_new callback returns -EIO; slub_debug reports an
object already free in snd_sf_clear() after RESET_SAMPLES.

This deterministic load-error path is distinct from commit 34e3e04b8a17
("ALSA: emux: Fix UAF of soundfont zones at note-on") and CVE-2026-99990
("ALSA: emux: Stop voices before freeing zones in all cases"); it still
reproduces on 7.3.9.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree EMUX test
  device; no physical EMUX hardware was available.
- Before the patch, SNDRV_EMUX_IOCTL_RESET_SAMPLES triggers slub_debug's
  "Object already free" in snd_sf_clear().  After the patch LOAD_PATCH
  returns -EIO, RESET_SAMPLES returns 0, and no warning is produced.
- Trimmed raw log excerpt (logs/soundfont-before-fix.log):
  [    0.645474] BUG kmalloc-part-06-192 (Tainted: G           OE      ): Object already free
  [    0.645476] Allocated in sf_zone_new+0x4b/0x110 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.645512] Freed in load_guspatch+0x7f1/0x870 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.678888]  snd_sf_clear+0x4f/0xc0 [snd_emux_synth]
 sound/synth/emux/soundfont.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/synth/emux/soundfont.c b/sound/synth/emux/soundfont.c
index 42d1f33..7ce4167 100644
--- a/sound/synth/emux/soundfont.c
+++ b/sound/synth/emux/soundfont.c
@@ -321,6 +321,19 @@ sf_zone_new(struct snd_sf_list *sflist, struct snd_soundfont *sf)
 	return zp;
 }
 
+static void
+sf_zone_delete(struct snd_soundfont *sf, struct snd_sf_zone *zp)
+{
+	struct snd_sf_zone **pp;
+
+	for (pp = &sf->zones; *pp; pp = &(*pp)->next) {
+		if (*pp == zp) {
+			*pp = zp->next;
+			break;
+		}
+	}
+	kfree(zp);
+}
 
 /*
  * increment sample counter
@@ -1028,7 +1041,7 @@ load_guspatch(struct snd_card *card,
 			 data, count);
 		if (rc < 0) {
 			sf_sample_delete(sflist, sf, smp);
-			kfree(zone);
+			sf_zone_delete(sf, zone);
 			return rc;
 		}
 		/* memory offset is updated after */
-- 
2.56.1

