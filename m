Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773298;
	b=OJ81IC31fbTqigmwPtuTl2jatJqTJDcyhi/17ZBxfJExKZAx8AEchuX3PDqVWCZie86v
	 4kDMKTkqIPJFT0vBLRY9+xsx2AcTpoz4cvpLfOaGnCumZWVsG1tXLkeRuaRIfPJ3H/X0m
	 npB0iXB716of2VVujOc1EyPcVNVkpL+nF7vaE9QNhgmpnjzp/QEYuwzOOWQlEB0/L0Tpd
	 +iLm+yPPVur2jaV0wlExXAkaBw68PPGhCfO4xntrilIWGGU+5TR5ryX5H6syNLqFUVSbk
	 bjVf1DQiiUvgDmiPjpw4PqHV9BEib2ffcS33IL5M2j1weegkKSHXR92oz9xlvqWXKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
	b=0M78V89v3Fq6Pqu7/7Bb6qi9bLdlI+l4fuNb52eOnEH7VvVzRP9WIhMS+UONTtATtv9o
	 Q6ra1GPg5NhprZ2mTSAoPvcGosUI5RzrQJUf7G9GIv2TdnjA+ORh24fv5NyHtctZQZ98i
	 KR3tRN26Qkhelx8lydZVe+EA2+cYel6uf8PDiS8DxDuJtrcR+mk83EcxHuH+BYfEXABOZ
	 nckyOYmDUMQTS4rHGevAz5NlTUkpp7hGA6mMNqJggxp3fGt/t73vab8syzeROlDBNcOJz
	 0x5nWmcKP+dcHuuNilxSmdcHnDS3nooeQnRHEoVavE1GYdimiVBn7pI70nttZio5ehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFSrphYa;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10478606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10478606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFSrphYa
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5298ef30cso30532545ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773297; x=1798378097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
        b=DFSrphYag2Vii//1dANUEu6I5hbxfzKQLPvS6EAAaXdZbKFtQq0xhQO/cLaA11sbyc
         /sdp7wUsQWqtqfC2XXfa9jDflsq1AN7Mbg6KfqlBS9qOAPp2lnvpl9D2dvJ0O/D7njKq
         LDk/6ihK13QpWrox5KWzL56Lta0bMRCxE/9Emxfhl/s3wse7wKvu5P0ZLhHByZwYvrlX
         W837wgGTSL8EUFVZrT09afrJlXteyPovwU+it9uRTldYABLXrSWVRiqslt/anljNN433
         T2MJqDsXqhl1ZmjogwlwlYEfo1oj6juxN9eMjfYfTx7nT1Rv5rYPixBxgDcCqw89Nvx0
         I3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773297; x=1798378097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
        b=NDOx6GGDXyj3ZR3Ti80r7wB4m3J1HBkPGbik3L/QJ3NCzj0euPhQ2MwhCnoz7cMqEa
         kGvh+XF4nj85dEJnupdUXgl1v+by4UpBb8IhYjUm3HzfeOrSeKnEFLKCAEu1tqFCjuId
         jLKUh6vtY4YxpwIUHseZc2KJv5j8pO3vzP7C+t3a10ml1GFfbY7jwlJ3O3azbn85Dq9x
         PfgVI2kvrh3f//MXdduNenkT6heSxtqMS6oWmmhTx7A2Iw/jxipUiysQAJou8yQTG7yY
         Ypp4m14wgHJEop4bvP/OPKpHidAWeWjnw2N5RWXVjJ1D9hhXoGF4vdicxkCbA3hO62rH
         v3qQ==
X-Gm-Message-State: AB4q+uGIKjWbmq1R08fauimbyjXvQTzIr/Cdb9v7122aedRs1YFXJlrK
	9XWRFyCy9KP4tgMAe9ZTGFmfkcdY90OyKd08s0xFUNe8esoTVepZfk0C
X-Gm-Gg: AZFdTZf2t02i5El08Hh3Dx48EXzhYM9PkzA1IAQq2CPVKkHta+ja0Wo+l5q1YuQ2CnC
	zGZ5Pbm9u0rV4Ncft6reWqbBeyoMJU9nxqekrSG2oIWxRVrSlbMCKcKph3xxDsRxW4p+euArG4c
	Chnv1sXzySoUnbcvwBep+8rOdMHXZHp5kHCskWQqUe2a7mZwlrWBnrwnOVJiSv+bb5lUK9kpplz
	wDf0XcV5ZyeW9fgLK5B89att6yqdwwONmqwJxqqfiVGvMJPotZ9eGb0tjJx1a4dzR0O5DM0aH+Z
	XjbjX+AkkpVpcrRMZNma1ZA6cHzfRZphUHV8pX0Gh+hn0aa7XXnxQwn5YKcFXIAKTDct9N5/XZj
	EcLVYmuhylabv+WJW7f0cX4hyh2XVAF5dUVxhkJkLQx3CVjwbWn9efmO0g6vmJGK5m+LnIuNkPD
	SXvECbasHn7AFkTBeBK9c6ALmhZ36CRBUM43VBoMachzvm0qo0B/EK0tPIF1A9EIpE7l5I8SQaT
	W1Ng7YCy4Xru+zT4zhthih2yuwR8+IvEP6PShJg+wN5NIybvIYOKjdZjOtPJC8AGGVeFwvoOAuJ
	I4CuqQoegcol34P5FopUuBVC3Zy7KlrOtwaj90xLaNg2oPy6x6VK3LxkKwFFaMx7LQeW86PYF1z
	dWX6yoFSanwSfgLvc31ITSKS7WPiqnw==
X-Received: by 2002:a17:90b:1d46:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3b9b4493480mr3338528a91.62.1797773297212;
        Sun, 20 Dec 2026 05:28:17 -0800 (PST)
Received: from masaki-eng.taile96923.ts.net ([2400:4152:5865:9b00:ed02:4e84:cba4:27fb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm7333421a91.1.2026.12.20.05.28.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 05:28:16 -0800 (PST)
From: Masaki Yamada <masakyamad0815@gmail.com>
To: Phillip Lougher <phillip@squashfs.org.uk>
Cc: linux-kernel@vger.kernel.org,
	Masaki Yamada <masakyamad@pasona.co.jp>,
	stable@vger.kernel.org
Subject: [PATCH] squashfs: reject xz dictionary sizes larger than the maximum block size
Date: Sun, 20 Dec 2026 22:28:09 +0900
Message-ID: <20261220132809.69531-1-masakyamad0815@gmail.com>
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

From: Masaki Yamada <masakyamad@pasona.co.jp>

Mounting a corrupted xz squashfs image can make the kernel vmalloc up to
1.5 GiB per decompressor until umount: squashfs_xz_comp_opts() does not
limit the dictionary squashfs_xz_init() preallocates to what a block needs.

Reject dictionaries above SQUASHFS_FILE_MAX_SIZE (1 MiB), not above the
block size: gensquashfs writes dictionaries up to 1 MiB regardless of it.

Tested in QEMU on mainline after v7.4-rc7: three dictionary sizes above 1
MiB fail with -EIO without allocating. Tried images act as before: xz from
mksquashfs 4.6.1 and gensquashfs 1.3.2; mksquashfs gzip, lzo, lz4, zstd.
Found and fixed with the help of an LLM-based coding assistant.

Fixes: ff750311d30a ("Squashfs: add compression options support to xz decompressor")
Cc: stable@vger.kernel.org
Signed-off-by: Masaki Yamada <masakyamad@pasona.co.jp>
---

Notes:
    An image from another tool that records a dictionary above 1 MiB
    would no longer mount.

 fs/squashfs/xz_wrapper.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/squashfs/xz_wrapper.c b/fs/squashfs/xz_wrapper.c
index 6610af241..796a4724b 100644
--- a/fs/squashfs/xz_wrapper.c
+++ b/fs/squashfs/xz_wrapper.c
@@ -64,6 +64,16 @@ static void *squashfs_xz_comp_opts(struct squashfs_sb_info *msblk,
 			err = -EIO;
 			goto out;
 		}
+
+		/*
+		 * The decompressor allocates the whole dictionary at mount
+		 * time.  mksquashfs and gensquashfs do not write one larger
+		 * than SQUASHFS_FILE_MAX_SIZE, so reject anything larger.
+		 */
+		if (opts->dict_size > SQUASHFS_FILE_MAX_SIZE) {
+			err = -EIO;
+			goto out;
+		}
 	} else
 		/* use defaults */
 		opts->dict_size = max_t(int, msblk->block_size,

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.54.0 (Apple Git-157)

