Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480640;
	b=DRQTJ6AHSQPo89wQYGd8ABKHZWs+rL6r3wcpIWSNM+qOdDyVw7WHzs0EYfypavAHG1jV
	 q15RRUJ/nK9BaQa43lPcSk44sy7AaTMpZPlTFZPu3Gon7/RhdpvDD2PoVXjonK2FLqABK
	 HSLVEWreQYW4YGpdxnonV4oibmzYsWSXHF4M3Vn2SdAbel79wvaUXZRN3WpcVZCLtdDlB
	 8DbE5Lq5qTh079S5/3CiEkjL0TY9hNZyoP9SqHfdpFlX4vwlkMX2HZVqZCUr852vcPSl8
	 3bQNbf13U7X+FLKFlvrJvJNK9nAG9yudAu7kEnpMQZ6cZMqhVwfgE7g2gdrkp1Q2jRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
	b=kvEhAM7QvlP+AcQz2dAxRYRbNMfSJLj6Y0qOSfc1PxlT1ulKiEwpJwT1giEIQuziH6Vh
	 oHu1kPUlYcWCZc76fJoZ4Vx7Say80kvHlUVvTVMo35aaKVIrTytN1cLWrLyyb6wShvJc9
	 yK4wGIqexHCjwopNmDx80vRbaggErS1EyBXA62xXY38uYN+B4MIogiFMMvvVOhNL1vlq3
	 EVPea3J04FOU3BBP+IsbhSAiRr+TVcPdI5M8+ATD34PMFP70deyJotWM4klZMtnERlrkz
	 POY0ojuVZn460PphTUjJYpNc//FHTb5CNtbEvfuxExdDQhf4Wr/lMFlsjIae60aYjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqS8b3Am;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02256606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02256606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqS8b3Am
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso289588b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480638; x=1797085438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=qqS8b3Am3iq7VMSJjAmJRvHlTj+7N7v7pbcJtuU1GeSo2qCp1ITDkc6t1jz0jfAmGK
         OxfpdqQXoWf/HwOHfnWgxjUvWCpr7pfNGK1jrECnr6pFa6+921a8zYzmqBrbynlr7hcM
         zeCo4XMQCEZ9JRWSCKfBgKhqcyL1Nfp/2P3L3vIPNwt7pWxA81X+7RfUcoURIULbFEMI
         6EIxWhkntNRKYEuiddI5iSmUamaT7svqWtY6FNuW6AjKcmQ082Cb2HmEtB6LpxX59HlJ
         YPLPRymnuETQtlUIiocjKWUD7K8953tkGHtdWjk4D+yISjW9qzPikmOXcEW1NjaXvjKx
         5PgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480638; x=1797085438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=q3Zvi44scv4f96xjEfiNvfJ4K66WDFwsp043IPyN8hGaRtWFgcKXf6Vo7HIRaPo/HU
         WesVTHm/acIiLekPoK5bsCnOLBLW4lfNeGsuT1BfbrGnk2VxQ+s6SGC2pioW4PgO24ad
         GaPVyztgu4pBcGVIQCYVtoGAjiYIhA8VzPHaassc/AS+geeF3Mxk9k8msn1ctvOgCzjy
         Tsg0k4NEvsDMSiZPW3fEXb2NQBam/oKZx1h1dnSg+XS11hvzcVzrkLUs1yHP9gX/wpoT
         osRYlW+O4zhaRAsC2/Pk9YUhrBFCjlr8dwzsN3ffJWteFVVMoOC+mxhN9qAgcLOt5AQI
         /qfQ==
X-Forwarded-Encrypted: i=1; AL+hErEZV9y+0fQxDx6+8TOGaIFNh6E45RnxCUYDXOPqlHWRZOZ4YshY0kvKH6heciuqspxXYQpJAL8vdQ5pI18=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+am3qKBDAEEeaqs23HHWvdiz2ujwXVebKAwiW1UQJPJoiaY0M
	skDKjRwkzBOnnwUtHJKIxI/G/bHhE+USxIy1eZF4uC+QqMFV6LkVkeF2fbaHig==
X-Gm-Gg: AZFdTZdD/mKEypltc6KZGWSRk+8Vj1mceDSAeUOCRBF+tSobp28I63JU89RksQXXTsj
	8Z8QO0SBU031n0+Xqk96VlxKbxd//mTBFkOuw6e0eFUAKMjdyL9TrYX62sCoLtM/N7+pFen6EVY
	pjV4Tpew7QJCulPNaCfbta/k7V4mwAnu4NumfntWSlD8bWnylKPUPEJQr8NncSrm29mZzKblAMQ
	zL011/kUNvQDwdxAu9QrDx+oQ10q35ENJspHQoVaS/7YE993FXVv5z1g4iLNax1rFfFBOIKfCm6
	GDJdEhnINgkbovrs5ban+NRyXVghB/0ckQuGVUr6zzZ3U6I7fwTj1h1/a1pUeZAcVhl7FAa7eUF
	KX+jW0wYJEXEX8FSWHUShgVeSYM0/9JvtYEHfppprU06amcUHrwmIXdnwob/utObwHH0ZwEkrEg
	cqQskqDRX6q2d9i6L8YrpbpGzTrO106kpi90XEPqG2BfpGAmkK5sKBFNMrcrzhDko7GASOpFmEQ
	u0LCTZzljnqtcQ7BKIn6GOacSc2gjcdBqf56xz26D5jVgrwRSnd5ozuUxFFpb87iJZmZz1qo+a9
	6xNeDrYFUua3+tbyjD1xSWJS9DOZhVFv9H8B8Iu2ApU=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr4943076a91.15.1796480638283;
        Sat, 05 Dec 2026 06:23:58 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm2069600a91.2.2026.12.05.06.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:23:57 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	ocfs2-devel@lists.linux.dev
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: release system inodes when loading system_dir fails
Date: Sat,  5 Dec 2026 22:23:47 +0800
Message-ID: <20261205142347.3563105-1-r772577952@gmail.com>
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

During mount, ocfs2_initialize_super() loads the root directory, system
directory, and global system inodes via ocfs2_init_global_system_inodes().
Since commit a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job
before return error"), it assumes none stay loaded if that helper fails,
jumping to out_dlm_out past ocfs2_release_system_inodes():

	status = ocfs2_init_global_system_inodes(osb);
	if (status < 0) {
		mlog_errno(status);
		goto out_dlm_out;
	}

In ocfs2_init_global_system_inodes(), ocfs2_iget() first loads the root
inode at s_root_blkno, hashes it in the VFS inode cache under (sb, i_ino),
and saves it in osb->root_inode.  If ocfs2_iget() then fails on a corrupt
or unreadable s_system_dir_blkno block, the function jumps to bail without
calling ocfs2_release_system_inodes(), never passing root_inode to iput().

Because the mount fails before sb->s_root is set, generic_shutdown_super()
skips its sb->s_root teardown and busy-inode poisoning, freeing sb while
osb->root_inode stays hashed.  When a later mount reuses that super_block
address, iget_locked() on the same inode number returns the stale OCFS2
inode attached to the new filesystem's superblock.

VFS operations on that file then run OCFS2 callbacks against the new
filesystem's s_fs_info, corrupting foreign superblock memory or crashing
the kernel (for example, openat() hits spinlock bad magic and an oops in
ocfs2_permission() when locking osb->osb_lock).  Triggering this requires
CAP_SYS_ADMIN to mount a corrupted OCFS2 volume and a second filesystem.

Call ocfs2_release_system_inodes() when loading s_system_dir_blkno fails
in ocfs2_init_global_system_inodes(), matching the cleanup in the global
system inode loop below so failed calls leave no system inodes behind.

Fixes: a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job before return error")
Closes: https://lore.kernel.org/lkml/CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/ocfs2/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index d2021405d408..1a8ff5d0f560 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct ocfs2_super *osb)
 
 	new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
 	if (IS_ERR(new)) {
+		ocfs2_release_system_inodes(osb);
 		status = PTR_ERR(new);
 		mlog_errno(status);
 		goto bail;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

