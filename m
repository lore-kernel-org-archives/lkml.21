Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041576;
	b=IzOFmGNV12qNwjfEIf1uPbxaGWFmJ26H+48vJv8gfpBLE3HxeKN2mHu1S01dDtMW3sL2
	 NXRWFzLnaibmgKUMFx/jXOnAZABFYEFIybuq1EnUTAU85jORLphrJj3Y/NjHkViRhEr0W
	 h3Qm3Ma+Wm44P4Pln9Ttuat3VwhqFu6vwwOVWKDE9LadflyJBV8ccJUnn/ZyAJIHc1zrK
	 Frdl2XRXOoykdRI54r/s5dnD7mrt/sMVzPJnMIDg++0al/QzidbdRbc1OvGXrJJlW8bFq
	 GQitXxdv6vzEfugzQAJNbs7ou13gCUPcqLcC6KmEo/r5eqSEZxPZcbi57xdNLKP4OOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=WbU+FrTOdPHOM5k6sV/VfLvuoMCrVBRWNnL8DmPGzkA=;
	b=k2ME5DXxukUEVdrz0K11h5ZlP7dPeqHjnnlI37ZErUMoRzTC25XyLm7Z1E8rC35dU+3A
	 Fl6le100RFsjrs7oHkRsL0roSS7i+ijJ5LXwKfO8Wix25yTSGKmQduPMKKwuzhqtrCkt3
	 98x7R7hYOquTnmN/hIbKvnhWMQVUK86xQOxjs3Rwg6a0UYvMrHeQtpbljBv2WbqlaTHZY
	 nMppcn40gaXHAmhpX7wo06qQqr9MQ/El8tdtaKgro3M/sRzFB2bPSkxxS4pvumuZ01msU
	 qqFo3ulP0Xd9Uvb8fDCfjOT087AjQ5WBgc6bZ91EIwcjnfDYgIN3Sxe7eErZ6OYxPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mary.zone;
	spf=pass smtp.mailfrom=mary.zone;
	dkim=pass header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b="C2/mOSSN";
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9180E606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9180E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mary.zone
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mary.zone
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=C2/mOSSN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r5FaZq5WmbZZR01L40KqOfuZLUosWm+U/sQO94g3o84=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041573; v=1; x=1796646373;
 b=C2/mOSSNTU5RbwriOP/bSOp3mS9BlDF3MUhXyWxOcsk9VlAyIFUCBYXPL/qB9jgRJIygcxDt
 yB2oCa7c9YJlEzQoCoWsiohKMF55N+t+mhnGxOqNvXbvRrwcD1HbxR5yMGn71S3en7L7Yiet6r+
 Jof4XGCIc3soQ3pbiOhM+Go4G0JtQAb0oS9TYugN/K8IfyMSHIOknRJCrbER54CXlYtw1cRrFS5
 wrO1MzJJ94QKpgPdpxXYsJ46lDoKN1sCu8UhTObOhhDeV/Zzg2jytpZ7WGDWuUjZpt3gMwLR7uf
 h64IWZisVZnD0AhOmTvoyE3AZyTLNYVOlkVAtfWoJ6XAA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 59403d226d7811f0;
	Mon, 30 Nov 2026 12:26:12 +0000
X-Mizu-Trace-ID: 59403d226d7811f0
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Date: Mon, 30 Nov 2026 13:26:12 +0100
Subject: [PATCH 3/3] drm/nouveau: Increase GPFIFO ring buffer size on
 Maxwell+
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
Message-Id: <20261130-nouveau-gpfifo-increase-v1-3-80aa3e2db253@mary.zone>
References: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
In-Reply-To: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Mary Guillemard <mary@mary.zone>
X-Mailer: b4 0.14.3

Since Tesla days, the limit has been increased considerably.

From the various testing I did, since at least Maxwell, it is safe
to use up to at least 32768 entries and this should be matching
NVIDIA proprietary driver behavior.

This patch increase the ring buffer to 32768 entries on Maxwell and
later allowing up to 16382 entries to be used by the userspace.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 22 ++++++++++++++++++----
 drivers/gpu/drm/nouveau/nouveau_chan.h  |  6 +++++-
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index 546fd50be7c8..47d19cf06696 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -233,10 +233,24 @@ static inline int
 getparam_dma_ib_max(struct nvif_device *device)
 {
 	const struct nvif_mclass hosts[] = {
-		{ NV03_CHANNEL_DMA, 0 },
-		{ NV10_CHANNEL_DMA, 0 },
-		{ NV17_CHANNEL_DMA, 0 },
-		{ NV40_CHANNEL_DMA, 0 },
+		{ BLACKWELL_CHANNEL_GPFIFO_B, 0 },
+		{ BLACKWELL_CHANNEL_GPFIFO_A, 0 },
+		{    HOPPER_CHANNEL_GPFIFO_A, 0 },
+		{    AMPERE_CHANNEL_GPFIFO_B, 0 },
+		{    AMPERE_CHANNEL_GPFIFO_A, 0 },
+		{    TURING_CHANNEL_GPFIFO_A, 0 },
+		{     VOLTA_CHANNEL_GPFIFO_A, 0 },
+		{    PASCAL_CHANNEL_GPFIFO_A, 0 },
+		{   MAXWELL_CHANNEL_GPFIFO_A, 0 },
+		{    KEPLER_CHANNEL_GPFIFO_B, 0 },
+		{    KEPLER_CHANNEL_GPFIFO_A, 0 },
+		{     FERMI_CHANNEL_GPFIFO  , 0 },
+		{       G82_CHANNEL_GPFIFO  , 0 },
+		{      NV50_CHANNEL_GPFIFO  , 0 },
+		{      NV40_CHANNEL_DMA     , 0 },
+		{      NV17_CHANNEL_DMA     , 0 },
+		{      NV10_CHANNEL_DMA     , 0 },
+		{      NV03_CHANNEL_DMA     , 0 },
 		{}
 	};
 	int cid;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.h b/drivers/gpu/drm/nouveau/nouveau_chan.h
index 294d061497c0..708ded06a859 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.h
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.h
@@ -67,13 +67,17 @@ int  nouveau_channel_idle(struct nouveau_channel *);
 void nouveau_channel_kill(struct nouveau_channel *);
 
 /* Maximum GPFIFO entries per channel. */
-#define NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT (0x02000 / 8)
+#define NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT		(0x02000 / 8)
+#define MAXWELL_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT	(0x40000 / 8)
 
 static inline u32 nouveau_channel_get_gpfifo_entries_count(u32 oclass)
 {
 	if (oclass < NV50_CHANNEL_GPFIFO)
 		return 0;
 
+	if (oclass >= MAXWELL_CHANNEL_GPFIFO_A)
+		return MAXWELL_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
+
 	return NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
 }
 

-- 
2.56.1

