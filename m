Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651381;
	b=0oWjUSRPSni2XNziEF8JOIz70928FJb7bscv8SFPrSYWJR3sCaugh1XWwZC+Khg4tVaf
	 hiRUcAXRZoE3rO3FWF18Ed0sPAI+0LTOwct5hpQ2FDzLVoy0VO9kwhq4Hnb/UU14EXwAR
	 9O187MkwIlKQ34FZqtmGQBWqxSNa+yG4z9oQTbWMvcMuPEnzuyN1j1o7uW3q6jatUaj/i
	 JrPc98KwugXeWi64A/wHbeYisXurbUMUKAM4IIYCfHQh6fhyjZK1j0HiETFe9faGkpmbP
	 rEYhh6BDYQt1bzbB7BFj9AMpoGIJzZSXjzCY2fh51BAIb9TuZDQ10AdYqZ4JaTssayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
	b=bAvqtIR30XqVJRjJwByoYZ5wrbTocgC7bVW5DNklbb6WNH9wCVUlj5InspuNLi5j6E+M
	 u77SZw2McbGK6joI5R6P2Aw6RmmUe3IR4nvS4BayAOB6l+/ZQobSJT7BlzUVPG7iEjcZK
	 aeQBGg/fYcIQFaEMsaaDDbkzeX+JxUnhk4KtR3HnV85OJqxi/FjKH32gk0+p6DThZooKJ
	 wQSPgyWDDzySTYi82LN+qdunvktR+gn2FTBMJZ/ck5fxdmIdipzOwmrJ2f26MJf91BVIz
	 eThTdIcCt+w2bi+xeOSDLJXRHH82+y15pUX1pix02dekwycHlngw6gV663lyn7+usHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOEKPpJj;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC39606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOEKPpJj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3578367f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651379; x=1799256179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
        b=kOEKPpJjm3JInypt49l2qtf5miy4Yz87SrdofhE1DVBnz63Pl0neiPKS1Z9pfaQsKE
         ewIz2s33sxBtp1w6jLry9GGVk4cjcu9mR/BhZsQj0wp3Goii6OSvr8wHBrFTjDkCw6nb
         wRN3rdIIZHnTzhTC96rT0QPf4JBZ2b6tgRld5NvwExC96RYD/kQYuLVi6sxoqsDAiOc+
         bWvgtWqcI0auPvYzXwX/Ess23JpGfYDfKQg0ht+KD9nNVhxDiROh5H5CiObxH2eNCvUb
         PCZaEk7UH3r59VJmo+QxKHA2RmtSpAKZu2Vm7qQYP0lox5Kj4nukYmtC7s88nVCpKuc3
         bjEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651379; x=1799256179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
        b=JkJ4stSTzDu7fFK7swuPy29Wt6dTyNCdvSaBU9UM1PPsBACo39DOMWD7Z/s6rJsi74
         NUYkwHyEnQcfEOoaMB2j6SP4xXDuCSTZnQYTuALhBP5Z+EfoMf+EGPMo0SPVTL/PkW5y
         TwjiRlUsLw89h76vNLVk7UCjSivtynxJ45DrEF3dU8VVn7EwYyHcDX86s/QHp8U5TIqF
         KtBgFIjPeNSJdi5rL5qTk/+40gK+CS+dKBAOoUa6izuluJpNON0o4UVl/EwYiFhO8TrS
         UV2P/KqfYTJ3HK7SWxYapbwGNnQOrfkQTrfiZt0C5q2B3u4S6wHrBuJa5XJRgs5+jt83
         4opQ==
X-Forwarded-Encrypted: i=1; AL+hErHpoL10DAUFYEjfAeWBvl9bqWZsqSBrRHHAGH2ZGs1tWh1+MKkNmLZa7eTll0OTDLDLsvNmLMmdb5GuFnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUP9FWoEIxG65QJSf2cLgn/VpnrvW9RFL/y5bzpJcsDzMyP+J7
	HT3d4FiYQHlcMjMastAFXbEztVNpH0NaE2POCwQllj05rWGBnHOHLKQ=
X-Gm-Gg: AZFdTZfxtPXDKaWhZRqCNo0EI1PxXWn+mZ4JN2jfkK1FFzKqNNOY+8U0WVpy3V/wSYP
	1TKZHw41TmSABDsH2syzSSPMokPTms7Yxu7Ykx72orUvQB/RUVeroIxXqLYoeXuKuxGXEd/gcRS
	YtlrRDykVLy1PycJYbCenWTQHsI78dbHUtszianegh0uWOeBu3opcWE1mQFa+3Th1rruTw0y5A/
	zQVo0tCE3IEzFoK7PyiNyRA06AZgF6x3I7JviZ02hWXL1eqaoDkLhW2D3XG/Fsgsq/0OdX9q7nv
	bX5sxcpqehnluDy99F+7Db6DG4BQyQ49rZ2zNbGXYNhlnmmqAgRjzq0gkhCKUWniXjL0TqYSwJo
	kvFzqHEk1Hu2CWIRyDyT2CilrIHum/dbDmZ9q/LXp52IS+4bWBd3u/usznGCTMRYvsCOAwSjsL/
	4d0EDK/B0K6FLAYZ41L43I+91KAUIutV1JahJE7QV8W2lNPZbHcMnSEc2yDEhH52UG7De8NDhho
	E073gBokBUBBDu/Z1J68mpmfeD2KqBTyKKr+aAp1oJXdegGfe+0wk0cfclS7qC+QUUHF+KTMKPW
	KuV2cT9qqMePm7fJMqNMs69jYKK6AL9YfiHJmVBqVH2aBcvWTfBvql68IpO2VSEi/EUbHSTM9XA
	vgB/f7/q9/IyzGt96Pglq2Qaxx/aBWeh6OIQXFrQ9JYQ05g0g77k3l6NaYazDdzee8f0ER+6o9Y
	Q4FXQQw6pA6qtV4qrTP41EPNfMu6/G/eacCSoCntuuhuZk8keawMF/PqYfpPRZS19L8JXu
X-Received: by 2002:adf:fe41:0:b0:4ef:f31c:9a0a with SMTP id ffacd0b85a97d-4f00e1d5176mr32643734f8f.44.1798651379110;
        Wed, 30 Dec 2026 09:22:59 -0800 (PST)
Received: from sissix.tail48ca4.ts.net (brnt-07-b2-v4wan-169550-cust213.vm7.cable.virginm.net. [82.14.128.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm73661471f8f.17.2026.12.30.09.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:22:58 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	zhanxusheng1024@gmail.com,
	eugenesusla@gmail.com,
	petegeeg@gmail.com
Subject: [PATCH] fs/ntfs3: allow private writable mappings of compressed files
Date: Wed, 30 Dec 2026 17:22:58 +0000
Message-ID: <20261230172258.1566388-1-lcasmz54@gmail.com>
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

ntfs_file_mmap_prepare() rejects every writable mapping of a compressed
file with -EOPNOTSUPP, including MAP_PRIVATE ones. Writes to a private
mapping go to anonymous copies and never reach the page cache, so there is
nothing for the filesystem to support.

This breaks running Windows programs from a compressed NTFS volume. Wine
maps executables this way, and a game started through Proton fails with:

  "Universe Sandbox x64.exe" mmap(write) compressed not supported

The restriction is also inconsistent: mapping the same file MAP_PRIVATE
with PROT_READ and then adding PROT_WRITE with mprotect() already works.

Only reject shared writable mappings.

The change, this changelog and the test program were written by an LLM,
which also ran the VM tests.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>
---
Depends on Zhan Xusheng's "fs/ntfs3: don't prepare private mappings for
writing", which adds shared_rw but leaves this check on rw:
https://lore.kernel.org/all/20261119151259.3965463-1-zhanxusheng1024@gmail.com/

Tested in a VM on 1d02cfd37283 plus Zhan's patch and Eugene Susla's "fix
ABBA page-lock deadlock in ni_read_folio_cmpr()", without and with this
patch, on a WOF (LZX) file, an LZNT file and an uncompressed file:
 - private writable mappings of both compressed files fail without the
   patch and work with it, including from 4 processes at once
 - the data read through the mapping is correct and the files are unchanged
   afterwards, also after a remount
 - a shared writable mapping of the LZNT file is still refused (not tested
   on the WOF file)

An equivalent change on a 7.4.0 distro kernel lets the game above start and run
from the compressed volume.

 fs/ntfs3/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -415,7 +415,7 @@ static int ntfs_file_mmap_prepare(struct
 	}
 
 	if (is_compressed(ni)) {
-		if (rw) {
+		if (shared_rw) {
 			ntfs_inode_warn(inode,
 					"mmap(write) compressed not supported");
 			return -EOPNOTSUPP;

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
prerequisite-patch-id: 048dedb2e832f12efd4b2b176731162dde80816a
-- 
2.56.0

