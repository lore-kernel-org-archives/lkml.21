Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570609;
	b=IQSLlkqx43xkOXSaElscrCc8cLVE+ZdDkSh+pGKV6KNnyp7f8dZbmMkg+f748aQzDgyS
	 5JQwLvELtVRC62CfSCljHCWrJropbYNnYFIiZ1mP3Zk1OpqpjLWvb/vhP9A372kanqrEJ
	 TjHUSL2iCiwWvPDqUVel4xAdPxjrzgmshbrMZtq6w40u2G3J4g3OCN5dpVgfBt9P83OT7
	 s6Ns9sXD9ddFikWyV8K8oa4JATKVj0ICm7xrcRfEu9/Cnl3iz68FTPdCX8hNr2jY/RNN0
	 wgrYyBztk5xjxakRB01E5HPpIEHgcS90cte/Mj8YHs9MTK2PfuXdXGKBRas3b5NfGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
	b=JQdLQHrlQQpbhCfNMwFwJ0VagI/CS2WkBdgSAd2mm14eftzYFbWIbjpgvw0Q8bwpZVnl
	 zKWvMeslDxWXnhdsng3ywlhe/aVc4m44Ym2U/lnhHBiQx5+IuEUE4wF/H079NASd88Qpj
	 T3uSCpGWLYxZQHHPHoyY747jBURmfmht4iW6tNm9vzLoyGeVaAagAbPgxP9LTuICR/Y8n
	 nZYR6DMh9aAyIAtytbHWUPHZjTc1E3T9WzOGeXj8X2BfMNpR9IUJVc2Y4BQhBEEgiyJO5
	 JrSstKVRwcoriYEdMxsuq1JyKODFZPTJBUsYKbnd8tfdhWfCs4OwlcGDyOZO6GHW8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgCsDPpk;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F529606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F529606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgCsDPpk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so45319685e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570608; x=1799175408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
        b=xgCsDPpkIRAKymKbWqsrsKxtT46RNLfyglE9J8zIzChCaBMfJlcRnoCpJ61WmRLL7H
         qpmGdZ/aKM0RdAmaWBGnQz1NW/gPjucv05eihq3/tSIWhjpmqBDgetlH5VLMKcq3St0m
         E6oyhQXgcCyWx3Vz99ymQYvczoa8CBi1fa3q9jhnrnep/YFNEEUORcDg+H9xVGWug95T
         8zydrNv5hEDdpiDCVQpYuaqD2s3RGPysWlwf94aUenPTfza6Bden8pt7lreGj2j2msjs
         fTKYmO8P/L3QLfttRRJJORy6uOjx0ZLmZWfaueOfB3lg6gtXa+pnjYxhiJoWfMk3uj5O
         xyGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570608; x=1799175408;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
        b=v9KA8VG9mdF76/4ZAex8iDNU5j4zUKxtklOSr59t4lC/jW8tn+ULx0RLXhIVxi3EBM
         fZFgiduqoxL/emEllwbjTyvYpE8+oqKxQunOQhxZc4O/xHom+cZFtIbqlZtjjfnaClwx
         q7q6RFc2IY7fe/D/IVn1CGvEqIE67v3AgQYBJyz2IOEkyIIj0cPrhP80olEdQg819eAE
         3fjIflVXgg1GwdNB0jRrmz8KMvgaqf7iJnU3l4sCkJw9Xoxb8SFcQJ8gtticytGi0TYd
         wIB9UPXHrsA95daF3ictjnfblRxX9lFmPoPyyyrElAhiTidzLyUUrQCvgQzaVTr+kEp9
         J8cA==
X-Forwarded-Encrypted: i=1; AL+hErGKD+VMnep2mjfjEDnAzgeJ0LV/r7eZK3qCb6zBq3HD34X/xpqfeeykLuRIrxfxdOSXyMh/W6Uzubn0aIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHehff8vfH7ZGIGEizTKn27ag+RpYhHgsTnMSe/U76B+cj8PmK6
	UMoIgQzuBUh3pATCl11p1SPge/iXvVb/Kb8n7YMjPdhx7HhTUtkSHFEA
X-Gm-Gg: AZFdTZehW0j9CG/Ze1plhsH5hvR9381ZFpP326HgUDkF3VxqQYRuMTbe1BxvQ3KpEuA
	kksJ6Kxl26YIUB8l8ENdYboQ+uLWVqvv6qKS44ElSaKa5w9tp75Jj8E0Ik4KrkvE76c/pFF1mF0
	rqgC6R7zM4yKNoXMvtmst6Y+et+8mnFsIKWDPBRTp9Imc0b03vyzGBajCrCiZxm3ufZdL2J7W5L
	BlnOpsMU0d+KD82q19eJdEuIZTxl/p+CjB3tkvnJXyW0Ro5D9iS7LOLifZwEJuZegjzYkY1QCn4
	C30Xzi7/8ktO0pJug1x/dITERDP5O/0IETYA5GVdTnBmaqOU1wMqy/PCZUHnZ9uNvYmJ3m6slRD
	thrdabS2MQHr2dzX8fhFeiptKFH6uZE1uNFZXHinkPKfbX/LnH5KIUzxyAy2q6+A1Ff4oPV82mh
	R2r2USUcQE1Q9FdV0F5+fDYy0HAogcMoAtZ7W2A5IN/H2eKcd//ibcAYND1Qf8mSkIf2sqFTICj
	Gpmk2mgDPcjULBqw6rSpAXXS5fGCxyiRdWd4CpsFHOzXVhrh77eZznGFjAYZMwFokpKcVo5G0Lm
	KkXPu8PT/uxLoSHmlhuOLhbggJ3ZmO3bOisWb6iD+nBODZS6MVmMwVFrwvxRwp4FDZTon2s9/ax
	G1cuN5LniJ4V+VJTBiupt9BuFMGFgmHEiRQ==
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr350592195e9.35.1798570607680;
        Tue, 29 Dec 2026 10:56:47 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:47 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] fs/ntfs3: fix nocase and 8.3 name lookup, delete and rename
Date: Tue, 29 Dec 2026 21:56:38 +0300
Message-ID: <20261229185643.78326-1-eyupcanakman@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the nocase option, ntfs3 cannot open a file under another case until
the inode is cached, which was reported in September [1]. While testing a
fix I found that deleting and renaming have the same problem, and that a
directory with both Foo.TXT and foo.txt can lose a file or be left with a
broken entry. Patch 1 fixes that last case and has to come first.

Patches 4 and 5 fix older bugs with 8.3 names, with or without nocase.
Files cannot be opened by their 8.3 name until the inode is cached, and
removing a name can take a hard link in another directory for its pair.

The series also applies on top of "fs/ntfs3: fix the names, file handles
and permissions of streams" v2 from Showta Ishizaki [2], and my tests pass
there too.

I tested on mainline ec4bfec84a86 in an arm64 VM with KASAN and lockdep.
The scripts remount the volume after removing and renaming, and check
names, link counts and contents. Apart from the first two cases below, no
file was lost and the volume stayed clean. x86 and xfstests were not run.

Not fixed here:

- The dentry cache treats Foo.TXT and foo.txt as one name on nocase. After
  "stat Foo.TXT", "rm foo.txt" still removes Foo.TXT.
- After "rm" of a long name, a cached 8.3 name still leads to the deleted
  file, and what is written to it is lost. I have a patch for this, but it
  conflicts with [2], so I will send it after that series.
- After "rm foo.txt" next to an existing Foo.TXT, foo.txt can be created
  again. It failed with EEXIST before patch 1.
- If "rm" of a file with an 8.3 name fails halfway, for example on a
  damaged index, the name can come back with the POSIX type and in the
  case that was typed. The wrong type is older, the wrong case is new with
  patches 3 and 4. Patch 4 of [2] fixes both, so I left it out here.

AI assistance: Claude Code (Claude Opus 5.6) wrote the patches, the tests
and this text. I reviewed them.

[1] https://lore.kernel.org/r/b-QfpgeIM7Dlb6u4_o6qJhNO7ulaAq_u3NdHYuIPiRICddaT6UipUPJOH7p1W9o4OQStfgJzX2sn3uQYdkygel1cEM5QlXo4TnCdSbsEgsc=@proton.me
[2] https://lore.kernel.org/r/20261229-ntfs3-stream-names-v2-0@snowrabbit.org

Eyüp Can Akman (5):
  fs/ntfs3: prefer the exact name on a nocase mount
  fs/ntfs3: honour nocase when reading an inode by name
  fs/ntfs3: honour nocase when removing a name
  fs/ntfs3: find uncached files by their 8.3 name
  fs/ntfs3: look for the paired name in the same directory

 fs/ntfs3/dir.c     |  6 +++++-
 fs/ntfs3/frecord.c | 24 +++++++++++++++++++-----
 fs/ntfs3/index.c   |  6 +++---
 fs/ntfs3/inode.c   | 11 +++++++----
 fs/ntfs3/ntfs_fs.h |  6 ++++++
 fs/ntfs3/super.c   |  2 +-
 6 files changed, 41 insertions(+), 14 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.47.3

