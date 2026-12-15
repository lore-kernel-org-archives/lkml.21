Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322376;
	b=vT0WV6QsZ6a6v/nx2YVZtvFwUjU06DXu4lR5w7BLjersvkmMyNcGec8aBN4mNx22R364
	 2Md/sdDZ+FMzIqGYG6iLq4Xygca3GNue+FMlpl+eJ3taO9kYKmO6qzSJ2qlmguWreI3UG
	 ekH+rs6XkZvVOQxcgWkXQhZJUjXlgrepE6wodkV38prRl79Wwcoa6fYJygz+GQVDp9q/s
	 9ICtBjXVmIxW1Pen4FzWH/S3r9eep/YaE3rRADWC/qkd4pHtn9HR2KDW9t1tQUJO+DqAX
	 aCCDt6rf+bsbG5gUhVUro4oIk7R5KrJ/AS+//cqRjTcm2AyYeE9SPnWRsJZrWS2Mx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=RSmrD9byYsTqO5MCBGL2gylGUTJB6bTSHYRCHp7i9CDZyi6Div7dkxpnKbmgyM6I00Uk
	 qNaIKY3eJlfK1RTIyF2wgSo3VQBLNyBnbwkd0imWyyxyF7EEkVuUOyPGeLN0c81fIxtAb
	 EoEMqISlmQlKog4vhK2Rj2PfrH/rb5TCCSUxy7vhlYG8oQtnSB6Tmf6PfRVPZVW0RvzPK
	 DGaPca1r/nF/kKux3mArO/qxO8Dm6xTUan5qfZ1jHGUv7wVeS5DT7txCNnRNtx0UHsQH/
	 GkzYKB0NErFsC2NAXA5jji0mMYm9pi6YMYaw2unA6t0bO92Vim4i/0XKjiB5GJminIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C662760A3821
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C662760A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so95322eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322375; x=1797927175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sNPImUIc2g/UoUWfdQdst6puw53VYrpL0/XhDQ2OMvOk5E+aj37VQwfECiSo+l2zzs
         kCilgLKXvcEfY0RZawfZMlT7VJB06v8/bvfbrmIrPI0BBSJ63H+vA/31sAneKFsbvfAH
         7jY5KM/YmLgOHj9PrSpWxi2kzSwOiYDFEgcr0oEaNgOE9MLPpCAFllfC8yyG34+0AF+w
         IXAPvOgbmjJV0Dx59WaUM7No2IHvPHAkMKeqS2ghXNI+kRZPiIyY5aDGYXidB4MaextG
         u3nd6bJpTTKqHjQcrZHHNcxQA1j5V3rntdPgsw874hn2g8KVXCQniDqvBYSnxg6VgzgP
         Nn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322375; x=1797927175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=Fi7Fb2Ft3C9j2AtDih6WETtb7L7cnsZon6nL1P22ncycZstMex71vizrquFn4HceJg
         CCXmMnEN2TEWQlvyZaTJksA4W9Qzu9/OCIn+mnyW9X6tC2DZKMo87LQIApbUVNIC1CeA
         VnTCv7EhPlp6+ep+0wGl3ZqmkE4Y1aD+SnxnixqTe10QMjfFs9e5morVZ4UOfs9PWPxF
         PQ95VsdL3XmnS+GeefGOVAVWyapg/MmYu9cthxykLV7a+/lnJ5RSZ1mk18Gy//d8r5+E
         aTHICk4p9ot9LaC0YIqvVlRbyg7WsJ/nEpZ42yy9TtszfSSJENbSHM2dWYIvTa4TfKhl
         O1hA==
X-Forwarded-Encrypted: i=1; AL+hErFe1CgKwEDMOLRbiTdMD+WtmtbQkH+BnKYVwXks3+ld7uSceNf67tc64bglId3Qv5wvSMJnYqumuo0qx5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEASOtItFMdrbaEF1SJkdKeoJpQAFyOMsYBFAFDEpaB16H/bald
	JC7/KoFA7UJoibqhGypF4gOi+OkPUZbicM5zcvJ+63GBkMjHKjNE+TH/
X-Gm-Gg: AZFdTZeUBE0PfxltDfaoFsHvF7om4tHmit+KqH6mVTPPLgU5av+s+C5oArC61V5Ohpp
	9ftdCg8xKV+uUqx1MWPh5saT8VCUopE7GLU8G0CxVKocwrzN0VS1pfLRo5JcWoDB5H+GONtq74J
	GfhbqNg/pr8MPH+lOtx3DvQkuj0X/caVBpsQ/CwKzcCR6fpxpVKT9IRLVLpQwFw4ivzvMGJvOXp
	v7DWazs7Bv1UeIsqK7mq7/DV/j0Y2apPx6/6zCMRzoWG6bSgl/ijLxN3ahWqu8qnp5SgGnHAtl5
	BsxDT97mwvLgBFFoNk/IdsnGAY+NZfY22S+ygyXifv9QFdLbEJL4eV0vu+wGnZ8oSoD9X+qNQvj
	GXWFcP0DtExakBODTX59L8jAP444HY694pdlI/M8YxmGzqGYo79UyZwhYi7QMo/Yo5YaypUrjg9
	pkxtn6mJ3d1gVrjmGQ/mCnx6jF7eibMO3EeJWgPt49z3N3xKT0gs7TEbduwIvyP+Ph+p94SypI5
	lX7c7tMGSDz4r1lyPyFVFuInoHd9rEbFKtG5ucMMB48GbsobW5K5kf6NEXU3sFEjG0ls+rRsvxz
	bNY3GE7lHg4pAcJuRL/pF6ta+RROcYnjsw5YtW3TzsA8fmGy1hPjrbuzARdE8skAAhFwVGV3ro8
	qmcZfiB5H4xfRXDdIGDeeY2kqqV4B8B1nREspSAPbGh4IqskwuwDjz63E+J8=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2103262eec.9.1797322374823;
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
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
Subject: [PATCH v5 8/9] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:30 +0000
Message-ID: <20261215081231.96219-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

