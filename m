Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915087;
	b=U0iMrhysZDbKOSiezzlJTBftzp4mfMJWdS+Dv3frugX/24PD/73S4kLRmG4ybzIQuY5L
	 SS+fe9hWrWw9S0lj4censU00ONRMKgkTDjtHmTjsnR9+EboeUpLIScHIMjF1F2D+6zHPQ
	 971DGltDG6GpYF5Ng6VHEMxQHnNMFFoV/IxmW2+K+gFFJLKA+Uclx9e6gPVlK2Vn2GhMu
	 ntIv3tsaDaHmb9A9jifRDowo9S+iMpM+Ib8BzDkTD/Dfx0s5xAUzG8/iNvD0jzOYEkYl7
	 /iuBB9MwiroFQ7yN7ux3nth5dnTxqdf8Y4LMXsJSeo2p9YI9jaQ/7I2VaR9GVDDVWZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
	b=oaRtMbFWftR10Mrp5rsv5HhPMYfnqybFAcbE6OOHrYxRn9yAKJ2fo9nEMEM1E5oVoOwE
	 uxmhVVcT6jCju27NszDsRLXeOK7eGgvz0IMbztXEqZVc+9YPahXBhI42zH5B2+RHPjvBE
	 OrpyyPxg87oJbpkIs545j9ZjzY8aAQflbEVK8O3veJXkBBD9sLLvLyjdKKBXW9WV15FRP
	 SKFxcnVFdxwxJLVrmoNzV9RKZNUEjDcXwykIfy413QqJI2e9Lfq4h91olxWyar2TWFN3G
	 DncHZaupBgdQLMjAi/5GhJsfNnzdXqwrWHJGOTFbshOQMB8WDfnqjr5/GG1JZpjpBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B11606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B11606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4124792f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915086; x=1796519886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=uaeNyDLG/54jFqyh80V5Car3SXYPbwTYVpWHQUmbQZzMmhPIFRhchD1Z5CtPrki5A+
         XGRpSIBXxSrlMkLT1gx02i9jx1onTzvmOQIhJTfHTrgr/6HLGBPQvDlLINXl3mTtoBHu
         wCC8u6yZhXJrDiWYqvzXlYrwyd5AVWNIO74OcUlBdhYBWueE8LWR8FnfZ9gZxqC21Fgh
         1Q+db9WWdAGDgdqqBlUohrwm9+UNBH4WRoW6iRk7KNzFOjCnxltGDzHDaxpg7hf0uRHY
         n3jbuGjuWrW/T09t+r0eM+wBFT9K7GBo/uHHRlFWo6xvRWbXzLbkXeJgFaUATxpP4k2F
         I/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915086; x=1796519886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=BzVsKBEnui8t9iu+ws9b9BK2y54SfB+S1/gTFqCGh4xjDml32bHROWpKp734M0+O+s
         hb5ndAnlTvzT55pdnRMUGwVBjm7a2h8OOdhaKiG4e0Gi6vI/0J4zHqx4WcbrGTrmBTYb
         Iji1emRcIqNqkKak5ysRktMf1YRDb1Sl5kuqhyjaagR1HDBZSsMX5BzMfHHiuqdlnKn0
         Tbg/ItTRRv5CIJ0YUsWqPXARiQd/jsFabNLqpGbs1UqFsUX1qkRMPRhMyc47OOSELrVA
         Lv3CIbV8THbqo24rICAy2ySjpwPsuC+B5yjOk1u5s8Xdhk50G2YculnxmRYgRrtxjTUj
         ZjqA==
X-Forwarded-Encrypted: i=1; AL+hErGnWMNmyW+513FhxMT2BjfEwPWP0n825aXVx5qzbUe4t+5DANvdT1SnKfwh3UsVXpjlDcl3xzRwZvwijRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NPBpDkjheXu30L5fBxJV73kvZ55vsTfhJ/xEqmzwHsias8XuN
	zzO2PT94QfjAmYqAeCiSAqGJRKE0LUicM27ieG/5RWgcOFalunmL/VzB
X-Gm-Gg: AZFdTZe0a1FCaukra1OgOrB0GYPfQaFekFpchU0l4SPbWky9Nqp+NTy0IKgEn4L8SDJ
	9nzw9C97zgt9jpl/JeYy2+O4tHqiycDefmsg8Axhuil1erAvMHBDR2JyB58O+OyMYbYYoWYpEZn
	Axy2uII9gqpXvMIARzI/tHhga+QECdBH2pdtwnlnBLmUV+NAQ1Uiscz5FjDvIvv0EtUM4zL8nm8
	8HEG1RxqMKA1ZQBvAdS2Z5sUrUUtOtZ2rsO5YNqbXPcjaGmQjAagtdpoutLB5RsLyeQ4WnAYVFl
	UVLATFTpoF5vtznWR5+gywrlTL3694zgEU/Y4TgJbBjyBwHts1AqAbz4ZTUZrdlfyQVf/Gozgeh
	dK3Hn3lK43OEHX9/rTYoxJBbm7FMWrJT0KzqKNWVPWwPdgqoURsO/v+ROHJyc8m7w7o7PbJJWQE
	C0DXHLzx+hMsDCvVX89KWnDK38Jql0MB2ClBCxZMToyizVOx0rp7+b2bSrrtAlilmDXxkUlTfE1
	DgTh/0rkLcR5yDZKW1dbQRHYisfmLwgyeEENJkIXXI70F1vz9RsnuXVYt2QGfjMsXIqI/KyBWA7
	4/pqL4rgDsaEqlJzDc7YnDyfQ50zS0cdz3wEt3Up9OZT6jM+SYp5q4seIYH5m38yUDfH719pdra
	rZEN6aX+l/alfv0f69ArM
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr46720589f8f.54.1795915085612;
        Sat, 28 Nov 2026 17:18:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:04 -0800 (PST)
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
Subject: [PATCH v2 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 04:18:00 +0300
Message-ID: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
Today q6asm_write_async() still advances port->dsp_buf on that failed
send, and q6asm_dai_ack() fails the write with -EAGAIN.

Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
protects port->buf teardown under ac->lock.  Patch 2 stops queuing on
-EAGAIN and retries on ASM_CLIENT_EVENT_DATA_WRITE_DONE under the PCM
stream lock while the stream is running.

Changes in v2 (addressing Sashiko AI review):
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size so a rewind/reset of
  appl_ptr behind queue_ptr cannot wrap avail to ~runtime->boundary;
  serialize event_handler() with ack/stop/XRUN/prepare/close via
  pcm_stream_lock_irqsave and check snd_pcm_running(substream) instead of
  using prtd->lock.

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 61 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 ++++++++++++++---------
 2 files changed, 75 insertions(+), 30 deletions(-)

-- 
2.43.0

