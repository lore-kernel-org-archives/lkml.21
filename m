Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911595;
	b=VhPbpiobjO/Vjp8Doy2xGVzDxN6HyrkKufcM3u5/YQCctTfzreUdTiO4ljZMNhSn3cGr
	 u9bUi9p/zRaGK/fjImvt6+sKOy0g3a32vJncF5hxo3MbroNytERvSruwwDpxgOEATfLqf
	 RDCBcDyUg+TjvWyNBn977O7AIOhFLJdbeED7C/AqcSCECldb27AdI+Q2L1/LTBfZ5DdBn
	 d3YJAuBIrDmgPkRukuzoedl93vRYlWeZrjTbUyZFqefV2juqjJNlUwXONhKOg5DHlieoA
	 WzJY1ioWWBrcVUrjs+0zpbyLsq5Q8WG+o++ofn8bBb73UjdqVz6WzvNNGD086zFMGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
	b=cqCfmqPvUV+II5RRmRR81lm6qyViQwbXMJJTOBg4b4yi5RsCUG7+6iY2OtPz/y/+4dWl
	 pRkeuIFENIytpeeOn1lNOkOPsfUIphXfxP/UvI6BsBK6+d+177GJwe0tWmQw6aPkjiEg5
	 WjTMMyaAZiGyKeoHZEE0mkznxtSJlaetqtsppn6Dhcj7Iy4WOANrUAgGg5RiTKRP1RT+j
	 RKJCSkQqGWZSkKj/WykShIpSYvMav9/nkFdrvwP5SwGbDuhdJi9XzOvMNcCNeT3aIXheL
	 GvUU2qMo2eT8/WiXci4O2ACrI+5RVU2wBriAjRUTln2X3QKOQ3iCo/nJui879rze8Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AFD606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AFD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8389109f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911593; x=1796516393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=coq0Aw4VC9P0f5+1gnG2V69p3nbmKOrJpUufyKhCskoo0yDIM8tKTVCCpNC3xbYRgg
         0Xl2lOytQPK87Og3lh5yN/4XGXG1b36MAS24MSux+CEMFsmuI5xwBx6Y+5XHZpGRjckO
         LGUnQj6p5Zh7LdURuF09q2wiDp/3zLq68DCtXepU2NifSJNi44wz34wBqebLzZw/wtSi
         jkzOQmuvY6Q/ThuNA0Ovtzt8kVBg4ZMbG54yyTf6FKp1q+BH+1fghL7ZWEwvO8qsC0aH
         e73e0EnRdwQDiNdqEoaaAv/CZx2cVp3tY1rbH3GCVmQD8bYCHwKKt8m3nZc5fze+1zy7
         edYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911593; x=1796516393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=c/sadt47Zn89AxXR1Ht509hIRnDZ+tmW7EtCb5GOetqnFK37X/c7CQyEBxnz5eCLpF
         EBtjAIT4O5fDEzJ1C5nVwGgzxefTwuFS53Xyi/K7i97eC4JGx74LrbYNgQJ0DSkXahm/
         8gc9ngmfrIHsdIphu+Ksal7v8HfB7RG4sKTQB6zi97sCxUC1m4OaNI5nT8InBn9nnc+z
         LhOCHOOynsBYgAwt3OMN82Uk6YpTbzkqdFn53OUtLZq6FPD3l11O/LmXmEIHDZJpf2O+
         +qPVkiE2s3M922SzUZZFJZ3QosZRSly5qvtBSDBPdhTtjQtSr5fye1QxPa+ueuQ77ypu
         AQ5A==
X-Forwarded-Encrypted: i=1; AL+hErF3XbWMm2lt78JAeAm16IAToT7K4zPiOHdFwODI/Yy2aicc3dr3nzj9Lr+X2TPffZqmAqKFmyzztTifv2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gyqmeHNzsD1VBlmDjvw9EFHbH512C6q6jx4StxwyG3idREq/L
	XEA8PZQdL73zic0xjFFTi7daUtRMiQFufcP7RhTPHHZl1e08K2ktCRrw
X-Gm-Gg: AZFdTZdsW0Saqmvtxthzj90Uv1A/L/FXnjux+DBEpSn9UGKo6qxOaNxJpVigB3i9ZBN
	0mRplCyzbSWQ2rlok2j7rVk0xbH5caXjvAw+o+QrYTceFL9o8q7dPZtXcaqrtets9uqwXowDCkZ
	8Bzqpl5PAQIAKYCH2pEpmggdTkwfEt3XDfgkRQ0K1FxiVFq6s8fWYamFrQl1Abg+8JKDKxfz/bv
	+mnpm7BMGX+fiZ0bRAhGaxunOKDKY/aXmdqwb1Ynj87u/5LD3iAh7JjpniZh5olb+Gchrb0/Y15
	FhUf2i/05zmnZYgWPfIN2f14lTszKVgdBEEfsfKaQ809kQhk7eivrln6t2jPJB5eboBtq9JfREf
	kcCFGlpBiq4qnPELz06XG6m6TAg/N0X0WiRP6LmRwQoIWEyiyUiG/oUkR6iOKJOPeE0ASSItRCy
	w+YljUFdXnUJ07hWbGhaOB36+j0yQipJ5ni/BvV5p/41VNrnq4jBxcOoWD6v7rMEP5cPSLnoIBC
	gaQgX1BT3SG22BZZ36uH5UjpEi9FIaBadw6K9QpH/0Ov5sPCt3PhFn1/10sqjwS8aiKi25Is3TD
	lOqSVTsH9AWFOPVFw9bVE7H+hTtsgJELUeJqlf2XVjttevRWvpw9cGcHkktliQGgxhUPqRZbyYY
	S3HwBsBwAK0YuGS9cVae7
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr628124175e9.7.1795911592947;
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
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
Subject: [PATCH 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 03:19:49 +0300
Message-ID: <20261129001951.991080-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On older QDSP6 SoCs with small SMD FIFOs (such as MSM8916), queuing a
burst of playback periods in q6asm_dai_ack() via rpmsg_trysend() can
temporarily fill the FIFO and return -EAGAIN, aborting playback right
at start.

This 2-patch series fixes both sides of -EAGAIN handling:

- Patch 1 keeps ac->lock held across apr_send_pkt() in
  q6asm_write_async() and q6asm_read() and only advances port->dsp_buf
  when the packet is queued, so a failed send does not leave dsp_buf
  out of sync on retry.
- Patch 2 introduces a locked q6asm_dai_queue_playback() helper in
  q6asm-dai that stops cleanly on -EAGAIN (also handling
  runtime->boundary wrap-around and initializing prtd->lock on PCM open)
  and retries when the DSP completes a buffer (DATA_WRITE_DONE).

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 30 ++++++++---------
 2 files changed, 61 insertions(+), 27 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

