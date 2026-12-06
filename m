Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562021;
	b=jNLhUVflC/K8Y3+2lugDsU/EwPTix3Qv+3MXFKywte9X463yQ/9t+/VpXuDZhJ+OYxDv
	 UxmSaXUNaDDZM1pMQMvpGEChxh4gb6Lpfblsj5dU7sK44Uud3ponLNfjw6tmxrvFeX0Jp
	 /u/0eKbUq4U7Xw3oKK7XHEiIF9bhUEh0ET1gBCIRZO8+2g6YW3JUwq4Wp2ZExp2++P6/Q
	 DRsUGSWro7NlMhUpSoCBZtWpMBsgmLd+kpMHmFhlSwutpZKYx/VOagaDyKDe5ycwiQqp3
	 O7+YwMCX7YJx2tMbUnDX2+aVaJX/nktQ6mnAy/tmDUHjZl8Zu1uvZ4d5gVqpMV9JHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
	b=1FI/Vz6l94fSaQqK1wBJ9yN8Aqr5Ej6QZvWUVaf8n8wMWtEzz2qPyHVtlLljl2TUWG00
	 m4q4kxKRyfa4ezMvIsDQ7oYzZZNLu8SVHmhOYQ2x4t2phB4InlZQ/t9euu2XfdwQfjDkH
	 kxPEFdleTZd/hnxsL40tUdHPr+XzrLF9nfjm/XAk5zfplhESRByJHU/fmWxWmhSD5m9yH
	 ug6QCACeb3n31qxOLl6l1aqqW2xd+yEIKb6TLLeInmt0yF/OiDdUAPAOgcsX9Rq/nvegC
	 scTxRNlFDfYR2i18SwYs6ml2oZxo4uIts2McYL1+GwHHKwcu+/q5NTLHIJHBzmVi9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTGFhBGT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E34606A33D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E34606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTGFhBGT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3619603eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796562020; x=1797166820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
        b=BTGFhBGTfn3clxIzHhpJ6UUa5e/65q7VMwebGkFWpOCBc8ZFtXVfBfJyxFXUQ2o3hz
         RCsyEZrBYzcjRrAECDqceHkZZ1HUKunCw09qg0zo1RCvw74UYpEVnbispAqtPcR4Kt1Y
         le6OOQb0D5w653VBqjGL1w7IicrPFpgNKRReM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562020; x=1797166820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
        b=q0mjA3QhxYm1IfRRFLsuSU87RDunbgS/NxoD7Uw34GgsRyCaCM1sxTzZq0k1dpSRhU
         h515ccglw4IkG+0+fCcvJS5mEusin4xgnuWr6XuvWjdKI6NAUiH4M9evvOiHkppmyda5
         AaCtdR24en3lFW4UTIWcEcdquJ/giz60zinX3mUoCiPFpCeEBKLqzFx0L4YE0mfx2aB6
         7Kl30Z162aoCCB2BldIGh+NC5MHcU4IPvJf+Fxf5HSRhVay01kjC3jlO6AZt/MhZUQtK
         7sLu67CGlulLWkJi1hsg9GnPWDLVVydftMl2afMuTexBM8rvb5cnvfzqffjm4plSUuK0
         shbQ==
X-Forwarded-Encrypted: i=1; AL+hErHw8NU9vpRRLjRHF3Qph+owK7WE7RJmw5Bo3va0AKRfTLaH+bsqorbnmxDIKlC+IMBdd2Xg6M5aFM+yxJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uELx6LMKp7y0K9FadM7Ckrpb8QaewbMwpihHvE3Uk8JrpSTMbzm
	f54EPGG4Y4sioIhCM3aAl2ZeYGbO8LKct3xFOz/Agc3tVwcDcD/1W4Y4glvzGWKshDM=
X-Gm-Gg: AZFdTZeG1NUT1jnFqmZHslsxFMAvXIKEJjbcC1LI+ktLvrAxTwbwD6caOBRlUsoUb13
	m9q+vowAgEvRO37QzST7coqem6e8s9aJnuH/lYGt9K4HuM8oihdkWwRh9n2P4OmRlmOGATNN1js
	yJOFBArF3bva7bSAjtYg64LHobWZOVBOmL3Ki6NwdbipP5OIYtGNEOfnbtp5cw+cknCMAtEUThQ
	zEIp4yQD+poBqPPpCVHg5osR+zoTsLgs8GBjYudQH+OKMM7snBJ7MYgy9l1C4EcTaTsE9iInMn5
	sBU24Te/GS0F6xg1x8rJ2zEgVCME8h2DNuQqAKFgPb0tQWf/qqz/h5MkBnnWRyWUCbKfRqnSY5u
	TCSJULZv1flBm/xHMq/yqiRHELydCFVi7HIcXX4jvTKSDignmhG97Ltq8OP2I/6yARxA8R3wEIW
	Z4Gt9QzU7XxoqQGuCuwE79uoyxaWEz4pvxVcV0X3x2/LhFx7ako0ioSM6wN2Lxp6Vi40VDXfBTc
	2zxdvvRKzKuB+tpD94FeiKnqsLN7kYGRQ269v0H5mLSeNcFotH5wt7A7qB2pIVTqkmKMXC8QxI2
	nPiwYb7zRXqvujfdYudWemYipv3gohFcvZSDgv31u90JwjtU6bGAOwEDOtzUlFpWqucdhCERBPM
	Xo9Y2eKx5qZPfP+nTGMi5clVJnnrKE/uhp7wGDjs7CThSPlrcCA8yNbsP1KKlMiYQ
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr7472234eec.38.1796562019754;
        Sun, 06 Dec 2026 05:00:19 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm29870493eec.15.2026.12.06.05.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:00:19 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: check dot and dotdot of the htree root before readdir uses them
Date: Sun,  6 Dec 2026 18:30:12 +0530
Message-Id: <20261206130012.1327058-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ext4-htree-dotdot.20261206@iiitd.ac.in>
References: <ext4-htree-dotdot.20261206@iiitd.ac.in>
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

ext4_htree_fill_tree() returns '.' and '..' of an indexed directory from
its root block, and finds '..' by stepping over '.' by its rec_len:

	de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
	de = ext4_next_entry(de, dir->i_sb->s_blocksize);
	tmp_str.name = de->name;
	tmp_str.len = de->name_len;
	err = ext4_htree_store_dirent(dir_file, 2, 0, de, &tmp_str);

dx_probe(), which reads the root just before, checks the dx_root_info
and the index entries but not the two directory entries.  Without
metadata_csum nothing else does, and with it the root's checksum is
found through '.'.rec_len, which may be 12 or the block size.  The
block size puts '..' just past the block: its name_len, whatever byte
lies there, becomes the length ext4_htree_store_dirent() copies, from
the memory after the block, into the name getdents64() returns:

  BUG: KASAN: slab-out-of-bounds in ext4_htree_store_dirent (fs/ext4/dir.c:509)
  Read of size 173 at addr ffff888019ff6008 by task syz-executor/11682
   __asan_memcpy (mm/kasan/shadow.c:105)
   ext4_htree_store_dirent (fs/ext4/dir.c:509)
   ext4_htree_fill_tree (fs/ext4/namei.c:1060)
   ext4_dx_readdir (fs/ext4/dir.c:620)
   ext4_readdir (fs/ext4/dir.c:149)
   iterate_dir (fs/readdir.c:114)
   __do_sys_getdents64 (fs/readdir.c:404)

KASAN reports this only when what follows the block is poisoned.  When
it is not, or once KASAN has stopped reporting, the bytes reach user
space: on our upstream base '..' came back as up to 255 bytes holding
kernel heap pointers and kernel text addresses, also when the
directory was read by an unprivileged user.

Check '.' and then '..' with ext4_check_dir_entry() before using '..',
as htree_dirblock_to_tree() does for the leaf entries, and fail the
readdir with -EFSCORRUPTED if either is bad.  A '.' that passes ends at
least 12 bytes before the end of the block, so '..' starts inside it,
and a '..' that passes holds its name.  The root the kernel and e2fsck
write ('.' of 12 bytes, '..' to the end of the block) passes.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Closes: https://lore.kernel.org/r/ext4-htree-dotdot.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
KASAN, the same config before and after.  A 4 KiB-block filesystem made
fresh for every run, an indexed directory of 200 files, the root's
'.'.rec_len set to 0x1000, then getdents64():

  before   29 readdirs in 6 boots (the fuzzer's program once): '..'
           never came back as '..' - kernel memory, zeros or EIO;
           KASAN reported in 4 of the 6 boots
  after    29 readdirs in 3 boots, as root, as uid 65534 and with
           metadata_csum: no report, EUCLEAN and "bad entry in
           directory: '.' directory cannot be the last in data block"
  control  '.'.rec_len as written: 202 entries on both kernels

 fs/ext4/namei.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..5ca84f600c9b 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1053,8 +1053,24 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 		count++;
 	}
 	if (start_hash < 2 || (start_hash ==2 && start_minor_hash==0)) {
-		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
+		struct buffer_head *bh = frames[0].bh;
+
+		/*
+		 * '..' is found by stepping over '.' by its rec_len, which
+		 * dx_probe() does not look at: check both entries first.
+		 */
+		de = (struct ext4_dir_entry_2 *)bh->b_data;
+		if (ext4_check_dir_entry(dir, NULL, de, bh, bh->b_data,
+					 bh->b_size, 0)) {
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		de = ext4_next_entry(de, dir->i_sb->s_blocksize);
+		if (ext4_check_dir_entry(dir, NULL, de, bh, bh->b_data,
+					 bh->b_size, (char *)de - bh->b_data)) {
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
 		err = ext4_htree_store_dirent(dir_file, 2, 0,
-- 
2.34.1

