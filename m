Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319107;
	b=NJZYF+49MahKSfcZ5EdQ7IbcOYLlPGNkADacYPcLPaT1TXUMVGPgMGqNWz7mDJXMA2Kc
	 aV6LoXyqSluiNIYXOxjTWU5dgMT4licozepeyTQfqGh7x+hUdO4w6W2nPl9EA2rDXRQCX
	 6rqUTSN9eW6wbkWQkiCmxwwj7nt92LqIGxZWZrBjCEGRhsAUTmkOKTzqOph4cCmsfh1QB
	 SNOeUR8VFsVxl1nESNPubXCHteS/xzxB2MqOT9BkRvDfxZAowXWbYtRCTUtkKe1N/Upy+
	 m9dvQTp9oXV6AKFTi3L00vkUubNiEkfyutdOdZhbm3+IMuyMMdOnjtlWmdbUqiE4G5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
	b=OlBMYbao/5ZhoTdgVQ8ZEvjrKpcvkj1nbAMVVvApottV7ImJFA7SPVmbH03J7dVfitSR
	 QrM8XzWDuKNjKi4yYwFjhni0GTLS6oDA9eLheGK43Nzg7y5VMWNK1Q4Rx3uXufz2/hxm7
	 CFb/HDYRxEjRchMnv+0FVM/6hlymICRMeWyoJpMi4RBQ3VDW5+PJcp6bwDkEfCAM6FNQJ
	 WizuTepEWzCEACOjFrm0NupM22Uv50Bvqv8qf3fich5UK3zz5u18kSF26e0vqclZuq6F0
	 IpkHBtqvF8H4tLPVof6jWYbAmxK3rfSYSpVtrzspvVB1S1wb1wSE2zWsbmv5GoKBYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k06Mpq7H;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310C8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k06Mpq7H
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-585faccec3dso2453269b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319106; x=1798923906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
        b=k06Mpq7HsPgxPTU7hVfrrKPWm4ujXdiJWq650oXiEYcw1t24VDAdQTXYgwdyGeDvM4
         Jkogn6W00lAWe93oZtQLPddRrT7DbILOgt3N5JnEPps75EwJ5uDxt7eaZwHpFb6uZQUe
         gtTxuQ8XjFQAnQffbvM9opajdMldxzV1Vd18uhJS1uHkAupQLbSjZqCFUzEXKdfcPHuV
         Iy/0ywYPBppseH720Pk0i4v2+riHr7Fy+HEMmvxYGMzMNEHQzavRXlM+b7mXI+P0ojGf
         O1QZ4UrjhuSofu+9ZMkcJ8Aw+1ujjMKAj5a1xI83vA3McIRrp9qlgzd7crQQp6cJus4l
         V4Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319106; x=1798923906;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
        b=yxAMppvKSzl0+aPi01yVL9TLHxQEXnyCxt/FXVaQsQ9owuKsoteq6j+0bXKwlgxa8K
         M/w+VHbof3pICWmM347aVcz/gdXXQzoqlgJY4j16zDnFQwpp2GNpE3p62GK0vflqKMqx
         nY8uLaoucoUO8/H0RLVUNopsF1evwqEN9KT5WHr75DT5uCgukvTw7SKu0K80t05pr5w0
         VDFi/W5INWSzUaVkmFadG5q2E2yxGlv8IJOE4dBEZNVSoenNIP4XF0wTmR7AqlFt2GpT
         qgJicoUphkCRjBzqrouon1wZfICUAOjCS1s9XHrWJDFgRB6r7q3AfoMJ4+nqlpWrgzmZ
         Xj8g==
X-Forwarded-Encrypted: i=1; AL+hErFRsxFlfcvXntHtUTvl9c4cAo/T1TAb3hDnF5FjwJJ5eNeW0jSDsitV97iNe/POUgoH88kVu0h4HbSYH/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwLYvaS1KADvdw8oKPxQbVUsMkVeCK7+q6lmdmzAodDXVKSnzZ
	KpShEphVXOsSQ5Vht2WFU5+0CPZz4nK+p1+PeoIUdkIdfXzGK0O+mt8G
X-Gm-Gg: AZFdTZe8kDvTWIM5oxmhH/337MJnF7qFb7JZ1t6xvEICnOKJzgonUQbfU2bw9tbSeAg
	fG2G1QYkQjDP9EvXWVnKkrk+esUXcBp1UXIqWwvU17Iyin40WWGIi9RKLeXk+cXXve06YR+F5B9
	0O+m8IvimBdawl3TjAJQI4vF+PS0nR8qQnRSCzsgNA72AFWcSpNqbyQ/6aCAd9PKYi/S0IIFwzm
	HACCUczxUZ1whaJUzj3c/fochKbIlR9KLQtytZjoe/+tvksOOOeHD3LUVsQj1opRY5XIwfyPr3K
	n1U4DtLMaSGb5q5PsVECuuaE9gP9XpVpCFA+J2mexa325tzDwjk6FXDMcF+KmmvhNXnh5Ixc+ZW
	gtyWmUTrer7BuwI4tuN0FqsAN8eAjJrgMTZkxNClhfelW/ue6mT2Nem2M5rjcNKiHFWR/VI9/RL
	beErh2RIJQyx0wNLzZBY/CcsagQ6PvOpKZFSvVlh29VGrYWBCwBokUpw1xQ/2dqIJEXruOj0ja0
	L3vIx2wvHSb7HWhGvG3Yeqpp9np1SiHN5lllf6JatMNW/MVVjJAPNEWiGPPc+ukt1vFlzwapdux
	u6qs8mlQT98x+FqsBjchaGJxA173KUxe1AW/0ykt7rDFWenKrLV2j+c1inyqomZKty9VApUqvqu
	Vs0htVz00FJQIDM0bbm3Fm0w+myy0Bp5QLgWkmmRFHCAi5NPiT8g=
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id 5614622812f47-5899cabccb5mr11681843b6e.36.1798319106122;
        Sat, 26 Dec 2026 13:05:06 -0800 (PST)
Received: from 192.168.1.16 ([2806:230:403e:cd92:7c58:aa46:edba:e])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm15927019b6e.5.2026.12.26.13.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:05:05 -0800 (PST)
From: Cole Zill <coleazill@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cole Zill <coleazill@gmail.com>,
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Subject: [PATCH] nilfs2: fix link count warning in nilfs_rename()
Date: Sat, 26 Dec 2026 15:05:02 -0600
Message-ID: <20261226210502.37797-1-coleazill@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When nilfs_rename() overwrites an existing empty directory, it calls
drop_nlink(new_inode) twice without checking new_inode->i_nlink. On a
corrupted filesystem image where an empty directory inode has a link
count less than 2, the second drop_nlink() triggers
WARN_ON(inode->i_nlink == 0) and underflows i_nlink.

Follow the same pattern as nilfs_rmdir(): warn with nilfs_warn() when
new_inode->i_nlink != 2 and use clear_nlink(new_inode) instead of
calling drop_nlink(new_inode) twice, keeping a single drop_nlink()
for non-directory targets.

Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
Fixes: d25006523d0b ("nilfs2: pathname operations")
Signed-off-by: Cole Zill <coleazill@gmail.com>
---
 fs/nilfs2/namei.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533..2aa850e60c 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -419,9 +419,16 @@ static int nilfs_rename(const struct mnt_idmap *idmap,
 			goto out_dir;
 		nilfs_mark_inode_dirty(new_dir);
 		inode_set_ctime_current(new_inode);
-		if (old_is_dir)
+		if (old_is_dir) {
+			if (unlikely(new_inode->i_nlink != 2))
+				nilfs_warn(new_dir->i_sb,
+					   "inconsistent empty directory link count %u (ino=%llu)",
+					   new_inode->i_nlink,
+					   (unsigned long long)new_inode->i_ino);
+			clear_nlink(new_inode);
+		} else {
 			drop_nlink(new_inode);
-		drop_nlink(new_inode);
+		}
 		nilfs_mark_inode_dirty(new_inode);
 	} else {
 		err = nilfs_add_link(new_dentry, old_inode);
-- 
2.54.0 (Apple Git-157)

