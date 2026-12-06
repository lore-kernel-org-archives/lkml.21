Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532416;
	b=v7JaJhiXwUId0mazKRLsFjbUefmSstMXaeAo+W9k0FNb2TzevC77vWnHZsNVn+ccznX+
	 MDeDWuiy+gLTd1nybTH1BbKgy+TesO6dNlaf91D9YO6id8Eu2UhF39LxbDdIKcRBqvGGM
	 c+ZO6pUhl75qONSxaHpOve+UkhbPa9TDd510tLdYzGBbNrRsMyzSQb9UG7juqGr21VqyS
	 h5COTQo0ArIe54ZDtlekRSxb1GAcovuSXW4uly98CcfMg/2AN3FYUUbmUG8LvQgApkF4C
	 SOTcy9bu/QICT+1ioDkufFTGSBI1qmCsXMIJeDY9kJxpbB9oAxfUXKflVI2ye/MeXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
	b=2Dg6hsexA09gxT0ghObsYfNjDPTRQrL0d1xY883cAgcacPi6PbX9KdmLT2EeVYPenFV7
	 xAwOU4Vv/QRsabh3Dk5pMEhF9ODp3C4bjKNfmT5DdyAopEuo+ES3GMOCbkcQaX3AbJU8Z
	 TVh2NNarldfysPeaWk9kBiZP29qau7zTfYrZfgRp7zWG1Qz8ectZZKWhDAACM2FVDMDRo
	 9S6RAIUXFjFG93bmpeVXsZZldVL78aVvWboIV7jHMie7oqdyNsNP+LiHQyjw0f3WvVfqG
	 bWTZsi/WRAawa0KIhrUu22tf1x2BmjTzYWO6wfCTVxezroF/Twn/c0kQkLlsftTUC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzymk8h2;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B47606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzymk8h2
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so5658016eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532415; x=1797137215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
        b=gzymk8h2/e7Xkslcsf3S6MtN/2LbuOe+eVS55dh3LF6B1SB625KMHeeib6nN1EJZ5Q
         QqgLnyBg0QwzOGE76xDGcvU8RglCwaPfQa1WfXeAg3rrH3UV2bckL8wI2RQGwKOP9wQU
         Wz/YTrf2UeSxkuv2XAAplSMGv0Wsk5pxQ8p8a9Dvaetz61gnOI1/tCoeaF0/XKOVeR2a
         ABPW+FOQux/5Bd7NpWgjSebN//oJzPEclus/PtfkarnF5rSMQbR3rJnV22bIazM8M8iP
         G/AbTm613WBaBC4K6Z7pt2mnxndl5KXq952+X8Zl1LlYAxyVqOtCEK57wuaT8GVlymMn
         GNAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532415; x=1797137215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
        b=tWO0kcjjVXVQND002HRbKqiyy8+yr9UFCQnWolLzml8PJfLvG8o+5oSZcB9a3A2vsK
         3yDCg04kZAOQXgO/goujUFVWbY1FvQ4rrwAABJl4ojo4FQr2KW41H4o1FwBoREgwwG84
         dug/o4ccJl6m0GW3HjezKMMnHR7iERpW0MvlmMGLDNmzgxF5YM8pmMSP2uzeGfLFMvRM
         pkfJIcH1hMEWiqsPZRhqpW6Z3CFP/sDI79kxKE6qPiowsur1XUbdMfaNeuY16PqMPcSV
         vjZxzwHCHKf+xiF6bvmk6w2/54cYmcQOehjfvSYMN2EXPb/9X+QaZ2Gsg12sXGNQpSIS
         9Xlw==
X-Forwarded-Encrypted: i=1; AL+hErFVpC8FcGEfDu9+KXE5I54GW5W1OoeoO7CizTC5rJukD9VO4aj3s61s/QQ3cVNBsE5mqVjRyPCf/hFOt48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRODHFPw8A0d8D45vBbaBgjVcCowE9oiWKo95VBeeyjSYWxEi0
	ZRSvzvN7Ix9A761PRFcrI0u6EgU/4qGpelWhohCqAupTwCBSYFw2Wd0Fvq866g==
X-Gm-Gg: AZFdTZetSl0QScvk5kcXiK43qCYl7ahusO4k3iWvX3yYt0uKmVZXSb+qcnvWOo9hQU5
	C7Batuc6yapWViG7i3Ze4nZDVpY1KPfKsE6VoYHUNLetmF4EG9MRDW3qY+kizxEji4NPuLYn3qq
	4wozOom2+mkq7Q6riwd/btcjmfZmUr/JxKh3UxRrGB5Cc0c4ybVp8oA3EC/6u/daM/5K89LT/+7
	6XmnVR1gT+3ZxwQsVK0zRCO5vhUvCbe2h1rS7j4PpvvhOU+BgQyUs5Ksr/W+ed9+G93SgVquh1H
	mAksPYHg+AjdewspaFnIBpWyZxcN77TkbM4X3K+FXkJuODOvARyyp+OnueapsKXUii8DRlf0Fgh
	CjyLje5tLtXus0FvAlwYioK9SLcfmwwj6nH/DXYPNYSDMZfG4R83r5xiTYsMgKGWzszWTwFX0RN
	c4jAZFljqpzA2pEjOaoNm0vZGpTZM/HEjqGArJLvRYnIOzb4xsiYkZwrn1w5kM/OJjUNJ9RIBTl
	TS0cBFafd5e/jONYHb16/gQdOsVVGxnlsn0ippNpTKmmrVELZo4sS+cpeO4oC2Jua+OsOPMf5VS
	Xg0NtmP9FFQ9d7ID1sj6jynmkdjvAG9nvn64a6G+IwV604stmiscSTGMWO3LMWbYO3c=
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id 5a478bee46e88-38763454b30mr4289976eec.31.1796532414826;
        Sat, 05 Dec 2026 20:46:54 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42175438eec.18.2026.12.05.20.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:46:54 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] md: reject inconsistent reshape state during assembly
Date: Sun,  6 Dec 2026 13:46:50 +0900
Message-ID: <179643369147.1996725.14454060339934285854@gmail.com>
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

slot_store() permits a slot below raid_disks + delta_disks while a
reshape prepares additional slots. The v0.90 and v1.x validators can
copy a nonzero delta_disks from a superblock whose reshape_position is
MaxSector. The stale delta lets slot_store() pass an out-of-range slot
to a personality whose table was allocated for raid_disks only.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in raid10_add_disk (drivers/md/raid10.c:2106)
  Call Trace:
   raid10_add_disk (drivers/md/raid10.c:2106)
   slot_store (drivers/md/md.c:3370)
   rdev_attr_store (drivers/md/md.c:3788)

Validate each metadata format's raw reshape state while loading the
superblock, before it can be copied into rdev or mddev. Reject zero-disk
v1.x metadata and inactive reshape state that carries changed geometry,
direction, or data-offset fields.

Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a spare.")
Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Changes in v3:
- Validate inactive reshape state in each format's load path, reject zero
  raid_disks and stale NEW_OFFSET/RESHAPE_BACKWARDS flags in v1.x, and
  compare the raw new_layout that super_1_validate() copies.
- Keep Fixes: ba1b41b6b4e3: the suggested f67055780caa introduced reshape
  loading, but ba1b41b6b4e3 made stale delta_disks admit the out-of-range
  slot involved in this OOB. These changes address the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-250602@kernel.org/

Changes in v2:
- Validate the raw superblock before committing its geometry to mddev, so a
  failed RUN_ARRAY retry cannot skip the check.
- Canonicalize an implicit RAID0 layout to -1 on both sides of the comparison.
- Keep Fixes: ba1b41b6b4e3 because that commit made stale delta_disks expand
  slot_store()'s accepted index range. These changes address the Sashiko AI
  review:
  https://lore.kernel.org/all/sashiko-outbox-248433@kernel.org/

v2: https://lore.kernel.org/all/179637501342.1425433.17124866246346683813@gmail.com/
v1: https://lore.kernel.org/all/179631974158.3729010.8619704387637000613@gmail.com/

The bug was found with an LLM-guided test generator. The original report is at
https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/.
A reproducer is available on request.

 drivers/md/md.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..076992ec8fc5 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1415,6 +1415,13 @@ static int super_90_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor
 		goto abort;
 	}
 
+	if (sb->minor_version >= 91 && sb->reshape_position == MaxSector &&
+	    (sb->delta_disks != 0 || sb->new_level != sb->level ||
+	     sb->new_layout != sb->layout || sb->new_chunk != sb->chunk_size)) {
+		pr_warn("md: inconsistent reshape state on %pg\n", rdev->bdev);
+		goto abort;
+	}
+
 	rdev->preferred_minor = sb->md_minor;
 	rdev->data_offset = 0;
 	rdev->new_data_offset = 0;
@@ -1817,6 +1824,7 @@ static __le32 calc_sb_1_csum(struct mdp_superblock_1 *sb)
 static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_version)
 {
 	struct mdp_superblock_1 *sb;
+	u32 features;
 	int ret;
 	sector_t sb_start;
 	sector_t sectors;
@@ -1867,6 +1875,21 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 			rdev->bdev);
 		return -EINVAL;
 	}
+
+	features = le32_to_cpu(sb->feature_map);
+	if (!le32_to_cpu(sb->raid_disks))
+		return -EINVAL;
+
+	if ((features & MD_FEATURE_RESHAPE_ACTIVE) &&
+	    le64_to_cpu(sb->reshape_position) == MaxSector &&
+	    (le32_to_cpu(sb->delta_disks) != 0 ||
+	     sb->new_level != sb->level || sb->new_layout != sb->layout ||
+	     sb->new_chunk != sb->chunksize ||
+	     (features & (MD_FEATURE_NEW_OFFSET |
+			  MD_FEATURE_RESHAPE_BACKWARDS)))) {
+		pr_warn("md: inconsistent reshape state on %pg\n", rdev->bdev);
+		return -EINVAL;
+	}
 	if (le64_to_cpu(sb->data_size) < 10) {
 		pr_warn("md: data_size too small on %pg\n",
 			rdev->bdev);
@@ -3915,7 +3938,6 @@ static struct md_rdev *md_import_device(dev_t newdev, int super_format, int supe
 /*
  * Check a full RAID array for plausibility
  */
-
 static int analyze_sbs(struct mddev *mddev)
 {
 	struct md_rdev *rdev, *freshest, *tmp;
-- 
2.43.0

