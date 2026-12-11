Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010692;
	b=OQtwI4mK/cW0r3IDfgFPoevSsFvjeDRwRRixyNQYybBbFTkTkF3wmxixlZ3wD6o7vGUv
	 dVrEyQltfeSl+iN7sC+od0qZM4D4PTWgO4WnXjJTBo9/TksP239vtkV7HdufmXp/WUhZ9
	 JiUjU1QvrcZCpf5adMNARR5xndAxIlxrNU5Tz7eCZBn9Ka4noawerrTq20g/nlc3Cgil7
	 G/m+beVZwxPjFhojhWc85IUD+kCvU6WxFW/cO1s6W3JE+ejXWjSlgOsT+WsItER9fWiZn
	 /SefFr6fXx3EKjog9bPXAasSzSq7j3k9vA6B0opon8zsC0e2iswj64O2706eDA9+jiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MT0uqFaGn13kz8B1VXJxLLbGW5klJEDVtLu2HuLjpqk=;
	b=aYRYq2k95l5WAuosWEXew08Lh8cmJUP/rrWYNszxSXvRxXS2CEEYA5r6WgZofWbx79Sf
	 gy4x23RkOC53DaJylGbjbFV4om3QAMEufiAw/vqApA1NC069T6+POQ9Ka+HF2EDWtpdu3
	 Z34MFCO1w+HFdFTEatkiyJyrxPviMlaY+mVUGlJPWIDlE8xTTnudL7ODVvSZ4RKL/Y9si
	 nLgEBgBzBxamDHf1deJQs0GwePvWcKtEhg0bRXSXEpSHVabhM5BPP1Y5U4c5nwlykBm4l
	 SA8F3zfbhp6+hCWAT5oPkZmlthOvT4NHykjcplXpbvxn7UVS3K5zx/F09FLPnM25SdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXY820+G;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D94606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXY820+G
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0ea774d8cso1190315ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010691; x=1797615491; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MT0uqFaGn13kz8B1VXJxLLbGW5klJEDVtLu2HuLjpqk=;
        b=HXY820+G9FDb/vTK6KkpfZ4VD05gl8rmmbo5SzxJ1IKhobXA8Lav21m6l5BsbSNJEL
         5grT/5RyOP6ip9ZrWCyLvYG3D591AlEbkGA10YXKHjvz/awUPHWN/+h28RV4E2kaJGRC
         56gLRX7vLP03a42RU6HHOdB1SC+xzVywTpARcwh7NQEEWGgpk6fPSUHKmrnBTnurNeaI
         bz3Tge/HLYBJEbypzxmZBW3fDTxEAeOcXDh5ZU2eAmOKIyYANXa10Nhd75daQovVMKP+
         VKVPrM+BXQVgB9lrVaEEIPHWiqIKVmi+ikvoopsmSXHFCydr0NjQlMuQXOHdPhxVq9UH
         AJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010691; x=1797615491;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MT0uqFaGn13kz8B1VXJxLLbGW5klJEDVtLu2HuLjpqk=;
        b=HiAeOYEQR8kYOduZaGTO8bBCMAmw+mJHGWNk4a/wEzC+odCLy+//997C3o9xXLHWXn
         x3iWeKg7hd6vsYcRYw82iiMrvB7fgPJI12OscK8VXnEDl0GgOXJG0DDNuOmUGIpdi76F
         zlLg/gK7M0Tio5F0ribLM8TAriOkkXcYZhaDxUJg3x+BSGtivT82Ik1bLpZvTwxunM0S
         KDuOTPDS3oLta1DwDRhGgkVdsNkKTNM1DUYdUBNnEixVF6+foz9vfXGKN75ODICH+kpS
         i9PC4M/nOKt2mK00b/p5uuinWKL8UYbnaQJXeu+7KQQs2NqBRoc3aLTQ7ui0CZ0fsILc
         2MQQ==
X-Forwarded-Encrypted: i=1; AL+hErF4XVgOfuUWff1cCmfIto1vX3E2108RApC8AdkAZJX3Ssg8gqBiPInAiUHhNB9DwO7pi9RZV509wA+VY28=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmenP9+AeWibFYKorMUD3aMV4amvnc7PqRJ+De3vt24kXYu0IN
	FnA1r6U3l9RodIjktBvA10cClA5j+edYa4PEG7c+iXoBGMHnZmVc9mfn
X-Gm-Gg: AZFdTZc5HPHXZ0JVzIJ0VXPMeKWHjozKBFBvSObzuTsBnos7Ngw542uXEK5dQ5aSsdb
	8hUWCGtmZ6HiXyj53UAhWOzXNCnLF0eoaTBmQbd/owFCnroZvgF69acJOYos0uWGNuCJrgk6RWs
	+HrDXUTC42P1QCCwJAH2Z/+m07SA6seL4KKqJ2eNvqAlFhovjbNIRT68aejONB1DuAx/bdJK8en
	AFjcJlftQRej30I/9rJEqcKi1hGePkHGq8N3ekoovDzDgXw39Q/K1ZT0dRMuxsjXLYXvoCbEpgu
	PkGSJLbhvtRPgTolysfjuTmMY8gTVX/jFWceju66Df/o74zgyyDFMIQwGigthxoUsyKQ9ddOapv
	Llce4i9nEt8wLbAYcoc4JJg3n1C58gjhTnRuqUuDifhxqjIiHZXkklLQjtyoLjgRKB1QCgX0rEN
	zqhT+TWIiBY+qFlrKxrSxpl6Bo9Y0lqMg0IWMXr1JKqZDaiU4J1NB/t0e/JGWsmecDiCB0JT8Ow
	NYT/P+9el0lj3dTsq1gZe2lFe/e4bMkf1TKaV+UUcEWReiEulP6v8IC8q8mboRf3rw3JbsciO4V
	TnQOBh92TGdM2oGiWZUrdhI+VSes4CeKj3s9Ndm//eRK34qpwAyGMgvjCOk=
X-Received: by 2002:a17:902:dac6:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f49a90969amr1666845ad.3.1797010691305;
        Fri, 11 Dec 2026 09:38:11 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm22379265ad.40.2026.12.11.09.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:38:10 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 02:38:01 +0900
Subject: [PATCH] md/raid10: check r10bio and mirrors sizes against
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
Message-Id: <20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoghvSq8g+1KYzoFbSIYJ4d
 2HvAO/Cqm5aMcKFrodVKxtG4AZwmoftq2QJI6AEebOw0JrIB0scyDmMVmgvZaHFVvtRl/WVM0+
 tdAkbwN012/nf+899P/GL6eptAAAA
X-Change-ID: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
 Coly Li <colyli@suse.de>
Cc: Song Liu <songliubraving@fb.com>, linux-raid@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797010688; l=4826;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=RSsQ3VOfCZQ9k2B8Xi53RaJ9bAZ3BASMMJ4opdO7HpI=;
 b=IDkCa0SYWwVgk8T6MuJG8Rw8+vCf9sINrNN8Fm7FC0DnOeNRVztsx7UOGpVUD4HDRljaoJVlh
 3UWdim+Y9i1DzrAwfGZqBl3Z3YZmFzF/mDVuiINxKcsOUtjFha3jb18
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
 drivers/md/raid10.c | 40 +++++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..7add5595fc66 100644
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
 
@@ -4242,10 +4257,17 @@ static int raid10_check_reshape(struct mddev *mddev)
 	kfree(conf->mirrors_new);
 	conf->mirrors_new = NULL;
 	if (mddev->delta_disks > 0) {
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

