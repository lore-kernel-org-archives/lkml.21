Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857864;
	b=oAZyXGuGJ33KE8cqcDFAH6Rax8iQ125o6j5X/BxsZXO4vk27gd8jAv/QDR3kHqToFMmH
	 2WoWF4nZJDgALETncFbgz+dr3mS6csRMvhno4jd7QIh1sRlXmLqmsHY8bKRV1jkyVuT8U
	 MTFWm9S4E8Nj9m3hJQOoGACJNC11FIFKK7ffEVLLWMpzwZnbIRGz1uIbl50rWmWBOrdJc
	 tSWc11pA62fokCzPXtTSbP2i5vVVq8/8nRzY5fX2pQ7hpJj5Da5PNCjlV0wLdWyuSFM6Q
	 fZi2d/FKrVq+Ms0+ZPxQgAlWay3KVJmVm8VTqLotBXC9n7QM53kVaNla5pMKtaiukMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
	b=zHVkir/5/NvCkS/wxKsjeyBuYJmkZ3wGqPfBHWwgNT4SHp23nXj9BM5/JT+LmaAtGX/W
	 AiwSLl+HhK5b5ojurbLzXDgZwJ/GhBQyTgE0N8nM37z5MujOGqdleUu0ddaTJdcVSDasS
	 Qdkmd0h9V5jIJDs9ah7Z/ebYOUosYKNTr5AX9hGDl6wOQNfkc7Kwbqvf/xuAW+wgswvpG
	 CoVS6bzNDJxudsqJRwltwXJDSVy/CDhICqVQ5WjBZT5vW8MhXdhrvtMf6cCKPV3dsg786
	 0IVo3s/1y6yXwAIOJBCaUoiMHcIC28wuQv8ai3bAVgWst3oIpOkhGLRz1YPjkg24xoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FgDiC49F;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA524606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA524606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FgDiC49F
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so902630f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797857861; x=1798462661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
        b=FgDiC49FdT1jucojb7eEhRW5BJQvXLjpnBzKv/bcNaipwlSC0jY+HfJ7ZvhWIZxFZ3
         djCq0WHkeb7iT7247hBvQILV1FydATgE333blbZvJdpNQq7OSlob9uFr9e82CFevSmEi
         yj5/eRXgk57nU4h5QMr94K+DCtPFZEL3THkUWe6lOougHUeX/pPSPwtJPfIawiVKRVqV
         6wpSvEHsmP5aXabp501Tw6eZ9PmrSDl+wLkPpjxWfPjTyGQcyBLjJ9hDgRNpNUdztlhw
         UozMYrh9/9D18/C4/jdkDhy+nLf42CIPl9a4DZFh4PGLYG0oeWywAOWTe53iPrEu198W
         jW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857861; x=1798462661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
        b=ptGxrVMu+5+8iqn3oCwyPNWGxKSC6Z5o/k20PyKGdGnTtZYOJuQKJ97qAVLwZfq6ta
         4amihWVxqhSnb5WhUyXjULJdqlT+/3Py3szytE8xH1sY9eumB+36zjfA+KWS19zPMTEd
         9tj276o04VdoCyAEB6T3DKmm5ZulF7Ho0napBcxCKuONyDL+TFgeu5C6FvUMsCgS2Mc0
         G87LwVCQDGZbRczpsnZ/Qa8XzfKCPCq7ggGdr5V6oJ+obovsglK0/QiME9KusSV0Hlbe
         gbn/J9W9p04CJiSaa8mL6rE/b/S0dOSbhzzI0/oqNjMj3vddVaoMFilSM0a0s3ZUuuXc
         ZioA==
X-Forwarded-Encrypted: i=1; AL+hErG9PLbZOltwXt9FOyoidRXJXBogKA/rxL61o4apwPtoDCoSLBc1JM70XZ3M90mrnreLSuFZudqMIwgGaFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvkepAfK90A4MOhP3qwgHdvFLwKOs4GvioINI+ppobOPOd6lPO
	caVADDiFDA3n0vybSFSxAT2W9Z9TiXGS1OKdECRNU/5l8Qb6aGrxnep/c/vuAbiiqLw=
X-Gm-Gg: AZFdTZdoxwauviijmVN0Ip/1HVYLd4peGWZBpV/I9so5jvSAvdVXFvtvocJ9haB4g40
	MehFbOcL3Xyn2dI0Irkcdn423VHyZN6X8biVSztZWdZNV7xDUs2UQpiawEhtmJnF32TTMYsuYt2
	peWnJ7JmUGCkiOxMA3ajzSN8fpBLH0U5z1BZ8GqJHBLFxQApj3TIYpU2eXhOHhoo6t5pi5C8exG
	JU7rGYCpeLiKdkCYq5hpMPKRNCc4zd3aExsI6Gdqfab/5qL51euxNDWHsZgXHmwASwznlqiRMQ+
	HvFgFVySo4SykVfacr4AQX2FRfGrUhKxzFRX6Z/I8Ovp/ZkrQVvWuDMgaeE/SPWtEHwuMRHjuQb
	2AKwuLAHR2jQQYL1mDoBGIApkSQo0VegMSdIZWOnTXxQSstjG2YrR1+E6HVaaXA8wEssfhWKPU1
	WkWlFozdan0TRX2OvdTGcBm4v6OZ0vgm9KNwp+p+98tSBK5iDI5PIbS6wQzOw1yrO3wmhQ1k8dh
	M8C3CfaMNSheAvnXe0DyUWMv+Muj2y6ZYBQs4QilIxq5QgxJdytTIplW+Ah3fZyhNmsXAu3Ne8q
	SRtoxonSxOXtZWlIMXk50uVyF/j3+WIhds0C1qP+X+PdRJR+WE77myhdyBEpbJW8JNBIJXpk0Lt
	6j5zy5nWbiEbVKJlxU3A0O+JwnnXf+x2/jCqujxLADzjXkf8qsuw=
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr3989199f8f.16.1797857861336;
        Mon, 21 Dec 2026 04:57:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm407464f8f.48.2026.12.21.04.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:57:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2] ceph: skip alias lookup when trimming non-directory caps
Date: Mon, 21 Dec 2026 13:57:36 +0100
Message-ID: <20261221125736.768025-1-max.kellermann@ionos.com>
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

drop_negative_children() only does anything for directories; for
other inodes it returns true unconditionally.  The d_find_any_alias()
and dput() pair around it is therefore pure overhead for regular
files: an extra `i_lock`, a dget()/dput(), and a ceph_d_delete()
check for zero-refcount dentries.

Only look up aliases for directories and prune other inodes
directly.  d_prune_aliases() kills the same dentries either way.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
Link to v1: https://lore.kernel.org/ceph-devel/20260907212325.508739-1-max.kellermann@ionos.com/

v2:
- rebased onto 6ce5143eea05 ("ceph: keep the inode, not the name, when
  a dentry lease expires"), keeping its pruned flag and the
  CEPH_I_EVICT_ON_FINAL_IPUT_BIT handling
- a directory without an alias counts as pruned now, as everywhere
  since that commit
- dropped the "side effect" paragraph: since that commit, an inode
  without an alias counts as trimmed anyway
---
 fs/ceph/mds_client.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..86a031c6bd53 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2372,26 +2372,26 @@ static int trim_caps_cb(struct inode *inode, int mds, void *arg)
 		ceph_remove_cap(mdsc, cap, ci, true);
 		(*remaining)--;
 	} else {
-		struct dentry *dentry;
-		bool pruned = false;
+		bool pruned = true;
 
 		/* try dropping referring dentries */
 		spin_unlock(&ci->i_ceph_lock);
-		dentry = d_find_any_alias(inode);
-		if (!dentry) {
-			/* nothing refers to it in the first place */
-			pruned = true;
-		} else if (drop_negative_children(dentry)) {
-			dput(dentry);
-			d_prune_aliases(inode);
-			pruned = true;
-		} else {
-			dput(dentry);
+		if (S_ISDIR(inode->i_mode)) {
+			struct dentry *dentry = d_find_any_alias(inode);
+
+			/* without an alias, nothing refers to it */
+			if (dentry) {
+				pruned = drop_negative_children(dentry);
+				dput(dentry);
+			}
 		}
 
 		if (pruned) {
 			int count;
 
+			/* the iterator's reference is enough to prune aliases */
+			d_prune_aliases(inode);
+
 			/*
 			 * ceph_drop_inode() keeps a regular file's inode
 			 * alive while it still has cached pages, so pruning
-- 
2.53.0

