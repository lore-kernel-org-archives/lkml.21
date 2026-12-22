Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956564;
	b=gJaUPQvmp0qQItj2Z5X9SPF3ZCbyqNxy/NMtRuKAWtwAhm2CBgfI79htj3oPVJ9fK5Ve
	 mbwlFNtxCeGYuxI40/NzmSVooiMMCtmHUtoa40SS1RjDr3Tw/aPIqLbmyURFCPY2uYbbM
	 vb2ylB7LLE3wEDMXeZb7nR78NbpZB/IimARnd3qjsVPZDYsO9V3eMRpSYYSTelS1gus7N
	 bfGyeYNTKY83af4nXK9BNX/HMDR/fDcDatF8T52OfFbBQ4IkNN6GhX6pg9pKaNOwANxmU
	 YpkbKFVu8yKw2o9XPOcSAZyUVfdTF0WcwbVTOs1x9ENoG6rHsxOF/BnrRMyEg7CKvOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KlIgyeYcGEor5esWmH0q/YePYTwh5k9xN8sMFtZZg0U=;
	b=Y3DcYRQ6XMTlsxDShpBtMAu95FO+SnFSBod8WzV4Afpn02/OA2ZKxxpcY/895PycL/2A
	 LdxzSQDRa1iMzu+1AQ8WgRLEOt86sTwjVcoodn4JwVelq1FVYZldLzPS6svk7gPmaraYt
	 jizYiss9f+GQIk86Cy+eL9rT0Kg1XyHuufSuN8BzmP1upDT56mjXACUa4izdSXrjjgr39
	 m9QAAD42sHU5cAQwnjLnXRp3CvLMPUMaYiz2HgvjWLj6Osd2qvSStm3wvZcQt7PtcFzst
	 vRYH+SgGLNtDsDnS4DEgY/Pkav7LvzDQtk1loqu/8YboLPfHDgC905NPkCqy1uCs0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diPm8RVc;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E21606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diPm8RVc
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso548454c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956563; x=1798561363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KlIgyeYcGEor5esWmH0q/YePYTwh5k9xN8sMFtZZg0U=;
        b=diPm8RVcPLic7FW+L28oJk4AJzMjjvxcMnVp3Jf/nsdp8i2TOAs6l0+LDw4hIb8vD1
         5HToARlAKU2cMPDKbjVpG1ggHsHcOnpHkVFIYM4R8qPf/dE0Ah70wF3Dczjj0RN1uw8h
         +ZCIAOzpsR48p6JLk5RMdpRqP2cireXnDxEOXquF2rmnErBpa4pCpcXG+YStTSDspshK
         +3h+rtON/CrqcupLWM1BZLT8SNYg4xe8Y4m1aNwjGLjBGIQ8/3YoOMBZsKN1a/x9GE2z
         i95d58I3oPnecRIVPiGIN60T41OTZ7LABJwtzB80NK1Mtp5hkk/YLK/2WyJNV0+GvL/f
         P1kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956563; x=1798561363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlIgyeYcGEor5esWmH0q/YePYTwh5k9xN8sMFtZZg0U=;
        b=i2cjUC6fxtaEHXvHkl1p7jYXLWivRsggThRQyKvA2uG+B42B6OWIvJ8Gi839YxJL+c
         mNUPQJGvvSqau7HMaSLc8W/DE9d9kxB5sGcf+VHrA4uzar+Ddmd1dfrVA7Uh+4M9r9T1
         1RjJuuzni22ZyPEj4zi9XisraXRFu8s95J9pw3mc093kpn0jNhMgjd4ilSUYAv+p3xZu
         nBCDNDVwVPUpuBp8BIucQtf/mjHdOY5A0mjyeCH3hKCQ65E9e1+gQuzysoeYamL9pRUM
         kagxCCJeI+yXCE0DIKWxw3A+XYxMslI5LZlugh7ajNv7+9wy1NhfoMbp+716HEENZumI
         hb9Q==
X-Forwarded-Encrypted: i=1; AL+hErFWnfUtg6VXiILjSeZlDuH3ZFRnuKXn00Z6DKLwDaQZMas5Zxg06IBUEgAlpcqYSvfMdF+uBnYYgoV5srw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFld53IAulammTmAhi0HhGnOJo8BZlzT4iDQBjED6cTn3gmIuad
	Z8DBvHXN3dVbNeQT3f1OyTSWeBfuGEa/YCfhhZc7iYhIbyHftpCgAem3
X-Gm-Gg: AZFdTZc+P9hJRQ8eda0WrLUzAws8+jHBi2ZBtM+ilBjtt3BRgWYYXwQlTP+k+2SigRy
	SOt4LVVc3rMyRB1Y+DvIJOXpisYDljhjPTtEqauNVUs4yoF9zty3gaYNS9X4/8JHGcZZ/2Hne0d
	NDatOGjsSzxB7Eina5BH3qd1sN2R8YnWwcjKMlBrg+623KwAqMPPH5oiwuyTxh4U71tfedzqDN6
	DS1zgrQ6LghzjyYxocT161gMT22PQuQKvuVHN5BtMlszLQWOmjz9ILA3gD0inShLzsBgPOr0pFs
	aTf9wJB6ft1pDhk/l/mt95YOThIwFKtzGxugfWqWHp6yWsh/mfVQ8G1xOR2soHW4OaP3su2t1sL
	AkZ+maHY2gJRwj0qPh6iKKBN4bSOXxyUD9EnlzG9fQ5DQYSB/mJofCXYURy3tXCDL1gtOvfWMaU
	tvuxDOa3tLntenwwlRxy3wTqMAIyNgPvNIgH5l5cDWWAIKCKICxQuIbahmPkO2s78rcHdJrbUGx
	4GPAMG6BHA4MM3tykSRXC/4AaxRH2J8SqsohNphOAnmWOfOWg+HAzxMMLY8Cv/AWTVsbyl4RW65
	bswepUSIkFf5kTBP+RxMbSvJezL+sQElXg30JOnqgnQCmUKmsxp57wD1kRof/BsrQCECqHicMrV
	PVQ==
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr2613967c88.8.1797956563251;
        Tue, 22 Dec 2026 08:22:43 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm34838610c88.5.2026.12.22.08.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:22:42 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] btrfs: annotate lockless accesses to the compression pool count
Date: Tue, 22 Dec 2026 16:22:30 +0000
Message-ID: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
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

btrfs_compr_pool_count() and the early check in btrfs_compr_pool_scan()
read compr_pool.count without compr_pool.lock. All updates of the count
are done under the lock, but with plain accesses. KCSAN reports these
pairs, for example:

  BUG: KCSAN: data-race in btrfs_alloc_compr_folio / btrfs_compr_pool_scan
  read to 0xffffffff89c243d8 of 4 bytes by task 1 on cpu 2:
   btrfs_compr_pool_scan+0x4e/0x210 fs/btrfs/compression.c:160
   do_shrink_slab+0x32a/0x6e0 mm/shrinker.c:452
   shrink_slab+0x21c/0x9c0 mm/shrinker.c:683
   drop_slab+0x107/0x1f0 mm/vmscan.c:506
   drop_caches_sysctl_handler+0xdf/0x1b0 fs/drop_caches.c:68
  read-write to 0xffffffff89c243d8 of 4 bytes by task 3090 on cpu 3:
   btrfs_alloc_compr_folio+0x12f/0x160 fs/btrfs/compression.c:195

The races are harmless. A stale value at worst makes one scan call
return early, or take the lock and find the list empty.

The early check in btrfs_compr_pool_scan() is meant to be lockless.
Read the count there with READ_ONCE(), as btrfs_compr_pool_count()
already does, and update it with WRITE_ONCE() under the lock to pair
with these lockless reads.

Hanxiang Xu reported the race with KCSAN and a trigger module.

Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Link: https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/
Suggested-by: Hanxiang Xu <xuhx@hust.edu.cn>
Suggested-by: Qu Wenruo <wqu@suse.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Changes in v2, after the review by Qu Wenruo:
- Keep the zero check in btrfs_compr_pool_scan() lockless and use
  READ_ONCE() there, instead of taking the lock.
- Drop the Fixes: tag, as the races are harmless.
- Use Link: instead of Closes: for the report.
- New subject, as the patch now only annotates the accesses.
v1: https://lore.kernel.org/all/20261221061840.880495-1-zhangjiayi1014@gmail.com/

The race reproduces on v7.4-rc6 (292ac9b693fa) with the reporter's
setup. Tested in QEMU with 8 vCPUs and a btrfs filesystem mounted with
compress-force=zlib. The reporter's module calls
btrfs_alloc_compr_folio() and btrfs_free_compr_folio() from four threads
while drop_caches runs every 20 ms. In 900 seconds with KCSAN, the
unpatched kernel gave 75 reports on compr_pool.count. With KCSAN and
lockdep, the patched kernel gave no reports in 900 seconds, with 1.1
million allocations and as many frees. Built with GCC 8.5 and W=1
without new warnings.

AI tools assisted with the analysis, the code and the changelog.

 fs/btrfs/compression.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index ad90e14..60e187c 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -157,14 +157,14 @@ static unsigned long btrfs_compr_pool_scan(struct shrinker *sh, struct shrink_co
 	struct list_head *tmp, *next;
 	int freed;
 
-	if (compr_pool.count == 0)
+	if (READ_ONCE(compr_pool.count) == 0)
 		return SHRINK_STOP;
 
 	/* For now, just simply drain the whole list. */
 	spin_lock(&compr_pool.lock);
 	list_splice_init(&compr_pool.list, &remove);
 	freed = compr_pool.count;
-	compr_pool.count = 0;
+	WRITE_ONCE(compr_pool.count, 0);
 	spin_unlock(&compr_pool.lock);
 
 	list_for_each_safe(tmp, next, &remove) {
@@ -192,7 +192,7 @@ struct folio *btrfs_alloc_compr_folio(struct btrfs_fs_info *fs_info, gfp_t gfp)
 	if (compr_pool.count > 0) {
 		folio = list_first_entry(&compr_pool.list, struct folio, lru);
 		list_del_init(&folio->lru);
-		compr_pool.count--;
+		WRITE_ONCE(compr_pool.count, compr_pool.count - 1);
 	}
 	spin_unlock(&compr_pool.lock);
 
@@ -216,7 +216,7 @@ void btrfs_free_compr_folio(struct folio *folio)
 		do_free = true;
 	} else {
 		list_add(&folio->lru, &compr_pool.list);
-		compr_pool.count++;
+		WRITE_ONCE(compr_pool.count, compr_pool.count + 1);
 	}
 	spin_unlock(&compr_pool.lock);
 
-- 
2.53.0

