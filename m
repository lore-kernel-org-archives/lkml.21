Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009248;
	b=d/YAoFja6UVl4WPirBeo0j2TtEVZ1Z5znjRsQdT9xd8Kp2a8nr6BHtAEVGmgh/3iTERw
	 X9tsJZCKVFEUA2T55UlYx3WZ6vFQFzIORkeOcxaql1mCHczCT+r8DVG8xYirAt0HW4/Er
	 Liu1g3GLFL/++vd2PfQHlcWDUBf392DCcxZXYI/LVacDWSEQUwcEgASQnCFNY0uuDxOUF
	 v0hv/s174F3k6ZQBJaPZaAtxK/dPeYOC2KJbzeUDSNyhvP5xhB1QyUwxcgu0DDof0IrPS
	 dkmH+AWP7lx44f0Ow8awfZKN8qVALhS+kLEa4ecwi3sp2HomT7KI8+4HPlbrX1u6JPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mZrYgvu3S2BnumnD8FJsJmFWlzFod5H5nM/GehkwzDk=;
	b=zLod/3CiIJjFxbf+lEecKNnNwkLgDHsuLGL1OnvzMsY7G58tlv1TCGNsbudw8Dbs8vP0
	 7t5u4Zss5wK+5n89aZtceyBonqmFfklQOTlpIvo4skDM/I2NB0ht9nTe9yrkvC12bQ1sf
	 AIATy2n20f9Noo+dSTI7bpaNkSTiPoEBRxcn6ImPWC7twtQmRLNU2kk0/o7oAKIEyuFzc
	 yXAvaVbggQYzEiYwawSO6OzrVhcP78CnbtqwZgPJAvDWouHN4dCTNb2k5wsACHav5kjZu
	 hhqzlJroYnoNuzXFQVxTsi9NdG3DV05SDKHnI+V3E3dvM15xv2ZyaxiuVyS+BJ5Rdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifoFhd7p;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F4A606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F4A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifoFhd7p
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so130462a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009247; x=1797614047; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mZrYgvu3S2BnumnD8FJsJmFWlzFod5H5nM/GehkwzDk=;
        b=ifoFhd7ptjq8vAvjXGuwA1pxQO2YgD6Da+coujFQEYlgwYyHNKZ28IOeKy0ZjHeJzz
         PtKBIgaD6JYcawo9y2O4Z25tuqwA2iN0oWX0fhAl+pVuefFFZ5hd9BChtd8yPV0ChhYA
         hn2BkW6kvndR5Euj7POEa5NOD0Sc5+cUkB3jXXng2AfOOrH6vkKrF/i1vWCkSf8wgSzx
         3HOoQGSnlc/k9KJLvf+kalaqFH88V8DNg4VspMmz5Pu5vEOoUZ6hIMm7MnkpzTKs7igN
         BZIhabTLiQlcINnvBvVr7Bi2CsnBUzhL1uvMvISJyigIy8d7yUMIssgAw8LHdJM7COO6
         zI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009248; x=1797614048;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mZrYgvu3S2BnumnD8FJsJmFWlzFod5H5nM/GehkwzDk=;
        b=1i/J94CB9iEvVg93wMskMSZ86BnrGpsFz+Rp7Of5lNtsVITNtA8LN8JXjabJGP34Ae
         suAhtHArqFqNMwAEgdq1B+nGvKXthgotYTs7iniq+UogXYpbu4AKMfVTR8dis5t4ntF+
         fYGQfuRlvpW7BZTC+IS2WVf0T5NF9hpv+xlAuJvkZ6o3+vi6FaOkev+Ezm1OiAwzdsl+
         wL02Fv84N5PkS3bxe7NPLe6xqcmPDes68bKN9S5AEv1RBhrh/gf2UEk539amaFJcu8yN
         btVY00+yZySWA88pcxU2AB6o8Z9uPGPWZg6G+O7Imr43+F83Gtn+hM2C9FjqSb76Rm7s
         Ee8A==
X-Forwarded-Encrypted: i=1; AL+hErF9PcBjofgJ8p+eVclM5RckH9r03aeSEcOzqo5pvN7suD9+0qcU10+Y9aHIIuC7Besw7fQFkCPJAH6v81k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZSGZHOaQ7zPGa1fhDECuUL8IkRPwwziM7Zv5JbmyzfarOlg8D
	afKMiOR4r4D4FTwGWNxeJEHLkocXGSmymWQn15I1TYAbZIgwkiGWk49hfQmJyQ==
X-Gm-Gg: AZFdTZes7+93gu0ge1X3i9BU21UxKfJ47AcSqVMgDOw132pbomvc1kGs9MYRqtuhPjB
	qSpAfbpiTbL+ucAJJUbOoHOaUZlw+hHYQ1x8QdLNYjmtweU63GEvlh90Zom6yhTinDMan8h1azf
	mh//5PSJ+wS5WkR+5LFIo1K+Uto9DKBgCwQ35ZRYDb/vRFm9tI/U4cZ5T/19HEiNMmRZgmw7eAN
	5D3kbnRfKa447Mx5NoZnf8VO32QYjZ1a2QKjSsHC6Ew12YgPKBh1GDFEW3CkMdVD6syX2zPXCtX
	k8hyka8WrN7WN3tAgORhUyqLBHPa0zLlEtfskcYKfT/AABdldNEk42bogIT3PsTXqWaofkWopDv
	LNQseLWuBqXQA5ppQ/idUPiFdIgp+10PZOKvIf+7ZWmnzd2u475YCgGFDiKWluZ4Br0npSz25T0
	JwjsmigZuWPQ2abNUDOlzwhosVxvjUt6L18HL/ioHFywNh3KMgfLBEP1DQm7m/EjToPAyf2YNzk
	aW4hGPbc0+x+2gAdSSDblqIKutlQevFzPA05P/At7YcnAmLhDbwmBWZxT2VoU8w6KAWjidwMQD7
	vqv7dQMEQuM0NShz3i5IZNAikupce1TS3Ujv
X-Received: by 2002:a17:90b:46:b0:3b4:f23:43f6 with SMTP id 98e67ed59e1d1-3b8ba8a0c8emr4117996a91.4.1797009247513;
        Fri, 11 Dec 2026 09:14:07 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm4673894a91.1.2026.12.11.09.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:14:07 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 02:13:46 +0900
Subject: [PATCH] media: dvb-core: clear feed->ts on error in
 dvb_dmxdev_start_feed()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-dvb-dmxdev-ts-feed-null-v1-1-a46e2acc1168@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuEPBtYAxPtVcYeVvOrAdeNdiuCe
 PfBvgN8B1cUR+VIBxc0r/7KHCl0xNP6yAvEjSOxXrQPGlSsJbHnbmjyqTIDJvm7bTJYStpfxwH
 TyB3xu2D2/T/f7uf5A9IqA85pAAAA
X-Change-ID: 20261212-dvb-dmxdev-ts-feed-null-8dbb26598ec9
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andreas Oberritter <obi@linuxtv.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009246; l=2462;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=6qGQSvP+qdsfPKS9UdfXdC03pJ+XKSCwUQKyGVkBr5o=;
 b=OB7m/HLx78gjJeRrkuFIRR3p3IxyTS7gD1UQY7tW1cSLCoodFcVgJlSBSsfAqX5fqQ16Binya
 WfSJpuwumaiClvWqx9WcBR2504WtoqGfl3cQEsLcvTzNM35sKiI6hht
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

In dvb_dmxdev_start_feed(), allocate_ts_feed() stores the allocated feed
pointer in feed->ts. If the subsequent tsfeed->set() or
tsfeed->start_filtering() call fails, release_ts_feed() releases the
feed without resetting feed->ts to NULL.

When called from dvb_dmxdev_filter_start(), filter->state is still
DMXDEV_STATE_SET (< DMXDEV_STATE_GO), so dvb_dmxdev_filter_stop()
returns early without clearing feed->ts. The dangling feed->ts pointer
remains on filter->feed.ts; once another handle reuses the freed feed
slot, a later DMX_REMOVE_PID (dvb_dmxdev_remove_pid()) sees
feed->ts != NULL and stops/releases the active feed belonging to the
other handle, leading to a general protection fault in
dmx_section_feed_release_filter().

Reset feed->ts to NULL right after release_ts_feed() in both error
paths, matching dvb_dmxdev_filter_stop().

Verified under ARCH=um with CONFIG_DVB_VIDTV=y: a minimal reproducer
triggers the same NULL dereference (addr 0x70) in
dmx_section_feed_release_filter() before this patch and completes
cleanly without crashing after applying it.

Reported-by: syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=504c8fb32a90d697fc6a
Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
    reproducer and commit message; all changes were reviewed, verified, and
    signed off by the submitter.
---
 drivers/media/dvb-core/dmxdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9bae43..1ccbaa1c233b 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -652,12 +652,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 
 	ret = tsfeed->start_filtering(tsfeed);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-dvb-dmxdev-ts-feed-null-8dbb26598ec9

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

