Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839559;
	b=0GFikP51oeI/5bQG30Z2OBLgFhl0RpWwmqA41tBFg7GVGVhv265dYx7e8xLf96DQAGD/
	 55YC2urvgE/z5A56WtmwtKfQWngQ64orKaTlROzrA9FRi6aZiGj8Fl0mcs/JYH1qsOheR
	 WZcqgNF1tKckeISn0HyWYpKWWkJ9z3QkM83K861VmDnZbjOoXRSwh7Mx8yuBcdnmp10ph
	 dnB6VgCE7nlM4tZ0sjNJJqjZEk7Ja4DQSuE3HOombzH6hlZM+qMxue8Xp98dW7aP+IaQA
	 hfGuypsQKWlssyyd06ByR82rHcH3RZdq/+b37TB+Pu9aOX9FXs6gVk6zAsq6p7nYqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
	b=dTQqLlzvacUwCibNachnBYAsqjm55o+S7pX3M9wEMBPH2YsusEMJJ2n6z5Hl5w+IHpDj
	 4ckpAN58LYS9PZnFw3wYVSG3Sa0R5AGh5k7+010rRsC1i00QQHjrqR9XDDhD3uQrZy2/l
	 TaC1abuhGgVQV/NVEvqJrxV36v3qGv9THyapJsRtOx23mkzmTo/px6Jf4BdvaC1lqe4Ou
	 CC1Ferb6zjJHH7VLAzdpmN943WUkA76PA15h0hESc6Hfkuy0guS4JFSPqhBW89eonxd/e
	 WMHC9SGe/WLHFrO6T741RxWDCy7smMBz0Ifoa4SXcvJkUzHhextIetnsA1BUZYfjNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750E7606AA79
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750E7606AA79
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706689f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839558; x=1798444358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=WqTbyZanCvOCm6KAJov5rl2gmVpZNp4T3CUVlDx6xcl5vuekGct022TEm4+GwcxIXA
         IuI/IoYLaqKijCaShoIQ3CVG13kFPytJaSoRPv0vOlf5AwFN+DSe9SqEVWZfNdsYWhkA
         n2OAVEdsrR+PQwc4y/Y0wn6eit7Sy+vIqFkHQ1X4LH6aEKwdqu1DO10XtNyJ3Y/zxASP
         cuagfbQKvcBFdexm/EPcz/fDUqZ9Qq+gXlxjzC7RPGWfu/W62S7tUe/+EEPPdSP5LpQ8
         9mkrV1dNYqIRmBVtWDTD3z5Gx0WidmR9gAN/mLAJpBFDkhcvs2IGDxC5s60nn6zOeHcY
         900w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839558; x=1798444358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=Xwc3erJThLMLP/J6hjIi+01Can4CtMTH7lnA4vvnN+MXuwk/y+d6v4TjF/Hkrue4IN
         dmGVv+uIY7DtGGEf0EIA0hKsAHjQs9Hp1zWMgj+fYdtazOxi+5TBEVOydrQ4dTgf3M92
         gP1xeIwI4oPLLvjdJXopvgFX2q5L/JCaDwZ/p4pM8BoXb2iIZrO7mkfM9FereoxtPM4b
         OfG63yAFVjX4xAWoqDWw48291Boi+VkqPDNkQHvXTxkgIBDrYmyrEaS40khUuw/mlqwS
         QMn3EraYWtSW/OHBv4dwyMR+Gz2hRGciltYCLQql3fFH90UOQan5wyoIfeOsO07kOjQj
         XxEw==
X-Forwarded-Encrypted: i=1; AL+hErGow/p2ufKoET1f7H6iMmiYjeY1YRq4otC59Ms/7otrCVDhZTj72WmijjgmlOveraLvud7478fxGSkWxtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtXc7AZyQFMyievw8aDLTvcrANaOoRqmMAH/gNpi/htTD1Y2GL
	GWvi96w/ibiOLKttXtSRXjEf1MxQdX5BsuS1EReyENVHgPkWhm1/Vb06/pi8i6Jqiq2OuleU2pP
	yqrCl2BU=
X-Gm-Gg: AZFdTZe9XeBg+5rYRJLqJgN5gCUB8Hfg6pEFUezLv1QQ/3wokP8sVz9Vqqv/0+YZvBk
	OKP9/l78XRsJPpUv7h+tqS+vP4wgmzbpPljGA9PZndBGx1FCcPBtfWN+xiWLUFkcZT3qcvaKVR0
	bk2zvJuolLJqxm09Y7F1T9Wg9jIfjYe2Q5rcMfvQgd9fcAXNUpLulkSUZUFdGodgWaypqKrPH4O
	T7Pna07O1U8Om92G2Qbhq7mwYkQq8Mu0XLX9pGAYvQ1/yzOmUASG6Vxlb50m7qimqgiVr+4m/4u
	bxwnL5FQDWP3LDJYgLRfdPvksfFKbZ4Z3Z6OqSqw2gH1f7JHG6RttanrkLBm0a4HyxZXUR6SciL
	RdfsigKSSX9HjW5w4aHHROzOkUuFbZfpYwIN48KMGRzSJW9Bufzu9hB9FWrgYlMJ7Xj8cAp7qV7
	cnYjTz38VpHwICF6kFBRvLcX03a3tdKyExHcl12JcnwfvKgIBo/SGOPyV29Q+ak+x+TRERGhhdC
	E2aJlwVFctWw5bn3yp90Xp11VkXeM+jSP3ummm8Etrarm3WjGj+bAiR7QQYr0ekfwwZpJcquLG5
	IODVso2nylTIMmI3xpwrhBbfL4tqGSiYNyO4beFva1zcFgg3kgzFkYR8L5nLTYsyjyBZIAPtQKf
	7POvzTQNHtOKHlad6zlkvBaOIPCAyYCN6nEAbdAGo28zallcxyg==
X-Received: by 2002:a05:6000:2305:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4eee3f6ee8emr9798739f8f.54.1797839557824;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 17/64] ceph: don't wait for I_NEW inodes in readdir prepopulation
Date: Mon, 21 Dec 2026 08:51:22 +0100
Message-ID: <20261221075220.308494-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

Since commit bca9fc14c70f ("ceph: when filling trace, call
ceph_get_inode outside of mutexes"), handle_reply() instantiates the
target inode before taking s_mutex and snap_rwsem, and keeps it I_NEW
until ceph_fill_trace().  On the way, handle_reply() may take
snap_rwsem for writing to update the snap trace.

ceph_readdir_prepopulate() and readdir_prepopulate_inodes_only() run
in handle_reply() with snap_rwsem held for reading, and get the inode
of each entry with ceph_get_inode(), which waits for I_NEW.  If an
entry is the target inode of a reply from another MDS, both workers
deadlock, and other MDS workers that need snap_rwsem then block.

Get the entry inodes without waiting, and skip an entry whose inode
is being instantiated or freed elsewhere, as for the security xattr
deadlock; ceph_readdir_prepopulate() drops its dentry so that it is
looked up again.  A new inode is inserted with iget5_locked() and a
compare function that matches nothing, so that it never waits; the
insertion is refused if a matching inode exists.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6c0cf7e57fd1..9992d144a814 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -220,6 +220,55 @@ struct inode *ceph_find_inode_nowait(struct super_block *sb,
 				 ceph_inode_match_nowait, &vino);
 }
 
+struct ceph_ino_nowait {
+	struct ceph_vino vino;
+	bool found;
+};
+
+/* Matches nothing, so that nothing waits, but notes a matching inode */
+static int ceph_ino_compare_none(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (ceph_ino_compare(inode, &m->vino))
+		m->found = true;
+	return 0;
+}
+
+/* Refuses to insert a second inode */
+static int ceph_set_ino_nowait(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (m->found)
+		return -EEXIST;
+	return ceph_set_ino_cb(inode, &m->vino);
+}
+
+/*
+ * Like ceph_get_inode() without a new inode, but returns NULL instead of
+ * waiting for an inode that is being instantiated or freed.
+ */
+static struct inode *ceph_get_inode_nowait(struct super_block *sb,
+					   struct ceph_vino vino)
+{
+	struct ceph_ino_nowait m = { .vino = vino };
+	struct inode *inode;
+
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+
+	inode = ceph_find_inode_nowait(sb, vino);
+	if (inode)
+		return inode;
+
+	inode = iget5_locked(sb, (unsigned long)vino.ino,
+			     ceph_ino_compare_none, ceph_set_ino_nowait, &m);
+	if (!inode)
+		return m.found ? NULL : ERR_PTR(-ENOMEM);
+	return inode;
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
@@ -2072,7 +2121,10 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 		vino.ino = le64_to_cpu(rde->inode.in->ino);
 		vino.snap = le64_to_cpu(rde->inode.in->snapid);
 
-		in = ceph_get_inode(req->r_dentry->d_sb, vino, NULL);
+		in = ceph_get_inode_nowait(req->r_dentry->d_sb, vino);
+		/* being instantiated or freed elsewhere */
+		if (!in)
+			continue;
 		if (IS_ERR(in)) {
 			err = PTR_ERR(in);
 			doutc(cl, "badness got %d\n", err);
@@ -2279,7 +2331,13 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 		if (d_really_is_positive(dn)) {
 			in = d_inode(dn);
 		} else {
-			in = ceph_get_inode(parent->d_sb, tvino, NULL);
+			in = ceph_get_inode_nowait(parent->d_sb, tvino);
+			if (!in) {
+				/* being instantiated or freed elsewhere */
+				d_drop(dn);
+				skipped++;
+				goto next_item;
+			}
 			if (IS_ERR(in)) {
 				doutc(cl, "new_inode badness\n");
 				d_lookup_done(dn);
-- 
2.53.0

