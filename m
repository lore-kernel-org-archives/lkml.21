Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197094;
	b=V6CYi9OkknOv2mIxfGB5vhvLT6162pRPwksADC6Y1YA9c3eVn/2V58RRxofDYLq/rq3i
	 PvT4oGFJo5p0SDDEHsPoU4PSkZXooM4prvNprMNcChPBUArW/UYMbgfNHbiub8CiAveBl
	 yWrbeVh1Ikb9EA5G4eLHWH6Uy3Y02G+y+tM0E5h9nEoo+9/7Q5tAqKgwPgtZd8EOXy18T
	 uXFk+S/JmWBJr+EW7Na7XkBCW8Y6S1q0awmI4VWPWV+IZlRnWLXcJ3VpTZjV2Fr76fvMo
	 gzG6krLujiRrDo1R973NuZ9R7FN6orj7Q6h8wzPoX1J9u2LiVZoJ8kWInJBIZ4WBfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197094;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=j3cTRwBlrAJ44OR8XqAonLI9ND5oDRMHVBWHLYLFkr0=;
	b=dljJOHtJdw+QN0w/3Ju8xW5gXn0CCBQtVF+uElMOdEmTcJKDioxa5AuTJyACtt6wMTww
	 khq94lL0j0GPLXaYz1k+BN1Zt336Jw2+1BhJZ5V5Z0IP1o1bHsZuuJWMCaCmI5jpnxjWS
	 g5/dXz9Mqa4YOGtUJ6ebbKn1HDY7G8Q9VaZT2yCrqHc7R4aucQrgKmyyswkxT3MQigjKl
	 OdHBwvpE0frnYPG7cAIZgkl/99QGBmdTA8tf/YDn3mYD3Pnqgzj3EJwg13AFftzANn9Rw
	 mHcEPEm2SAYf/aQzbuSSLVeGZ8qJtya/B4r9U1BNFTKTSOiFebBYjb9eRgyR9GVKxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="o/wzDMVf";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA49B606A31D;
	Sun, 13 Dec 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA49B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=o/wzDMVf
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnbtT4w3hz8v25;
	Sun, 13 Dec 2026 22:24:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797197089;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=j3cTRwBlrAJ44OR8XqAonLI9ND5oDRMHVBWHLYLFkr0=;
	b=o/wzDMVfT8cEiPvpt62WU7GuFoLG6698HRkXGeexvLIqErR8yI5VSSzSOJM79C9y8nG0/S
	B/zdbNuC0q5q5xfSZuNUHnrOyaGCsNzs9ebl75wr5S/5BCUsXUCSCRJ7eE3xy6k+i8FGr5
	AfJPYTP2FTcj5j1fg8IU5eLgP+8cnhV7tHcvqII5xKHDW3p19YRD4qGTxuNBSi2/XkagaE
	33kJNQCmNNAapMo8q5kTIDmmaCqYWtcYs+tfKlq5NzhRcdSmA9S16ffO5rcaoNxKwAEWZA
	0Np22aIf0+1HcutbwzKGgS1aGq3hCS+jt3IMF1NbNNpEW90vihADOPGSgx8yrw==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] docs: doc-guide: add hint to review patch
Date: Sun, 13 Dec 2026 22:23:50 +0100
Message-ID: <20261213212350.2761349-2-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-META: o1pisrqxcushom14qd4nob34f8bku6ea
X-MBO-RS-ID: c0a0c01a253afcf0913

For the case of a duplicate patch, review the other patch instead of
sending own patch.

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
[v4]
 Extend the patch to make more sense

[v3]
 https://lore.kernel.org/all/20261125172345.1617191-1-manuelebnerli@mailbox.org/
 I accidentally built [v2] on top of [v1]. Merge both into [v3]
 shorten sentence (Jonathan Corbet)

[v2]
 https://lore.kernel.org/all/20261119055403.1294471-2-manuelebnerli@mailbox.org/
 'send review' -> 'review and send reviewed tag' (Jonathan Corbet)
 'applied ' +'to next'

[v1]
 https://lore.kernel.org/all/20261116082209.1100175-2-manuelebnerli@mailbox.org/
---
 Documentation/doc-guide/contributing.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/doc-guide/contributing.rst b/Documentation/doc-guide/contributing.rst
index 46a44b39d6..e3dfdf3ea2 100644
--- a/Documentation/doc-guide/contributing.rst
+++ b/Documentation/doc-guide/contributing.rst
@@ -128,8 +128,9 @@ looked like this::
 
 The entire process only took a few minutes.  Of course, I then found that
 somebody else had fixed it in a separate tree, highlighting another lesson:
-always check linux-next to see if a problem has been fixed before you dig
-into it.
+always check lore.kernel.org to see if a problem has been fixed before you dig
+into it.  If the patch you found hasn't been applied to linux-next yet review it.
+This helps getting the patch applied, so your effort is not in vain after all.
 
 Other fixes will take longer, especially those relating to structure
 members or function parameters that lack documentation.  In such cases, it
-- 
2.56.0

