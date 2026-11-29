Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911597;
	b=Q3BngG9oIbdct+kR95zeHDHW6tywE8XvbmOyRjK4VRi5DNra/PjIYFTV5SDaDuo4D34u
	 j/UVg8ru08PWPY+XUi1gzzROf8+EN4zhFYZPk6d1Gfm61DuWdRGTsrnIOFyGQir7P/VU6
	 s3X2mnGD1kjKth5g279xBw/JXrgD9j3gjE+IZyeq9CPWcAUVekUxxmE5GLCaVFymO5jP2
	 YIgGYuBfdI28vwLyJCDDkx+uTk3T0OsIAGxvOrbOMiDrs6DTLhoS+CsDd+0nRlX+UcKHR
	 IQwFuSqnrrnYIQNU7r+qMj60TWOy393gZCSj9WDMDb5bPYrZHpJJQQHMAzPn9SnSFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
	b=YOhS63RtCNKTq6TTJyJQlE016bf39WW2SKu7XPmQdVfy8qbGSMUOa+RdAcuHN3CfCUaU
	 CQL2Ls7AkvSRrDWFyvPJWhrR2iS5kW9j3gxvtAe1f/bgfZbrqxlrgdnkQ2HHKyhJodVJM
	 J1/vVFaDDXA4oD3nypvgEKZtfmJUjGYxsNVPsCTY/hcaal4TSMqaO/W+x/KlB1+8VP35X
	 PB1SZbdkyEYcziLTsSkenWXpr3IXzkzxRmhniNbZqhF6T2+VMnfvIBSWM9TulglIGlq3J
	 Jey0qLg5YwGyoDY9MmpMiR0b7bn7nBuPpD/LLOHsZzask15CwHz61K00UnQtwdNIEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99E2606A339
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6235786f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911595; x=1796516395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=cQznylAjI9VDcE30aH8aUIKlVtLVKRZC5J1/Lb/QkyT+bSUY4qTBAxkBcDC/lwLmdX
         2Y4gXQyl0iXSRPt5TBrcaFWNLjGKLHwkmyBmcUuvDsEuIHVygRyWxebXJ+XDrScjecNj
         leocvHP+OVG+DKIU+rG5mzrSaMS+dSUYA4t9BrO53ZHm7dXmG5aqGHolNIYBOxSEEKWu
         /lPRqTTjtz1Mp3Z50Np0lclyQFjG5awgNKYjIrtXVeNVfDrq9VSwd2jEBbJDSK71nERT
         dV7DoZSqiJKgR+lt8eN2+X+yhPFLNFODKC9Zln5B4TBCe7phqBQ2hPSPtp4YqTttEnri
         /cYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911595; x=1796516395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=e01kYSbN3wMLqCs449E5xBkkULTMnIuByt0BgUmJ81JALPGGDmGPydckPb7Z3DRTep
         GkcXGQwwdGkPWgVekVIAeSjNR+NBTmMpQVTj2DCF29ksc/loVYuVkparWMGoYH0mT+FF
         rsiJGTB6/ujcMXI2WenZMcRkg37UkWEASBNG+e50zOES3298Q3G/3GkF/j4HaOGsf022
         jz65NjQzYcF2qNCJ6hgu1ca+1Q6ho3PuZXbjtM7U6bfOjMD2VG8EmJQWhepzxQkDw6O6
         Tg/hDwygY5VgOnAgfC5Inq0/eyLkNcFwZ95uCFVqyVoVS/WDtl3EGlvzqLdT/8EJ+KlI
         UScQ==
X-Forwarded-Encrypted: i=1; AL+hErHu6J42QrGXp9sGO416Xjis2Q5Mt3R7KGWtY8f+HjP9VqMdJL35tNcIv+S7uvha2Pn8oz3O0QjVvbt5lEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f27TyMYslrz8Lbf2uHRB07fhibKMzmK8ZtMttdnrvPQszS1DY
	fiQ73E1Y/1AXH7lDD1KYiCu+AHIdk3GG4mbed6rD1R7k1dfHqAdRq9Qs
X-Gm-Gg: AZFdTZf+JU6w0e1O5toWIRgQm1Ynl2AOLFsNvkkwuduYW158j101HRfnJlD8yPPKpx2
	XwH0C1cHa4BC5sMTq/VXAyMSzIx/A0vM6x5Rhf+u91jYJOcrUgWPhTrTIPSxMiMI3sRvLI9lrRo
	wrKAOVqLf4YpdG20O4BqbXQd6Mvgay7yIQ3BmZESSvFnP+elA8VKF96JSjKxVKgLHWRMLbBG/iw
	Ff0M5rO5AfFCIzeWn9FZ9xfldViK5onglbkv6Z5wdgp7h+CZuC1uEuKp5ckfYXmK26yKx9s1yQ6
	13+vpl/lf5JDTZ0KI6voJ0N0LwGSLM6kuaCnkQ21zGtXmcdvjy7yMhOWMp+fAYJ4IV/SZ8AhXjZ
	GXJeh277oPM29IDDKDzynijnIJ52VQSIO40lHWadwRb+fiOwByNXPWP3MrhoSUFAnm9UD4od8yM
	jRkrmdSNqu6Ii7zZNeR5cfgU66weP+zgbe9ENMcUSzLmWoPpPSCFrw87cqJyufdlysePsSIvsUI
	QPNTxilrMxaXOmCMoy6xjewPReortJ/88n0Vvi+aPWmPR9GBeMwgIgpntJCgShlv5k/H0BYUbq0
	GesVP0U202DITZjsLlGl1mwOdmRwQJlQavjJ/gJbCJXI3C/m2gcU/tHVddfzeUFjFpM6m3QstcN
	OF6LmuA8xGeK1pVg9inJE
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr703514815e9.12.1795911595135;
        Sat, 28 Nov 2026 16:19:55 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN
Date: Sun, 29 Nov 2026 03:19:51 +0300
Message-ID: <20261129001951.991080-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

q6asm_dai_ack() tries to queue every available playback period to the
DSP in a single burst via q6asm_write_async(). Each period sends an APR
packet using rpmsg_trysend(), which can fill the small SMD FIFO on older
SoCs such as MSM8916 and return -EAGAIN. Currently q6asm_dai_ack()
treats -EAGAIN as a fatal error and aborts playback right at start.

Extract a locked helper q6asm_dai_queue_playback() (initializing
prtd->lock in q6asm_dai_open(), which was previously only initialized in
q6asm_dai_compr_open()) that stops cleanly on -EAGAIN without advancing
queue_ptr, and call it again from ASM_CLIENT_EVENT_DATA_WRITE_DONE once
the DSP hands a buffer back. Also wrap queue_ptr against
runtime->boundary so long-running playback does not underflow.

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Fixes: e386c2cf3df2 ("ASoC: qcom: q6asm-dai: schedule all available frames to avoid dsp under-runs")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb..a21b93c3e 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -179,6 +179,42 @@ static const struct snd_compr_codec_caps q6asm_compr_caps = {
 	.descriptor[0].formats = 0,
 };
 
+/*
+ * Queue the periods the application has written so far. Each period is one
+ * APR packet sent with rpmsg_trysend(), and a burst can fill the small SMD
+ * FIFO (-EAGAIN). That is not an error: stop and retry when the DSP hands a
+ * buffer back (DATA_WRITE_DONE).
+ */
+static int q6asm_dai_queue_playback(struct q6asm_dai_rtd *prtd)
+{
+	struct snd_pcm_runtime *runtime = prtd->substream->runtime;
+	int ret;
+
+	guard(spinlock_irqsave)(&prtd->lock);
+
+	while (prtd->state == Q6ASM_STREAM_RUNNING) {
+		snd_pcm_sframes_t avail = runtime->control->appl_ptr - prtd->queue_ptr;
+
+		if (avail < 0)
+			avail += runtime->boundary;
+		if (avail < runtime->period_size)
+			break;
+
+		ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
+					prtd->pcm_count, 0, 0, 0);
+		if (ret == -EAGAIN)
+			break;
+		if (ret < 0)
+			return ret;
+
+		prtd->queue_ptr += runtime->period_size;
+		if (prtd->queue_ptr >= runtime->boundary)
+			prtd->queue_ptr -= runtime->boundary;
+	}
+
+	return 0;
+}
+
 static void event_handler(uint32_t opcode, uint32_t token,
 			  void *payload, void *priv)
 {
@@ -192,6 +228,9 @@ static void event_handler(uint32_t opcode, uint32_t token,
 		break;
 	case ASM_CLIENT_EVENT_DATA_WRITE_DONE:
 		snd_pcm_period_elapsed(substream);
+		/* Push the periods left behind by a full SMD FIFO */
+		if (q6asm_dai_queue_playback(prtd) < 0)
+			pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
 		break;
 	case ASM_CLIENT_EVENT_DATA_READ_DONE:
 		snd_pcm_period_elapsed(substream);
@@ -321,19 +360,13 @@ static int q6asm_dai_ack(struct snd_soc_component *component, struct snd_pcm_sub
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct q6asm_dai_rtd *prtd = runtime->private_data;
-	int i, ret = 0, avail_periods;
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK && prtd->state == Q6ASM_STREAM_RUNNING) {
-		avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;
-		for (i = 0; i < avail_periods; i++) {
-			ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
-					   prtd->pcm_count, 0, 0, 0);
+	int ret = 0;
 
-			if (ret < 0) {
-				dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
-				return ret;
-			}
-			prtd->queue_ptr += runtime->period_size;
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+		ret = q6asm_dai_queue_playback(prtd);
+		if (ret < 0) {
+			dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
+			return ret;
 		}
 	}
 
@@ -395,6 +428,7 @@ static int q6asm_dai_open(struct snd_soc_component *component,
 	if (prtd == NULL)
 		return -ENOMEM;
 
+	spin_lock_init(&prtd->lock);
 	prtd->substream = substream;
 	prtd->audio_client = q6asm_audio_client_alloc(dev,
 				(q6asm_cb)event_handler, prtd, stream_id,
-- 
2.43.0

