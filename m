Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915089;
	b=xuSay+3zfBe9dtOiF5+GhUFp5hk9ZJNn3XPJRUWvnvrZS59vTdvX5Kd6s0UhYZn6PziH
	 Zwp1aVvX4DFVL+PQOanj2A00tOjM/j6rtpTAzIfTQsT1ayluSAfyStWE/KVx/wyHSqZgR
	 /H0DzkzzsFsl6vHfaq9+jSs4CRHjfTboQR3nhtploGlezq/weyo53FEhVRlmmmKcOR82g
	 zudn0yB6eQoK75C3iM3udFUqAbuxn3z9DdhAEVK0q/x18zRfUiYiISgXaczBr1aQAYACW
	 FHpEj9xHnNdkYGbHq3XOZr08H5/mNE5oeaWIz0sx7Y5ZYz1Ydtrsx/iMVdM/LKS/oCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
	b=yiD5/IVQ5P81l5tnjzfxcmBCHF4tE7QlKVB6LYg7qLFzyV/85LhPKF2LPnR0B3o/uelc
	 VczuLRxig7ca6cfG0k4PZ3FnKAudAF0gEx2OckeYci3hYyv6BhIg9SrKHAxsRkKqKgfBE
	 5eROTysbDCARz9tL7B7prqx9fKRzsL8qA0Zquj3bAi0vUA4/RA2Pfel0HyBp4ncjEZjlb
	 v938Z1ReRE7RoyTzm91HkIXGiuc38Sdg9ClSFzjfnNQxlhfcOgBczYPnnPup8nLrjZ2I7
	 wk7iWfLdV6gGbf+lHMO24JmJVMsy2+vQ7ssKn6CkbGVq2pgEwMSEOL1Dz+SLMci1xvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1C1606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1C1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso8240049f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915087; x=1796519887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=aU4PFXuwal0STOreirJjDRrvLmlBcLxo134sHCQgzC3ZuRT9yIkz6K6IHu3usaqkTo
         IRNofO7twcHSHIwssrg7mzVSxcbrm+FpjPogNqMxP+tHebNy1l3nMm8PpYjuxjoGUi/z
         Y5YaBnRTjqhQRJu+MYtzIwuhCo6KwNFA1+ubbgmhFaxwtldJ6U4FtFC7VPDP8XDM8mwF
         XC9INTurEM8tsCaTuNToZUTxVwZEqCz1dtsRIorlEGMLzObRgr5Op5XjaXBlfi6Qn8Ol
         bH0bUfuZebMom/0kX64tmATI3IjHuq8qiQ3NZsGuVOTHDdr0dUk362Seuj0PcWQDJ8Uy
         BmoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915087; x=1796519887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=0/GphvJALepb50eefxzwO3orlB6726Y+NQSGp/d3QpJldEkPArF32WGuSnY7pztdhj
         Jf+Pwoh8j5FYNDO7QWwoweeCBVFSv/WFj56Q7NsUWYvCnfnOb/h7xuUSeHv83VMMpOH7
         c3kOM2GGBTJMtVM1LZt0SKv0JLJn4hhh7ZklPXNujiu7vmBHdaq2Op0HRI59MtX7R6gz
         LhY2nBOue+1/DAL0aKhHlslFy+zt5xT1AEgZ+D7qPirza7AiaGRxhVgvo3mmNYeEYmNW
         g9ET9xiku/Bt6xoqA+OWzUekPEeUMjowqc3aGFYnz1CDJcjHd4jE2ORmDRlC3C74Jplq
         icAw==
X-Forwarded-Encrypted: i=1; AL+hErEv9VCe9IKZWn8MtO1pVA7qVgEydQm1Kk3P2BrL/jyZ/Q+wyWpoIDOrzPUtQ3cyatQ/Wug8nd/+2d3/V5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FmWkTZQzui6qAame8gD6VysKSh1rxDihfxulvvZBgUbwCnrad
	o+DwzS44WVvAdOOJSNOeoZbf5V8a+ImT1fm4lgLFR4RK4c4UJDoRBxyq
X-Gm-Gg: AZFdTZe4oyIBfsJ1fkRbNc4PYEyxnQIxOYpbyWkM5M8tHolV0Klha56rZn4/Vky4vTo
	6fKklkBadctYFV3LgbCzan2ZqBnLI8kXeLRbHAW0tYkxKqyQWFOD+Zc5Z1Cd1o9lFL/32K4iNOw
	MRAexJIE927/Xb6ib8LOGtE3398dNhK6mvctx/OiHMFTfQtuTiquSma+2pejuupGXiRtspv/6os
	GewaBkSh6yxd6wSCajZkRzpruvSBBTzmA9qZuqxrI0zUwhaywDFmEadsiZ5N/3wLCsVaeDadv8Z
	PXNATFKYW7E6d/dcbIdbLDRCK+oKW+JRTbWDi9Ej3RC67m9WdvKWKbAehXNXNL5KVZ7gyO5mM5N
	kYS6zDXxSnYNmSEeVTlS+MS+zv682AfzeVHqh7el8606jkDigIK7Jnbgrrs6VjFbLYoOkGjWHYN
	XO5NUEeAvTJ+uZAQW2MwNh2k+ouCE9mX+4QJuMzNZJ628n7paUz+4dMr6tu7dyF1G8hX36riqD5
	0kakhNcmx+J7N5sIDZuF3oblep8s75yHVzZZ3Jl7o8+kbeAxQlKxe+ZdDP+Vfuzh5C1Cfy4IetV
	xddk2n8SPruv3YuP9CPReSTQAFlaa7BhRyoeaif3wIkgazn8DzBWwsP7cSopdJxjVuqc53S4J1Q
	=
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4c464b094aemr850486f8f.56.1795915086792;
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 04:18:01 +0300
Message-ID: <20261129011802.1025539-2-vlwwwwww@gmail.com>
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

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add q6asm driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
  and reject q6asm_write_async()/q6asm_read() when !port->buf or
  !port->num_periods.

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

