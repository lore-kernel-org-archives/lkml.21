Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155943;
	b=DTIWFJvcwvZhEzBti5CuSI7/TvCj30yYp8nL+Z7vJMxxswuJTKZJYqLLmwzBkfqVYBj3
	 0z4YywYSEup9wsu+xOtk61BJ7MTNMSTc1F0M9yXnuqTsxm/pjdPY2sjYSDV+JLlIByU2F
	 myeiUxWf5/8NYqBpkFEXGUOcPso5Bz0C3ItOvridT3TvX3XniZvVtbSoe+DPXtxzeWuu7
	 3fZ2dZ6TxByb2XvA8eOYiKrHP6ulJ8c56BwdKNt+gLzZ+kuuf8LhJqjoXSC+k1jU++NOC
	 8vrECLrSmJcllrfdVVRU9z6GCjZnkyhvz2XGY+fC+lfAE2naMMgQMsyhQi/EjJumJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155943;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WolzfBT/OI0GQsH/a2ZovsRuyw1t6Izt70R78AF9gm8=;
	b=uUDJe8YfmmlULKFh9JxfqNKojHbMhk9c+gdxWpT5G7xvl7IrklyjBIBJxWpmgevuVleu
	 eGQYfamZn21pJcBb1O+94t6ltFBqjwvMS7EbZsO+p55LOgplSNd480oR2i29+3N52eo0s
	 usvsdhcWUgMc0VRXQ+Gm26K22G7x+4PPy4eSpyGhSRwkynlBt/TIApY8Fx2cjkYFF3GVi
	 tH9hmWgSAaFVgiwI33mKEEqQfHZUbsWU84txUyCYs4+zF/pf5S4Kv+K1vqfnBJkwSPkJZ
	 rP1cZw0a3mKZoyyfVRMXyOzZGg1zJ3CtIVUgHk29A/RMsHSA2Jn+e125Im9AskTMg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UxArNDV+;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07470606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07470606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UxArNDV+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Wo
	lzfBT/OI0GQsH/a2ZovsRuyw1t6Izt70R78AF9gm8=; b=UxArNDV+MIz2rSmrKh
	OK1OTqUCv3txnISrNwYNJt8R+L1A/Kl0xcsIuG4H7K2vjsbrVlF9h85eDEboJfIL
	yZn8mzl/jZPRnN/i0Ay6cdO1rGzUV771a2duuqO0n8gFjwa4D14FG5Qb3azemkz8
	3VZtTjt31eowv+FgejU90hwMc=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3_0ybri1r8730SA--.57622S2;
	Fri, 25 Dec 2026 07:45:32 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jack@suse.cz
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] udf: bound LVID scanning to the declared extent
Date: Thu, 24 Dec 2026 23:45:31 +0000
Message-Id: <20261224234531.2358088-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3_0ybri1r8730SA--.57622S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7KrykXw4Dtw4UtF1kXwb_yoW8XrW7pF
	y2kFn2y3srJw10va4ava18WryxWaykCF4UArZrXw1YyFy5ta4Sqan3t3WjqFy8WFs7Gw4Y
	vrnYgFy3A3y3CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ul1v-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hz4B2strpxaGQAA3m

The LVID loop subtracts a block size from loc.extLength after each
LVID. If the extent length is not block-aligned, the unsigned subtraction
wraps and the loop keeps scanning beyond the extent declared by the Logical
Volume Descriptor.

Require a complete block to remain before reading another LVID. This keeps
the scan within the declared extent and prevents malformed media from making
mount scan the rest of the device.

Fixes: a47241cdeee2 ("udf: Prevent stack overflow on corrupted filesystem mount")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU mount of a hand-built 4 GiB UDF image: the one-byte extent took 83.5 s on the unmodified kernel and 2.4 s with this change; the 2048-byte control took 2.4 s.
Patch and validation summary: https://gist.github.com/shaos26/210367f31a7c8b7aee345bdd0ab7c4a6

fs/udf/super.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/udf/super.c b/fs/udf/super.c
index 075d76bd6cf32..630d2345851d1 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -1750,8 +1750,8 @@ static void udf_load_logicalvolint(struct super_block *sb, struct kernel_extent_
 
 	while (++indirections <= UDF_MAX_LVID_NESTING) {
 		final_bh = NULL;
-		while (loc.extLength > 0 &&
-			(bh = udf_read_tagged(sb, loc.extLocation,
+		while (loc.extLength >= sb->s_blocksize &&
+		       (bh = udf_read_tagged(sb, loc.extLocation,
 					loc.extLocation, &ident))) {
 			if (ident != TAG_IDENT_LVID) {
 				brelse(bh);

