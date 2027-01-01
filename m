Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818621;
	b=op5/GYqdvnOXozT4eImrRW4gVFlhPNv8bhtkRpdguquaUHB6knxRQDPKzc+kIfLkFYtH
	 FxIkHo/PcmwxaJ0Oiuqg43+hhXxHyq8gh4SL3WqObo9AO3TY/8wxWH4lBv8prv0jG2rqS
	 atOgE/mEsZDRBR9Yb7YXNmSmK+P9s7ZuILLBBX+0YZ02FYztpjSQynu8RT7jMFxoEjc1X
	 eFWurJEXDPBP8kSgHkTIB+pmNZFs8JY6RP5SiT1TezBqtqN4/eIPwcvwkYvItugQjRG5o
	 NyKhi2gC2s/q+a1IwEtCHOZY7LOrQXYzCjeEHj4+cCCzAxC9OlaehAXZ+JvEANzP1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818621;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zsPKNRpJ3TF3eyN/OSv7DPGpx5iTkMubNaCeENwyzVM=;
	b=YfPkng4WPBlOM53N69HrCgU+Ec51vBvS409JwDQHFtIiAc8utbjvQjW+uJHZUOxWd31Y
	 3tTeqxMnfCCjNJG0QszVRjyRiW14XB1ErE+9h67YU3+UGkU4FO0m9u0nJZBNgH+8cUiA5
	 XQ1b9SymDSjRvIlMUoKhOl2gunKF2A7+1/fIxpi7PhgDDMoKkBzzt1sDQgoVStuT1i8qW
	 KPL+QK/1XP2Mfn9gTZdOPK98fzU5MC7zJdOGic7t7M+2cEOmj3hBNFQVIaopbGmam+wUM
	 5D/EFEmJ6ciaFoXIXTKmE74NZo7IdlyEKRQY8Mv5UAYjqw0hVhk4J+xUqfOcUN5rnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b="kuI/NepU";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D7B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D7B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=kuI/NepU
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f56c81e;
	Fri, 1 Jan 2027 23:50:16 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] ntfs: reject "." and ".." as base names in ntfs_stream_path_parse()
Date: Fri,  1 Jan 2027 15:50:15 +0000
Message-Id: <20270101155015.1075266-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d1f1d3be03a2kunmdb0bdc46b4f5f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHU9JVhlJHkhDGE0eH0IZS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MTlVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=kuI/NepUBFaJFewyi+7Lur5dEmGWrazibhLByAEddok2JhooC5WxyfOzfPwHHzvntOaKYND7vR7ORwa6KU2EE7jB0nRZT3wqtXxyKtmEgIOpHtFpskz8gAYggYlnApp1E3+x+OA2j0RYIMuZSHBgCMepPZg5vAIj4KQRaAzbDzg=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=zsPKNRpJ3TF3eyN/OSv7DPGpx5iTkMubNaCeENwyzVM=;
	h=date:mime-version:subject:message-id:from;

With streams_interface=windows, pathname components such as ".:stream"
and "..:stream" are not handled as "." or ".." by the VFS because the
final component includes the ":stream" suffix. ntfs_stream_path_parse()
currently splits them into a "." or ".." base name and a stream name,
leaving lookup or creation to fail later in directory lookup with
-ENOENT as if a regular file were missing.

Windows also refuses "." and ".." as named-stream base names as invalid
syntax. Reject "." and ".." base names directly in
ntfs_stream_path_parse() with -EINVAL using name_is_dot_dotdot(),
consistent with other malformed stream path components.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Split out from the earlier patch per Baolin Liu's suggestion and rebased
onto ntfs-next (8f2594c03330):
- Prior discussion: https://lore.kernel.org/r/f9410958-427f-4ca9-af61-90d31bc17f45@163.com
- Replaced the open-coded dot/dotdot comparison with the VFS helper
  name_is_dot_dotdot() before populating @path, and updated the function
  comment accordingly.

An LLM assistant was used to help draft the patch and changelog; all
changes were manually reviewed and verified by the author.

 fs/ntfs/named_stream.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 5b2998f81909..0aae8c692da8 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -185,7 +185,8 @@ bool ntfs_stream_unlinked(struct ntfs_inode *base_ni,
  * @path: receives slices of @qname on success
  *
  * Parse the ``file:stream`` form when the Windows pathname interface is
- * enabled. This does not convert or validate the component names.
+ * enabled. Reject "." and ".." as base names; this does not otherwise
+ * convert or validate the component names.
  *
  * Return: 1 if stream syntax was parsed, 0 if streams are disabled or no
  * stream separator is present, or -EINVAL for malformed syntax.
@@ -203,6 +204,8 @@ int ntfs_stream_path_parse(struct ntfs_volume *vol,
 		return 0;
 	if (colon == qname->name || colon + 1 == qname->name + qname->len)
 		return -EINVAL;
+	if (name_is_dot_dotdot((const char *)qname->name, colon - qname->name))
+		return -EINVAL;
 	if (memchr(colon + 1, ':', qname->name + qname->len - colon - 1))
 		return -EINVAL;
 
-- 
2.34.1

