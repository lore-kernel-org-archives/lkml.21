Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478802;
	b=oGZlfo+1NHV8A8InSXT83G+ieFux7kSmpWVnCNwhb/g8MZwlchF+APqWFOWC660ystzP
	 YB4WnhWZUqA4zsP1LEqlEx/iMCrw7ndVbvfk+9gbhfQRu02JAK86/XUc6TubKUO/zBYms
	 laOPBU7Ri5jUbwoBAydALXK1N6jwkSP7EZFAwYpMQXa6DGqHNVsSrrB+aMpYn+iURAl6A
	 VXxg5VjcpCIcRgOcP+oiU49LjfMoUuETeGHxON+iiChNkq1kxlaeQUBz9grm3kQ5HpLEf
	 ZNvw3dNokVzyudGLwMAhmGwD3oFlH2MiHpQa2P2t0HVnYQfTAV8BMCSrEZ7AYFZy27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
	b=VPT1QXV3ihWTeAhu6/R5WDlfJshwzFVEYRcAafU2kpNS82v4i7doybSNZKJ0pHnHls3D
	 pj6Hjpi3ieldQ0bHLN+wsddD1EbsAaTlv7o6ZoshOHWftlxALUFo2UgYJ4RF0/eFnj9fg
	 zDx9zxjoqIpJLNfHJo/K/wl5udJ3a4LzWDQFCAH6B58cuD6IcpqiJ8ubK1nzgi6GHbuN5
	 FjvmQPjt6Omq5yWdflLzMJHUIE1yHDhR4weTr3zmp2xkQ/CFkImPlgGZTZbBb+Ywyi0da
	 mgf3ZmYBCFiQtiNIIcGDsSPxS7E4qDsJUxLN65KDuDka9fL5L2CS9tDR+TefoRuJF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81354606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81354606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d46385cc5aso809403c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478802; x=1799083602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=yGpHQtWBfuC4UJIVNMEfN+lgK2XXSWqxOXbA9SSttGvn8tS2pRE+48QHiQohuCZtrR
         2KOGIjpDxzeUhCAqs1NNrtEwhipiB13H8YnwRnl2GeTjAOWRdvaiUQcwzZphLbcb/Zma
         0YRrvm6Yns1QEXpBu2lV31+uezEy7WmUgd5DIIoKacPh05D+TZIYdlnJjaOIuX1jAq0W
         VPYTtuJqr5hbYA/qJZO4v1eY0Csp3KL/ehD5b6Xw9e2LEgV3vJJEyLXiQ/0+js+WeES3
         j90Udh2w2g2LPWEl5bQICv5gQi1gn02gPn6PTHd6HDudKeskqppGui8biwcod7Up6w9D
         afOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478802; x=1799083602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=dxYO/zf5t1gYElzRI8Mgq/J++vMRqBv8bYKaRbAwMvLPcgfVc5SNCl7MrVWK9R+9mt
         fKBH3/o/Zll0VE6o65inipwFWl4mXIfNgDx0weCoqFdctTadtVe1QTpvirNwTZA0iJFW
         NdwIp8nSWFyCpSiXjKS6hn3iTISQS1ipvpDf1XAKwiLPUzP25bUExRHcImOsHXvDNCkg
         udKdEIDF1Qe1fh0oE2icfKrRKVgUIpY2q90sYL05a7CG5ouIrilijDpbhCIkLtIhMXva
         MsMPWadLVgDFz4AOBvQA2DGzxRFI3QjrrMlgkoj1ydTsQW3nLBtq7YdNCrU3VwkygoY1
         0WMQ==
X-Forwarded-Encrypted: i=1; AL+hErH+dcc6HbWg8RIj/2jGeBYffCpHQ/Vvc+yalhMYjjvvQ7iB1bmLBSLnf2Wu+h98uHLcnnfbf/eUWpue5us=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoxN3LcU0DaigKX2yVOU6qZUgEpvxOYod9lIn6OzXCewdZMJXO
	SA7DG6m/MSus1//aQxtdtJe6SiN7NSYldMC9akSvqXJL6bFBBV2RyA7z
X-Gm-Gg: AZFdTZfL9/9mHtjy+MGaZrlzoebM76/4duXRHPuh/vgu8t1LHZOHB2V+161ch/qiA8C
	wvN7o7WFSQffbelhO+2X/ER1w3iFQjbA5fYL9eag4Ax7jyzhaIQeMUy6+/Er1YC24FmR38oh5Q2
	J09dbT04AKcELS7MRsP36r78jlnJNSrvbgqGIvnb1v7uYDWvDx+LLe2fbOybDuPPNPKpU8oQwNX
	gdsEMkkvk0KxftoRQbzA/AkzHdNZG0iS3bnBvB892Xa0nCeyRTQEfYfCgzA2FdCfQjh/0JtB8Tt
	Djgle0UuL+uq+jDruY7O22e7o6whmmbZXsYT7Q2/lefuIYicrqgabEBVSRU6zGCcNBdhNQQJ3nd
	hPX5BAQCBS5NdbClR1jX37AbQJSIPqfGiQlu1CoaciKIinVUT0hAkFX7WtEF8OE9eF5mGbAwsIl
	cG4EioQnM/0gDWBrS/KTIQ9zgEiMv267RRJNopR/19snv8ltDrhkgESEhRfDT6uwa4aeJJ/qHEh
	G9vANMtbrm5COI0IAlEJjd/BgOSwKkzAQzZV373lNWG9zeKv5fkmPbJVmxWspg6YIcdx1NfhSU8
	xRc+daqIKr2FAz26mCCF5BB0aMveD3QdpiTh6ZLsX1KJwZMivyPGm0Mb9hq55IXyw97b4hN5g7U
	105CtuvSuk/9450o8MGQkkag=
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr17849390c88.29.1798478801540;
        Mon, 28 Dec 2026 09:26:41 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84163430c88.7.2026.12.28.09.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:26:40 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Mon, 28 Dec 2026 09:26:00 -0800
Message-ID: <20261228172556.1463887-5-bestswngs@gmail.com>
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
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Fix malformed Signed-off-by trailer missing closing '>' (Sashiko)
v1: https://lore.kernel.org/linux-sound/20261227171446.1873479-3-bestswngs@gmail.com/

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

