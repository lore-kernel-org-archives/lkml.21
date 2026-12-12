Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039149;
	b=oD/FQ/jKTEazEK/w7/7vCZW8KwS1yrbYBGQcvNE2cuqarv7zEwmlhkgBNddfV+klO5OA
	 j8piSmpJ7agloEsei5M/LZ48BZei+mly6WENAABFceblfrMidy5nqSL+dSgUNbDPdkpwv
	 u4L9Venlebj6oYOfMl/Xc9HmwqxmCALFhvcGIKUpcYA0nbKSlpsIHo3pqRU7g1jpsgNae
	 NN0PGcrwOB8TnYh1bBxws/1UA5naXf92/9cWazGb2RQCTtEqLZuDjvLBF5PfEaeFxRUTQ
	 +2Y847XyLyEffq0TxUjWquXM3hPVJs1vgUdqL+blodGU2LjwyiumpceXoei+FdjOTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
	b=CZyU4M0ShIokOY9xDpv89KPhO3R2TA622OH8yyI3lvKWj0KUZlCAicELnxFlKPyIXJjy
	 mDjCiFfHU+dCnn4lP/YNOaXySWvVW3seVTB1wu2KWJ1mhovrpyEHq/KaCDmQik1d7vhxZ
	 CRRLbF/NFaFRsoLL0i+9502alApL2YbiKXzoHvKC7ows1t9HyTyem0A7phK+v7BKjZsH/
	 GyGgk7tsQBsOiW3GVvo5l2EmrAs0JgadxMyD4duZKFrZlgZgBCC0HKM54XsWM5Fko8IIN
	 V798sFJbMrZHti7OBXNnIbC5YH+q0gcrnSCdjsONRTXw2Rqquj1IOkSIDHgYLLWLNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcVthif;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B749B606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B749B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcVthif
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so186516a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039148; x=1797643948; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
        b=sYcVthif+aUypspN37yofJ5wDJlwAIFm7b4j9r/rRxqBuhYKLIaKsB3InFe3vLpark
         43B9YlpTILLSBIWC/x5n+wJhhWrCCu2Y6wOyu09AcCVRRtkoUGzeJ94DTQ1RW5+fG8ba
         mymZ9lViO8jZsmrCcLFQnE95OddLqjhryv6EzTjKjfz/CiiCRFRszZrSHuLivkickytr
         ojcveIJStZPJ+X5R7sevVfZk432yXQwqAoCpRx+uyaBvEQFsygShZcTilg5Nyg0z6Yqq
         WqVK5Rx2l9x+ssK3fqWrWnuEUnGHE2XFySii5ZtDrIgejma1OTFqdwUuPyeHGpwttvzZ
         NP2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039148; x=1797643948;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
        b=uA0RQ2zVxTKNt1OpzuB9dQixAqxMe8Wi7RlSzR9vwQWcPxTUIdfczFc9MXRX8eRgy4
         iJ51ZHAOpj0TCcsCyd1wCeEOhkJ6CZX+dI4LpGZb9CQMMomKdDot3owJxbqqOmPD9Rd+
         F8mp+f0siTzEM6M+u52T9GLigpD0l1Vjcd8rsCVBMPLnnxuOCcnieL0dRqar8HK1MJNf
         53SvfJv7U0X4eaFpkqzKFsXqKUqkXiAr4iWJHmLZ7JrjUXSYtrZBwVFwLAkBxH+GeLDN
         4UOyX7MlMLkvwxmHOFLkVk35m9tqFL3jii9aoU52AubYMXYovqW8riYv9qr5VFSKoaRC
         PHqw==
X-Forwarded-Encrypted: i=1; AL+hErFWxJJojiE80XIGChQQcfEx9z8/wZDlRdLPr/pWUzAEpgFfoxFfHwUElFBSE74ybPvXXMD0fB6GwfvUVDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqkaY+ginb3EyhpIycjkzrYQTO2tldKKwp+8GNiVD0YxdFr6ef
	aLzKLALItxpImqf5kuEvZwC0VNwSsz6DhfCHY1G3TYWs2RCQFUBIqUr5
X-Gm-Gg: AZFdTZdsAKaKkZ4ErwjMfk6IRM6dOO69Zt2S2gwBM4xrA/QNZO6eI8a0qkr3c0Jo1Vx
	q3aC0EsAezvnuMisrxwYL1ATiLkbVlgSMw+wwNL6BIug2NRShR3W6rTgX4VIt3iPr2WEwsvBtFl
	F9fSv12S1rLATYF54QrNI/aidfg/52TbYuJhWBqPb7Kthrhk7+bht1nGBZ1AGwwYFwizV7cm913
	aSfZO7klG6jN7FFopzss3nqF+e5yMwnU0uNtau1UHUnIF3aE4wYa5OjuSlRNKVk5aTaQJDS4pUc
	m2nWaFDfmPKV/sDBR/Sm/bw78m3Z/xrQb2/bIxnWG4GE5cc2QRO0h2cma2jF6cdZYmss3BBVLtb
	/4c+Uh/732HBOV/ZdXw931yLKe4tz+/RpdrHxmV//C7AU/CeQRZRcfszAjIxZDJqwelWKbO3Lb3
	F6rX1a8AItJ6/t/d7fs1VqSsPj6Wjc8+SQ7GS9ResAS0u5dOclcbOd7tio7Hk8skGyphzSrVFrS
	cmg+SHasHMobC+LBn+GgnBYuZzJ0Qi+n4hTDqJWIzEEJmFBn3Cn0I3/rZYKe6XDUnnaqNFPfoQv
	bu7ShUS9TLMJmNRcNjnVAZO3/0WFmwwWJ4Tk
X-Received: by 2002:a17:90b:1fcf:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b8dcdb783bmr949451a91.2.1797039147798;
        Fri, 11 Dec 2026 17:32:27 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm6030833a91.0.2026.12.11.17.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:32:27 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 10:32:18 +0900
Subject: [PATCH v3] md/raid10: check r10bio and mirrors sizes against
 KMALLOC_MAX_SIZE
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
Message-Id: <20261212-md-raid10-r10bio-pool-limit-v3-1-9a18cc0a6446@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNPQ6DMAxA4atEnnEVp+VHTL1H1SEQBywBQQlCr
 RB3r2Dq2K5v+N4GiaNwglptEHmVJGGCWl0zBW1vp45RHNQKjDYFGTI4OoxWHGmMpBsJOIcw4CC
 jLFh5zr2n9mYqB5mCObKX16k/npmCXtIS4vucrXTU39yVkJAbl/vCaGbP9260MlzaMMLhruYPy
 yBh6XXZWtsU2pXf1r7vH2Z3h7wSAQAA
X-Change-ID: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
 Coly Li <colyli@suse.de>
Cc: Song Liu <songliubraving@fb.com>, linux-raid@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797039145; l=5581;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=5GkYYXen+QrYrYFFeHIgk21bAyhqKF/eJFkp15S8UIU=;
 b=++wGNHgTbpcgcP9Tn8VNSn809COitCFRptfaPL4oeEd7huN4mEXczs0J7NNoSWRabITYhN/zK
 b2yehfTI+J+D1T57hlwbAd4FxtZVGXHJLspAt61I1Q8yDsP2RZ2PTF9
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

For non-persistent RAID10 arrays, mddev->raid_disks is not bounded by
mddev->max_disks before raid10_run(). In setup_conf() and
create_r10bio_pool(), a large raid_disks value (such as 131075) causes
calc_r10bio_size(raid_disks) to exceed KMALLOC_MAX_SIZE (or overflow
int), triggering WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE, flags) in
___kmalloc_large_node() when mempool_create_kmalloc_pool() allocates
elements. Even larger values can likewise exceed KMALLOC_MAX_SIZE when
allocating conf->mirrors or conf->mirrors_new.

Switch calc_r10bio_size() to return size_t using struct_size_t() so
overflow saturates to SIZE_MAX, reject sizes exceeding KMALLOC_MAX_SIZE
in create_r10bio_pool() and alloc_r10bio(), and validate both the r10bio
and mirrors allocation sizes in setup_conf() and raid10_check_reshape()
before allocating.

Verified under ARCH=um with CONFIG_MD_RAID10=y and CONFIG_BLK_DEV_RAM=y:
running SET_ARRAY_INFO(level=10, raid_disks=131075, not_persistent=1)
followed by RUN_ARRAY triggers the ___kmalloc_large_node() WARNING
before this patch and cleanly returns -ENOMEM without any warning after
applying it.

Reported-by: syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0b6aa84041fda6dffa9d
Fixes: c2968285925a ("md/raid10: extend r10bio devs to raid disks")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
reproducer and commit message; all changes were reviewed, verified, and
signed off by the submitter.
---
Changes in v3:
- Skip allocating conf->mirrors_new in raid10_check_reshape() when
  mddev->reshape_position != MaxSector, since conf->mirrors is already
  sized for the ongoing reshape and mirrors_new is only consumed when
  starting a new reshape (reported by Sashiko).
- Link to v2: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com

Changes in v2:
- Only add mddev->delta_disks in raid10_check_reshape() when
  mddev->reshape_position == MaxSector to avoid double-counting
  mid-reshape (reported by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com
---
 drivers/md/raid10.c | 42 ++++++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..fe045ee839d2 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/slab.h>
+#include <linux/overflow.h>
 #include <linux/delay.h>
 #include <linux/blkdev.h>
 #include <linux/module.h>
@@ -103,21 +104,27 @@ static inline struct r10bio *get_resync_r10bio(struct bio *bio)
 	return get_resync_pages(bio)->raid_bio;
 }
 
-static inline int calc_r10bio_size(unsigned int raid_disks)
+static inline size_t calc_r10bio_size(size_t raid_disks)
 {
-	return offsetof(struct r10bio, devs[raid_disks]);
+	return struct_size_t(struct r10bio, devs, raid_disks);
 }
 
 static mempool_t *create_r10bio_pool(unsigned int raid_disks)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
 }
 
 static struct r10bio *alloc_r10bio(unsigned int raid_disks, gfp_t gfp_flags)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	/* allocate a r10bio sized for current geometry */
 	return kzalloc(size, gfp_flags);
@@ -3796,6 +3803,7 @@ static struct r10conf *setup_conf(struct mddev *mddev)
 	int err = -EINVAL;
 	struct geom geo;
 	int copies;
+	size_t nr_mirrors;
 
 	copies = setup_geo(&geo, mddev, geo_new);
 
@@ -3812,13 +3820,20 @@ static struct r10conf *setup_conf(struct mddev *mddev)
 	}
 
 	err = -ENOMEM;
+	nr_mirrors = size_add(mddev->raid_disks,
+			      mddev->delta_disks < 0 ?
+			      0 - (size_t)mddev->delta_disks : 0);
+	if (calc_r10bio_size(nr_mirrors) > KMALLOC_MAX_SIZE ||
+	    array_size(sizeof(struct raid10_info), nr_mirrors) >
+	    KMALLOC_MAX_SIZE)
+		goto out;
+
 	conf = kzalloc_obj(struct r10conf);
 	if (!conf)
 		goto out;
 
 	/* FIXME calc properly */
-	conf->mirrors = kzalloc_objs(struct raid10_info,
-				     mddev->raid_disks + max(0, -mddev->delta_disks));
+	conf->mirrors = kzalloc_objs(struct raid10_info, nr_mirrors);
 	if (!conf->mirrors)
 		goto out;
 
@@ -4241,11 +4256,18 @@ static int raid10_check_reshape(struct mddev *mddev)
 
 	kfree(conf->mirrors_new);
 	conf->mirrors_new = NULL;
-	if (mddev->delta_disks > 0) {
+	if (mddev->delta_disks > 0 && mddev->reshape_position == MaxSector) {
+		size_t nr_mirrors = size_add(mddev->raid_disks,
+					     mddev->delta_disks);
+
+		if (calc_r10bio_size(nr_mirrors) > KMALLOC_MAX_SIZE ||
+		    array_size(sizeof(struct raid10_info), nr_mirrors) >
+		    KMALLOC_MAX_SIZE)
+			return -ENOMEM;
+
 		/* allocate new 'mirrors' list */
-		conf->mirrors_new =
-			kzalloc_objs(struct raid10_info,
-				     mddev->raid_disks + mddev->delta_disks);
+		conf->mirrors_new = kzalloc_objs(struct raid10_info,
+						 nr_mirrors);
 		if (!conf->mirrors_new)
 			return -ENOMEM;
 	}

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

