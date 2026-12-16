Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459556;
	b=oqIs3F3Es1QR/3kbUoZHTLRp+zy+sFavjbY3ccSRi4LHfEQTZqZAiThZJzuz6gYoEYKK
	 xJOBAhi37TmVJBoHiCvlbEGeDkPAmAI396stBffVX2Fyys/1DZhRxOw1fJcmrJXlp7Tuh
	 e84/MWyyWZUo6j3b3oibLhQFBmTxBmw+eCcPFEsgcxPpk4UP5scAVlE3DLkup1GBP9pwL
	 sHlu22LMJgR45gaVsnpmTlSIBynjosOy01N0kzt3Q0w5G6E3BJ1efIDhWFsIrTTwr0Pjh
	 DB8zF46V7n76JKB9ncfXuTstfzdQAIV8r9/SLkCToNOUejq1EyLasFT4c+n7ys38xsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
	b=auaZQ8OHP2xaq2xiwt3c4WcQwbsNMy2w3xsJKkWdZFsJ/ZUFCHZt9FqUBMuPuJB7vaUJ
	 XxB05f91K3s+xlDMD+8zP5GOBwkUJYdqqrGQu977zeoH4RKgWJg7gBMfFFn4Tb6m0txeB
	 zj7aBeAo0kXFLEYOyEpMFBwWb3R7F57qyoQw6dBuBXByDRX4EP7XaQ8jsimp7fJNjHzq3
	 7M5Bfn7uh+LvO9X/eoRvw46gsKEVnxDpN0ujGyIcpLxzGCB45OhPnyb17P2yHw5jh6kY3
	 /vA8zoFxdS4i9kLl1g+Tg5Hk6q2DME67tNQX4f0iVMPKFFpMCazSdFvfIItFqvcVB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jd/oeb0G";
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC4B606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC4B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd/oeb0G
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-53ec2cc397aso80653b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459553; x=1798064353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
        b=Jd/oeb0GuR1cEKFvFC9APUVIA9Ms7tzDu1aK+MtMJi6Pieehn2OVUbtq2etNSi8tGQ
         WXdQSG93jNFoVLh0JEaYW3af6KkfqLTVQDlxLZ+BQfBZYBiJVsF16Drrj7QCOU81sRP1
         KPKu4x0kgVnsEkn1KqWlPC4iTopNOlW0ac9Sij4VQooaH0GXM6I75ML1PsKUOve7Erzv
         H5ioPbpkLz7ojJC2Vg8VzkbiMvXeBfH6qCEkHUaqaLhtQ63JcHU9NIcuikX8osHcoGcZ
         6QFiQQwAbODdzWBUNcDbO2mnTu3qHU4Mi9jCmu+0I2f30/JO7NnaEd6J6MCp3B4bCW0s
         dpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459553; x=1798064353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
        b=gevL1ZliEClu9Wu+IZwaqk69z+6cRnQSrKY3g2rYtqZPtrcetYPNLGVynZmlwNdIFr
         GP9UC9SO3L1cOTRgnrIMxezYew18jStzDCD5v8OLuujFl5kUiqvVVdmgXjoguYVdujuf
         0wlmGGoMhEN5QCMD5LrHsaa4kiDVRDUxG8W4X1VE7n06AIOU7osXiTD9qWCzmimYaWDf
         b3OHbWWFH6UFVtsjHYRdnSZ3E5+yTjywL4iOHs2BtYusyCHHd4nJclvtbvFQhIVZGfiC
         Y7nvp8wta57HdIKmd5aXUSA7S33kdHyOQPaV1SOm3K25Rev91jrGW6cXhlew/drkNuVT
         wQoA==
X-Forwarded-Encrypted: i=1; AL+hErHBAbvy5qDTjPyglZ/R/7lkL30grYZCxMqEE8H+7lYAtnPMRj6hBs7EbHWqf6gFHVdGguVYDAFMHqSW8pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHo3OYo0/vjumWZ4bB+lURNk7SvcbMfLzrDNsJ93kCBSoiuBVw
	lEHd+NEmOi7yx7u0lv7CBpo1O2aE72m6z2JgPbX9CI9yjyNVJQ6cJzsV
X-Gm-Gg: AZFdTZcC8a3/89eMTE7AFpncvB9KiAZsRR/+ubLA+3E60QnW1jKowVaBIWvFINhPgqs
	C7g8R9dJ8yqgYUrGo73Fm0tDpNzS9IsxrW7J/i+88XDVCMbOKSBZDyzia3UhDVilr5XFzgJUn2n
	8S1/fjWEWm/KtdGU3Q7uNWyZxQb7as9C+Ac6/llSALokOVPeql5IPK/NZmQdU1wZhT1Tfu9AUll
	VnGOIJ1A805Xn24prjn0MtV887wOwANYsv1Vjq1/33sBqoR/uxqx2411mSCV9ppjuAjcoYo6Imv
	nE0nfP9OLlzk5NeH6SWiTUa3VT90rpE7PYoAvSnalZx1mwF7vzJcC1vrBuvu8NPPaxP4j2eIwfw
	/YZuo5H4i3PJmf/ZPOuq05bhZ7OMuOmb1l8d7IiSp2sVQ99JwhEGwo9ncfBC4tJVh0Fh1LRX/qu
	XbbKv+3UVX1KZKkUn3VuebXxHXKdjswdYcG+02Ctq2rCZxhjCaebOoO6Dfbr5tdgb8frRpHRrEW
	7yMA/r4LEGqE0WaLWht7CsMcK4ERsDqDfhF7iiga35xURU7+i9Dv6WCrInKOXRtG7cTwem7QKUh
	CcD7ga6XCzlDWT4+/HFgdKTHK4AYn/8M+jwnM9gz2Npy460Pk5DYQrkP2yAHBI+zApY=
X-Received: by 2002:a05:6808:15a5:b0:523:dee6:7ae0 with SMTP id 5614622812f47-582426c3a0emr3425912b6e.58.1797459552855;
        Wed, 16 Dec 2026 14:19:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5255485b6e.12.2026.12.16.14.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:19:11 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Wed, 16 Dec 2026 16:18:53 -0600
Message-ID: <20261216221853.943461-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-273235@kernel.org>
References: <sashiko-outbox-273235@kernel.org>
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

Hi,

sashiko-bot found that the resume callback can send a value that was
never in the cache. I think the finding is right, and the patch below
fixes it on top of v5.

Takashi, would you prefer this folded into patch 22 as a v6, or
applied on top of v5?

Christian, can the EVO4 runtime-suspend on a normal desktop, or does
another interface keep it awake? On the iD14 MkI, usbhid keeps it
awake, so this path needs a test setup there. If you have time on the
weekend, a run with this patch on top of v5 would help too.

The finding:

- A get or put sets the cached bit before it stores the value.
- A runtime resume that a PCM open triggers does not hold
  mixer->lock, so a get can fill an empty cache entry while the
  callback runs. The callback can then read the initial zero and send
  it.
- For a mixer crosspoint, zero is 0 dB. A read alone can therefore
  set a crosspoint to unity gain.

This is worse than the race named in the commit message, where an
old value replaces a new one. The generic code has the same order
(snd_usb_get_cur_mix_value() and snd_usb_set_cur_mix_value()), but
init_mixer_values() normally fills its cache at probe. The Audient
driver does not read the crosspoints at probe, so the window is
easier to reach here.

The patch below stores the value first and sets the bit after a
barrier, and reads the bit with acquire ordering before the value.
It goes on top of v5. It does not fix the race with a put that
changes the value; that stays for the separate RFC thread, for all
drivers.

With the patch on the iD14 MkI, system resume sent the same 69 writes
as v5, in the same order. Ten runtime resumes completed without a
failed read or put, and the final control values matched the initial
ones. None of these tests forced the reported interleaving.

Thanks,
Will

-- >8 --
Subject: [PATCH] ALSA: mixer_audient: Store a cached value before its cached
 bit

A get or put sets the cached bit of a channel before it stores the
value. A runtime resume that a caller without mixer->lock triggers,
such as a PCM open, can run the resume callback while a get or put
fills an empty cache entry. The callback can then see the bit, read
the initial zero and send it to the device. For a mixer crosspoint,
zero is 0 dB, and the Audient driver does not fill the crosspoint
cache at probe, so a get alone can set a crosspoint to unity gain.

Store the value first and set the bit after a barrier. Read the bit
with acquire ordering before the value, in the callback and on a
cache hit.

This does not fix the race of the restore with a put that changes
the value: the old value can still replace the new one, as in the
generic driver.

Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-273235@kernel.org
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 47 ++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4cfa67f10a40d..7dbc10b4180f2 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -639,6 +639,30 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	return ret;
 }
 
+/*
+ * A resume callback can read the cache while a get or put fills it (see
+ * snd_audient_resume()). Store the value before the cached bit, so that a
+ * reader that sees the bit also sees the value.
+ */
+static void snd_audient_cache_store(struct usb_mixer_elem_info *const elem,
+				    const unsigned int cidx, const u32 value)
+{
+	WRITE_ONCE(elem->cache_val[cidx], value);
+	/* pairs with test_bit_acquire() in snd_audient_cache_load() */
+	smp_mb__before_atomic();
+	set_bit(cidx, elem->cached);
+}
+
+static bool snd_audient_cache_load(struct usb_mixer_elem_info *const elem,
+				   const unsigned int cidx, u32 *const value)
+{
+	if (!test_bit_acquire(cidx, elem->cached))
+		return false;
+
+	*value = READ_ONCE(elem->cache_val[cidx]);
+
+	return true;
+}
 
 static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 			const struct snd_audient_ctrl_type *const ctype,
@@ -653,11 +677,9 @@ static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 		return -EINVAL;
 
 	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE) {
-		if (test_bit(cidx, elem->cached)) {
-			*value = elem->cache_val[cidx];
-
+		if (snd_audient_cache_load(elem, cidx, value))
 			return ctype->len;
-		} else if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
 			/*
 			 * GET_BROKEN controls are write-only: an invalid
 			 * cache entry does not trigger a GET.
@@ -678,8 +700,7 @@ static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 
 	*value = val;
 
-	set_bit(cidx, elem->cached);
-	elem->cache_val[cidx] = val;
+	snd_audient_cache_store(elem, cidx, val);
 
 	return ret;
 }
@@ -714,8 +735,7 @@ static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const elem,
 		if (ret < 0)
 			return ret;
 
-		set_bit(cidx, elem->cached);
-		elem->cache_val[cidx] = value;
+		snd_audient_cache_store(elem, cidx, value);
 	}
 
 	return val != value;
@@ -1016,6 +1036,9 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
  * device. As in the generic driver, a put can therefore run at the same time
  * if a caller without the lock, such as a PCM open, triggers the resume. The
  * old value can then replace the new one on the device and in the cache.
+ * A get or put can also fill an empty cache entry during the restore:
+ * snd_audient_cache_load() then gives the value that it stored, not the
+ * initial zero.
  */
 static int snd_audient_resume(struct usb_mixer_elem_list *list)
 {
@@ -1038,12 +1061,14 @@ static int snd_audient_resume(struct usb_mixer_elem_list *list)
 	for (i = 0; i < hwchan; i++) {
 		const unsigned int cidx = base + i;
 
-		if (cidx >= MAX_CHANNELS || !test_bit(cidx, elem->cached))
+		u32 val;
+
+		if (cidx >= MAX_CHANNELS ||
+		    !snd_audient_cache_load(elem, cidx, &val))
 			continue;
 
 		if (!failed &&
-		    snd_audient_raw_set_one(elem, ctype, cidx,
-					    elem->cache_val[cidx], true) < 0)
+		    snd_audient_raw_set_one(elem, ctype, cidx, val, true) < 0)
 			failed = true;
 
 		if (failed &&
