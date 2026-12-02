Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220096;
	b=rLxg5xdBsCDBPJxzuxBk8IL+y9yzDF5lAPr6i/rFV3liatCAz5SgHZ5i5GJ2bB8tTX/m
	 gPCCEUJtmXH1b2kZZIbxb1b92aYpq1m4QrhD3sb6gMbq8XBdcfqwQyWmc/RL/Du3gV2CB
	 Xxr4X2Ix3/rLNyKwni9SJxcgIL/W0Buc4UDKidkUh78Csg6fyk8F1HsvQYJHkXnNDzkKR
	 /F2x6emrMBqPO55uFNDfxJvb/yk0sQ4KohVxpO4Xl4DqTszRrN3EqP462C5QPDSrmTjA5
	 JPTnFimhLTW9vit3LFKuV560cwt8G2u4AjY1GEfcpD0NX0LA24VFUCXqs3swZI4crUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
	b=urAzN2aasxHKqTMImZ1nSwRomSIuVzmsTYaTW/n8CzOvB/crHfCSjYvG1H+mw2yrMGNd
	 Fx4PhuiVGIi+BmlJ3EfJ0f42/IEl6rIbUnyaSJQ9L+4A3ozmXtuhJtW5Uj7g8d5/2+zOz
	 WJtKK0iQVGk3kLiyYet/gGKM3XAZ4S6x+bqtwnqKKM/VcJ767SVSlvGnl6Xmiu2ocWtSd
	 olTg3OoTiNGIeyQ4zAQkq6llwvCZ3Dzz5bG1mfs9spqsrNGiKMAVSxd35ZcLznHBm50yT
	 por/URDWlFY58LhAYSAJwbSBOxbKDa2j5zrpDQMpsM57WJ/6eujqNGHXTPIoCPoOdJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WO/K9i99";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7498F606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7498F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO/K9i99
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so137172725e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220095; x=1796824895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=WO/K9i99EQjsSd9ybeqtAcERh53K5+ni1ILz+X6RzrsZJTqB9sGC2Ulw6oPhD1FMj8
         AToN8/iFiFSyAf/XVazr4MFy/I0wbetNT4e9tUJoY15arMW2g2Z1Wxw/I/RWGC3O6uDX
         SalBDmP4i7rUPEziokU6ixqNRE4OTwVzsbUGJJVLBdqxEsUCJVlkmVqwwRP1Ew9ZEgDg
         Z60Q4r3D6cpY3UdDilqMRMEsTKO72MncKT50AWM4oglYmiwyHfJQ0yS+/g92qoCjrX70
         NQmsSGn4fNYRxKmDrxBVtKPHXjuClMBxTN4SLrWvsnosCWsoYx2lwICWrH0Nav1PVSBo
         rQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220095; x=1796824895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=MKli3clXM+cQLCmvXQQLzpNERu4GpFZ5f/dSTivj8IMfJAp5X1I4O//8EvRusRV3RB
         FmeeN2S6oKRtV1gPz3/iHcknNh/nzphl056M1swlrUe11GpuWMk5LwYU2Kq+XsQoTyxr
         PqdOkEiyjR1WvFCLMBLa/bdsSO9X6mSXSXyQ7nzVfFp/HZDth3RErnSv1pYZ8k9UZ+5p
         /uM8WsQmx3oFnyXDWCQODAJ6An7rv20rhcX1TcuEn5Fk6fMe9GLeqiGdeU0uX71mJqYg
         hbO1+T5smIPEuu3B4lnXfLFs2TXPVmgXNNBQQBTmvuuO67Bq6Sivd4ieM0oWozVjy3Km
         aYYg==
X-Forwarded-Encrypted: i=1; AL+hErF9pJW3o/diJn6Ki6UAX5wh5CQbCaIFo657Xn0jO6LpcrQ5GcSLGsCztTDnS2Y1M4o852zQ2+U6EwZdoF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VmguhxkMWUd2JBB2/SZuSnssb9KgVogrggOLV4bkzlToWhg8k
	B7WW7TOAq667/pxprzZiEgEsdau6Cz9Wn8lpMYFaWkx3LnXdLLKiVyQnqpQswlvCxLU=
X-Gm-Gg: AZFdTZeLflu6QFjQG5DrRhg741r+jrTRrMyKhtg+skBZ4liGuKnVUQetG0buWoepgTP
	wH0/8Nv36ibam/mNRKZwoG6kcjTo5WiS2GhVsL+eymVctBTUfpPEjI7QwsS0aiVSW2UAmOM4wC8
	2v56OA7ndoMtkKJ8iqTzCM/o/ZltNUaFuV67Zw9Pysiw1s7LIsiwFCzUnuTg6LCxYRQhzVWa3/S
	v7PjF0AyQAEkp9uIT8bg73pGWda2IAWuYOVudHwfr/o1n49/VAQPLBKdrdibR0H28bei8xS8YUC
	4s5uh1Qcb9PJCRzxKcb1H/tAFcNjQoS8MRcF39dKU/J0M7LWqGqXMyt0vlp1dWc1+eG0wAS+8F1
	/yxuy4EfStZrJPrPnWdszq0Z2sr7GaF4vOlScmOXSyHk8H6Tm1NroUiuERwpjO2Sxldq3j7yy+i
	YqtQtN87eirJCi1NbEYELsOQDu8NmSfXEJTYH+ceMbLqooR13/slsXkQeiI9epHZbAGVye+7rXy
	S3UJ1AlM3wryWWbSAIbrcryaCW4wif+kyvnQDd94pJAs0e9VSGQ8UbFHarToOEdITSDKh24z/JO
	+EPuS4AHoeDZXv86Cc5e9ZJRxdYFhNOsbkSu1jlNnQuA1AEQI2ohvB4QMeRUjgkC
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr830360875e9.13.1796220094547;
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ALSA: pcm: Clear mmap tail padding to avoid info leak
Date: Wed,  2 Dec 2026 14:01:17 +0000
Message-ID: <20261202140117.1164633-4-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

snd_pcm_mmap_data() validates the request against
PAGE_ALIGN(runtime->dma_bytes), so when the logical buffer is smaller
than a page (e.g. 512 bytes via OSS SETFRAGMENT) userspace may map the
whole page. The tail padding is backed by the same page and may hold
data from prior use of the buffer. hw_params zeroes
PAGE_ALIGN(dma_bytes) for MMAP-capable streams, but a stream mapped
through the OSS path can be exposed without that memset having run.

Zero the padding in the mmap path, immediately before the mapping is
established, so bytes beyond the logical buffer are always zero.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index f8d9d145b..605e596db 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -4136,6 +4136,12 @@ int snd_pcm_mmap_data(struct snd_pcm_substream *substream, struct file *file,
 		return -EINVAL;
 	if (offset > dma_bytes - size)
 		return -EINVAL;
+	/* Zero the page tail beyond the logical buffer so the mapping
+	 * cannot expose stale contents (DMA buffers are page-granular).
+	 */
+	if (runtime->dma_area && runtime->dma_bytes < dma_bytes)
+		memset(runtime->dma_area + runtime->dma_bytes, 0,
+		       dma_bytes - runtime->dma_bytes);
 
 	area->vm_ops = &snd_pcm_vm_ops_data;
 	area->vm_private_data = substream;
-- 
2.43.0

