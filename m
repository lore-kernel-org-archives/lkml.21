Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782206;
	b=HA/qZBAkv478igANTiH1ve5JF8cprfox9/fRwORwqNfBE8bKSzgb+tlURxZDJWrOZjez
	 xwyt2ov1QOecqGcIlB3Z+rlUL3calJS5jlPniUVSfT5M7oRyTS89pbxalxdFLeJ8a+Biu
	 FORkHDzsada8/qXXClxeDL6uraKuWLDYRUuJ75dVrhVFde+NSst/F/m9bCLTjlw8HCGdm
	 5iW7nCKbUaFfut8gPxLD+XmvZQdKEs2qfiZzD2NLc3smkctvCnXW3nj8JPgscZhioHBEt
	 HujrXA4JNDIddOfgiwaEAFFov6c5OYwG+0Sk1w8k1CiRPDySUNJ32DG7uzhW75QEzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
	b=wjFbUWMUTMOqfq4K6nJi0GTF43uvRglYGEsDIiI4T+DVwT2nmRRKUAK0HzRRhBe2YNDw
	 VKUdhs+OkDxf0r1XDK+d0JPejM3F0UDLjINpX5b15dJgtOxvZ2+R/748CNk3D9DnSSEFU
	 ADdxN8zyOAE46UbxAtOBlnt5vw/GhEwlVI1ZP1TiJfhHUdKzhcik9A3kuL0FkqYR96R1a
	 0o7U70HvkfRphCY9evALA3NrdjmGQJdbd+QuAlj8vicTIRZtLWio9vPNhReC2lWziaeRG
	 KZJxz8FF0W2ve63ckqy73NvwzmTDaSptZG0bObLI7KnTQUoscU2ufloEKuN3RZqLxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hng9KLQj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D33606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hng9KLQj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd7870927so259367b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782205; x=1797387005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
        b=hng9KLQjCfEW68BowrRHb04V9EJwknEmtO9rHxL7zgCrPYGJOhvbtC3EHNrYIE7xP0
         s7HO2UNgZYmOWyECjeGNfDFwiHv6JUyxLUWY3aCVVUq7LQtR/HevjbjpNGtBe0G3NsFG
         D/eFjK/w+Sjtb836HdD+dUMiMYAFg4tGPeQkenmtTmB+DsKrW0SzmQs2X61fJszos59L
         DeFEVdjtHT1ZZxazhTxXJSjuKGl3pRjB9fxbb4l2nobAjYI0kx0JOrL3P1zHPq1zjX68
         jDF8y7NtLNgLH/zzSSf+fa3bBU+Y8yAc8QXLfBO7qUPD/vQzX97SkpC2GMze97S706CI
         QNIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782205; x=1797387005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
        b=GUPbf+E5I/hHiJR9JbEuEmVULiMjvg508XQm6SZZVVwhADSIpn2gvBmgLgRcUIFc6v
         cSW3NW7la470bSiRY7C2Je18vUauUiZxAIxKTlm8l3g6IlyXTOE7n93MrMfCQjZpW9Uy
         lgWs0DR25F9CXDd6LfurOBxxi3B7H1AMSn2yBb1t/euYpp5P0uX3rc5/JmV4gSU0VFJq
         gAt4A/iC3XBjx3zb/yGgQ7LZodTZvJt8KYrXUdBnGbd8bGfAT2O9TlQC8bEZ7/9jiWFH
         nJyg2f4tuFEdlvh51A4nRAgr4vDu1npTZkmW5CIKfeBcOMVPBRoSxBl9cFUkMISxwh/S
         vsxA==
X-Forwarded-Encrypted: i=1; AL+hErGZvn5Va+qyBaa/RMT5CZvFrLUnpUAlWWc8ZwRezERnDEGHnjnJlw+y4xhQrWigT3cVQt8ZnguiVO8CNXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG72A2NKBzp2nlOvKmOhLfeVXBEUH5xO8nEVlfU4lIQG10tZFg3
	uhbUH6mEjjSxKol3hZLT/1VJ7SvsvW67yQE+nY5Hhi5xjFJxX7NfYhBi
X-Gm-Gg: AZFdTZe8oJvntXP0OBVqs5oXkplBbX52YXY+mYNPRFAAsNYpZTrw4CXe9BE3a7dpjae
	WsZg+ZsHDkvos55ltRT7dgWC3K+ssVSulbF1i8UOKGkLw5nmjQKfSls0y5grtgRPvkPzgHyaN90
	wAZz0a86Uh7oE0ZJPvif56UC6Wl9xnUYJJkm7vntZ61RjENMTxGPk1zURV+rnji2L0ukH6fLBEy
	MQdIIWg6jSEzZMdLFGY9gGgSVFWMTyjhoyhTBCyZSF1lag4NvpHcSxixM+iGZLH+xK8PVg9VFUz
	ZEOoJWBq2N1Z1aIqMrqUQ6jmrzjF9iKlwrTCebU2mOwCVsWQ7rYffC5ZN/U9ox/RKdJX2VFcY+J
	CgpFFS697hnojCgSpnAXdqcrKitKcnX1mnh0XxsFC6ocuhmSkJsi4EtRjdKdQGheBFBl53h89lK
	yJcAnK+CqA5SbiJuUomSNBAZK6CYQfpjN7NskdTvxzf67COWFco+1rOtT4NLCWbACVxKSJ0DS7a
	Ordy+kibfMbPsWaQkmI12rtVZgAApK/k+1gHvJdyMwBiZLdfpobs5gman3S74upkfR7F1WjsaWU
	Oeq1GeVOp2UQasL1bG5ksfo8k3gTi/i9v5IxWykcAF4Vpg==
X-Received: by 2002:a17:90a:dfc8:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b86f3cc614mr1585484a91.16.1796782205106;
        Tue, 08 Dec 2026 18:10:05 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fea19d4bsm656760b3a.17.2026.12.08.18.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:10:04 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	Guikun Yang <yangguikun19@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery
Date: Wed,  9 Dec 2026 10:09:59 +0800
Message-ID: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

When roll-forward recovery puts back the name of an fsynced inode,
recover_dentry() looks the name up in the parent directory and, if
another inode has it, loads that inode to unlink it.  If that inode
fails to load, for example because its NAT entry is missing on a
corrupted image, the WARN_ON(1) fires at mount, which panics a machine
booted with panic_on_warn.  The error is already returned and recovery
fails.

To reproduce, create a file, sync, remove it, create and fsync another
file with the same name, crash, and clear the block address of the old
inode in the NAT journal of the checkpoint pack.  The next mount gives:

  WARNING: fs/f2fs/recovery.c:231 at f2fs_recover_fsync_data

Print a warning instead.

Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_BB8EEFED1178A776D3B5A8151FED28F55407@qq.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested on f2fs/dev-test c1253b638859 with CONFIG_F2FS_CHECK_FS and
KASAN.
With the block address of the old inode (ino 4) cleared in the NAT
journal:

  unfixed  WARNING at recovery.c:231, recovery fails with -EEXIST
  fixed    "recover_dentry: name of ino 5 is taken by ino 4, which fails
           to load, err = -2", recovery fails with -EEXIST

In both cases the mount is then retried without roll-forward and
succeeds.  f2fs_fill_super() already sets SBI_NEED_FSCK when recovery
fails, so the patch does not set it.  The unmodified image recovers the
same way with and without the patch.

 fs/f2fs/recovery.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/recovery.c b/fs/f2fs/recovery.c
index 5205d8f29aa7..122bce473aae 100644
--- a/fs/f2fs/recovery.c
+++ b/fs/f2fs/recovery.c
@@ -228,8 +228,10 @@ static int recover_dentry(struct inode *inode, struct f2fs_cached_block *entry,
 	if (de) {
 		einode = f2fs_iget_retry(inode->i_sb, le32_to_cpu(de->ino));
 		if (IS_ERR(einode)) {
-			WARN_ON(1);
 			err = PTR_ERR(einode);
+			f2fs_warn(F2FS_I_SB(inode),
+				  "%s: name of ino %llu is taken by ino %u, which fails to load, err = %d",
+				  __func__, inode->i_ino, le32_to_cpu(de->ino), err);
 			if (err == -ENOENT)
 				err = -EEXIST;
 			goto out_put;

base-commit: c1253b6388597d9e1ce05c284cd91e932f571af6
-- 
2.43.0

