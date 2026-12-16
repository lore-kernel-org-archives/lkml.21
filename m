Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=cks8KAMsMg1e0BHwNJAfOPWo0j7E8jLn3X9a6VIhkGBR6CAsNmO9Ud8uQaN5T/wGq2k/
	 aKIIWwdSKV2OWRezlzhNgnZ6GldwoT2jNBQpJYiGmvN+wAThao/k7mbl7SyoUFIuR8fwr
	 tHc/UrVvRqhGJ0ek0okXkcrMpNVpGHctlZbZTYswGt/18qWLu5CgNr4s6olFjbzxeG2Gk
	 DajBU0UWB2K0yQHOhlgfdYrY23abVbTQUpcW7KBTBbJcEIajxpvoPyWYFMZ/aUTnKnacV
	 Dle18vEyxN/an8JkBFInkluUF0FKFvU3kCZFpyQIa6dsZvyoVRSFfvf7P38EfKc0v2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=Tjqw6po4N1ZVge45uRIrkaA9hhJ8rkcx8NKk3tIZ1v0MohYGLk/z0uI9gBDX23fIiCB4
	 Z15XXSSZR6cmvB4e9YlrAWxBKRoDWqPTcRvwosvfsqQf95I0YTTbg/WcDAEryncv/rKa6
	 CdHvjl/Rd3DoerYcuFHyWcxW8ZtNxo/QmBQfxu7glFs5kr92zyTDm0LBaKjQRu3LlttGd
	 4OSMru6zJyq9fUc7c/vGWmjNCVVeHbjUbY2DXaD2ZwAvaKK1Jq4Wnj/agoN/F33nSOTg9
	 NKiGOSisIVgUlVeqDSN8qW2yrgQ5MxJGrrmbrisNUmp8Qcabrbutu2YNMRtGoqXsi6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F218960A380C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F218960A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1744610eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433671; x=1798038471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=LP2Ik8RCGbJJoTNp/MXFEuyEeYDfO2e3CJVLfNL2+2LIjZ1JXawut8/9CWX9KDOT/2
         8sEpMlztDgKTjDiwlgSYg3SA3FyW84f3XnJTAEwBr0Mw6QECOg5JBRvYQnIesUoSCllo
         PFOd9K6sWuP/HdDijd7saBAl9jmzHdyyt/UM4x3DY3R5sofWTQaPcMrOuSve/T9qcxPT
         YymWy6hbMn79xeIJ6QhmVSUEgyAOrX6n5/LR5frwKxUNiijACBDrsK896YLfpvWlILIK
         QxY55e4Qn2wCrPMe3vzfD6olYNCF+wBkUatqb1fsJTwAO0yXBcbkNxpnIbNcYiw4AFIG
         kvjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433671; x=1798038471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=eRUJocpeVS4nydXowyE62OApRiZW2crhVNJYaDJha+0kNZYaIbIaRSmGY1K3Xf1/ad
         mS+lS+jOK7RQZCsDeSYXVGHIVDUmFk2HLeFrM18PEnUFbDlN3aw4uFP73zIe2bNBWJTW
         7ya7T/1S9CdW8yuiq/eFmW3L2t7JNLtZfHYlf8ghfLHCtSOui8bBouahpiE1/hNNDheJ
         kgces1ebl/BvctagB9XyZCDcWz/VU+nM6+1dgRU2/+XXYQFWPlKssRbfbLaAPMljUm8v
         bS/CcmDoU21Cpdivh+as49alhHwjNK0tr9bkMTO97tpphyKOWYXbj+DCQxTgmuacPad9
         5RvQ==
X-Forwarded-Encrypted: i=1; AL+hErG6300hdlW3MXXtyNh5oYZWKNvGoQDPLTVVOuHbPd9HbYOkGZ28q9HM8AtZaCbhid7RyUuUkikxqPRu5Zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMLTGY58mX1qgGKG/KswA7r2j8HSmaWtexdL6WOvUnobihObAa
	IJfcx7qUAE+J4Vwlomo8fQvGi9U/43z1s2wScu6R5KeJHC+3ofu3BOsk
X-Gm-Gg: AZFdTZcFZo9u9M/oz9zztWwPFkl6+StK0upBThjsyPZLrLCOxdwcgRNo8Bpb4+NfStt
	cOwAWNfuNPrpsPEKzRGziQ0JZytmQuJT/Yhe8IhdZuGUN866B4e2ELcBDTdZ39+Q9P9W2fZ5Gyd
	9x6eQPWmqVQXTEcP7Y1SK2j+Yts3jg6wsVuPrLOzXORS8Ij7ruvlmXbvPs0WS33J/AUvqtW07vN
	LyqXji1P+Q4FQOLDZsMer/3NgkePoH3ethc5Dx3ngR5gz4FFOGoVA9ki9JH/SgwNFnO867g7N/i
	HIKw5pYUBh6Q+qC52PH0ieFhVzR/TQkYq9vgP5agO8J5WJl3kG1T7kwHirxRRcVHiliZ0eKNqjE
	5mPuaPnn8dVAXPug14ZJDWuZD7ys5wpRPGJRF09MZX7P2Fv8bilkro/ht+wtXp+6g54gQQBSG+m
	ri16b8qiqeB7UuqLOO25E7kYjwjopmG6XQsTVK3hYceKqbaNpbF0jYalaT5kVP03KgYsNaouUvx
	nk5mmqnJ8cHEHm9k5Y38wClIoOTEBOZZ9uRRAOUVdv0qAOEPEvRKsBul9EmbVdMqWCp4FKE043d
	XyCcogeVp1xieGiul0F2YlvU2i1crnIimYToV6gg6d60HZdpAC/lLR1/0v0gMoZ4lfhGLLfGf6U
	uhzlryqMYGMeoQsPS4n+sBxiBywWfeVlPL06fblML6o5vXfWyJMN9v6kgYgU=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr2373563eec.15.1797433671020;
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:50 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:28 +0000
Message-ID: <20261216150730.96063-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

