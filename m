Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100368;
	b=wrdJD5RzH1Gka2NtJMrllVE254nhVUBcH75BtrrRqVA4k9IVQXJgj32Km5hGCDN1568b
	 ZBqg2hQtVe0y9gwNelLoN1xLdS21xVW2oPdiRwqs5zwmT/fqnFVMV4nj5AnGjlSkik02R
	 A4yJR2yOop9dzFudX1mZxkv5YPBOXooDtu+5kG+6TrFG9qUIMIp3qEyQ/uVJZPkykouEz
	 izm+cd0qKKjdBr0IpQ4QbFD2IedWBTv8dhoW13PSe5aMCwpN1Kd9+MeVyfFj5UdVu89Gb
	 BYTox9C1bHoqWAE0YdpKDt8cFNqc6f9m0sDuYpt7NvqmFO+exyPZKiQ/KlPX3GOuoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
	b=V1HQT+gyj8jIScuJpev/tBXbYqaIYa7GqhKLCKLBDwH8K4bbhMzk/S8QPMzGD2Kb8Yyi
	 JJ1frvRD7nMH7u+R/woCfIUQxMZp91f5NmgBkLKjUwj78z6xzPumilV9+h24k6YKs3Pz4
	 HOfvKX1FnnBfAQnEp7r9OkaICIYH6CMTVTlRjj8R8Q9Z/ry5uIxk7eL6UXpzDgOyFZD5A
	 Skxc8ww5ch92meaz1UyTbpfI3aF5+CS2YaedGOyS6dGk/pu8kUSJkuDetTHhvlLoKZg0x
	 iqTH0OnbFzX3N3LG37tQ1ApuwRxyrOqH+pW47yOPc0DH3UMNrOq4gdGkyDe5EjdZZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105A9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1513894a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100367; x=1798705167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=sdw2tnUK1feX4E+jdJ9WYOLHjUIfd4JKBF14Y2Jp4UK2bB6ByuSQsdgUNZrhhZOFhI
         9Gn/6bpb2u0uKLQo5I7ZzsY4k7ZmhZ0SDrAscFwV9qGXVEB4Yc0TsaV1K+D6J2xCEhRW
         il40ourbzt86UaoLFSRerDLyXw3ZZLG5t380IQQiqPKcZAZCqpSwNaidNMcQqRq7hRbN
         twOhjwZqhytHx2HF8jrcnCRgbq+CPsOD13LSaU3MpTYV9du3P1gYyGAfB7jJTQTQX8NG
         nePeCh8CBvo9oDkZu/GtyMIlLK0n3+hzyYgkyvpQFuroFHjUmRiLs/ehECsR5FT5MyOJ
         3XSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100367; x=1798705167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=JKMSyhEr/TXuYRrJWRQx39xI6KVrq+bVHaaNRNn6YCRC9rFCHsKqigUmJls80pPGcZ
         EolRWeGCAUUS3Z7ojj2maFNmjah/P8TaJu+S/m8HUHubJ1mAVwAJh16RUl5tiJnJOP5G
         6+6D4dp3qdj0yrSJhQRJn6AvaVyTWitghdKHlpj32f9fWVaTr+sdiHPjRFGsQQjS7eJd
         T2zeqkzHsv+UQdU8qHhUOkQAVw5Vj1H8FwUjzkUXpH8VTYT1ROQlW5QBaaAFLFMoRUvW
         I78U6R8RT9Y1WzKm0N7SRCf2Q387/CH6nMUXtKg7ZqeKaXAdHoecgjLJ3ONIGr/0wvZi
         XiAQ==
X-Forwarded-Encrypted: i=1; AL+hErHzn1q1VBj+wyl7DW1Wcdoo893WtKpktVPPgvOu21I6ZhROx7fzJJZUN7pANLVQD1yAQ2hiFaEs+0Qhmn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEVPppiSOUAOJldul8pB695FtSmf/dfRKgjb9QglzlkY+3ca03
	VrYH1f8Uq1KNf7q73g5kNHdpKc8wF4VoDa5Gg/wVKmHV7a8PszbmPGmK
X-Gm-Gg: AZFdTZcY92CSCYvtx21goWt/itQ4OXOrvIDjzKP+sT9934B6L4Lmb+rfDD/Kw7ovkgX
	93Ye8BO0UwcPIqDLmZqXoDRtzswl8UL9u/4vScPrt/aDTV6x5nGy/2D4pVkbrGbnEI5qLy9Ymz/
	lUR7RC9Digy6qqi6guA6/JgyV9kv29QJz2Lfa5BhNAwfZ8ol+xJBlEs3R3+geAgvOtriYzANNg8
	i6No1MSpnodv9pTTSkyLT69Q2L1Hr/6CcFmWRiAzcKw50ldrCgwI+wbkmzccj4BXwGEEChO4hgn
	zgGf+sxNc6saXVEXc5xqMWmiIpo7vFaBiOU/QERn9X1HqXuskre7bUtoWZN5ttgvpaVnv0gzFbg
	YCTrNoBEXbS5rDH+T95jaUk8gSjocKjcvsIp2CY3snQaBSc8D9+tDrFIT02a2b5nWXVDasmWCIe
	SO8ZmuUilx31CP9nvGSIV/xrgCBb0dcXkw484YXBV9r13wW/Hz5x27BgOkfJ6v0T6/kH3JOhubu
	KcPET/X+PX9oBKkvmLGprwJ34eg3w/91zQUH9w02h4LEddmAZtG7dL79uByw7PW9RrCOrMnu3hu
	UOVhFZX0VHjohjNKkPo9EewVwzfKk+4QElvNLaujisGBBb/8AESBKlt26buAkDjaq3SvgS6/6h3
	q1rtXYcYkGwx+
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr8476977637.19.1798100367389;
        Thu, 24 Dec 2026 00:19:27 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm13538139a12.19.2026.12.24.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:19:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Guido Torresani <guidotorresani@gmail.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: fix ESTALE for open files that are reparse points
Date: Thu, 24 Dec 2026 13:49:19 +0530
Message-ID: <20261224081919.360041-1-danishkhateeb03@gmail.com>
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

Many applications can't open files from a Dropbox folder on a Windows
share, because seeking to the end fails:

  $ python3 -c 'import os; print(os.lseek(os.open("file.pdf", 0), 0, 2))'
  OSError: [Errno 116] Stale file handle

lseek() revalidates the open file with cifs_get_file_info(), which
doesn't query the reparse tag and leaves it 0. That stands for an SMB1
symlink, so the file type no longer matches the inode. mmap() fails the
same way with cache=loose or cache=none.

Use IO_REPARSE_TAG_INTERNAL instead, so that a regular file stays one.
Also keep the tag that is stored in the inode, otherwise the next
readdir drops the dentry of the open file.

Fixes: 5f71ebc41294 ("smb: client: parse reparse point flag in create response")
Reported-by: Guido Torresani <guidotorresani@gmail.com>
Closes: https://lore.kernel.org/all/CAMGM_r5qOOpcLemZwNqeeGaHAsSdDeTx+mr7EM69ACifnRaDJQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I don't have a Windows server, so I tested in a VM against ksmbd,
    changed to report some files as reparse points with a cloud tag. The
    calls above fail without the patch and work with it, on SMB 2.1, 3.0
    and 3.1.1 with cache=strict, loose and none. They also work on the
    parent of 5f71ebc41294 and fail on that commit. Files, symlinks and
    special files on a Samba share behave as before.
    
    Guido, could you check that this fixes your Dropbox folder?
    
    An LLM was used to help with this patch.

 fs/smb/client/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d025..bca968f3de65 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -1020,6 +1020,9 @@ cifs_get_file_info(struct file *filp)
 		if (data.symlink_target) {
 			data.reparse_point = true;
 			data.reparse.tag = IO_REPARSE_TAG_SYMLINK;
+		} else {
+			/* Unknown tag, 0 would mean SMB1 symlink */
+			data.reparse.tag = IO_REPARSE_TAG_INTERNAL;
 		}
 		path = build_path_from_dentry(dentry, page);
 		if (IS_ERR(path)) {
@@ -1052,6 +1055,7 @@ cifs_get_file_info(struct file *filp)
 	 * revalidation.
 	 */
 	fattr.cf_uniqueid = CIFS_I(inode)->uniqueid;
+	fattr.cf_cifstag = CIFS_I(inode)->reparse_tag;
 	fattr.cf_flags |= CIFS_FATTR_NEED_REVAL;
 	/* if filetype is different, return error */
 	rc = cifs_fattr_to_inode(inode, &fattr, false);

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

