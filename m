Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095513;
	b=zwSRIlvBLBATnfiHnsD01piIxwDc/Qyi/bzC+h05ToL8dCWIwcsPrbIc2L+uXomjYvjI
	 mWZGsNwflHOmYsweVCVlU85eEUuXwVqRlhEYduTeQ1FLmcb4Nv6runDNeWR9AIiuiyDBz
	 YVM++9eN9lG41kzkHt6wOtXZ7JFJayF4fNuNTxsNOHKmpqfS0g8CbAh3l4N+HCezo5gMi
	 BOztgUETUuulqiZMd3Vg7Cvaf2BEL46S1Pnqo8JzWRdbbeHTLnLiqp1VGXil9waHjPbVm
	 hM/J1GHSIdEa2+Z6dU1zShUR4Kbh33tHmAyXjkiTCK2NZ5qr4TRxOtVlyRumBoZMcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4gHW3EaALXFrcUN1du+NBbdQ59bAkWa6xA/AUUfwAJk=;
	b=XPmtB2Jqn4XV11CkLpd45dkCmyBFLlUGjkXz3eClcUge4wYSmbHA1ApgFAcIC+SvPbaj
	 L75tnYB4uBJIO9gw30ZjAyDgc5aW7jQNlmIUEj0PBDdU1IazxmnyJ+MKZPVpZaFzBo18Y
	 zV1NcmgChUgc0T+/DFyh6pYyBi9k0vMsL6bf4Xg4TCMDVQEm1lY6tvTcx89WpcGWb5WDW
	 r+m8U9JmpKGi6Vi1NBDbtSaWUCW9zgkK6NRVwBvxgKYBTMODdlr3AEQ8m4HkVVVATjWKU
	 fMg6PMXnvFOx89i3JZhJd81ABkr67QRS1I2GzOHPtSxHTwHRo05W8mvwLhZnOOj+Irw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4dA5M4B;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81935606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81935606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4dA5M4B
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so2957981eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095512; x=1797700312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gHW3EaALXFrcUN1du+NBbdQ59bAkWa6xA/AUUfwAJk=;
        b=O4dA5M4B9GxF6XT+so4NeP1I+SqEzV6fl/98j1WLHwv3j83kLwCLKNcqSK+Xda5wm6
         szYzdzbPZ1Se+Vhr0sPsTTmU8Lp3kEERBS76CW+N9+8Rv8hB14cySTo7ONnTMBJmyn1W
         W/nLq0nIxJWoyD2m7ajD1IT1Whz5Y20KkF4RmVzSGaz7uyB/eJz3qD3FH6e6FuxzOY79
         oKEWMjHtugGZeUuQJFTyjl4WejfI9gQgOLxgBsW0sfJO2T1cH9MYCLPfZ8U7piKVabEf
         J4/6C3H4FyIo7Q7a/HJ59l/ugGeymmrVSodWdNrGaTh/MdJBJO+qNZorkUgRmTMZEtYk
         X4Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095512; x=1797700312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gHW3EaALXFrcUN1du+NBbdQ59bAkWa6xA/AUUfwAJk=;
        b=sGlq8cd7gENHJOFaNt/yEVujVIg68KA+efW/JIxT6qY5DKkkh2IpBjpVdAoGZmwGKG
         XNqXGncFE84mIaS/NaL2x4pBea8QVIEMONcBQN9WFE/UWaPkQcaQDrlYH56skMdhF/Nh
         5vwfsNhTH0yZRpkjHqSvrqEskqnFpUY8q8jUglnv8seqSRr2NCz1Ys7qxB8dEXPy6upG
         RvCKjYEZTHm/XQ7nkey5s17L0AG5OQkP9GZtu4Oz05DNmcurTqxMFHSySCZBYz/SzqvH
         TZK9OVbscGXmdUauX4kQuCh3Tzsom4f3KSwWPIcz7E47nvuSIyX520QVClVwesgjqwY4
         6zhQ==
X-Forwarded-Encrypted: i=1; AL+hErE+9jLsXrtArF1FMrslL3Rqqk25TXnKwqtLa2sUb1zRE15+1Zg1B3tiKM7NJTEmXuzlE2Jioeb27XWI4E0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfpCkcXLe1pTdV+3C1d7Lr1Dh14U2dFAqWfQkGPQte5qwkBmzw
	x/4xcwGjkyxLNehfmgw/NAPKVCs32dQH9uK61npS888OBOSe6oyc4rd2
X-Gm-Gg: AZFdTZc2IhExAEMFRwPdM2jgIp9F/9O2akcxfIhT0Y5OC/RiL5CPs4qFvPVu/Q6f4yt
	7QSn9dcmTtU/wBptw9+jTJ/C8oTBt/l0zl2BT8rOiq71bXb/eUqhQV8mOR4/xn0imt6m/PVuO9+
	AJmwGJ91bO49Ai94XehbWJDstZ53J3CbNii6gQT3KDzy1bhAlHamln117wJYBZPGwYSYr7eGKT/
	WNLyub4KFoYXey4HC7b2TXWnyq27sEk64SQb3D/afFnSNOkTE21T5YG5hOT12G8XS5jIDuFij+I
	3SaHNuu3rMg4dBtGPJp5QxfCt5EnnM0b0otkF0rAjxvQT4JcjTJ82u1GFOW4+Ia0h82RxQFcSaB
	LEzt+a0sI94wyvlKu+W7U1jkN1aYZvgvAzQrOgjiV2dFkKRvhFi9YuAylTI/rDjV/9lPvHOj9op
	Pm03rDbSC6A1KdsFAUtpd/68FheDbOPOU4mw1fXuf0gOuolfsMl6gdtVWmH/h/cu7SNrTKAAuZH
	T+AJwPdy+v8Wdm4LIE+fnKR/16yyd0d0oshd6ISjbGCtpqirsgppEnJ0XNBunYHDoDvaGk/L4/4
	F1JsrgGudhjZQ6+rg3OY7QZlJQZbZWmcD7ZvO7p0XY12
X-Received: by 2002:a05:7301:60c:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-389f6413c5emr2378832eec.22.1797095511521;
        Sat, 12 Dec 2026 09:11:51 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm10244515eec.3.2026.12.12.09.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:11:51 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com,
	Song jeonghak <thdwjdgkr123@gmail.com>
Subject: [PATCH v2 1/2] hfsplus: keep a corrupted volume read-only on remount
Date: Sun, 13 Dec 2026 02:09:14 +0900
Message-ID: <20261212170915.92524-2-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
References: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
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

Since commit 8ad2c6a36ac4 ("hfsplus: validate b-tree node 0 bitmap at
mount time"), hfs_btree_open() forces the volume read-only when the map
record of a b-tree is invalid or does not mark the header node (node 0)
as used.

That decision is only kept in SB_RDONLY. On "mount -o remount,rw",
reconfigure_super() replaces SB_RDONLY with the value in fc->sb_flags,
and hfsplus_reconfigure() does not know about the corruption, so the
volume becomes writable. When the b-tree then needs a new node, the
allocator can hand out node 0 while the header node is still hashed, as
with the syzbot reproducer:

  hfsplus: new node 0 already hashed?
  WARNING: fs/hfsplus/bnode.c:642 at hfsplus_bnode_create+0xa8/0x2d0
   hfsplus_bmap_alloc+0x45d/0x4b0
   hfs_bnode_split+0x4e/0x4c0
   hfsplus_brec_insert+0x104/0x500
   hfsplus_create_cat+0x212/0x6b0
   hfsplus_mknod+0xea/0x1f0

Remember the corruption in a new HFSPLUS_SB_CORRUPTED flag and leave the
volume read-only in hfsplus_reconfigure() when it is set. Check it before
the force option, which only skips the checks for locked and journaled
volumes.

Claude (Anthropic) was used for the root cause analysis, the test images
and scripts, and drafting this changelog.

Fixes: 8ad2c6a36ac4 ("hfsplus: validate b-tree node 0 bitmap at mount time")
Reported-by: syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2bf21610eea63cb2ce93
Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
---
v2:
- rename HFSPLUS_SB_BAD_BTREE_MAP to HFSPLUS_SB_CORRUPTED and make the
  message in hfsplus_reconfigure() generic
- shorten the commit message and move the test details here

Tested in QEMU (x86_64) on for-next, with a volume of 301 files in which
only the node 0 bit of the catalog, extents or attributes map record was
cleared. Without the patch, "remount,rw" makes the volume writable. With
it, the volume stays read-only after "remount,rw", "remount,rw,force"
and a remount following "mount -o ro", the image is unchanged and all
files have the right checksums. The warning only showed up with the
damaged catalog map. An undamaged volume can still be remounted
read-write and back, and fsck.hfsplus reports it as OK.

for-next rejects the syzbot image at mount since d4821af67733 ("hfsplus:
reject special files larger than their allocation at mount"), so I ran
the syzbot reproducer with v1 ported to next-20261130: the warning showed
up in 3 of 3 runs without the change and in 0 of 5 with it. The trace
above is from those runs. Compared to v1, the code only differs in the
flag name, its comment and the message.

 fs/hfsplus/btree.c      | 1 +
 fs/hfsplus/hfsplus_fs.h | 1 +
 fs/hfsplus/super.c      | 4 ++++
 3 files changed, 6 insertions(+)

diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
index 0a9b32d5c5bf..3c6f185adc76 100644
--- a/fs/hfsplus/btree.c
+++ b/fs/hfsplus/btree.c
@@ -412,6 +412,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id)
 				sb->s_id, hfs_btree_name(id), id);
 		pr_warn("Run fsck.hfsplus to repair.\n");
 		sb->s_flags |= SB_RDONLY;
+		set_bit(HFSPLUS_SB_CORRUPTED, &HFSPLUS_SB(sb)->flags);
 	}
 
 	hfs_bnode_put(node);
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index dd8f7179431a..db9ea81f6f89 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -187,6 +187,7 @@ struct hfsplus_sb_info {
 #define HFSPLUS_SB_NOBARRIER	5
 #define HFSPLUS_SB_UID		6
 #define HFSPLUS_SB_GID		7
+#define HFSPLUS_SB_CORRUPTED	8	/* metadata corruption found at mount */
 
 static inline struct hfsplus_sb_info *HFSPLUS_SB(struct super_block *sb)
 {
diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
index 71ca14cef3c4..895b317f22cd 100644
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -566,6 +566,10 @@ static int hfsplus_reconfigure(struct fs_context *fc)
 		pr_warn("filesystem was not cleanly unmounted, running fsck.hfsplus is recommended.  leaving read-only.\n");
 		sb->s_flags |= SB_RDONLY;
 		fc->sb_flags |= SB_RDONLY;
+	} else if (test_bit(HFSPLUS_SB_CORRUPTED, &sbi->flags)) {
+		pr_warn("filesystem is corrupted, running fsck.hfsplus is recommended.  leaving read-only.\n");
+		sb->s_flags |= SB_RDONLY;
+		fc->sb_flags |= SB_RDONLY;
 	} else if (test_bit(HFSPLUS_SB_FORCE, &sbi->flags)) {
 		/* nothing */
 	} else if (vhdr->attributes &
-- 
2.43.0

