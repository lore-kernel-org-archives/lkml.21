Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391712;
	b=z34U8xZT+v2DZeMI7+R9+BRFt68pcj4RPAWtHv/XqS9ijnPpiLAwdeGwgCsRBM4bYEcu
	 DjgGiC+d3uzOxPPZ+ZzN+oVXW52YUjWaAP11Zjw78/XBGCVX0ALjJby4etEDM0mDpEph7
	 DRuVoxzFA43Yzht1BTInTZzSqzqjRatKkQCJobh9gGf7u4Oi2NxqcopCjXem4jW+gkwfy
	 rBmo8/+eUB7Po+7HPjPgpxm1vxOZQnn8yb7c9jo+yLgHkCk5MZ2y0FGbdQ36zmKkgTxw0
	 J1vJUj1puv2nKQITY6oDYPEoAiuFCYYkLPTejHAjVqeGfiyUx/XqHGtmTegU5jycXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
	b=xu50Hp+p2BIS7u2MgcKp8ZMznGcOZyYbhKDh0y5S9MpvNshyXr0ZSoVaLMUKxz83o4Kv
	 x7n8VZ4uvnykhSRK6aNKgqGN6wo9X2KgntqKlDk/TcydkABM7vUi3FuHApPp3X0Ap6O2F
	 hMm+7e4E8XMKHEDuNIpft2YvjHrfsNVwGcIqguPCIcb4dnZEqxIElNoQ3GInjgkX3C2Kv
	 qfCkqq39Syb0IClWjVL0KPzHgxKeQXZx4pHGwrJmhw/Rknxa0OVGJ1oAKlkklJbEbwQ7m
	 Pd35Gd9xqA2gjFXLYMFa2l9PQbL2aeF+6h9quLSK4i7bxdF2MHUAVjq08czbMX6N8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E0D606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so8038660eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391711; x=1798996511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=au87j2dZPfa2DFxDB5iweo0kkw2ROepZSRJMjb0073d/19sngfdWflFv8T4PEuW7Gl
         vTh0OPd76t63ke+KlDggZnxL2er/yjkvykr6O1EGQdbMtRc09wBA8yqR50syCj8dEXGM
         4KFzoJJjkjdPDHWB6bHttAkIk0ctQ4TVv+6NXWvOmnyT3EeCqRK8inCXzPrDpRZklcXy
         m2S1C2F9UY9S1j9rufZFUvFHl6MVfqe9Cjf0k69j/nwtbg0fOmWM81SxjWx/BEevH8u2
         +ecKGlzg8OBlxAAwLDa2dfy2pBbuvbXX8buMXt8NnmmLnpjeGNCmB72lqG9dOLUUzBXp
         ZMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391711; x=1798996511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=I/n14s1DbTp/yJNuU5dT+7VSvgPIYYkh7c3w4w91UeRC4zwbaZMbXLP2hP/FjDrz4X
         Yl+vFDtcAk3X40WQ+X7IqhNB2jikuvHgXcpSw8Uf4hKpovugrJ9ZF49S82u25MYVdCTi
         Fxc1R3LZmPI9JJfaZMDO7Z04cEmGyTsDnqLhDg0iTsLL3dibvhdr0exqRmiaFaM2R2Xf
         CTnZSuwI3Kk4ZwLWoyXCZgYrN3vnitCYo/mJ1YWDK2BtXXd4iwVzRvhCjYFxrWbPwtET
         BokSSYZ7aoGs3WKB7vFySUecGo6c3b1EDRVmVCFIV9x1pwqEUk+qZP6AwxCtrFIZTXQ7
         A7iQ==
X-Forwarded-Encrypted: i=1; AL+hErEADqFZeWjLlQVqTkqAdXDmdkSG4YVaW5TuRvLwK4gVEyJGzRRzgbqq4J3ytkGLv1n2UFJDHixy1b8xtiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhS7fYimPFNqCYdJxa8Wtf50ICaapYbGSTnlw1NDCFYUbKyjwo
	itOxYhxE09sp8WOzQ7cacwkih7p8XXRXGn2Jn8TTiLjWmVAvMicqSw7C
X-Gm-Gg: AZFdTZdcnRsuy63mDs4ewtcpe9s61sDgn6qLg8VbCyqknO+lccUPmhhjJOOSVeXF/2r
	BKgL0O2IKjOIT+wBqqBzK5b0YJfnkMzow2gmrqovt2Yhhbkrv1qjbkvm64eyPWU9x1EIss76vMc
	4cOubMBnWV7165cfq8Rtt4GqeXJsKytb3YYjMGpR2Sc9eKIp5vKOkC8DYqjq3GKOWsEEFpqADmU
	Ux5VogGU4GPFORezsdZ6JYoX27Bi1Z5HOo9LWMXf3LVG/mTK9C+2j/epPtRA/y6VhEuTSmauYg5
	mcvGTc1Wo/q4bU/KkP3Hg3dXiofg3KWS5BH/7pEqYUEgkZmLv23GM0/dDFqaWJr3AXxELeXtw31
	5OncTYMzTwhNPJDkBZXQBLAOh3F77++L7AlVSAE8/zAhQVqTKqLqas8LU6uUipv2AEsQ0hLBDNC
	Id25s/oCGH3qbuTAMmKLKCUTCl8G5MOtxwD1iSHlFa/sm1nqj98x0chJ16sYJziwx1+H90ibBxV
	T5zeTJXjW/uDFP6NOTeX14BvN3c3NJ1sTthAuRI/N6ADT2Ch3jE0ZadDjYX+g0ORI8kuPPCxM9D
	s7rw9JtWMncN4eci2WKuY4Np9ItRM5ByMtVlil1AKCcFvBzfK0YqlifuA3ozuCpWz0WTEe1jjHv
	A5oojFafkOpHgNbWEXjGDs4k=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr26968641eec.14.1798391711458;
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm35329603eec.11.2026.12.27.09.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Sun, 27 Dec 2026 09:14:48 -0800
Message-ID: <20261227171446.1873479-3-bestswngs@gmail.com>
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

virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
channel map's hda_fn_nid. When a device reports at least one PCM
substream on one functional group node ID and a channel map on another
node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
entry with zero substreams.

The first loop of virtsnd_pcm_build_devs() skips entries with no
substreams and leaves vpcm->pcm NULL, but the final loop lacks that
check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
a NULL pointer dereference in preallocate_pages_for_all() during
virtsnd_probe():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
  Call Trace:
   virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
   virtsnd_probe (sound/virtio/virtio_card.c:244)
   virtio_dev_probe (drivers/virtio/virtio.c:349)
   really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)

Skip entries with a NULL vpcm->pcm in the final loop of
virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().

Found with an LLM-assisted code review and reproduced in QEMU; fix and
changelog drafted with AI assistance and build-tested.

Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardware descriptors")
Cc: stable@vger.kernel.org
Reported-by: <co+705c4b84e2357b9d@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com
---
 sound/virtio/virtio_pcm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
index ec2a0a883b2b..629104d7072c 100644
--- a/sound/virtio/virtio_pcm.c
+++ b/sound/virtio/virtio_pcm.c
@@ -472,6 +472,9 @@ int virtsnd_pcm_build_devs(struct virtio_snd *snd)
 	}
 
 	list_for_each_entry(vpcm, &snd->pcm_list, list) {
+		if (!vpcm->pcm)
+			continue;
+
 		for (i = 0; i < ARRAY_SIZE(vpcm->streams); ++i) {
 			struct virtio_pcm_stream *vs = &vpcm->streams[i];
 			struct snd_pcm_str *ks = &vpcm->pcm->streams[i];

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

