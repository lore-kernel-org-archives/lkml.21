Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687010;
	b=g5++P04E4Ez7aFpNPn0kwoAChMdKWm8dlB7fJCZw16TOZLus1ScZ7Hfpi5r4Mk02s7bj
	 IhkCabu5qEjRnDeQwohci0FtM+wX3wANUGzMf9GuVW6OCseiFSuJnxNpYq5ZbUImrp+R5
	 Aio9VE37xKfHEkumqJJp24MhvmU+swSij/NBf0Ysz2KxICMmXBlnwRe1/PzJRPfCm6Ryz
	 b0W8mtQdrsrKbe3UK4+681NuIFlU4P85C/x3qax02q8ul6HBCc4/3rOAkgjJ03hoY9pQT
	 ik5YqIZ/uA8em2FlZKVXuAGLdnRQXzPDlmE7brzTTHYFJ7Z0mV3rAz9Qq4Ax9NZZZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
	b=luiu7dQ3jS0tDsOi5COzAA7Vdh6FI1EEQfNMNBaMB114ES+85CvGUgdXruKeYEOySzPF
	 wRGM1VRqOVSrJYpx/9wfJH7B7OUa2sffd3l1hejFv8fLYwNOCT6j+H9J9YjHYWd0RUFIp
	 HnCA+lyKS2PozjaYI4ZzG1/u0t2LXniVYPbfZ+kmUoi+EvdvkdNYk37/qfH37n88U0lYX
	 +HxJelaMg9IM2Px5JbS9doHGlJioWmhb8kowYM+y+xbF77QHAbveOH0t56b8nzzM/5+NS
	 4PSMyom4GjBgRfldJPZ+4IGMuMWYo+OKa4dA53dTO6IMFdyV6O1SfkPPpKMZBhWid/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw3+O5cb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066D5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw3+O5cb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso14779101eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687009; x=1799291809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
        b=Kw3+O5cbAt6wUDz4Bt57/D4WZ9rROv72t8egYdlZNy30ZfybDz708/oGswB/taEdFd
         ee0nW/12N4tNAcALLg4dkzntYimzGcfLXIvpQaHEfL+L1EymtM72Tvu4DP2QzVAfVxsA
         TuaPln7sCO6C3f2nmJE69fyqKCp+sgoUsIzxlm7OhG6TJNhGe3Zzto720iwnJkaFtZ5I
         QiOjIocwnx0WNKN7NoRntwqUz4Kz3N3Qi9Cpg3ZYGjvJ5H3GRhxLWTF0A1l749W55hEG
         4jcE30LDjvD3IOQS07RHRRDK3MeGyeSsICjmNmAyZ1Sazc/euGQBj0mcPocMIho7+THm
         JtOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687009; x=1799291809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
        b=c3ohaeW3t5+w6QyQTGeDHCgPudLbp9YaDydgmJAW5RU8krbOq0lCpegvVBLk5HgE7e
         G7jsdBNgMGiUpjIUAfEcAHYpKJeRS0IPz8V3BmQtHUyPggI7/K/n0n6yndofPm3JehBF
         /wgNLFYjDeEb9i3yRVdb7AWY9bVMqk4/34UpM2GfJ8iMSbO/mlVjyHdRxsfdCAq0rGLC
         uaPCKudmOcX63NGRmHes4JxXNQI5/wTKO7F+HOIP8EsYmYkyNj5Cbh9m57pEeuBMTmVm
         eGKZhH792VNUB2UNv4EDvI/6ckef7qN23Eb3WoIQt8AlRGM4hiA57N4mVTsiurkvtUZw
         qZkw==
X-Forwarded-Encrypted: i=1; AL+hErGEcgUbQWF4WVb1kCu6u6YRBxmT0ezJO6Hi6aJCvT3jFR2Pg639JSi+bIpPw0ON52fsLOEKF/ZXKWShqlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEffd+NC/vVSoVo8xy3QlWfVTnsi2OH6KKcum+SGUuR11bGdk6O
	mux/wRv2rDUYobdptrMQQIHN5LpHKTuEOrwomr1gLWEeCdUDsJieoTyj
X-Gm-Gg: AZFdTZczHzcNRO/Z7oIdpLRUaNP0EGnys1ff8VMf+O47Vh7EAVlndtrPlCnJRBrPt7B
	xU+i2Z2lS3QmSEm6Rxv+pailDtQd8Q2ga5LC6Zi29mz7v+60osTHnP0grFop6ouDLQZDMpd9uqI
	d7G55DidAwvhAO90YK40vyblQHnTw0OHdASSRW6Wj/aPVPjHiYVg8gPd1lfn6z98rZtlBeIY7/F
	VzzOY4LWz20J1RYKqLFjYMTF5mk+BWJmdUA678hAD2TmPD869pAhIqmEVpsV1FEdnb2C4Endpmk
	XSiEs0uB85zRzHFKqhAo06MoFKSIsrFYSKfY0uhw7gyPISw5xL/KAmToy7kibUY63QkWmcKzOOJ
	BJUVvzGa4P/O+NDtuvPtU62rGZIcxT1CY9lWk8Yvy9iJcdLFh7I9UVHNxKzY96HNmGoIsfXvbxm
	F+HISFMQe4JqZSq+tIvIAJEaxgVQbz9OU0rTNGkpeV91jGS3+jTfCB5BjG6KqX+bdGReNTND6dC
	2n86hcN1qcg3Jwc4AnpGVgFiumdLehQwxV7e/DDKjAb+u97XFypV5qx189Ako+8+CWnhm5rCoPT
	QauY+ClpApZLILunfa5I37hK5XmF98i53ExsBmaG/SDwzaGUntmYc+GQMJu3sdG1o+N9ivUxrGY
	FcOMKwiwmAYOb3fH6
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr41279575eec.1.1798687009023;
        Wed, 30 Dec 2026 19:16:49 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm49178384eec.18.2026.12.30.19.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:16:48 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Subject: [PATCH] dm thin: zero-initialize pool metadata struct on creation
Date: Thu, 31 Dec 2026 11:16:40 +0800
Message-ID: <20261231031640.448702-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The pool metadata struct is allocated with kmalloc_obj() and only part
of it is initialized before the pool metadata is formatted: the space
map root arrays (metadata_space_map_root / data_space_map_root) are
only partially filled by dm_sm_copy_root(), which copies the root of
the length reported by the space map. The full arrays are then copied
into the on-disk superblock by copy_sm_roots(), so the uninitialized
tail bytes end up written to the backing device.

Zero-initialize the whole struct so that the superblock written to the
device contains no uninitialized memory. This is observable by reading
the device back, e.g. a partition scan over the device branches on the
superblock content, as reported by KMSAN.

Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=edd08eeaddccb89712ee
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/md/dm-thin-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..94f4081da654 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct block_device *bdev,
 	int r;
 	struct dm_pool_metadata *pmd;
 
-	pmd = kmalloc_obj(*pmd);
+	pmd = kzalloc_obj(*pmd);
 	if (!pmd) {
 		DMERR("could not allocate metadata struct");
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0

