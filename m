Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316581;
	b=fuONnBRFMkPA36K49a9/LNY3onpqQRuvr/cVajFPoL10QgyZE1MQ+sFJtgFsp1ZhjbGq
	 GAfrQfJP4RsNGFZmUARKspYyRo/w6Koej91/SOUAMTY7+u8YTbohoBo3uUs2sp1y0WH9G
	 NHZpVRHJMXreSjuGx5sbdnaJnwjfz7BePexNKczl8+0ieSDlJpwjPyOQqUdHlWvPflUWI
	 PzIXcAerOlpOfnQEwxQcb5l+unCbAxMOZYyWaYkADpGL7y5FMnHPHQvzpKmuugdn0w/kV
	 kFuVF0Q4RK0Bgy2lt0K6ealAoHZ3q3OvGPfRW9D1rPzIWbxF9RoJv8Ow82VtwO27KBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316581;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lsx/R74H70RSkcjTiR7iFM8b1LS0gJyLnRwIN1FVsn8=;
	b=1eYfkVD2XE7zorlK8EoUQqLhFHXMysj/eZrdqKthy+k7qCrLWKHCkA3GVeEywgjkTQWB
	 cKSdPEkYk/0+Dyt53CFRJ5zxKOuU+6SGP+k2umMePASm/+IPvJuaIb97q3UK1pGZwxWbq
	 h7MSuqpFLUxDU0FWPR6HomHzAyDQT0kuwOO0N0yhfWyWDngvshpNvzOJ5qW+XmXIQ7OrR
	 elO4GeTfq4Mht0rrO5qQjRyv4dF7qnJdgJ8CTYuMpFzGF1x7BrRx+GR4gAzfEKmjhut5E
	 BJCR8WaZEF/WRc3y1xJQgFg4GQX/Xj3d1sbdQ4EEWr3mb/on8/IV8xZKVNPT5S2S9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=bPNOoA+G;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mmC56Hts;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7A7606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=bPNOoA+G;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mmC56Hts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316579;
	bh=wWNQLjBpqJfXsGh8qAjYXkk3Q6CpRGeq/OcM8onUd2k=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=bPNOoA+GA420/32hRB4mAaLD1Z0vVAB3NQs79L6VpZqEXgJigtJreyWlS40i5RuGH
	 fwAZnq09whsHuaY1LUiz2z2XrotXaSU2/sszOrJbU29PhAvheC83/AEwziHuOwXXuY
	 70oVtA6/dxFUGnn8Dx3xIdes7oAeQ50S6r5QObk4px2N6Buz7oS+F2SANZqYtBrbpD
	 uJ/7s9eyBkgv8QHaM0LFBlTdZPV7kWbJirgdjaeOEyRSq/Cqb4fIAw2VErM7DbkUvF
	 W9ns7aUhve/cjAxIm8K4Rs2ZiKiJqa//l2mPexWZLPk+eaY0DmvH16rn0n5fpWOCUo
	 Vpg6tbaJDOzhw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id 6eP9tEYRSeCImJVR9t8iIQ
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:49:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316579; bh=wWNQLjBpqJfXsGh8qAjYXkk3Q6CpRGeq/OcM8onUd2k=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=mmC56HtsiMN2vzqg+Ep0q/Cl3PjSLnKAeVUoQ3zgTrAaoV+wIU0Mm5nVV6EKaTc/a
	 zUKHVvns66S0+D6c7z6mzp1lnfPvmoDc8gWV55PsGKtbtWikQ+2CwhWymjzk/lCyap
	 OC+UxKRvR9AwPoBoExZzQ0mWnfQZyDjiVHfvf+WtY8fQXsAMPksV7p+jnSN+j4Mvsv
	 p9SUw4E9F/A7O9w45X1AaCyD84ajc/gEK9q8vFm8dBYRyNNaYlI+6hfnZrmQMB4AAx
	 wJtCsvXFssTaohz85DuZU1z0ejGw2DwKUM4yaq9LTljV+Qir8fbFW37WnD0/ZVAJtd
	 1SG9+P2Hcr11g==
X-Session-ID: znlieCD7RSasXy299An5-A
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdK/KoMlFqJZ+Hm/Fqud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id znlieCD7RSasXy299An5-A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:49:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Chao Yu <yuchao0@huawei.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: reject a user area smaller than one segment
Date: Fri,  4 Dec 2026 01:49:38 +0900
Message-ID: <179621422451.2666571.12437649974941883500@skku.edu>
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

Checkpoint validation accepts any nonzero user_block_count. The debugfs
status code converts this count to whole segments and uses the result as a
divisor, so a crafted checkpoint with fewer than one segment causes a
divide by zero.

Require the user area to contain at least one complete segment before the
checkpoint is accepted.

Fixes: 9dc956b2c852 ("f2fs: fix to do sanity check with user_block_count")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a crafted F2FS image whose checkpoint declares a
nonzero user area smaller than one segment, then reads the filesystem's
debugfs status file. Mounting the image and accessing debugfs require root
in the initial namespace.

The decoded trace is:

  Oops: divide error
  stat_show (fs/f2fs/debug.c:243 fs/f2fs/debug.c:457)
  seq_read_iter (fs/seq_file.c:231)
  seq_read (fs/seq_file.c:163)
  full_proxy_read (fs/debugfs/file.c:379)
  vfs_read (fs/read_write.c:552)

With this patch, the reproducer completes without a divide error on
fe6ff8d5d675. The patch also builds on the current F2FS tree at
b61a029304bb.

 fs/f2fs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 2f9ef2abfba8..86916ac45b1b 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4353,7 +4353,8 @@ int f2fs_sanity_check_ckpt(struct f2fs_sb_info *sbi)
 	segment_count_main = le32_to_cpu(raw_super->segment_count_main) +
 			(f2fs_sb_has_readonly(sbi) ? 1 : 0);
 	log_blocks_per_seg = le32_to_cpu(raw_super->log_blocks_per_seg);
-	if (!user_block_count || user_block_count >=
+	if (user_block_count < BIT_ULL(log_blocks_per_seg) ||
+	    user_block_count >=
 			segment_count_main << log_blocks_per_seg) {
 		f2fs_err(sbi, "Wrong user_block_count: %u",
 			 user_block_count);
