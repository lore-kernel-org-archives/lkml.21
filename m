Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283070;
	b=feqf7FvlVLfRv40iMaFBOmWvjZ78i2xcZ8K8rTxExA7vTJLCSI6DAl3AUPuhegImI3sa
	 oV7zQ+VufD8ofWJfh8kDDECtPkScLaRZCgaqpxOBWDV5rPNX9fI4PdbOTBqeDZ3EmqrHJ
	 KzppbG1LPUcyaw79DEzIInOnKoFcA1LixSsLp1MiAh225/iPIT+TQj6ElpxXpZ7unepeH
	 IXP0fjyYgwpEt+V0t8kWPrF4n4xGFtp+5O2o7GkmDyAd2UPRyUfnXM9oqEiIxMIz5dzoA
	 O29mLqtTY5VYtqb217bfz2Lx+dQDTHIplyBDHxfxUg3V1kkCizaKMPYiO+2VydSsVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283070;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EWKXeAcpH43Veits1S9nDDHXahdkWuN7kzhJ7mbLhls=;
	b=JUQ0S5dffIOSVd9fj75NENc/XceQVX1W0PekY9r7Z/YIm754EDUmiHnFDG4mkHNskHB4
	 UHkFnXgyr8yQplbu8KVAeeljWAU/uQTn3Vw+czAyaXltRroQMaxNiqPEJwotXDUqKdIY4
	 IFI5Zg5Lb9HCtvKVyMGTUJuwHX8Nj8hgfgI6a4vlNn2ft5Uuav2gwsviwzPIoAGTMTFwV
	 KzZFhfsM50EZ8EnQXz8dAEz6egQzAVVYnlXPb72NOltIjAS4s6xMgD2R7cLgf7HgaadIh
	 75rHjM3ld9ZCNRMeISFtB8z8uaCuUUV2a4n1Al+b6c1x5GSa8L31+1D49lgRZz+IPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZNDajdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3729E606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZNDajdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5658E1F000C1;
	Thu,  3 Dec 2026 07:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283070;
	bh=EWKXeAcpH43Veits1S9nDDHXahdkWuN7kzhJ7mbLhls=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=bZNDajdN7EypBL3jWEP6DVU/KBFrUdzE8RYLeHEkL6UlxDAGwiaxqniXrC3hxTdQ9
	 fKGPQq+ZDLNH3SLag9YSLaSizQXjcM0zP7SgG/zjr4VzfETvjEXBzdnlRnfyyKsrf2
	 qoq+fdbwQeHZErYfmCRWkN9oRjnCA8L77G58r+8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:52 +0100
Subject: [PATCH 12/21] lib/zlib: update deflate to zlib 1.2.1 release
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
Message-Id: <20261203-zlib-sync-v1-12-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=952;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=nUBybZeAzpTAfV+WThvSb9edpg28QO4ZWMGVY/+U+7A=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUlmr0l6zzP5oFdlQ+bRr+o7UzI4lmX5HrnAHuT/U1
 skurjzQEcvCIMjEICumyPJlG8/R/RWHFL0MbU/DzGFlAhnCwMUpABP5+oBhwRWnkP8zF73eOllU
 jyH+1teW+waJKxjmcAjEzp/oY9t0Opr9yktH9u4i04iZAA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.1 release.

There were no changes in the deflate code in the 1.2.1 relevent to the
kernel, so all that was needed was to update the version number.

There was one 1.2.1 change that wasn't relevant to the kernel copy:
  - the WinCE ptrdiff_t define in zutil.h, which we don't care about.

The kernel is now in sync with zlib commit 7a33a861d152 ("zlib 1.2.1").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index e424b2e43abe..263463c5e3f2 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.0.8" */
+/* zlib deflate based on ZLIB_VERSION "1.2.1" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

