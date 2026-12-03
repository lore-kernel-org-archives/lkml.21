Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283061;
	b=U4RTnaNY0kDZHkEQMGSDA+xbEVV2Lpyh51EDQvfJwmAQQYNMx7aYbCWM5sH6ug3g1OZc
	 NmPKo6t4ayFaNK0ayXklPDATS9yvCRBOHoftJo2x6Lf/ejyG1oYXtUHCtz8Bg+WkHS8yv
	 fb1jWSe9Zsu5sou/+HX3cStmki/1pWEVurikix6BXsOgYr1rzV3OlSKt1Q6eRb2UFs6V8
	 5AV2WChxiZ5lDI6XSdPIZUbLxQwyfGwkViDaOT8fH2YDtoGDFtcU0UkYzz/XqKoc21MWk
	 xwudIz8jHMCHjjtLibc3j9/1ZPz6AfhKL8H3Muh2MvB8YHMDOrOTaCRKEXvJRHz2OzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283061;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nT9xfhdNU0hlN9ZdXpDZB8jSRhKCckDBP0yIAwXHTak=;
	b=lURC76nbzL9845yl3zqsRmvs0PnIevw+WoDHT2gQTWQ5EXay0fMECcSQXWO1XH/xitFG
	 mhtRFCz+RV3pGwwyt16P3V8UqEqcXPMnrmbNUWswzX5H3fOd5UaS2RF8wkuvJ0mvRYjdH
	 tSGa0FCHsGXx6PcD9DOsZmrp/HjgDFT861DoUcqwJCP4g4WmNz/hXF0f1ZNEbiUgYnlYK
	 WdMUnCmwwImbjhbT6HnA16W4h1JWTOsMMkpncqKTj5Nt7m4svSMZ3oHfGD76GTEMuIZMF
	 eLgKCNcnOyeu+Ktjpof4L7qwK15mK8CBLnPyQd34OX5V3wbm+O40xOFxa/sSNMrKH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YRGwSUIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4F8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YRGwSUIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CF11F00927;
	Thu,  3 Dec 2026 07:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283061;
	bh=nT9xfhdNU0hlN9ZdXpDZB8jSRhKCckDBP0yIAwXHTak=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=YRGwSUIh8NOhS0WBbJZnMXbhYfUeLKyS4rVN1iex1uJvA+SaUYhoExgMsh/I4bjj8
	 CqncarLdqdQ9uOB+9pLZ3vGZOm4LU2nLx5BcScoM1SFOORy1kuOthnPF8lpxy17e/H
	 lxy6UrAvKuAPQ9UbHft4BXnQHs79lsEMPxvGjxzA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:51 +0100
Subject: [PATCH 11/21] lib/zlib: update deflate to zlib 1.2.0.8 release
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
Message-Id: <20261203-zlib-sync-v1-11-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=1044;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=vUDugXOTDK26xYMqnAdqx6BH9lR/+bopvhOxZfxDkFk=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUlnh7zsVVXdabA2/eriMfTXr4SXzF7BKvs+anFF4R
 M9eXqamI5aFQZCJQVZMkeXLNp6j+ysOKXoZ2p6GmcPKBDKEgYtTACbyYhnDPPsLMx5c2Jkt/ev3
 xI9Ptu30mN/z6SDD/LL1xaFlpdYmDg//5K5yOfFl097zMwE=
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.0.8 release.

There were no changes in the deflate code in the 1.2.0.8 relevent to the
kernel, so all that was needed was to update the version number.

There was one 1.2.0.8 change that wasn't relevant to the kernel copy:
  - added deflatePrime() to the deflate code, but we never need to
    insert bits ahead of a deflate stream, so no need to worry about
    this one.

The kernel is now in sync with zlib commit a2506218cd8c ("zlib 1.2.0.8").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index fbc88c5e3721..e424b2e43abe 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.0.7" */
+/* zlib deflate based on ZLIB_VERSION "1.2.0.8" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

