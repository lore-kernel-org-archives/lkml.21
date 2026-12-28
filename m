Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437232;
	b=Y6vpUU638JY3VJHkW6btksgyvo+hwbv06tRC4hzHbxXONkxZ2aTdtsIPNaouyUtiJV0l
	 Iorflhj24pGj2jwqa3EH5qFQ8Ufu2fIBUocvzNe1M7/EmrYTpyr5THG8djbOZATEnNQm6
	 bDzrOMSUVx1kEOtfJl4CmGu8B7/wjfauzI1n4hzjXO7h3WVL5e/XNzDa9iD17A3WIhO8C
	 RD7wQxFBSNKWTu/7eUE8hV8rdvW7mOq+j1VsWBdX4nuY7iGk0NKA4VjeAjA5OYgEcDuyE
	 evrknoVrO5/Xkv3HqOIThoPNvM/fbKYoSMKioe95TYgT3HXvb1SPwiCzqFxOOh8S/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
	b=I4UTiaU/QCsko+Gw15ySVuE6Ib5PDGrbMtc0YYJ5cJ3hFEYi7Jv0F0IbAJSn4Q9JAUnr
	 p75p1+Hm07LLW/9dBPSicFW44fKTyemp627MElPhNsSN6OiAdCj0o6Fjd0Ghfbb7sqPMj
	 69Z0uA3j0A7CgoJ4qK9YgBpqI7G4k/kaySzwlqzZd/n4a+y5nVDnevrMVc6zixKdbyQho
	 P6wYG9cKX0cFRyf7ldFImq4YTySwCr8iwWKoRM8xGnD2U+FDil47orH2ArJ/9VbHFYESB
	 VJQ2DftK7abBqJDXhQP/7w/hq84+pV1fjDvC8xGjw+BF6XmO86qqrjZ8ETFHZbAIoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNkue+89;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A566F606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A566F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNkue+89
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso9320407eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437231; x=1799042031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=sNkue+89ZGpD2Q6aLS0RSaU6TMpGISfyzzCI8WNY2PvXYY2Kg/N9El2zMKp5OqDSiV
         OTTrD2aRDopcH0W+PYf964/Iz3BM9Oi5cIYIC3VCQv43vxYN6Rqajaa5WMqe5RdUXf7u
         S+wQZrfY6pHJx8JkX+AIUoP4NzzHEu8xJcR/XP4Lt6jpyDHHIdxqnMwShSiwJUwpotsY
         elizNeFYghx9brg/R9z4X7O8RhzttY7ZIvEUP209q78cNJc8rz/YUBDHma6fkIojtnkb
         b93nPlaWF0W4Lat0DQvF2g3rK/d1HTUlTxBBJm2Dcyz9Vyj49q0h+jHeWaBGQVnIlesN
         YkFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437231; x=1799042031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=gF5zIxNn7d3CWlkXli6OCz5WadFzxdVZxxhzikG/XVwpPpsO8g3IK8ug3kXsLSoebL
         9mivFIREIZshJE++bLlWCl+iKbKHbBg67SghQZK0m2pMRRPNtRxU9ZuuSmAUWr8osHMI
         Llhg6RL29/R7Go42I+rMrn54yosXbToUe6fpQjU7Qyjgb9daZifk1A7vHlTUQzq4W8qy
         fDzXH5hBgcfV7vtr0c+vxwYpC69fduWxggznOgQ1wO4PgAxLEvAhlv73i/+Wf6DvoAe5
         fhp5y8E5UgAEdGLT9u5c0MJO3xPIxkkUXucJylJN6iS5IGJnozXryV2gB6WchBarru6s
         6BlA==
X-Forwarded-Encrypted: i=1; AL+hErGikd0whbYtP0eJBGPInDNPc0sQAFzHf9xSq8BCr9lZ4g1h3DY5GKerLLVoLTuaIhGoefOg+HL5JEiNhY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbOsqrXVI5kGZnnqWl610OCa1FyzgaKAGJQUY6OYLYjdm58zMT
	8Rw1xZm6qnBJaPWZ75N9YrtbDWpwSjQ5gXTrtnTYZ0U0PtML2V1W15mE
X-Gm-Gg: AZFdTZfc5LLVQLcsvUFOZRdZEIUsDMOJ6fqoGP4JZkWHwIcUDgVGjSfQfO5Ad74h2/S
	TNInjd4AamNHAr9tPPJuikDfNx79iMwgTYG8rqbwNSGFK8nei43Z5BPBmK/8AxKt2Nqj6BYmlBZ
	nKyqdCAG+ors7jm5QQKepduBhTfWn9diC7IOoD7BE63V/3p1s+YONbcL+y6C4wqXFPelxnqsq2i
	wO5Sb4rjmcG320PDYqC8JuMQyyHoGbFyZZpyuYYr5KfRA1DzBc3tz1Vahosq5h+71Ah0pKVyDOd
	B1c97QxTrQV4SkSnjYQeDeKYlEWMpr0bDwv2rMyPPEic0yrOq3i4y83n3zus4uSzfXZdXOlKpvL
	jzNHNggEUiMx7DgWzq2nGycJke4FIt6RAnHD3XpEcqBNZ8v7bv8i9IZxlZS0TzKwwkksIs33VS9
	nipmNZeIyzOJF9xsEtMQ6834Dsldyjdlmtuq6ovjG4t4uIsSd6nZzr3siN6VzOXbbKMikfXOVqZ
	FqZvcrfzSGAGAPiOGsN3HVnz/Z+SzI7Ih1+am81ropnN1+x1FF2IV/ikqu1UwoFcDfESt15tmV1
	b/ZAUOpZ555mezhK7jUqpm43uai5uSAlolByxRtyjEgDFzQWRXQ9wcax52X+cgNbytSi9MKB1bC
	fdWT7FhN4D01d
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27226621eec.0.1798437230536;
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 11:23:43 +0530
Message-ID: <20261228055344.2084116-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_writepages() holds an extra inode reference while it submits bios,
so that the final iput() of an unlinked inode cannot wait for writeback
from inside that writeback.

A named stream inode is unhashed when the stream is removed. If that
happens while the flusher writes the stream back, the iput() in
ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
for the writeback that this worker is running:

  INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   inode_wait_for_writeback+0x219/0x320
   evict+0x2e1/0xa00
   iput+0x680/0xb20
   ntfs_writepages+0x2bf/0x350
   do_writepages+0x234/0x560
   __writeback_single_inode+0x128/0x1760
   writeback_sb_inodes+0x6ce/0x18d0
   wb_writeback+0x224/0x9c0
   wb_workfn+0x126/0xc80

The flusher never returns and later sync() calls block behind it. An
unprivileged user with write access to one file can trigger this with the
default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.

Don't take the extra reference for $DATA attribute inodes. If the remover
drops the last reference, evict() now waits in the remover's context and
the flusher finishes the writeback. Base inodes and index allocation
inodes keep the reference. A stream inode holds a reference on its base
inode, so the base inode cannot lose its last one during stream writeback.

Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
minute without the patch and ran three times for 120 seconds with it, and
once more with a 500 ms delay added after iomap_writepages(). A stress run
mixing stream removal with create, write and unlink of plain files was
clean. The hang also reproduces on v7.4.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Hyunchul Lee).

 fs/ntfs/aops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index 9705cf18215..b03d5f647e1 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
 	/*
 	 * Prevent eviction in writeback to avoid deadlock in
 	 * ntfs_drop_big_inode().
+	 *
+	 * Not for a $DATA attribute inode: it can be unhashed while under
+	 * writeback, and then our iput() would evict it and wait for the
+	 * writeback we are running.
 	 */
-	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
+	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
+	     ni->type == AT_INDEX_ALLOCATION) &&
 	    igrab(inode))
 		need_iput = true;
 
-- 
2.53.0

