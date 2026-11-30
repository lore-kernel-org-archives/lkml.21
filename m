Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062328;
	b=SIZpb1MSNQJ4JqjGJbe6ULmv+GenItqYAykNkpDoqI/NvGbZ+ED4bHx/UsMYN1KWQR2h
	 DXGK3fE64qBNoBpF9lapqwGzEGl/4ivb7IdXNy6YE/WJJ7cW1hoLUaUN/L0fkJPIKh0Gf
	 ZZ/TvCYoYORkjJJvsOtqD1zXFX0XNOnOQWHEXm+F/GPggtjGVxZlyuEuhvtLsw9MOTat+
	 6F2Z/NJZFf1Fio+rMGawKmgsn6I6AkA3WPp9idPqaSDg0qka9/qTyeEiC6xTFcrbJgMhq
	 tR1trmuv9lYXZQIV0eNqUHoA23JN1li/NXudMOnGDo4C+Z+/A8MplyVlqfDP+MkdSFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xVvJN78gf5leuEre76VxkHpwr7zERsg9jqwkqWrr1tg=;
	b=hWvMS0TK+eMciSomwdsf498iJXeZ45lfZ2qJ3ck4k/q7Kdlv7+T+GxUlESOrGH5ynGKR
	 M6xxSU2D++rWbqiaR4OPWgCCWtaOSA7TLdCwq/jSWG1zzbgdC7Xtwrj0SD718Ws6SfTmf
	 piXpyj2cv4zD00wdY4U5IQ/S7GJxS3RI/S26azoFujXqybjehhKZFCgEWVcy3501raNYh
	 6pZuWIQMO5YxjEcKJIjQJAFxu3P5H3QMv3Hsb7p8NF2lY1s0Lhny9z23gH7l3JFonY4kr
	 LyPAV1SWIKura6Tj5+btUVBQCJH9FqdqAukLCtzf2o7g7hIRLryLM5tRgslDMxKSOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kv+VB6ew;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC8606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADC8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kv+VB6ew
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso4677194a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062327; x=1796667127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVvJN78gf5leuEre76VxkHpwr7zERsg9jqwkqWrr1tg=;
        b=Kv+VB6ewefuOjJFhY9GA+cRGfDQVWaDn0s3C20W+LllNmAIH/seZ4fGeRN45v+S88F
         WRvQmqgjPO9ITrxt6ByoizvCI+II1PEHjyzKyEUGRe2S/SOgz/dTxp/VzK+2rlO/Cgun
         NmCvNBNIiTqMa/k/RrTepwAep1KY+CC6VynxpbOjiWBGuc8Wdsriv6WbnB/cYCaS6k1g
         1gjkLXFAHfvvXmIaYVMFPMflj19fji8kr5BHtlc49coW/IfCZiglgo7Qgt/O8gKVThXZ
         r8cTe+gEmvRehJZzAq+1/fXoEUDTzj2udBAd/Ah001EFXSgJePovFPX0sLNX6CdUuF5b
         bSlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062327; x=1796667127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xVvJN78gf5leuEre76VxkHpwr7zERsg9jqwkqWrr1tg=;
        b=lvCKL337hM6QdppbI4nYS5lNlujg/k8AC27IVg+neJsSif/1CGDTgOrwAdehhpnFlV
         vTAvBnYihpMLuMRBpKuO/oEKs4kG7Q866iOOZXxHtdSzol+nKDmFEpdWDKCtMuC0pyxb
         ui86/htPV6LCX2GErw+N/BWVR1IGC5d74TxgDw9i3aC4Np0AGu6Z264eQhSmPT4fn9Ji
         vVLmt/U0BY9sd6lXT8F+a5qVLNJov4Ta0OI/ozVTXJT3ALmRj8x7CC4gIQJDJyR5oV66
         iqIvZGoh6XkI4o1B4NnTTAWm1WG16zs++hiMsVyfHkUD82Am1+ywRjLvYOtzAfuTjo/t
         yYYw==
X-Forwarded-Encrypted: i=1; AL+hErEjirnzfSTar3HFLxBUfE11fjyVeMEAbb6foBppL2rmchnJRRSWg3BQkikQoXXaiSWxfVDAJhHh0c4SGJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fqw7ZOnLyy+hTKIkZHVQ1etOJn+KGwfnwAUhnresYCWc+YlbX
	4HQc3fcr8ixoWqHJ+SiqHeygUTEliWaBcxhz72+Vhos3pMawlZDH5LFl
X-Gm-Gg: AZFdTZcrK/sr3OCSHhkQ0dQ1tF2uoqT1bFs7Xe8UZJBRaULM6ufUg3Nsxhu9aSg2WBD
	t0u1iKB7VNZh1fkG0UBiQ6uNA6za6XYrUInD53yhIDSvAFXTM9IMB3d2LyXywPGK5u0iFS29Vk6
	txtm/ESwvOJ65wPX96MAYOoY7hgEwxgksheKOK+CPvQRRLMQLJaXyG/+ntLEFY8u+y4MhxlvGtD
	zmD2sKgSEMsOFS64/j5ik8ooClffLZcNQRyQIy0kwvcaqRzkV+OpPYfwzfSevgF/ye2m15XZPGo
	1Sm6/veay/QY3dlkYFMfcraQFqfyxYAPpFVTKa8XoZ3RPv9i4v+PIdbZhl1HpeKdN0kUBazviH6
	BdbkGc2NgwerOZFqmb9kFWv9Krn9aOB7qJoRoQRdxMWT7A+WFi+0IWzuJchfpVBbRzpAv037/u8
	AiUcXt0tM7/Eximia45pMhZpcbEYA13FRRnRDy2xePjPcn6dr87sWYBSW7QnzxDY6BplcdORjwO
	Pr8zCNB9urcwkxDLSU925WHZc9KI9vnpbEMJcGqE2FrClrzgD+B+ne8/zxdYZZNksMp0W7U2Dnf
	lrae+edSEE0CG1xqW6WCIUqxjEnOXrNN5gGJrUx/u0tGF4TlkA7xnwdsQJwXDHRIMk+HK0LLUxw
	zr5ZtRgMao7teKLLFUskNf+eQfHHGGwFoxibAvzAc7TDsE27SdxNBY/H4jrI/X7lYD+jmvJF3nH
	i+eDCCaH5C9MU3FA70bQeK+BJ/guxGFFTkDMKaWfoa
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr31287467a91.20.1796062327002;
        Mon, 30 Nov 2026 10:12:07 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm37919254a91.5.2026.11.30.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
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
Subject: [PATCH v2 2/2] smb: client: fix busy dentry on unmount from cancelled deferred close
Date: Mon, 30 Nov 2026 18:11:59 +0000
Message-ID: <20261130181159.93456-3-sidchintamaneni@gmail.com>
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

When cifs_close_deferred_file(), cifs_close_all_deferred_files(), or
cifs_close_deferred_file_under_dentry() cancels a pending deferred close
via cancel_delayed_work(&cfile->deferred), the cifsFileInfo is moved to
a thread-local stack list (file_head) before open_file_lock is dropped
and _cifsFileInfo_put() is called outside the lock.

Because tcon->openFileList is shared across superblocks using the same
tree connection, a concurrent operation or unmount on a sibling mount
sharing the tcon can cancel a deferred close work item belonging to a
superblock that is concurrently unmounting. Once cancel_delayed_work()
removes the work from deferredclose_wq, cifs_kill_sb() observes neither
a pending delayed work item on deferredclose_wq nor a non-zero
outstanding_rreq counter, and proceeds to kill_anon_super() before
_cifsFileInfo_put() drops cfile->dentry:

  Thread 1 (umount sb1)            Thread 2 (sibling mount / rename)
  ---------------------            ---------------------------------
                                   cifs_close_all_deferred_files(tcon)
                                     spin_lock(&tcon->open_file_lock)
                                     cancel_delayed_work(&cfile->deferred)
                                     list_add_tail(..., &file_head)
                                     spin_unlock(&tcon->open_file_lock)
  cifs_kill_sb(sb1)
    cifs_close_all_deferred_files_sb()
      [delayed_work_pending == false]
    flush(cifsoplockd_wq)
    flush(deferredclose_wq)
    wait(outstanding_rreq == 0)
    flush(serverclose_wq)
    flush(fileinfo_put_wq)
    kill_anon_super(sb1)
      -> generic_shutdown_super()
         BUG: Dentry still in use (1)
         VFS: Busy inodes after unmount!
                                     _cifsFileInfo_put(cfile, true, false)
                                       dput(cfile->dentry) [too late]

Fix this by incrementing cifs_sb->outstanding_rreq while still holding
open_file_lock whenever cancel_delayed_work(&cfile->deferred) succeeds,
and decrementing it (waking any waiter in cifs_kill_sb()) after
_cifsFileInfo_put() completes.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
Changes in v2:
- Update Fixes: tag to 340cea84f691 ("cifs: open files should not hold
  ref on superblock").

 fs/smb/client/misc.c | 32 +++++++++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 72a986bfaefc4..5072efd0ea568 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -502,15 +502,19 @@ cifs_close_deferred_file(struct cifsInodeInfo *cifs_inode)
 {
 	struct cifsFileInfo *cfile = NULL, *failed_cfile = NULL;
 	struct file_list *tmp_list, *tmp_next_list;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(file_head);
 
 	if (cifs_inode == NULL)
 		return;
 
+	cifs_sb = CIFS_SB(cifs_inode->netfs.inode.i_sb);
+
 	spin_lock(&cifs_inode->open_file_lock);
 	list_for_each_entry(cfile, &cifs_inode->openFileList, flist) {
 		if (delayed_work_pending(&cfile->deferred)) {
 			if (cancel_delayed_work(&cfile->deferred)) {
+				atomic_inc(&cifs_sb->outstanding_rreq);
 				spin_lock(&cifs_inode->deferred_lock);
 				cifs_del_deferred_close(cfile);
 				spin_unlock(&cifs_inode->deferred_lock);
@@ -528,11 +532,16 @@ cifs_close_deferred_file(struct cifsInodeInfo *cifs_inode)
 	}
 	spin_unlock(&cifs_inode->open_file_lock);
 
-	if (failed_cfile)
+	if (failed_cfile) {
 		_cifsFileInfo_put(failed_cfile, false, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
+	}
 
 	list_for_each_entry_safe(tmp_list, tmp_next_list, &file_head, list) {
 		_cifsFileInfo_put(tmp_list->cfile, false, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 		list_del(&tmp_list->list);
 		kfree(tmp_list);
 	}
@@ -543,12 +552,15 @@ cifs_close_all_deferred_files(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *cfile, *failed_cfile = NULL;
 	struct file_list *tmp_list, *tmp_next_list;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(file_head);
 
 	spin_lock(&tcon->open_file_lock);
 	list_for_each_entry(cfile, &tcon->openFileList, tlist) {
 		if (delayed_work_pending(&cfile->deferred)) {
 			if (cancel_delayed_work(&cfile->deferred)) {
+				cifs_sb = CIFS_SB(d_inode(cfile->dentry)->i_sb);
+				atomic_inc(&cifs_sb->outstanding_rreq);
 				spin_lock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
 				cifs_del_deferred_close(cfile);
 				spin_unlock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
@@ -566,11 +578,18 @@ cifs_close_all_deferred_files(struct cifs_tcon *tcon)
 	}
 	spin_unlock(&tcon->open_file_lock);
 
-	if (failed_cfile)
+	if (failed_cfile) {
+		cifs_sb = CIFS_SB(d_inode(failed_cfile->dentry)->i_sb);
 		_cifsFileInfo_put(failed_cfile, true, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
+	}
 
 	list_for_each_entry_safe(tmp_list, tmp_next_list, &file_head, list) {
+		cifs_sb = CIFS_SB(d_inode(tmp_list->cfile->dentry)->i_sb);
 		_cifsFileInfo_put(tmp_list->cfile, true, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 		list_del(&tmp_list->list);
 		kfree(tmp_list);
 	}
@@ -618,6 +637,7 @@ void cifs_close_deferred_file_under_dentry(struct cifs_tcon *tcon,
 {
 	struct file_list *tmp_list, *tmp_next_list;
 	struct cifsFileInfo *cfile, *failed_cfile = NULL;
+	struct cifs_sb_info *cifs_sb = CIFS_SB(dentry->d_sb);
 	LIST_HEAD(file_head);
 
 	spin_lock(&tcon->open_file_lock);
@@ -625,6 +645,7 @@ void cifs_close_deferred_file_under_dentry(struct cifs_tcon *tcon,
 		if ((cfile->dentry == dentry) &&
 		    delayed_work_pending(&cfile->deferred) &&
 		    cancel_delayed_work(&cfile->deferred)) {
+			atomic_inc(&cifs_sb->outstanding_rreq);
 			spin_lock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
 			cifs_del_deferred_close(cfile);
 			spin_unlock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
@@ -640,11 +661,16 @@ void cifs_close_deferred_file_under_dentry(struct cifs_tcon *tcon,
 	}
 	spin_unlock(&tcon->open_file_lock);
 
-	if (failed_cfile)
+	if (failed_cfile) {
 		_cifsFileInfo_put(failed_cfile, true, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
+	}
 
 	list_for_each_entry_safe(tmp_list, tmp_next_list, &file_head, list) {
 		_cifsFileInfo_put(tmp_list->cfile, true, false);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 		list_del(&tmp_list->list);
 		kfree(tmp_list);
 	}
-- 
2.43.0

