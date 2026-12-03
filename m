Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283005;
	b=uy2G8fXvOLLC7DOBQ4XAcNC/hJqndnDtWHw0rXY+9vdvhJ5bEaUMck/2XWdAoI1w7Klt
	 QwhcsafSrCSFM2cm/9KNPj4Y6AZxJC8w52AzLE2QvQoJiVzWooZK6msGid4k6d3iGJYb/
	 swlnqk6XQ9rFK7jBvK3ES1vLhPu5FhQmIcT6yRsx0yIhSIsKdXqFngAbXpK4X5lpsRXro
	 AFTAyZMsMN5E0d/6Y1Jjlq4NXzay+NxYlAY8V5mMgQQxguwBN6Hpau3XO0Hk35Yur6fin
	 V4L/HLowqoDg1JxPbAxf93vN2xp9eDf+mxaI9KeJWuKNw2dVjPPt6h/u9r7ALl1GaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283005;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8yus5dQ4szj67jSmz3rRkayFdvFHCebOgrjwWSeY0Bo=;
	b=dIuOhLGO+5ci5HcqVoLAhkUsCAnTx0sAyZ5pWuQs997Xx3foBXqGZdDaZd6lmtNVBAih
	 JNN9X0HsxPOdBPTtQQl/cXH2A2wLRs5gGIqDveLwX4C3nIO6smc8vmg/kpUAIXPZOzJga
	 0EypNTHe3r9a9bIIYIs8JZ9rYKXda1lQMQkZDb27s+8XFg7kF8NrMAASmw0BGBOajxeek
	 8Q3GPsOOXaB1q/wiFtZkQ8Vf29Hs+ALfWWBMsa4qd0YxZ4bjb+kB8i6HlxnDEQej9siIo
	 mYIvCIfaDdixv5nI5B5KkOD2v+vZ38cz7exJhBTaxI6aUfBYbyu+hF2hV6Y62kiXOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U96N0RGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9D5606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U96N0RGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A20A1F000C1;
	Thu,  3 Dec 2026 07:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283004;
	bh=8yus5dQ4szj67jSmz3rRkayFdvFHCebOgrjwWSeY0Bo=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=U96N0RGJggfGKQFJxXJUkOWMMqAyMwDB/ajzEGUrmA4vU0ysMIjGFonOgCiF2MDz2
	 9WtFPyXl1jAU/zV+18oLZC5QPXsM6cLF+Pd/lMz3+v/JyWmXmm3EfFjlw58pdeim9y
	 LNTfn3zgDF5sboE8PCZpSeP0lKqs2evKMzKpMdfI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:42 +0100
Subject: [PATCH 02/21] lib/zlib: update deflate to zlib 1.1.4 release
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-zlib-sync-v1-2-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=2064;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=k3O854I+W29+bnOiIEalaErSSP1/5WAhogXenFz/09o=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUlkfN9SFnf+ZvfyEc5jWFTZZUyYZlwKHS1lHKxqOr
 fcqDLrbEcvCIMjEICumyPJlG8/R/RWHFL0MbU/DzGFlAhnCwMUpABP5cZ9hQf8pPW/XGUfatM0/
 rlD8XL9nafiF/wyzWaY9vpu6dcuy9vj0E8XPS5s570u6AQA=
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

The only change in the deflate code in zlib 1.1.4 was to reject
windowBits == 8 in deflateInit2().  This change was already done in the
kernel before deflate.c was moved to the current place, so just update
the version numbers and drop some trailing whitespace to bring the code
up to date.

The kernel is now in sync with zlib commit a383133c4e7b ("zlib 1.1.4").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h       | 2 +-
 lib/zlib_deflate/deflate.c | 4 ++--
 lib/zlib_deflate/deftree.c | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 78ede944c082..abd3320d7c48 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.1.3" */
+/* zlib deflate based on ZLIB_VERSION "1.1.4" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*
diff --git a/lib/zlib_deflate/deflate.c b/lib/zlib_deflate/deflate.c
index 8fb2a3e17c0e..1f5a40e8d437 100644
--- a/lib/zlib_deflate/deflate.c
+++ b/lib/zlib_deflate/deflate.c
@@ -1,7 +1,7 @@
 /* +++ deflate.c */
 /* deflate.c -- compress data using the deflation algorithm
- * Copyright (C) 1995-1996 Jean-loup Gailly.
- * For conditions of distribution and use, see copyright notice in zlib.h 
+ * Copyright (C) 1995-2002 Jean-loup Gailly.
+ * For conditions of distribution and use, see copyright notice in zlib.h
  */
 
 /*
diff --git a/lib/zlib_deflate/deftree.c b/lib/zlib_deflate/deftree.c
index a4a34da512fe..eee325ebc351 100644
--- a/lib/zlib_deflate/deftree.c
+++ b/lib/zlib_deflate/deftree.c
@@ -1,7 +1,7 @@
 /* +++ trees.c */
 /* trees.c -- output deflated data using Huffman coding
- * Copyright (C) 1995-1996 Jean-loup Gailly
- * For conditions of distribution and use, see copyright notice in zlib.h 
+ * Copyright (C) 1995-2002 Jean-loup Gailly
+ * For conditions of distribution and use, see copyright notice in zlib.h
  */
 
 /*

-- 
2.56.1

