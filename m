Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196600;
	b=sBPiLtUtn0xQgmCEH71JclpvPgyHG5DtxTKDWOQ68D6D+DkEBEN5yWO7yYmsNaZa7Nfm
	 caUXKdKnGLB50v6laE5WsCLf5TeEhBJSUtA35J/9Q5FHxE7qxxV+kYPVzjo3iR+4anJGu
	 f428+3buFElTHbTedou4I4S2p6tUMdFVI/TiOL4xFxbSijMIRqzD/2+3Cc2+xJaTTiC9G
	 TDsAcH1DzZvtJSvTIBVIKZ9u3uGrulxfOS3J6zye6ZLUcjeJ3FzeP6Vi18/tHDEYYPHT+
	 27m/IHOubVf+uoMplGyG2wIPyy4wTUC6j6PhbNzT8jmQP4CtuwCtSQbzl/4tbFxSolA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196600;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LR0+keKzieIe20y/fGYIyqOsCHIgXpLCwFu/SOvu5f4=;
	b=j9gJwXIocgPrzhWe2VR1nk17aJVW8phlV3cfxr/Urdi7xifdTBVpT9ZiqQevQiCLSfCv
	 oGGGX5lYsHkr6SYn3JJtqyhlMprQqjxqMwiCP3FpQQ9o0ttkvTJFtLPMiLNrMlsefdpD+
	 CsjmoKROE39d3l6ShIOGK+tcT+6DLdukFFENu3DNCroUw4cIgsIcNY3mhfUhrxIuUidP6
	 sEwZBHhQwfrBTGXCOQpTarc8UCWxnj9rlxQ36hYlyYHRDkK84KVarfbRVhxUwdCrp7oZs
	 ealFx2xYMAI1IFldYOFaedaFhEnxplQ3hyFstTeWOKRG5RZ2Wn/twyjfAkSlBKcQKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AdgYvxds;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4A7606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4A7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AdgYvxds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796196597;
	bh=SrpVuKAWFLKvu/BeSyXfyvqmDLVMnHDVL8WHe7WviTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AdgYvxdsdJVWylA8v28VSIhFbelWJYu/G/FrGSUItBcfl8FgSXGYo6RttBnvTkiuD
	 wVc1UgrmUzOpOg+FGtYkjc5BKqDtuy6cGbLs5PV/+IxI2FtRW4My0cwcBeZV66//wt
	 6TihXIuo1h9z3+QuY69tbvi9wBedU1yu9omLSuCg=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 02 Dec 2026 08:29:49 +0100
Subject: [PATCH v2 4/4] tools/nolibc: remove the open-coded fcntl() in
 dup2()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-nolibc-fcntl-v2-4-651ff5781baa@weissschuh.net>
References: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
In-Reply-To: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796196597; l=1167;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=SrpVuKAWFLKvu/BeSyXfyvqmDLVMnHDVL8WHe7WviTs=;
 b=g2zXjGiuajIvgXmjv7X6EehoPvVtgaktx1P4Bb3gOImaUMWh73QtPlqN+ZKVSB0PM48fNKf29
 BAYmFc+GBlCDxk88bYKxxgzT1st2lMzTL6D0y0fjqc/uPhbNOo04A+Z
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Now that nolibc has a proper fctnl() wrapper use that in the dup2()
implementation instead of the open-coded logic.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/sys.h | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/tools/include/nolibc/sys.h b/tools/include/nolibc/sys.h
index b63fa6c618c5..5cd1c3ea9013 100644
--- a/tools/include/nolibc/sys.h
+++ b/tools/include/nolibc/sys.h
@@ -29,6 +29,7 @@
 #include "stdarg.h"
 #include "types.h"
 
+static int _sys_fcntl(int fd, int cmd, unsigned long arg);
 
 /* Syscall return helper: takes the syscall value in argument and checks for an
  * error in it. This may only be used with signed returns (int or long), but
@@ -262,16 +263,10 @@ static __attribute__((unused))
 int _sys_dup2(int old, int new)
 {
 #if defined(__NR_dup3)
-	int ret, nr_fcntl;
-
-#ifdef __NR_fcntl64
-	nr_fcntl = __NR_fcntl64;
-#else
-	nr_fcntl = __NR_fcntl;
-#endif
+	int ret;
 
 	if (old == new) {
-		ret = __nolibc_syscall2(nr_fcntl, old, F_GETFD);
+		ret = _sys_fcntl(old, F_GETFD, 0);
 		return ret < 0 ? ret : old;
 	}
 

-- 
2.56.1

