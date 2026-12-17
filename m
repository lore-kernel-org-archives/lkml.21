Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494087;
	b=bfpF5nDkHcHUHkUydjMCHPGL1OWeCTDaC2gTuLHuyQTMdJ1iAv23SlORe7ecETB9eAua
	 K2NQHNi9a0c5iFaRyADcoZtiMvPMDxFHZX/coIDLR1Cx9220yZNRfO6qNfvev7jXbOiO2
	 Scj36f1e4n5purVyvYfnbO6rxclnXs9jrGHQBawuCtbO/CMC/sHDDo5TahwX3H9S/QrhV
	 9U0UFqiBog5FRW9XT9Qzza3w4H1X8v3TVKDUcZfGoD1hdLg40G/OFA3sNDWtA48JH2nwu
	 1Y8lLHSwn4t0GOj6Afl8Ev2ajn1I0vhN3ULPZnwv84eQOFmil/83vkEsYnlXZtVg5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
	b=ezd08C9ESb7ZgMmXyIvYLnRQYLsFGwnhM/NmSloqvxkFiBn4rilJS3ewHtkQ6ht22A6K
	 9eRUPpRNEma6bt9ZDOuWP1JlCKXDxuC8CjEekufJ/1RzFVeUbU6ukK1Vz4pV99fmbXtf2
	 IANLmv1VxCvaQPGeRCIPe+DJVozDrAVfcLyPQXm6B1G6rIX9/0haO9eRqt5QCfcLtO+4r
	 i9Qgdzd+IAhfwfPyP6Vppm2F87B98s6+f/pg61uFCliHtPbLtWjhCU1dkQ43GAUVFmfYk
	 ZO/74zPrNukPtXpDXobk1ob8rTblg3ZEJhl4xQPEP2dwWnINz0T0Lf3kdsRFUdoJd0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF2aVw5f;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7125D606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7125D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF2aVw5f
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso315880e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494085; x=1798098885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
        b=BF2aVw5fMvLLX8xmXXJuQpGtMcEqDywS1FcRLjIjOm1N8cbAT2eC4sPMRKYTn+R+eW
         Jv7r6jYqrAImtjCKsn90vw6RW8lIZpfzWyfBm/EovrP3vM99LJTJ2uBMwC3Fxwfhqs6U
         EQ0vSfgW9Me0E8JMvLH/hVSaEYZqnEmJBo0mdIVZy4CzNrNyGsNO5FK3gIxDE5TR0Qm1
         9ahEBZq7AgkxZCC+t5dKXjdyCoQ+bNviLEIjHs7/xod7KCBLSAnf9zFVzKy3hzqJ8WFv
         MyrvF9MdS2TdZpcxcHLTpRsBTZm8jH5CM+XDsu5IUGw5sG0VvGXgZ5xveg58yzsLgp68
         7L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494085; x=1798098885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
        b=yJlTc8XVSlJ8c46tLRNHP5LFt7JD1TgH5LpJVJctJZpZUVXgS50iAm2rV9YMLmQ3zB
         Iy6HWX+weYyNRH4xMedWy1lV3Cv/HfJVEyAvQmW+eZdiPKTTHagyAD9L1IlAk5UPS3s/
         dC0o4yB9eDiqly7ho66XmlYqmZX/e9ypTJULvHKE3qJTbQ+tWIp6dxbdrE0/L461uL1D
         vuimR+Omu7OV/LyOgvEXNN0aLniCwIbTmYdK5ImyT/9CYOpV0U36eOYw88l0ghovpEoM
         X0K0ChhYsV/j6mmXmOxZzx5tFtT43j7oXmT+fR/h2duJqRseqwmaGvMLT6ZTLeaFKKFU
         S/yA==
X-Forwarded-Encrypted: i=1; AL+hErG94hpAr+RL7j4Pc35Bn9og0Mmbvk0AjtFmJkJeBiPn6DNsMWtR7c4geBrCiSeaaJwec8TiuFTH8ZkJ6SI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUD7o6/hQh/TOR7DQXbxMc6XopsHAmiUSDXZfX098RIY2h4M3u
	Md+9LKjdp5XzavkYqB68lCGR+1ziLhiJQeY7psf+huZrLROkHwTvHL7gv5TL2p2d
X-Gm-Gg: AZFdTZeKCHNsaX2PdKSLYdO+JWEheXRR2eqOFA7T7zHsKDLvpzu0YGNq9r8+RADTgpJ
	21TAhG8HsAAL1lgHHxVJUV2oTLdYGYRPoKefM/5Jvp2Azc9W8/qWkQnrsE4Cif4iiO74l71IHOH
	kllBe+i3W2mOLT3TUwZTE3TwvPOO24oVY8IcYeS6U7qox20ACjplAwjl/lqm/sSVESMseRh5ku4
	+Ad+qrbP40+6tWaX5gE76Repr9VYXeb5jlZSUeyPPGjMHSfKgCn5/tOH4yLaWPdox36wOXgpr1/
	+dlLIkSMIFkV1C/l2mVIwM1tLCsE8h+Vjc0BNZPGTZJaPZ6qeTaI1WqeDYzuz7+Bh452YQdXlcO
	9t4TpjYjDh8z4hGGrAHii9u1OgFbPHiA+ZCLzBam91C3Vni9xvTgRiHvVKKAZEf5ZKbgmr7SlXN
	SofrjHuXOPV1t1o/v7bIwfWWmUtR+Zy/8eylSuVybWMSyeu2poV3uGciYX4/oSSCXOWzKre/o31
	SD4jRTTkDWTmcRy+P4vNTyFXIkKcTE5i278Twz3mXX3EUSGrqH3Gw4ysJOLyJLjgMnnsdshfJQQ
	Lv9pwvcBFyEwWOg37HQDXJcR2w9/YcNYVSa6wgwofU73Y5UqOaAJwCQHmH9ohniXp29/YySnkSj
	hY1cY
X-Received: by 2002:a05:6512:31c6:b0:5c5:3c5b:2a58 with SMTP id 2adb3069b0e04-5c55af09d11mr259369e87.32.1797494084288;
        Wed, 16 Dec 2026 23:54:44 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm1608664e87.78.2026.12.16.23.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:54:43 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>,
	syzbot+8f731999dc47797f064f@syzkaller.appspotmail.com
Subject: [PATCH RESEND 1/2] jfs: fix NULL bmap dereference in diRead() during remount
Date: Thu, 17 Dec 2026 09:54:40 +0200
Message-ID: <20261217075441.3360398-2-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217075441.3360398-1-marks.sislovs@gmail.com>
References: <20261217075441.3360398-1-marks.sislovs@gmail.com>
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

When a read-only JFS volume is remounted read-write, jfs_mount_rw()
re-reads the inode and block maps from disk.  Commit a60dca73a1a8
("jfs: makes diUnmount/diMount in jfs_mount_rw atomic") made the inode
map replacement atomic with respect to diRead() by holding the imap
rdwrlock, but the block map is still freed by dbUnmount() and re-read
by dbMount() without any locking, so sbi->bmap is NULL in between.  If
dbMount() fails, it stays NULL.

Since commit f73f969b2eb3 ("jfs: Fix array-index-out-of-bounds in
diFree"), diRead() uses the block map through BLKTOAG().  A lookup that
runs concurrently with the remount, or any lookup after a failed
dbMount(), then dereferences a NULL sbi->bmap:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:diRead+0x41e/0xbc0 fs/jfs/jfs_imap.c:342
  Call Trace:
   jfs_iget
   jfs_lookup
   __lookup_slow
   lookup_slow
   path_lookupat
   filename_lookup
   vfs_statx
   __x64_sys_newlstat

diRead() also uses the inode map (imap->im_nbperiext) after dropping
the lock, so it can race with the remount freeing that map as well.

Read the new maps before dropping the old ones and replace both under
the imap write lock.  If either new map cannot be read, keep the old
maps in place instead of leaving NULL pointers behind.  In diRead(),
hold the imap read lock until both maps are no longer needed.

Reported-by: syzbot+8f731999dc47797f064f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8f731999dc47797f064f
Fixes: f73f969b2eb3 ("jfs: Fix array-index-out-of-bounds in diFree")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mark Shishlov <marks.sislovs@gmail.com>
---
 fs/jfs/jfs_imap.c  | 10 ++++++++--
 fs/jfs/jfs_mount.c | 29 ++++++++++++++++++++++++-----
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..7b4c699c2261 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -310,12 +310,16 @@ int diRead(struct inode *ip)
 	/* determine the iag number for this inode (number) */
 	iagno = INOTOIAG(ip->i_ino);
 
-	/* read the iag */
+	/*
+	 * read the iag.  Hold the imap lock until we are done with both
+	 * the inode map and the block map, since jfs_mount_rw() can
+	 * replace them on remount.
+	 */
 	IREAD_LOCK(ipimap, RDWRLOCK_IMAP);
 	imap = JFS_IP(ipimap)->i_imap;
 	rc = diIAGRead(imap, iagno, &mp);
-	IREAD_UNLOCK(ipimap);
 	if (rc) {
+		IREAD_UNLOCK(ipimap);
 		jfs_err("diRead: diIAGRead returned %d", rc);
 		return (rc);
 	}
@@ -329,6 +333,7 @@ int diRead(struct inode *ip)
 	if ((lengthPXD(&iagp->inoext[extno]) != imap->im_nbperiext) ||
 	    (addressPXD(&iagp->inoext[extno]) == 0)) {
 		release_metapage(mp);
+		IREAD_UNLOCK(ipimap);
 		return -ESTALE;
 	}
 
@@ -342,6 +347,7 @@ int diRead(struct inode *ip)
 	agno = BLKTOAG(agstart, JFS_SBI(ip->i_sb));
 
 	release_metapage(mp);
+	IREAD_UNLOCK(ipimap);
 	if (agno >= MAXAG || agno < 0)
 		return -EIO;
 
diff --git a/fs/jfs/jfs_mount.c b/fs/jfs/jfs_mount.c
index dac822f15070..018448b38ab8 100644
--- a/fs/jfs/jfs_mount.c
+++ b/fs/jfs/jfs_mount.c
@@ -229,26 +229,45 @@ int jfs_mount_rw(struct super_block *sb, int remount)
 	 * them.
 	 */
 	if (remount) {
+		struct inomap *old_imap;
+		struct bmap *old_bmap;
+
 		if (chkSuper(sb) || (sbi->state != FM_CLEAN))
 			return -EINVAL;
 
 		truncate_inode_pages(sbi->ipimap->i_mapping, 0);
 		truncate_inode_pages(sbi->ipbmap->i_mapping, 0);
 
+		/*
+		 * diRead() can run concurrently from lookup and uses both
+		 * maps under the imap read lock.  Read the new maps before
+		 * dropping the old ones and swap them under the write lock,
+		 * so that readers never see a NULL or freed map.  If reading
+		 * either new map fails, keep the old ones.
+		 */
 		IWRITE_LOCK(sbi->ipimap, RDWRLOCK_IMAP);
-		diUnmount(sbi->ipimap, 1);
-		if ((rc = diMount(sbi->ipimap))) {
+		old_imap = JFS_IP(sbi->ipimap)->i_imap;
+		old_bmap = sbi->bmap;
+
+		rc = diMount(sbi->ipimap);
+		if (rc) {
 			IWRITE_UNLOCK(sbi->ipimap);
 			jfs_err("jfs_mount_rw: diMount failed!");
 			return rc;
 		}
-		IWRITE_UNLOCK(sbi->ipimap);
 
-		dbUnmount(sbi->ipbmap, 1);
-		if ((rc = dbMount(sbi->ipbmap))) {
+		rc = dbMount(sbi->ipbmap);
+		if (rc) {
+			kfree(JFS_IP(sbi->ipimap)->i_imap);
+			JFS_IP(sbi->ipimap)->i_imap = old_imap;
+			IWRITE_UNLOCK(sbi->ipimap);
 			jfs_err("jfs_mount_rw: dbMount failed!");
 			return rc;
 		}
+		IWRITE_UNLOCK(sbi->ipimap);
+
+		kfree(old_imap);
+		kfree(old_bmap);
 	}
 
 	/*
-- 
2.56.1

