Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890635;
	b=SZch9h9/EsYRKDftnFNYZEHtlAWP7cEu7WE+CwVjC0WHSK2BLjtiuXw7Lo2WXNTu1X+T
	 5nD9TsAfpJ6Z0lpWDf2HP7EzJFwKU8CEccLNt6Wh+P84BVz7GUt98Nel8qRUoSFb4TQ0X
	 O1bI2rVzFIIi6bnW76tV+98dAMqHT9UmUgD041TpaBSJRYbJkT3EdpvXdAHQegUcRpdpR
	 8RmYbEBeOMdBvUU6WG6dNNwWd2KsudabF1ZjpRhPK5RyhN1nzfmmy9fmIr+AkLlIVc5DL
	 ZROBn/PpgehatB/YzcB4F0OnDwqpNIUDcws8Jwacbu2qvbTtJvxMt+uzQRDE1X0mT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
	b=HcV2Nxp7WTi4TOpUiVoAHg0XYJQcUFkVRnPjlFCk1dPk5DL9X/zOKqrxixcirNbLNotI
	 zNM1aG3ZqiY8v8B6OyF7mBp1zcLgLl8TsVe/9mq59TqWjnqS7OkpX0x01Zf/l2biGhfMN
	 qXphSoQ3VXgBnE2OF2gEXmF8j5FRDx8fzHyoO1dC2O3+IHOpy6A2snO8hx0XBBgJJ+IPA
	 3EVeZpDEa7OhKnP7d1yHcwEZSclRILsEmWo3rbGfyO3o08RRLKOoJDCKtMZXs396VgTL/
	 /lYfSNQYicexeSqfVZdQdwZ6/KWJVL46ARSmd5r6t9V0L9Eq9y+LvHPKexAnc73PL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/93Cx3f";
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5237D606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5237D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/93Cx3f
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95157d59e0cso1016709985a.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890634; x=1799495434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
        b=n/93Cx3f5cOpfEvShCAMYJSNAmHK0R63vPCo30PtvbUjD1LwTsh5r/+d1voVcFJsL2
         3YdTaimLstSY23+73owkh5vER4h+LGd3566cVCPfCfO7FcpT7jKUeraYUa2NYDe7Oxk9
         fBRdTOHOZqMvmPLCINScmxsiHq8ylh3NzcgF+zGj4pMVub8avhHoL3O+Z8Z22ZME16lk
         notO4G2E9vJyBDlspgEL068R0ukRHnTCO/Tg73jyz1znVMtwvvaRW6zwdF4F6t2kbfSw
         q0GjsTsnuDdLK63k/tJJh4tAPn/TR/Yph5skoisP9/NPikxEB23hzEj1qwwaUFNnkA/a
         zCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890634; x=1799495434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
        b=JH2eFte3gH3Lp34E7WYamZXLuWEmXjJv8U0A/fGcsz8hrd/I1x+8/dmJDPy+6LLt8b
         xy4eZNGu3iGzIraIwCpXEOxen5fQCmtfpZJ3YTWhV5BR0uYyxr6iwoe4uzb165Q9NT2R
         1yfS+4YmiIYgjMrzN7A7OMaWB0NACzmyr64GnI8gUMDgGfR8RCYO9SzKPNeicQKq5DNS
         FLqAaFimxYlk1sQ0zr4nOluLcv1ReX1ZFkCA43TDQmYczPWp8/Cs5kErnwuR9fIA0nTF
         TZuU1M4nDtpg217GeTUWUUAmqpmBoaCSSf6ezeUcyeu0j6T1MEFB3RXcoUotsTg2BCow
         PTfA==
X-Forwarded-Encrypted: i=1; AL+hErGB7hv+p+o8QTJae19riU3rzpTu/ZHMunFHuQ6P4lpyGdsOHNEWAaaXeuL5+OaXO0yEa9SqYnBmVJtuQzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT530basz64pt24cNWg0kPaMYhsdzx+V8hey4oe2qDdnwg6jbm
	ro9EI2ZSqtUAWGWWBCEvs1V2Dr6cbm5L6x1CoL1jb2mWcoqiqMFLtz+NYjD2KA==
X-Gm-Gg: AZFdTZd/js88Bl6JJLcNbhC4A8Ycr3W+8JiN/NwhCTji9BdDK5X8htDf0EHjsTaZ9pz
	meQLAkrzPaRzR3OI4BVHSfWmvsLG3YspSo8xmLyins4n/18udVhbgPE2WwsAHMwLhG8xtuLgvIT
	3rHn+J4esqDQI6z8hJZ5c7GVIOTfFr+AsIzcSVsIzMxmcB0sfpBdth6JsrR3GtYEIvESOwAuIj0
	e0aGsblCWB83SsIdhHGz++kzEsBhBoBSX56XMiigAEE8AQalDpyh52YcfOEminwe97DQveb4DJl
	IoDBS7Z3zp/ckxT6gHYlBMYtOsCG1dnLVppIIHN0kWXFqk/9VpNTCZdeBNyncKjJADvO6+WzMOb
	E7fG7E1exR1sxaJznwedZvkMzc3tkI/LyAv0YKH+CYLyJaI/2CFc3MimulcD3hVR5pKibrS/+sz
	frmXTlNQH3JgNFJ7AQCZd7AbqZVZ8kivkoNZ1m7vEM4OCAjYAZYuuThesiR+LVNh85eX/k+cdEC
	w50E9+Z6AhJyqzfIIMSH/HC7IvvMTfpQSA6qUjy4h7we9rnPpcSWnB+Egii1+uQ+UsFAhCYpzy2
	rK+VrxhiD4n+5zANJP33Pn7GFXd2H/IPeagGFKGHVBTI+P/YzLZrooefKHfdPHytT+TgKdKo9M/
	64CbSEMLTKk0M+ggt62gchZaDsQIY+z1fSeYrX5T6QNa/rPqnhMmZkEtYmImk7uZ9RU3r6mrWv/
	Qgus5BoCKwdqYGc9l1ydEo79S+M+U=
X-Received: by 2002:a05:620a:3908:b0:94c:b886:776c with SMTP id af79cd13be357-956248ca047mr6392659585a.0.1798890634145;
        Sat, 02 Jan 2027 03:50:34 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm3200810885a.14.2027.01.02.03.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:33 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: do not lose the error of the base mft record
Date: Sat,  2 Jan 2027 06:50:31 -0500
Message-ID: <20270102115031.3683119-1-rich.varone271@gmail.com>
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

fsync() of a file that has extent mft records can return success although
the disk refused the base mft record of the file.

__ntfs_write_inode() writes the base record and keeps the error in err.
The loop that then looks up where the extent records are on disk assigns
to the same variable, and a lookup that succeeds sets it to 0. The caller
takes the record as written.

Use a separate variable in the loop.

In a test the disk refused the base record of a file with 18 extent
records. fsync() returned success and the old date was still on the disk.
With this patch fsync() returns the error, as it already did for a file
without extent records.

An AI assistant (Claude) found this by reading the code, and wrote the
patch, the test and this text.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Released kernels have this bug, too, and the patch can be taken alone. So
it is not in my series "ntfs: lose fewer old files if the power fails
while a folder grows". I can send the test script if you want it.

 fs/ntfs/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 86c0dc22b70e..3a682be7b5d3 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3099,9 +3099,11 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 		int i;
 
 		for (i = 0; i < ni->nr_extents; i++) {
-			err = ntfs_get_block_mft_record(mft_ni,
-						   ni->ext.extent_ntfs_inos[i]);
-			if (err) {
+			struct ntfs_inode *tni = ni->ext.extent_ntfs_inos[i];
+			int ret = ntfs_get_block_mft_record(mft_ni, tni);
+
+			if (ret) {
+				err = ret;
 				mutex_unlock(&ni->extent_lock);
 				up_read(&mft_ni->runlist.lock);
 				mutex_unlock(&ni->mrec_lock);

base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.56.1

