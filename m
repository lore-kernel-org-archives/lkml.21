Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944033;
	b=ajRsxxaVYMIE538Er6giyub00FZu+0WPF+4OT+xkJoaCuMQAxP0q2BqIxfgHYc0QLqcR
	 dS1jVOr8/Ta6iShkNgjFESI2rs6g8cUBOxF0OC9ZvuOGFxsFhKIlquYzr2+i5wBjqNvsa
	 JyQ4ov0k4ww1nFHzpPMZK+zo59hhF7GKWbCPvtmTsq/vC6zePx7kBynj6xRUGCNSRpjXZ
	 209xWJnoXgfLtKVz7Fa38nv3j56O0MJlg6qyEdAFCz50C6w375mYsjxsvmN/H4C6v7VIh
	 gkZs5dD1Uiouzk7O7BdxKBIyboNrIY5RdS5HH47MioTxZhXTAqWTrRRkRW+cPn8U6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
	b=m3QdHYEmBtKGgDtoxLJfkcf8zX7x11wogYwRO18AhCKLZWv4UfC8G2Ks9FsY7hfI7XfB
	 sPvtbsup83nyrofV0f7K5H1NOUBBPd/AdOLOP8yxEAc/EKG7nqOsRdn0NmBmU31Og7V4b
	 QqyWnlvtGdLiUlowwI0ApiC9CTqPaHbI3oY3LuoCG6SVVPRHs2wDTRdWSSK4K/2Ur0ZVL
	 f+sRVJG9dp888g/TEy9zJWqEMe6EaL4kfXpCdF8pG357YPYeOxMv72C4KGZH65xVOj9/y
	 jGPjSf+5cV1g1iKfumNMajrpcW2QvpCUpLUGFJ3NN36dnF3+QwacPYIlLXtjVN3JETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4869D606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4869D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso8452548f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944032; x=1796548832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=0DVxdAgM+x1Rns4sKaK2nZSN8C7PtoasZJeiKQLSOSU9yQCH0dVGPAs4nAounGtDjE
         t87BK6w1YlDq7BCwt+KtKz/6E6JwNC5IWC1ERMsQZayuWdPMm5PUjdviwpRtBHRqGWih
         oAxxnFOH3V88wVp9J4JiECRpOLnt3dGgi4LomGn4W1TFrPqz/PCyOCXBx4rsWbmdbHL5
         DoFFl4EOkEk9W5PXmeyVajFVFU/4egL2Y43tXRKOpS7WVJOULAYcJNIQyNs5SApRitNG
         B/s5+5L5q4O+P0KPALFEXi7VOZGOqv/eIZEzrGXhehMHGylczcR/AOQL/+ex7+q391Rh
         +29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944032; x=1796548832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=t65M6sE8YzsUB/bLRyYTJtTs3Q0c6navdmyuWIruvlOLTOHDG8m/CdNpuI6FF1ZhEI
         jQiPmLvBpJCEZDFqGbVHAbMIT2bDpacW/o4E0EQNIiyVliG1nfgD+s03QZsuUDFUPwa/
         VX6e9FmC8JObivDnLLNfWTbEqO/piDzN0cNt7RWH12s5gHniJ2yR+TnhwncaKWpZCTCf
         BKcBjBcGTLslbFC4HgdsMogYnPme4SpF8c5pWnAt+R5NBVnGsBq+hdu2rC7tnETFIynn
         paMzZvrAXATJWqbXD6v9AVDkz41YRyoFvt16CZsYvy+UlMlQvh53zNGr7nsH2ndk20kE
         AKlg==
X-Forwarded-Encrypted: i=1; AL+hErEFXSewuHDjxMDhmIR3fSUGJAycpWlXJFFGR8DtOgFPaTqAXV37G+8B49VSZX5FwKGAEEOuBEDARdtUyoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wIBgevSV1UOVUeM9Mq85rtKXU9B5Tbo0fLfIQKZR+1rcQxYO+
	yNf/9zTlJMFs0UkWhbhe6QtOl+GuA87Ile95Os15GGDJOt96kQZZWPKy
X-Gm-Gg: AZFdTZfEpiANV/0/FVObRZkVdBJe0SYdk423/Ba6x++BGZw38RHxlpg9e7AI4UDHPNf
	kkCjl0WG6kcquiXL9uU7ElDln4nCmjPmACwunTND7Kjw4vYkfkvjrbgQ9JkMeucvIE6sb5ZKV2y
	/UN+8gbkk/i1BRcVp+f1mSBI6kPV3ZLWdtJmhU6i3pu5Th33iHY6WLIexHtwajmuBwR2iI8peF4
	IDNp8CVtHRNAkKUa9SUfrPrmx7Op+MmB1uzzx5iQlMnbury7ddhssM05dePXU/0SK+yooEUlC+t
	IcpHk9n3e0U8GqUFVxMu9CfNqkGLkjIftHNq+hTVoeVtl+tQwB+k72NP6MykHSAgogSoi1Zbc6O
	R3He454hSxjNuNl4uoKTs6lw/x8mcN3ySlrFYym5LCUec8cK1dYCjxkZeLkPN2HrrA5a74lxYL7
	Kh5PmmE3iScHwJhqrItyEZ4wkgWDjuFWNW5NQX8Jeg45yq+ad1bXuAvgPZetlJT4UT4aaaArJG/
	uLb16Wq4GFUYvHanU7IkjZ48dJaiukZwPO4ljH1MNu/kIxvJt6OJX2T8ssEnjC8N6gALvEh4Rsf
	0z9yS2lpEXnRCB7mHxImXEVg/ZlyHgPpIds7LqaGRuwcucPC1+jNWf9XIbfjPHDfbcZoIrL6a6H
	TKDqF8tEnCyjROF0LrKg1YA==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr47328847f8f.38.1795944031531;
        Sun, 29 Nov 2026 01:20:31 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:30 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 12:20:26 +0300
Message-ID: <20261129092028.239529-1-vlwwwwww@gmail.com>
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

On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
Today q6asm_write_async() still advances port->dsp_buf on that failed
send, and q6asm_dai_ack() fails the write with -EAGAIN.

Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
protects port->buf teardown under ac->lock.  Patch 2 defers queuing
until trigger start, stops cleanly on -EAGAIN, and retries on
CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
stream is running.

Changes in v3 (addressing Sashiko AI review):
- Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
- Patch 2:
  - Defer playback queuing in q6asm_dai_ack() until
    snd_pcm_running(substream) and queue after q6asm_run_nowait() in
    q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
    before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
  - Combine snd_pcm_period_elapsed_under_stream_lock() and
    q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
  - Fix the Fixes: trailer subject.

Changes in v2:
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size; serialize event_handler()
  with ack/stop/XRUN/prepare/close via pcm_stream_lock_irqsave and
  snd_pcm_running(substream).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 75 ++++++++++++++++++++++++++------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 +++++++++++--------
 2 files changed, 88 insertions(+), 31 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

