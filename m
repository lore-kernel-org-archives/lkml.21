Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063754;
	b=sNeuSojL/wMu4u6aWe2Ua0SoGkGKljZB+USf4lNbl2EbXrRoqob9+N5lolDBnugOo5Vi
	 251f9NggttnI5mi+p40tP9TPWfIThM+SyOyQtqSv/scnw3AwzeZc6SXmKDLVlJk2HDcAc
	 YwwDzY9dFrjJEeqgwMs4ZI6vR5Wue2x2s8mI1/IDrIKdQkQh6BPsmmsRdMdAuJfiWXHuH
	 rCKWornevn9D7t+1fkVBux/8NRGXTEKl+zwLEJkH8ySKLbGPQ4SFYxAUyBsaZHrVwMbpO
	 H/kwNtAyDyJmYqJDhc3eWSEbMTUV/snhxPC8Jq3jXHGimgQeMhcwpyS3ReU0PYgseXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
	b=bpFQ3lpKduQpcbQN5gAZvkbszJ5F0vjogOJsQXSBfzmE9+lF43chJBAZSZ3OjCeL66Km
	 ZKKPbpqTe4vQ2m5EprrsLmVpxcIPKfd0cxnEhb3HuJX4nqzXWo+EmjWTS/vdcKTaJl9xw
	 KqGUFBz0LAaNUD0bTc1HZA5T2G85bmviwW6ba6o9yNM52cB3icitGZGnxv24ltfJ2LZqp
	 1vdpFzhTjYxiEQ5EA2Jd12VaqE4vxxTqk/R0vYLLeAnjQFc3I2ugcrApdWMN52Sww5dn/
	 UHwxVrzwobUzw5OKSy3fjXPCVcTqEypKs1RSDYYrNTmdjHEAABlvTSUhhh8AngwdZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR1XyF1f;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2246606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2246606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR1XyF1f
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5702027b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063753; x=1796668553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
        b=lR1XyF1feFgsTlvIOZcLXD7GBc+xrQzwn6Cqwt5NXwNB8IAV33jpNuUiyNRTcQI9x/
         /6ol0+59tpsstHPxFFpAaqN10k+QbtyOmbnpaskYyrpaFNzA2EL6/Bn2tBW1zyfPwPGX
         GprMuH9Vwb3ji9/u9RcrPXkR3r7mKvBcN4B4dhNAgSO7dtY+xiN/XAn1pnYaQRJ/YVKJ
         7jSTsa1uUxFmsIKLLObVxwpQo0QmkvmnV1I+abl84H9l5REDrmFp7/LapCg+H4u1p2Hm
         CKcx2NKYJVaoFdzpM/htGNqIk/W9Sc8pnyoS1Y3+NXdttWo0dntDlzX87xjgbQ3s/9mC
         7f1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063753; x=1796668553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
        b=FdqpWp/SFbCY1YLk58f1WCHXjkCcJIprIYqufocCQNENHu4+ONhFSIEdRwWhkmjzfJ
         kEyi9ik1ORGMGNIlpm7kg5T8UN4+0fX8K5hN5tbEsQC9HO3rAbYyk0GqGNp2fUeT5qlo
         60FyUeI4SX8KCKZJwpCwjFD1kzG+tXN8CuNdHgg66lzm4SbaQpFmmYzoPx2lspx32mMO
         yCpncnI+JynfOjDhUHGYT8impC2bZJQLoalLc3ZO7YxyGlbck8as+hMOPv46bwrqsvnK
         +/2zvR1yZlsmZ3V11T+CiqqReB6MPz5gh+QYeFCWV8IDyRIRoObw49l6RozRK8V2oXzd
         KkWw==
X-Forwarded-Encrypted: i=1; AL+hErFTZPJIDAJlgZGWGhtTuoRjJFMrVdFe5n9dLTl+JvrsD2jOz1tUM3jAr9HGAqMXbad17a5C3KU8DdFxssU=@vger.kernel.org
X-Gm-Message-State: APuU4Z//dSkanrMP+m7bOAXrVxYnZ/AaJvrbF/Cn1/2GQCowMgejlTPW
	9TtvV+XaBlw8qziq2w0J+xnMeGzXzEPuiVdgSmsEOAsbQaBMSbOqCIB/
X-Gm-Gg: AZFdTZfkgsVdj7w/Fwxhb61j2vNN0WSdj5OkxJsJdDrnMHSFBLPqD9TVtotvQo2Dzjw
	ESKqj8JDOSkdDjPRSH9YFHB0LG7eqBhjxwz1izN+tdzllNEUG4JIcehdbpo6UWLzQzxVpVy6Ms4
	3hkKA7kCamfjfzzmgZgVQIyBieY8miR2PKFaqhqYX60OOGQB7cBxwJLsp6gqs9lVGmsid/GMLG3
	/aTAiEsURRSI945zVeVQFKQks1KBzc/cKVDfBX+B2I+1kyjlEqhp2wEyw5vsUNJqOkYELIkAW7r
	/9n53E9wf0tp4NWc2VqtR2nhcKAmDM4YwzJTBgNYSCZUBVhL2k3dZ+7FqV2sYemjO9ie+8tCFAT
	lzo8Ynivx6fslHOOucr/OpwahVc9sNSpZ7pNf243QukTynGvUGcDeTL3pwGEFkuYAYACLnW7594
	10c5ya4gaIwnPW1d6gmy/eujWSxkvKzfeNYoGcWlIZh91EBomeEK5wr+OGYn92NwwwuVDA4o1W5
	3yWRJC6yYChpLF6JpTh1RDlBT7UpKE5nPN0Lneyv+ofvgZbNXnUqH/vhC+gJKqVEM5qqHsfGh3B
	rOaAQs9y1j+KqGNDkt013noVrCbUkE7O4P5UGW9OfCHutrHWsdpEhjLl+7WTyleZ1ZOcPy6sa+F
	+Gad92PmByneGA5f9wIoG3EtsJGf3yQk0D5tHciHHosSaFVGP4Nly8sEcqO4WIkDai1zbL5kDEE
	WQdT+83r3Uj4hhLxOsRcWoItqg6YUnWomhiQAEhznypXLbUZB7Eys1x3zu9Shbsg==
X-Received: by 2002:a05:6a20:a108:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-4014bb52e75mr40433286637.29.1796063753028;
        Mon, 30 Nov 2026 10:35:53 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm18343430b3a.33.2026.11.30.10.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:35:52 -0800 (PST)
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
Subject: [PATCH] smb: client: fix dentry leak and data race in open_cached_dir()
Date: Mon, 30 Nov 2026 18:35:50 +0000
Message-ID: <20261130183550.150287-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.43.0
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

find_or_create_cached_dir() adds a newly allocated cached_fid entry onto
cfids->entries under cfids->cfid_list_lock with cfid->dentry == NULL and
cfid->on_list == true, after which open_cached_dir() drops
cfid_list_lock to resolve the dentry via path_to_dentry() and assigns
cfid->dentry = dentry without re-acquiring cfid_list_lock.

This unlocked assignment creates two concurrency issues:

1. If invalidate_all_cached_dirs() runs while open_cached_dir() is in
   path_to_dentry(), it moves cfid from cfids->entries to cfids->dying,
   clears cfid->on_list, and schedules cfids_laundromat_worker(). When
   cfids_laundromat_worker() pops cfid from cfids->dying and executes
   dput(cfid->dentry) followed by cfid->dentry = NULL concurrently with
   open_cached_dir() assigning cfid->dentry = dentry, the worker can
   call dput(NULL) and then overwrite the newly assigned cfid->dentry
   with NULL:

  Thread 1 (open_cached_dir)          Thread 2 (invalidate / laundromat)
  --------------------------          ----------------------------------
  find_or_create_cached_dir()
    list_add(&cfid->entry, &entries)
    cfid->on_list = true
  spin_unlock(&cfid_list_lock)
  dentry = path_to_dentry(...)        invalidate_all_cached_dirs()
                                        list_move(&cfid->entry, &dying)
                                        cfid->on_list = false
                                      cfids_laundromat_worker()
                                        dput(cfid->dentry) [sees NULL]
  cfid->dentry = dentry
                                        cfid->dentry = NULL [overwrites]
  close_cached_dir(cfid)
    smb2_close_cached_fid()
      [sees cfid->dentry == NULL]
      -> dentry leaked, triggering BUG: Dentry still in use on unmount!

2. Reader paths walking cfids->entries or cfids->dying under
   cfids->cfid_list_lock (such as close_all_cached_dirs() and
   open_cached_dir_by_dentry()) read and dereference cfid->dentry
   concurrently with the unlocked write in open_cached_dir().

Fix this by holding cfids->cfid_list_lock when checking parent_cfid and
initializing cfid->dentry and cfid->tcon in open_cached_dir(), and
aborting with dput(dentry) if !cfid->on_list indicates the entry was
already invalidated while cfid_list_lock was dropped.

Fixes: 5c86919455c1 ("smb: client: fix use-after-free in smb2_query_info_compound()")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 fs/smb/client/cached_dir.c | 39 ++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
index 2c6243cbe10e4..b9b6e2183d17d 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -227,28 +227,35 @@ int open_cached_dir(unsigned int xid, struct cifs_tcon *tcon,
 			rc = -ENOENT;
 			goto out;
 		}
-		if (dentry->d_parent && server->dialect >= SMB30_PROT_ID) {
-			struct cached_fid *parent_cfid;
-
-			spin_lock(&cfids->cfid_list_lock);
-			list_for_each_entry(parent_cfid, &cfids->entries, entry) {
-				if (parent_cfid->dentry == dentry->d_parent) {
-					cifs_dbg(FYI, "found a parent cached file handle\n");
-					if (is_valid_cached_dir(parent_cfid)) {
-						lease_flags
-							|= SMB2_LEASE_FLAG_PARENT_LEASE_KEY_SET_LE;
-						memcpy(pfid->parent_lease_key,
-						       parent_cfid->fid.lease_key,
-						       SMB2_LEASE_KEY_SIZE);
-					}
-					break;
+	}
+
+	spin_lock(&cfids->cfid_list_lock);
+	if (!cfid->on_list) {
+		spin_unlock(&cfids->cfid_list_lock);
+		dput(dentry);
+		rc = -ENOENT;
+		goto out;
+	}
+	if (npath[0] && dentry->d_parent && server->dialect >= SMB30_PROT_ID) {
+		struct cached_fid *parent_cfid;
+
+		list_for_each_entry(parent_cfid, &cfids->entries, entry) {
+			if (parent_cfid->dentry == dentry->d_parent) {
+				cifs_dbg(FYI, "found a parent cached file handle\n");
+				if (is_valid_cached_dir(parent_cfid)) {
+					lease_flags |=
+						SMB2_LEASE_FLAG_PARENT_LEASE_KEY_SET_LE;
+					memcpy(pfid->parent_lease_key,
+					       parent_cfid->fid.lease_key,
+					       SMB2_LEASE_KEY_SIZE);
 				}
+				break;
 			}
-			spin_unlock(&cfids->cfid_list_lock);
 		}
 	}
 	cfid->dentry = dentry;
 	cfid->tcon = tcon;
+	spin_unlock(&cfids->cfid_list_lock);
 
 	/*
 	 * We do not hold the lock for the open because in case
-- 
2.43.0

