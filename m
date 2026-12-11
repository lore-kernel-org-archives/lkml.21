Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012128;
	b=KfaZFBHZncraGdHZmQzve56Cs7L4M8x+pF0tN6ylFcQQa4bRJsKfkpoXZE4Xt02+B9EH
	 iWzZmtV7UAsa6n6pom0PwxPMBa6Oix/ps8ggQ/Cu3aQjR+RDn3EuXzRArf4lbJbhclblg
	 dsZoS/VIxzX3JAKkYYNv7opxp0MSoN3pFR8jnhnEm5Sd4ppq4QQBd5JQ476TVWNUoeJop
	 TZhwr83CYWskRrh9DTgduAGwdtjjB/JBd5uCokJ38JYWzrY/v1s5KnhkTmO9rCn0TDBo7
	 RUL0j+dckrpY/z+gN9TKCh+RTTFfywU11VuInaei6yUz3TQlQ6CYZj/XSDMmXxzfm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
	b=aKNg9h8Ti/eCtN5tQpXkW80tVJT2XIhvso2IObdFZktCxv73dn/l6Q1V2tPLytroiRKq
	 n5vol8hIX5vLGH1PB0KWR9dia9p9bxRAbg6+ycpIREQCLOuKGdNX3eDcJjlE50rQ+k3fr
	 YMHzV+XlMxBhNjqgHWCCGCp0a/SKDyaWReSXqoIWyMkNZgocgMkqETji6KSTS1qOvgaV5
	 eYCkjc7s4JvmIH9XAe6Bpox7ajB/V8MBzvWJf1puzWYOiNZeZRdSz4lh/ZKMh4a1s1fEp
	 s6SaYAimZH/r6WAd+nEdkFUQ5c1D9Ouzb1KAxFqRV/VEbTP8O66KIuwjrI/qZLyn3Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bfd6pj/7";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1813C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1813C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bfd6pj/7
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e12426e874so98929b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012127; x=1797616927; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
        b=Bfd6pj/7ecIFmXSuz7lcYv+tH+ri3F6j2Df1f1UEy7//nH3dR3O5GrbHbu18GcLBc2
         3VRkO2GFZnByPfBwtp0JdY3c4FFWb2SvfJrvahHK+aMuVuSBPd7t6M0d282mcanQWlbz
         fNNrdYMqC2QxNejpu5MJdY603G9wGP9CeWctkiPeC1vp72coAIK8oY+GwvUqmLnIgXx1
         CGWoPso3IhXUxVd826uH8x6ObivRB90WWK2VQRS+FPrR/flWP7zgECJi7kR36T/y/FfE
         OO8MgxFPOyv+bhlmdbENiDYfFv/8xLwMitLezwtf9UoOs48wRhqKB/9ULsfmfDbEgpcZ
         P1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012127; x=1797616927;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
        b=F4klaQDlMEQVB6XUypG+nLY4txWjZcOyNPJitajL+SNxzmDbwma2DdZxiA++I7iE3P
         0X8SREVhoZhQ8qh9ksUQ8x71BMR+jkPmmbADK0v2Om8PP3loP66c2yY7PnbEsH2Dyfra
         XoVqT7BTW1n2i3CHIhES2BmvNSkZa7vbtv99QvLAet/cH+XfO2TVArUPWJN4DX2SkhPF
         iNNuBK75y53tiFWH7kgj3vLEhn/9fAfMZ3dBo146s8Wl+2u0Ur/uzNZ63TI44Op0RFgN
         O9atDEXhWXMnemZ0AuI5DucemxeDufl75SQ2ApPik6rgG7F9GV9LQzJUHMfU7OafJYmk
         gnqQ==
X-Forwarded-Encrypted: i=1; AL+hErFXotO7JvzlwWFg3/O62xVoxQjBOtegme8PU6VB1RkDIkJPM105jOzC59gyp/BN0wjSpw7Cs1+hIjoSaQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+V9w8aAI/9BohYF52XLzxshIzW8aQp9iP9/Qz1XMhS2HryUhb
	EaRMOiuHGLBwVg4IpWh9wUc1JmimgXlPj9xKDOcr5HHKTsxTOXWn3u4q
X-Gm-Gg: AZFdTZcvATF1bDKySBbnPnAggzWgqlWKRujjKVuKRhKsMu/YqYRLxn/7alJPN9mUHHX
	0hR3Ocsv6Pi0sKRhRpMhNoLmDrqkwTRx/rwGams9QjJUMOTSxR0MWO3gyAViwr4lSnTNpkshRS7
	J2zl5ALttSs50D4v5WYVQ3xwozrznP8VLfvD6/JgQE0CJ+YF3Pkhl6bmUIIYQQ6NmAFLzzCg5n6
	EccmOYrEtd/gUCryhGN2C0GX9vvH9wdJEFqpVTQ4wxEJT41F1kiqLR46yRoGKQ4iyZ71URA5rwF
	GyccaFiJPWvw8ViST3CRbIFphdb7uigT12xqsXjb1h9L101ajcgoEZoCTxXEXhtVdgjhm9PcDYW
	r0LX5kznickK0secd68tXE2Dk0WDV+93/Lbl8WSg/NXVnQGGI9pVDoTosmC/ifg6f0Bw6Y7d6Ae
	t+No7mJMUhfvcO2DndepDmbL3Y14EyoUbGsZIn2hMtuOUw/sQ5aNQjCb/y8zgjnf3A9LU14Zb+4
	yHd+yGyk53MjCcjGk3eQdEXNa87KLOJskHoX/Q4tedBN4PsGOkoS896eqCc+ULl2jpWQzmt+U0r
	zLBD95RDlX5u0OatyGpCHqM37DmHxwlLEwcF
X-Received: by 2002:a17:903:324e:b0:2f3:fd09:ddad with SMTP id d9443c01a7336-2f49a3722d6mr2738475ad.0.1797012126578;
        Fri, 11 Dec 2026 10:02:06 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a2e25sm23108705ad.50.2026.12.11.10.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:02:06 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 03:02:00 +0900
Subject: [PATCH v2] md/raid10: check r10bio and mirrors sizes against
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
Message-Id: <20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTslM1QRV71HcaFmogPGSCJiE
 e9e6gm6/Yv3T8iSVDI05oQku2aNCzSGCwPD1C2joDpoDLDlipgYg8PUqSOLiWyvEdcYZ5w16Ia
 1l9J7Gp5cOygMrEm8Hrf+bgsDk+Ytps892+lX/3N3QkLpXekrtiJeXmPodH4MMUB7XdcXzVlnc
 MYAAAA=
X-Change-ID: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
 Coly Li <colyli@suse.de>
Cc: Song Liu <songliubraving@fb.com>, linux-raid@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012124; l=5187;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=fnmHfA6VFJWsiatmP2VdM9VH9FcfAJYfU/pu8PcJZeQ=;
 b=eLKuID9G6EVAyFfCD5lklYkY2dGrXroG83Lz9Xu+04t70UNSZB6NXZp81nHonZWOKWWq+XbZS
 fYahG689mz6DyiGEKcARVSawX4BvcIXxqZLfnh9yLWwKAFL/hx3O9W3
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
Changes in v2:
- Only add mddev->delta_disks in raid10_check_reshape() when
  mddev->reshape_position == MaxSector to avoid double-counting
  mid-reshape (reported by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com
---
 drivers/md/raid10.c | 42 +++++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..75bb8f7952b9 100644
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
 
@@ -4242,10 +4257,19 @@ static int raid10_check_reshape(struct mddev *mddev)
 	kfree(conf->mirrors_new);
 	conf->mirrors_new = NULL;
 	if (mddev->delta_disks > 0) {
+		size_t nr_mirrors = mddev->raid_disks;
+
+		if (mddev->reshape_position == MaxSector)
+			nr_mirrors = size_add(nr_mirrors, mddev->delta_disks);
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

