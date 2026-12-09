Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860281;
	b=tta7EUn56lmqRSqkBASjCGKVuOB3nszrO1tqDT2B7v2xuDFe7XOmaA+gslFxkYDsnA6Z
	 ocKJnY33Zj3yM1YjfZ4pcTEUyxpdoDVxV7iHQVy9O7rxbgNwuF+CVWBxTj433qQiNVKeV
	 /+dJeQaFVtErVHPGpJZdz5Meta7oBS4zNRGDkx8Jy2FtgpUOZ18eVNlhfkJ5NaxIIgP9I
	 EUPDvWmR4pzdi6KU1ZLyNe0wAwHrDF64OCBI+rAC7GTiE5DOR8elboOLuyOB7DDo4lm6H
	 XOrm3bMBqnud8iVZwqHYadJwpmHFpmLQFMtYxibY/cgIYAvaU7AO1YsR91g1fiUFzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860281;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=lbwZEIy9eZcqiqRdvpBcbJr8xpvU7thLw4zqviKb5Hc=;
	b=HtyB/nO8XpijoNPE766AJfo1K5iM4eRTYxOWrxvfrIfcBc2YMyDYBIxyHPvLanFMAJCk
	 um8KhqMQB9zPZ7l8mKp5hamxlGwcdUBDHkXg5v8Wf0KOf1fDLek99o8PynFIFAxAXKKjZ
	 iVi5z9HJOtQFX1HjoI8zhUsntJCNeArDDzf7TZipHvmiNGsH2ujtGb0XuFpdK6TeqTHQ4
	 OUFFVBQtiM1plLJBk2a+OparmBi5E43+RMDZtDPNRvP5/0VblnWBVy8hJ7aJ26ZSGHyLF
	 K8B76UR+wCaMKLTY8DeEjVn4IKK+MGpJeTTsjCPHshlqVkfqV8ji+lOegO4OqjKrnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=qQJl68bM;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=hVHRbosP;
	arc=none smtp.remote-ip=188.121.53.80
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84D3606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=qQJl68bM;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=hVHRbosP
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRAxFYNo; Wed, 09 Dec 2026 23:51:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860266;
	bh=lbwZEIy9eZcqiqRdvpBcbJr8xpvU7thLw4zqviKb5Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qQJl68bMI8AkWpTqq93B3CBSDMyvYhCcUl8WMofy7b3vwuGj64ksbqLZRt+61oEsE
	 nxaDbqYFoH1HD1cwOs6oE68rK18iWxFTp4rnbKJNFx5mywwBDR16zSXtfbsMuhZFHP
	 Nn0KTeQw3ClO/n8KhHgIvZSdkGLNcwUK0mjJlGuBeFYrpgnaKrKnPeWEO6wAzE3l9E
	 +jMvd6BPD/6mV1KtAucnCrsB+eOjEzUzo2qvQdUFfRkdY4oPVdtLZE8f6fvVIi2QFr
	 m/K9fbhrrcPtVLc9hW+UeqRVNtedSobdnRL66/KISZwgx6g/fVqt5GHVK28VuwTnL4
	 /AigIYL5bB1ZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860266;
	bh=lbwZEIy9eZcqiqRdvpBcbJr8xpvU7thLw4zqviKb5Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hVHRbosP3B8NcTePra4CP89f5tDexzdoNtIrPZXU403NeHCPh/pSTsXcmp2gIiL8i
	 Ls1VzZt68dGGniQk1r7WoJNqg5lDH/xjOe4ruzx5GVGXLzL6lx2viBRyy6haVGHLRq
	 79/IrtJmL2qZGDT+La5Q19FXaHU7jE56a1w0n7y270ePUS0ecP5ggwGz9T8eglPRG9
	 WJRlgPxQpw/Ix6+kf1lqptJ/qm6w+vie+VsWu2N68NTlQ9PBJnhyCPTBiDtbq3bcd4
	 svOy7p+D3U9NDlLUagCZVb7Fyl++xT5gckpnahiIcHgr9eZh10OtKwAwHd4nXe0TOt
	 ydMuVEm4Pn/cA==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e969
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=VwQbUJbxAAAA:8 a=SGndz2--h1XmRaCoFccA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: e9b9ec55ee8a4c9032cbdfa964f76d0e:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>,
	stable@vger.kernel.org
Subject: [PATCH v5 01/23] Squashfs: fix regression in squashfs_copy_cache()
Date: Wed,  9 Dec 2026 23:50:27 +0000
Message-ID: <20261209235049.821595-2-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfAWLrE9Eyb8P5dLJlmaM4yNle8qzrx7zKWpZBCjGkxzGTyO5ZLu5WGTDhlgYiwfrwkTPniyuV0NQgWDXS6/9npUgS3TzvntU02AHrwew05LGynYFtt1k
 yV8Tprw4wV8sSUlg9SI3tGaYu+Dz5un2HaP8F0iUM8Arb6muYIrN9os4FsOslZ34+5e/4bqet8l4a6C+Sj00XxJLGmFrgB+RfvsQejQfeW8kWe8cEa8kmdUV
 re5yjGfQM4OzpFSwYomVx2L+hOSd74IX43OMS743TlcO7aWycR85T8bCsXkDlH9mrjY7lGjC494GJd+po8QWOA==

In a recent commit updating the code to use folios, the bytes variable
was changed from signed to unsigned in squashfs_copy_cache().

The bytes variable is used in a loop where PAGE_SIZE bytes are
subtracted from it each time around the loop, and where the loop
terminates once bytes is less than or equal to zero.

The effect of the change in signedness is bytes no longer becomes
negative when it is not a multiple of PAGE_SIZE, and the loop does not
terminate when it should do, and instead folios are created and filled
after file EOF.

These beyond EOF folios are not visible to user-space and hence this is
a silent regression.

This commit fixes the code to only subtract the minimum of bytes or
PAGE_SIZE, and which ensures the variable does not underflow.

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Fixes: 5641371fd0b3 ("squashfs; convert squashfs_copy_cache() to take a folio")
Cc: <stable@vger.kernel.org>
---
v5:
  - Move patch to position [01/23] and make it independent of all other
    patches in the patch-set.
---
 fs/squashfs/file.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index d83594ce91d2..b68e6c2a0611 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -398,6 +398,7 @@ void squashfs_copy_cache(struct folio *folio,
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
 	int i, mask = (1 << (msblk->block_log - PAGE_SHIFT)) - 1;
 	int start_index = folio->index & ~mask, end_index = start_index | mask;
+	size_t avail;
 
 	/*
 	 * Loop copying datablock into pages.  As the datablock likely covers
@@ -405,12 +406,13 @@ void squashfs_copy_cache(struct folio *folio,
 	 * grab the pages from the page cache, except for the page that we've
 	 * been called to fill.
 	 */
-	for (i = start_index; i <= end_index && bytes > 0; i++,
-			bytes -= PAGE_SIZE, offset += PAGE_SIZE) {
+	for (i = start_index; i <= end_index && bytes; i++,
+			bytes -= avail, offset += avail) {
 		struct folio *push_folio;
-		size_t avail = buffer ? min(bytes, PAGE_SIZE) : 0;
 		bool updated = false;
 
+		avail = min(bytes, PAGE_SIZE);
+
 		TRACE("bytes %zu, i %d, available_bytes %zu\n", bytes, i, avail);
 
 		push_folio = (i == folio->index) ? folio :
@@ -424,7 +426,7 @@ void squashfs_copy_cache(struct folio *folio,
 		if (folio_test_uptodate(push_folio))
 			goto skip_folio;
 
-		updated = squashfs_fill_page(push_folio, buffer, offset, avail);
+		updated = squashfs_fill_page(push_folio, buffer, offset, buffer ? avail : 0);
 skip_folio:
 		folio_end_read(push_folio, updated);
 		if (i != folio->index)
-- 
2.47.3

