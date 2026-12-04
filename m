Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344440;
	b=eKlyCTNCP2JLb3Pcc7J+e45+uKkmA1jkUBwRkyhHjTJoDZZbmau/bM6HfqHXIccgp81f
	 J/NyUMIBYidndy3wfB4P39nJcHTDPGm8HA3QIOo9Ff50h/efD+plGPx8iLhlltCedALI2
	 k+JFLILc27l6ne9TOv2rMqO2337PNeg+tfIzm+m/qndQYNjYUX3o9FEGlU69Oaa0nP6Yv
	 OcvFaFAjFE7DAfspidukshXQgMxlaBIQpI4z2vzOKh935aFlt4BmqlpnGwVnz0/RrX+ok
	 T8GfMQRev9UE2C3mHdRZ0ByWy8MCnSSVsGBrIzxXq5FAJcxJ0EywSspxx86r4QYDmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344440;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=elRqQ77XBroXQcwgqE/kF0kcP2dq8c323Tbzp8SAUiQ=;
	b=CUL1tJJmLSoFWvjPAToKbMPqfczAGanI604o6kLayPcuyETMxvz7vYXbosZKtM3cB97n
	 zcrJwYKuI/iBZRQLWr+vMsvFMZTxzkS/KE7KvfdNfoXNzqGAdR+dHjuqvNYGoe6+lsY4D
	 UozKRy+ojnRMDRnlKlTPU3DP65bC4dpkoXNGaUZkbFww6Yryb6tbXZC4yTVlBgKhkRehb
	 rVW94rrfO5nk6GsXqJBCq98RqwfEGh90sqUv7uwM75Xp8fFM7DYwRtWBjRa8Re72qbC2O
	 EJqhzQPsrz9wBKGwobOO32SRXWhgEWIo9JO1lgrlr2vlQHYGsp0NGQ3pgzm+T705pJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=qIMgeQb+;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B37606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B37606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=qIMgeQb+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796344435; x=1796603635;
	bh=elRqQ77XBroXQcwgqE/kF0kcP2dq8c323Tbzp8SAUiQ=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qIMgeQb+6WjGTOLRtqzE11EPQyQNGdtV3G3ULJN63pjrmULm86UClL1mdf+QL+JL/
	 m959tTzBdtmJIkz5vqFIOCsw1WQDUHxP2GoJx2YkGAF3dwJA0QEEKWtgVm9t8s6Jsv
	 onjn9N08e+7A0i8EzF/r2qAam3rdrmaiqh3etMWqg9l8fAU0Sqq5KBpoaWuH/RJINj
	 ElBabQ+fUDtqF1sd4zjBvZI2DhmY7CMbcfrVX2sAxBHxg5eF0JCjG674YIIYmj3mZ5
	 uO3Y2HAOnhsonIzB0pkwF1azrH4XDITtYlZecP2yYi6+b2nM2S3OgZoMoIKMo2UoyM
	 CARQW0VrF1cfg==
X-Pm-Submission-Id: 4jgXYD5Q2xz1DDL5
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md/raid10: wait for the devices of the write in wait_blocked_dev()
Date: Fri,  4 Dec 2026 00:33:48 +0000
Message-ID: <20261204003348.1219170-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

wait_blocked_dev() checks conf->mirrors[i] for copy i of the write, but
copy i is on device r10_bio->devs[i].devnum. With more devices than
copies, a write to other devices does not wait for a blocked device or
for an unacknowledged bad block on them. With a far or offset layout,
the bad block check uses the address of a copy on another device. The
write can then complete before md records the failure or the bad block.

Check the device of each copy. raid10_handle_discard() does not set
devs[].devnum, so discards still check the first conf->copies devices,
as before.

Fixes: f2e7e269a752 ("md/raid10: pull the code that wait for blocked dev into one function")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: sent on its own, v1 was 2/8 of
https://lore.kernel.org/linux-raid/20261127003231.1180197-1-mc@raidlab.org/

Found by code reading, not reproduced.

Prepared with help from an LLM.

 drivers/md/raid10.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 68f42cad32a5..c4f44b14fe10 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1273,9 +1273,11 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 retry_wait:
 	blocked_rdev = NULL;
 	for (i = 0; i < conf->copies; i++) {
+		/* A discard (sectors == 0) does not use devs[].devnum. */
+		int d = r10_bio->sectors ? r10_bio->devs[i].devnum : i;
 		struct md_rdev *rdev, *rrdev;
 
-		rdev = conf->mirrors[i].rdev;
+		rdev = conf->mirrors[d].rdev;
 		if (rdev) {
 			sector_t dev_sector = r10_bio->devs[i].addr;
 
@@ -1300,7 +1302,7 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			}
 		}
 
-		rrdev = conf->mirrors[i].replacement;
+		rrdev = conf->mirrors[d].replacement;
 		if (rrdev && rdev_blocked(rrdev)) {
 			atomic_inc(&rrdev->nr_pending);
 			blocked_rdev = rrdev;

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

