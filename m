Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944034;
	b=kBkcscCcBf7rIyMqcN/AGuxmuRixhpRHgvm1+VIYbmnBleD/ae23eveZvimWX7l9SY1y
	 UtG+uPot6eaBGsOb+yIxIEwggJM+5yVZAdZ7quTU7mPIQp29kjUximBR71z9MwSbi2Kju
	 5czOlI21UPmRiwpfDk3laku9ucO+0cJbYP/lJA/PCXoi7q22JDwd+SV1sqfHJgXlmN1V7
	 HhzmtDO6U4hiulnZQlbQI4OL6xLXvZIo5dKlAyhKsNupUoyHlhN44l7rJ8JMNHoEwUIsa
	 bNSE/84mfUXeyRClcJHo+Cyws0XZj18xSC3n7MwaF7dSAG9KsaVzM826zcLmsXguccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
	b=gWQtOigHAyZlxlAXHlJOMLSlmjDWJu0b6sDp4ToO7CkJPEfGlZDGvHANk1i5KHOFPagq
	 IVbOpmfHjibaJhyXJYPe7nQ69dyN2Fv4Balxbdp+q0l/AguzB4WZJfEZwQuyTFgk30qu4
	 ZZvg8f2GW3NKciIEtOopSle+dyOiamxlK4bFdy1wslOYjxAPyWcuspPCgRVL9TNfc2ovo
	 kKGVU2IBen+VLdbi/E8ucSwcHD8PriIHZ2LhpLBAWJt32dD+NgH+VYaZ+1bGzl546suFZ
	 uX7c2PN4UHprWItNQvX3er46Dn7JRhAoTVg/BhFOXJG8aSneo1ENR0xQFW3zbMply3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz2av0E;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7363D606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7363D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz2av0E
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3974508f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944033; x=1796548833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
        b=kxz2av0Ei3fDPxtYupTdGk4vGQiwa+TJ8l5OgqgB9UNLo7ZuDKZu4C85oRP3ykY7br
         S1Bs92l1PG36yIloIvDoNFtKuo5t8ZQDggQ3DE1EjtDwdba8Qs7ttERHWBjEteeCnsSi
         Ht7xpOdWfpCUXSc54Xgj6JlLVLKtCPmWaAq25kbWCrfR4NSDeAgEkLxo5oLzhgSyCSsp
         Yp6gadrkOldeqqLfYiRnJpjOut45dAqWZuL4awVSQ2OQjJCpjdl/yqP5Dq08JujrqgC5
         GEPvIZ8BCl80Dz0b0pSF932W5vt0ydfwM3qpALoelrimkPWajSnUYekwlKROB2HND/Q9
         4Aug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944033; x=1796548833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
        b=ZyCmsJNou6quJxPjunaxmwtcpDmSoyabDDSROj3ukd+8it5MW32YUdDJIPUN5g7rbO
         ODRgSIFnE5F8rM9MbdiRdo1AbQB+nfxR9A9QE5w3GRDXBUYS1DrEI4lcsa9V/79q6ecL
         NwnrRS+QOGA7Gfp3RztLIZ7h5bdhyCE8ivDZ62Ci5vFG8lwXlIT1VES5UF3p5VzwZW6l
         KTcZnbedzY3PP7xb5Aq1onn+39o64bjFq18fzRrfJWUQL0WMaU2CGyi1x7ut7UOM1fVk
         LzPNQx8vEp6sVGNlpbvWSQzCbqlgI038ULSjYEGEQS7YZmfhQNcdT6ULY026cHNNHKp3
         Kcbg==
X-Forwarded-Encrypted: i=1; AL+hErEVTsmZFxLkwHM5BfVoQOhxDaXApnQNWA5WxZutYcr2fTSz8oIA4iEDCjtVNNsc4TnWrucIJ8CzXollqz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xtKm4LIHMhEO3KSh6NmlNCoGWHkyfUqs1PX6TMlSe5yrzPefp
	GUWx+WKQG+WqXjtDbTAFKgID6smd2D7MeLzPfYSNGQDIoIUpHp6UoZAG
X-Gm-Gg: AZFdTZfoX7EYxa/4i/6yquNFX/NOkOsEL0N/Ma1HeofZtGdHH1Jsifi4qmIUQk9uIxR
	4kh/74Nb31qSk/6nITWuvP5C6TLYbXHxrQBDWXtTjKDpPMc33U1VTL6eA7Fk0fgEx7mjVa+OGOJ
	7Q3meW8kGwnw9pzLkrEzqlxHpG5Kl9608UBqeNdntseOF+DanQV/RsJeSH5dMUl+m+rvCrHOmJq
	Y1x4V6X/CFNJJIV/nIZXthHoRHLKjO9s0mY8SgHgoubYblgG6OLgNakEtaGQ689A+PAp1Gw+G0l
	Ipw/mYcl8EBvnkden6QokZ1Fy10CngKfMhS3Lv71HIn/3RrIMNZJq2qAyVQAybKF5EuiR8KyoSD
	kAx1mGcSyXUFHWuJ4n63RI/jayuxnZfPFwg64BgAgEebcOvKSpeMIXnYpHcNRydLV9fpB84oLqC
	BIFiultycRcDNI90jSmkcohEJQJOebdYd2d3i4vsuQRoeRRNJRTxsnvfO9LUi8rfBJYjlq5+f5X
	VKNYPK7FHgHab8B4Avv1xz1jasnbzSvFlQ4UuZszEP40CN0U3B9aWbon+KwqB1OJiMisJcL6xCB
	Lo2XY66HMZ5IIJMok2/dTCWWXsAmKFP91fkOsYzsPSX+4p5h1EKRr1r8xz+u2NhvpaAqbWVzyd4
	=
X-Received: by 2002:a05:6000:26ca:b0:4a9:faef:7aae with SMTP id ffacd0b85a97d-4abafd02fdcmr64172712f8f.5.1795944032682;
        Sun, 29 Nov 2026 01:20:32 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:32 -0800 (PST)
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
Subject: [PATCH v3 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 12:20:27 +0300
Message-ID: <20261129092028.239529-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011802.1025539-1-vlwwwwww@gmail.com>
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

q6asm_write_async() and q6asm_read() increment port->dsp_buf under
ac->lock and release the lock before calling apr_send_pkt().  If
apr_send_pkt() fails (for example with -EAGAIN when the SMD FIFO is full
during a playback write burst on MSM8916), dsp_buf has already moved on
even though the DSP never received that buffer.  Subsequent writes then
send out-of-sequence period addresses and tokens, and any retry skips the
failed period.

Hold ac->lock across apr_send_pkt() (which is atomic and non-blocking via
rpmsg_trysend()) and only advance port->dsp_buf when the packet was
actually accepted.  Also clear port->buf and port->dsp_buf under ac->lock
in q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
and reject q6asm_write_async()/q6asm_read() with -EINVAL when !port->buf
or !port->num_periods, preventing races with concurrent unmap.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Fixes: fdbb53d318aa ("ASoC: qdsp6: q6asm: do not sleep while atomic")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Fix Fixes: trailer subject for 68fd8480bb7b and add Fixes: fdbb53d318aa
  (reported by Sashiko AI review).

Changes in v2:
- Clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and reject q6asm_write_async()/q6asm_read()
  when !port->buf or !port->num_periods.

 sound/soc/qcom/qdsp6/q6asm.c | 44 ++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..54408fd64 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -427,13 +427,16 @@ static int __q6asm_memory_unmap(struct audio_client *ac,
 static void q6asm_audio_client_free_buf(struct audio_client *ac,
 					struct audio_port_data *port)
 {
+	struct audio_buffer *buf;
 	unsigned long flags;
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port->num_periods = 0;
-	spin_unlock_irqrestore(&ac->lock, flags);
-	kfree(port->buf);
+	port->dsp_buf = 0;
+	buf = port->buf;
 	port->buf = NULL;
+	spin_unlock_irqrestore(&ac->lock, flags);
+	kfree(buf);
 }
 
 /**
@@ -1541,6 +1544,10 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_CAPTURE];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 	ab = &port->buf[port->dsp_buf];
 	pkt->hdr.opcode = ASM_DATA_CMD_READ_V2;
@@ -1552,16 +1559,16 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 	read->seq_id = port->dsp_buf;
 	pkt->hdr.token = port->dsp_buf;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
-	else
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+	spin_unlock_irqrestore(&ac->lock, flags);
+
+	if (rc)
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
 
 	return rc;
@@ -1657,6 +1664,10 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_PLAYBACK];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 
 	ab = &port->buf[port->dsp_buf];
@@ -1673,15 +1684,14 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	write->flags = wflags;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0

