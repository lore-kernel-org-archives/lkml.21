Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247942;
	b=yXUYiO59A6j5BIvazj/WFZZ6kGjse/dahKALZQF3Jz+XPlY0HSQ0/3D2jPd7qMOwC2Xh
	 TARmRmpqEpwSI3b7XtyrtV08JNMwtl2Conu3x8K/sY92bageFvwYtzgObFCzqqr8ME/PN
	 O/rFmFXF/gS0QhMW7Waj2/l2rhXo9pMljHvzLYIGOhdfwcOS6uiW9AYZMg0+9Je2OTbHe
	 JT9p3Nxpj5hjJ9GTMkj2ehTf5kW3x83XDKkBNu6Up6ur1JPduLkazPUNTaJg2M5nAYm2H
	 Sh7it6IvI1y/8P4KddYh3d+m4JVd57uflopY6OESopTDW7Q2u0DolVJ4l5CY6A1nRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=;
	b=flkoaMpBpydkd/ee2ZhyikPbyVVBTUmcg6tPLqo8airYKGLtc46hiVGw0c7wlsDFkpJ4
	 q6j2jjJdYY2Y7ySGnD4tAeRMfs/zbOHQAG/LNHao/OVbeh5wpzBwwjFzSR7fvx2lQibGd
	 icBXMofp0JrM1IEwouenCwhkGPeu/5Bexy4fjdhBvrqFYcTBQjA03H9bL7W8cehKonRRj
	 FSOdN8DmP864SJ3cfvOPauHw5Rny5eSv49qkhyMfE/o9YPGC2tBwnudwxDvYILFD+e3/D
	 uQTlUx3XKMf1K1Ay90Z+TIZr8X0c4nhuTZURAArzqRVDUSfpPJH8JUQr20fn6dXul1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3CIQlbF;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FEE606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3CIQlbF
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so80100895ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247941; x=1796852741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=;
        b=m3CIQlbF6dFunD3NyjgG8zAP9aAEDxXPL8ZpUPEgr1VjuJIXgyQ2iWpODk8KoG9id/
         H3WY4FjjXT+f7btvZOyVu8sOj7nu950g0tzSaUnRuHp2QKOwnBU/SsJvsGJHm2MouclC
         9U00a3Ck3Em+Lmah5tGKlgYLO5RNjMc6z69LMs2D7r1CMg9loed7GCgK+paKTHluosHs
         YeQ+gSAQ6anQAyASMTASWAGjouY9bBBVGnHIIUIjjtZNc6E0C9y2uKz8egsV8/st+E1D
         BmN/Jy5THGn2C/Lj4iiwMB7CFgN409bRF5bV6Uc+66zilRUFg+R5cKGyrb/7xvpMqTV7
         jJIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247941; x=1796852741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=;
        b=Re41lmsBRET5uyg+SdxeXAULA5XN1MiVDUAlIHAGQQ74g1cVLxoVh75dlnHssCAlVf
         /0ibuEj10zeIfEgAkk2jL31xuyhF7qKAYiyaJhC7/Cq0occj7gdM4iji4YifAaJEEq9w
         IEgFDVaz0pxpa4WG3qfZ7JWqC54Cb/dx0/SPWWZschmqhZoIyjfS7xGyjsFA459x87kh
         TdDJIB4Jp1oZsMdhnvnshaXDWsVtyT/MEi1v4uqVQwbmHzu/CrPPqeXak3qn7/lSWwtW
         U9JT67kquQoiXx8l3S+/0gp6reqbDcHnonJzHXJJxbGdyWRk6BM8NZ35jiM1DH3m72sV
         j6Ig==
X-Gm-Message-State: APuU4Z/8F296iaADwNn8YhvjbqKBCkcEKf/A2HsDMSP9YPw7WI357ICF
	Mm8WxM8F8N8wyRGZ5ahCnbRZ+coewwSu5XKJqTDcOjfr9KoPtv//Tyn1YZfvDQ==
X-Gm-Gg: AZFdTZdsOktIDlSQU5Ddc13eWaHl8brMClXBcYPIyRspKg86Vvlh+VBzTW6TU6Drs2u
	BYYIRdjoBAkkWlHJ6HjQlMeZ2CDxDsP3AWFcZqXWn5ZjIpiNlLSYz3k5cLiEDyAwX3Wj6/psU+p
	puuhRXg5r2Z1zS32mR/CQa5qXKhTceqJ2dejx9fM5WvKhTqoHpRoiKSk39sYpOVnjCQ7abUlGRh
	p3EwpVRlSQWTkc349KeKaftsMZeCAHplrrHRPX1mjfRgYoV4xrLMvQfUQNqiRMBryFHfRvAaPSd
	AZXVlVJCQx8yO2wFsUcD9amqOjEAvRoU5BjozP5t0+6N12sYxyZnnN0oFrW7J3aMRyTUpHVjImz
	3O/4Q7y1Oafiuw+NM5zqlGLRuQtZZ7unigrN6IGi4jYrlXIkX8eSM13CZVb0mTX0ZZNq2uXZFWe
	jPrnePB6EdYrUd1/fF7yU0epbhalVEtp0IjRDDVhtGDgff4rrC7t1dzpB7lKKRulrsLDbRmcqME
	SxaU8Qsh3ZhXuqWsZ3mrHRZUJt9uvwekbD1VUptsP3p7VwUrzsh6WAYtviuYoVEKO78JiRLfq2S
	dazVMrezAXfb7lWVpy/sjxyA3W+dEJKH2tyGYU9ZLb1Z+sVKxqgcBtKsRyX/fPPZRl2WraoyDGK
	0qlLEcFRbR3x2dVWqS60om4cL3SwSYy0sS6q/MYFBjctn2Q==
X-Received: by 2002:a17:90b:3d4d:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b41c93e808mr36458283a91.31.1796247940894;
        Wed, 02 Dec 2026 13:45:40 -0800 (PST)
Received: from f2fs-test.c.googlers.com.com (193.67.125.34.bc.googleusercontent.com. [34.125.67.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm32252421a91.1.2026.12.02.13.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:45:40 -0800 (PST)
From: Daeho Jeong <daeho43@gmail.com>
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	kernel-team@android.com
Cc: Daeho Jeong <daehojeong@google.com>
Subject: [PATCH] f2fs: expose subpage_block feature via sysfs
Date: Wed,  2 Dec 2026 13:45:35 -0800
Message-ID: <20261202214535.972456-1-daeho43@gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

From: Daeho Jeong <daehojeong@google.com>

f2fs can mount a filesystem whose block size is smaller than the page
size, down to 4KB. A kernel without this support rejects such a
filesystem at mount time, and userspace has no way to tell the two
apart. A tool that formats a device needs to know it before picking the
block size, e.g. to choose between 4KB and 16KB blocks on a 16KB page
kernel.

Add /sys/fs/f2fs/features/subpage_block, so that userspace can check
whether the running kernel supports a block size smaller than the page
size.

Signed-off-by: Daeho Jeong <daehojeong@google.com>
---
 Documentation/ABI/testing/sysfs-fs-f2fs | 2 +-
 fs/f2fs/sysfs.c                         | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-fs-f2fs b/Documentation/ABI/testing/sysfs-fs-f2fs
index e7e968c6df92..33948ebc560c 100644
--- a/Documentation/ABI/testing/sysfs-fs-f2fs
+++ b/Documentation/ABI/testing/sysfs-fs-f2fs
@@ -271,7 +271,7 @@ Description:	Shows all enabled kernel features.
 		inode_crtime, lost_found, verity, sb_checksum,
 		casefold, readonly, compression, test_dummy_encryption_v2,
 		atomic_write, pin_file, encrypted_casefold, linear_lookup,
-		fserror, metadata_cache, resizable_tail.
+		fserror, metadata_cache, resizable_tail, subpage_block.
 
 What:		/sys/fs/f2fs/<disk>/inject_rate
 Date:		May 2016
diff --git a/fs/f2fs/sysfs.c b/fs/f2fs/sysfs.c
index 430356e500af..1325985e8df7 100644
--- a/fs/f2fs/sysfs.c
+++ b/fs/f2fs/sysfs.c
@@ -1428,6 +1428,7 @@ F2FS_FEATURE_RO_ATTR(packed_ssa);
 F2FS_FEATURE_RO_ATTR(fserror);
 F2FS_FEATURE_RO_ATTR(metadata_cache);
 F2FS_FEATURE_RO_ATTR(resizable_tail);
+F2FS_FEATURE_RO_ATTR(subpage_block);
 
 #define ATTR_LIST(name) (&f2fs_attr_##name.attr)
 static struct attribute *f2fs_attrs[] = {
@@ -1604,6 +1605,7 @@ static struct attribute *f2fs_feat_attrs[] = {
 	BASE_ATTR_LIST(fserror),
 	BASE_ATTR_LIST(metadata_cache),
 	BASE_ATTR_LIST(resizable_tail),
+	BASE_ATTR_LIST(subpage_block),
 	NULL,
 };
 ATTRIBUTE_GROUPS(f2fs_feat);
-- 
2.56.1.915.g69d5ec7298-goog

