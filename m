Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062327;
	b=vagBwpvTWY8exg6L3J/BdupBIg/ue2uH7/8eIzmKOVPJcEDAlvEZRiANxXooXxU0iYFC
	 WTmk9ceganq4F4SOWHi2WTIxhx+KY/A6GN5PS6r+PEghvXqz0LBiPB37A0z3bh5SfO/c/
	 WxKkMhWqjy0LMWUmTFKYEOfUzOgtc6UGAGpR07i/9eJJdgzNxZ0fcqMg51BkJmsqyEOmV
	 2heAZI99lIlKHZ+s6+WDJpN3yIXCGX7NxSOv3v5IKPi240Jpyvki2NiaA5T4WiEzjnBeD
	 MAU2wPkH49odBrC5XG+IG9vIZlkULljtF5cWPYg6+nv3wgHz8+8r3IkngqtCmmhxG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AL6rLL8DM8EGKvX98NxOg2UC+t/F4dFYqlO0U21iIaY=;
	b=iGhKylSowtnOyktspnU58Tt0HiH1hQsvc1pu6BxOkTR8Ih/70QuuiYH0NtnB3RHzNJGi
	 919uh2aDj4/GKn43whueGERYlJLPZbSretGQsZzCgxIDBZDIlPWoBF988NfQ/8ARHfMKx
	 8rewc66sAhfYD0P+XdWkY6ypnU8iqcewdBb9Fox7gyk65kZXAEoX7N2B1NZHw2u/PVNUs
	 0+XxHQD96w4wUiAqscx5r/90Z5S3QsHqXfN1+36I+Z+loD1wxsLiWhqRYPWT927IRclmK
	 qA3+ZROlr+4fAWtfYap8uPeOqoO4h71TRh1mdkgpkqGjSe8T9g3+hlsdWa2LQulIe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyaCQ+wh;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F41606A680
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F41606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyaCQ+wh
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso7133877a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062326; x=1796667126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AL6rLL8DM8EGKvX98NxOg2UC+t/F4dFYqlO0U21iIaY=;
        b=cyaCQ+whbKZpeY0CI67tIbWFST0yyWyuZj+djqsFjXYDfFunRGNNdH84ooAUcGv7a8
         5n+uYOEFEwGalmnMj7GjyLcdaLS1RgLDySqhPSTpYkxg+ytH/5rkFNFg7ofGXksAY0R8
         qFGikE/rBEU3vSl0ShRQ/msZOEqTcXVdmOYDlXSFeGlVdwWsqRq9zzJvO33U5reEVMJh
         vIJT4PsmAbqomgpRXIzGOaqgcyo3J5qTF2nxaKxL6A56nz6Ks+x92UZvbq9tlYfkMUsx
         G+cDKJfdWKlYl+NQRSfqrt1GkdesNJ42eMBjgEpfXS+lg+Vx88jqu26zjFZfMAU1wPg4
         NZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062326; x=1796667126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AL6rLL8DM8EGKvX98NxOg2UC+t/F4dFYqlO0U21iIaY=;
        b=i5Wn9PQULJjTeUC0c8SHFu5/sM4dpNAnX+lHBfhJZOBaa9daT8k/945FcghjLQh17w
         +JIJla2ZUZdiq4Fx72FTCkViy6uknzZlXBAaPgf3BjiK8MrbZjLtaB3kLZsvdeXTEbXK
         FqDmyonGaF2vIZtOjIVQGF+vpQhvbrg5s8UpMLb691sAkGAxbI0njgdOeoYEp4Z7iB3T
         EDLElJSnS84vsZTsR7CD0Lmr1cdU6PU/sgAYHPIx8LJe/R8Rg1BODB+on9CDVG/4XK4H
         YOswGCEhzWVJkDHM0jbuPeglOq1Ku+hIabz02sdXZqDo4oDKgeRzp0x/xB0nTaYU2apH
         l7yQ==
X-Forwarded-Encrypted: i=1; AL+hErE98fu9ur9eyl70z3jfdPgHigdKYQzrFt6kYaytrmqPfGcIkbdWe7bKkMNXm9Xye/BS1a2kJkcndnpwCDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/qHN6cTQ07MhdXYmXyI1aICEGtiM8EPsgzfrpzlv4WOOKh4XV
	lxTV2P9h9o2/kAgweGhDWtO9KDiF1VviUV4h2poG67LoRmuzeQhDuOSh
X-Gm-Gg: AZFdTZeDF+8dRckXYao8lJ2p1A9khYJ1QcUFmoe3ARFBem4WDYdmGfIehYKpQMI3xbB
	YME0RWRugynI5duNUPAcPYJtsDNrsnkLxsDglP+lvL7837ABkRBkU9iWXbom2sXkZRd0Ug+iSIV
	KBfZnXBqpmc4SvWFnkJEWpwkVwn8lMBJ+Gc60F8ZUegyCgul5dk7JuGht2XX7Q8/BF0j2eJxJVe
	j17XXBSTtuRt0/4W6ltzmKHLXP9lPHaRpLsjRNGE+uE+PEsRIEh6vFXsG2XhwDCmTf5MZt7sDdp
	DO8iIHUQsRT1b1SUvD2m4KNY7HUBSWEErqPxMsezRpOMp8H83JAJpmnfmMGmamZHhP5CI3HqmZw
	Rv2hnoFMJ1GEhn83vJgk+JAFknx4WAKwYiP6JCu7KJH5Wse+YJuNqFsMcf+n2TfsbfHfmcm0mRE
	+6Itbq9MBPp0BBEsd+T0wF1x45ofmeCqxvq5VuXROSwCnaIw61K7LUIvtZf/6VehLcpM3yLhSsR
	G6PmrV774SsvLUtP0lq/Ge3MFgbNvAzq5e6o5OSiAABdVLGk/bpzmysoRcfPoP+j1RJoK4WRh/I
	zmjSRtxAwfvla0G0uLg9VHYOw+aVikbl3YEiEWyrKv3wmJwdH0dMiK0V+DT6StZIsoPquo6caWG
	93jPHLkPNtavzYOtNADi+rUO/diOY5Hr1F4ERzqJxn5422IwmbBO3Wre6Ng0vcWVDySXH94/iQ0
	xPgIElwezUoi2YCyhTp2SrlemmsHzBImaSEDCT7JsJRA==
X-Received: by 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr32312078a91.23.1796062326311;
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm37919254a91.5.2026.11.30.10.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Allen Pais <apais@microsoft.com>,
	Rachel Menge <rachelmenge@linux.microsoft.com>,
	Hardik Garg <hargar@linux.microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Gillian Laming <glaming@microsoft.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] smb: client: drop dentries for dying cached dirs during unmount
Date: Mon, 30 Nov 2026 18:11:58 +0000
Message-ID: <20261130181159.93456-2-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130181159.93456-1-sidchintamaneni@gmail.com>
References: <20261130181159.93456-1-sidchintamaneni@gmail.com>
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

During unmount, cifs_kill_sb() calls close_all_cached_dirs() to release
all cached directory dentries and flush cfid_put_wq before calling
kill_anon_super(). Three races allow a cached_fid's dentry reference to
outlive close_all_cached_dirs() and trigger a busy-dentry panic in
generic_shutdown_super():

1. When invalidate_all_cached_dirs() or cfids_laundromat_worker() runs
   concurrently, it moves cached_fid entries from cfids->entries onto
   cfids->dying under cfids->cfid_list_lock, then drops cfid_list_lock
   before laundromat_work runs on cfid_put_wq. If close_all_cached_dirs()
   runs in that window, it only walks cfids->entries (missing
   cfids->dying) and flushes cfid_put_wq before laundromat_work is
   queued, leaving cfid->dentry held:

  Thread 1 (umount)               Thread 2 (reconnect / open_dirs)
  -----------------               --------------------------------
                                  invalidate_all_cached_dirs()
                                    spin_lock(&cfid_list_lock)
                                    list_move(&cfid->entry, &cfids->dying)
                                    spin_unlock(&cfid_list_lock)
  cifs_kill_sb()
    close_all_cached_dirs()
      spin_lock(&cfid_list_lock)
      walks cfids->entries (empty)
      spin_unlock(&cfid_list_lock)
      flush_workqueue(cfid_put_wq)
    kill_anon_super(sb)
      -> generic_shutdown_super()
         BUG: Dentry still in use (1)
         VFS: Busy inodes after unmount!
                                    mod_delayed_work(cfid_put_wq,
                                                     &cfids->laundromat_work, 0)
                                    dput(cfid->dentry) [too late]

2. When two mounts share a cifs_tcon, close_all_cached_dirs() detaches
   cfid->dentry from cfids->entries without checking whether the dentry
   belongs to the unmounting superblock. This both clears cfid->dentry
   on live cached directories belonging to the sibling mount and allows
   cifs_sb1 to steal a dentry belonging to a concurrently unmounting
   cifs_sb2, letting cifs_sb2 reach kill_anon_super() before cifs_sb1
   calls dput().

3. When two mounts share a cifs_tcon and drop_cached_dir_by_name() (for
   example via rmdir on the sibling mount) drops the final reference in
   close_cached_dir() -> smb2_close_cached_fid(), it deletes cfid from
   cfids->entries under cfids->cfid_list_lock, unlocks cfid_list_lock,
   and calls dput(cfid->dentry) synchronously outside cfid_put_wq. A
   concurrent unmount of the superblock owning cfid->dentry can finish
   close_all_cached_dirs() and reach kill_anon_super() before that
   dput() completes.

Fix these by walking both cfids->entries and cfids->dying under
cfids->cfid_list_lock in close_all_cached_dirs() while filtering for
dentries belonging to cifs_sb, and by detaching cfid->dentry under
cfids->cfid_list_lock in smb2_close_cached_fid() while holding
cifs_sb->outstanding_rreq across dput(dentry).

Fixes: 3fa640d035e5 ("smb: During unmount, ensure all cached dir instances drop their dentry")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
Changes in v2:
- Filter cfids->entries and cfids->dying in close_all_cached_dirs() for
  dentries belonging to cifs_sb.
- Fix function name in commit description.

 fs/smb/client/cached_dir.c | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
index 50217f47a0ed1..2c6243cbe10e4 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -467,6 +467,8 @@ __releases(&cfid->cfids->cfid_list_lock)
 {
 	struct cached_fid *cfid = container_of(ref, struct cached_fid,
 					       refcount);
+	struct cifs_sb_info *cifs_sb = NULL;
+	struct dentry *dentry;
 	int rc;
 
 	lockdep_assert_held(&cfid->cfids->cfid_list_lock);
@@ -476,10 +478,19 @@ __releases(&cfid->cfids->cfid_list_lock)
 		cfid->on_list = false;
 		cfid->cfids->num_entries--;
 	}
+	dentry = cfid->dentry;
+	cfid->dentry = NULL;
+	if (dentry) {
+		cifs_sb = CIFS_SB(dentry->d_sb);
+		atomic_inc(&cifs_sb->outstanding_rreq);
+	}
 	spin_unlock(&cfid->cfids->cfid_list_lock);
 
-	dput(cfid->dentry);
-	cfid->dentry = NULL;
+	if (dentry) {
+		dput(dentry);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
+	}
 
 	if (cfid->is_open) {
 		rc = SMB2_close(0, cfid->tcon, cfid->fid.persistent_fid,
@@ -576,6 +587,9 @@ void close_all_cached_dirs(struct cifs_sb_info *cifs_sb)
 			continue;
 		spin_lock(&cfids->cfid_list_lock);
 		list_for_each_entry(cfid, &cfids->entries, entry) {
+			if (!cfid->dentry ||
+			    CIFS_SB(cfid->dentry->d_sb) != cifs_sb)
+				continue;
 			tmp_list = kmalloc_obj(*tmp_list, GFP_ATOMIC);
 			if (tmp_list == NULL) {
 				/*
@@ -594,6 +608,23 @@ void close_all_cached_dirs(struct cifs_sb_info *cifs_sb)
 
 			list_add_tail(&tmp_list->entry, &entry);
 		}
+		list_for_each_entry(cfid, &cfids->dying, entry) {
+			if (!cfid->dentry ||
+			    CIFS_SB(cfid->dentry->d_sb) != cifs_sb)
+				continue;
+			tmp_list = kmalloc_obj(*tmp_list, GFP_ATOMIC);
+			if (!tmp_list) {
+				cifs_tcon_dbg(VFS, "Out of memory while dropping dentries\n");
+				spin_unlock(&cfids->cfid_list_lock);
+				spin_unlock(&cifs_sb->tlink_tree_lock);
+				goto done;
+			}
+
+			tmp_list->dentry = cfid->dentry;
+			cfid->dentry = NULL;
+
+			list_add_tail(&tmp_list->entry, &entry);
+		}
 		spin_unlock(&cfids->cfid_list_lock);
 	}
 	spin_unlock(&cifs_sb->tlink_tree_lock);
-- 
2.43.0

