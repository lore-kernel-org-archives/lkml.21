Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283132;
	b=DOu5ohrEi8uR3S3rwFw7+Jzy2hxXWSzZEYG7LH0y83ninfYly3kb6eAmZJGT1ODCH7B8
	 DndYbJz+dvOwpfUMnt8cv5I5SNBx/iTXSPI70mSKOv1w6MsD+NKZ49RcjRXsP1/Ya1H5E
	 lZdWfoxR46ioeUAVPrQYEhYy3Nq3iJ5PW34CjXfNcmqRPhRCJKI74O0TODr9LhPjpZEU3
	 TQZqduVy+iYEPd0BlfiO2OpopLH9gR01Bl6seLxY/6fVojpeI9ZH1o01LIcB0LV0JtqHn
	 dBDlS325TbPwWU8Bm5oIAlHkq8btfoNvXpKtGWAdQU3adrEsPMhrwuDX7PP/bhtZaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283132;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bWrHIxX+SP/4/8s/Qfopw82thu7HBdjiOjCbyNGM+2Q=;
	b=HHseBfZp2i6Ic2iSfMeStzkI01L0sq1iFAoiEqvBFp4PlCDmExjJ/6/uLTshPVC5f6DF
	 xoNhglZ9sbsFpPPmRUH3UQXZwu2VSJ1jkoKld4clBCriZjgqt51pePP4aGTK3dU9+4BHe
	 u0E5knt26JPXgK8/JHN6nnDmZnEHG8GolQxHZWRUyATxnFBR77bY7O175hiW3bUDNq8KU
	 3cjE+AhPbNSs+xbOhKgze0aFRxO0BPQ2scGGjinYSx+UUlE3SHCyFbnhqo8yfpTN05hZK
	 G8L253eQSYk/lXaz2sqfyFUiJWJGMm/IS0mqv5hpqLnWfOfXdOKCS40wO5TPb4wkyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmoH2izY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F03F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmoH2izY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9601F00893;
	Thu,  3 Dec 2026 07:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283131;
	bh=bWrHIxX+SP/4/8s/Qfopw82thu7HBdjiOjCbyNGM+2Q=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=rmoH2izY38c4QNbx4NBVj7p6KhsuwlALKuKNeyq1xDozZi9KhSHHYvEoWV9a3Iu2U
	 luXuYIYhldlNRkxNqs/Fm90uJ94gnBcZYFRI/nHiolrM0F/fJ9dUjKfZAlWnBc0Uax
	 K8AUd7sB7f9c5M5u9k2q6PIZvRorup4kQ0WTzhiU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:59 +0100
Subject: [PATCH 19/21] lib/zlib: update deflate to zlib 1.2.2.3 release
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
Message-Id: <20261203-zlib-sync-v1-19-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=1954;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=aB+BHs+7ukdUpHVJ2CTpOJ2u5SEs/3rSUHdSx5j+n3E=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUtlx+W/2MB81SvQ66cxcPPf7HJm1tcZSZ+3j3671u
 Gg59c7cjlgWBkEmBlkxRZYv23iO7q84pOhlaHsaZg4rE8gQBi5OAZjIp1cMCyaVmZfdeDDxrcYd
 +eNmekeYz75gOMcwV2b+i+urKovOhuserV/R9v/Bn85L+QA=
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.2.3 release.

There was no needed changes relevant for the kernel copy, so just update
the copyright year and the version number.

The unneeded changes were:
  - added deflateTune()
  - dropped the USE_DICT_HEAD variant of deflateSetDictionary()
but both of them are not in the kernel copy, so not an issue.

The kernel is now in sync with zlib commit 6b8233bfe00e ("zlib 1.2.2.3").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h       | 2 +-
 include/linux/zutil.h      | 2 +-
 lib/zlib_deflate/deflate.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 95d90b51970c..2220e8f4bc12 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.2.2" */
+/* zlib deflate based on ZLIB_VERSION "1.2.2.3" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*
diff --git a/include/linux/zutil.h b/include/linux/zutil.h
index 3ad9a50e3e89..f55070c7b90d 100644
--- a/include/linux/zutil.h
+++ b/include/linux/zutil.h
@@ -1,5 +1,5 @@
 /* zutil.h -- internal interface and configuration of the compression library
- * Copyright (C) 1995-2004 Jean-loup Gailly.
+ * Copyright (C) 1995-2005 Jean-loup Gailly.
  * For conditions of distribution and use, see copyright notice in zlib.h
  */
 
diff --git a/lib/zlib_deflate/deflate.c b/lib/zlib_deflate/deflate.c
index f7ff13a15434..b2c8860d6591 100644
--- a/lib/zlib_deflate/deflate.c
+++ b/lib/zlib_deflate/deflate.c
@@ -1,6 +1,6 @@
 /* +++ deflate.c */
 /* deflate.c -- compress data using the deflation algorithm
- * Copyright (C) 1995-2004 Jean-loup Gailly.
+ * Copyright (C) 1995-2005 Jean-loup Gailly.
  * For conditions of distribution and use, see copyright notice in zlib.h
  */
 

-- 
2.56.1

