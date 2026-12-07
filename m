Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676562;
	b=kkEKUI/v4bLHjP+N5LNvBqrFVSZwr2iYsbAUZwtKFF4IC5PzxjidNvZAbz2U6gkQhzWP
	 xRY1phYYKyS6x4bVM58dSafci7D17M/luXazSpC9XXxQr8YByTWAkQMpzW2AfaxQzOv7C
	 iei4ImQU/NWYSgiW5ZQZ9fVV+v8HMCmH9yTAOuhKbESC/OcOIP+b93zxAezfahztp76UB
	 E2sNKYi2B8kaE7isy9zppH7d4bE2GXRQ2v6eAlVox3JUuuAu/dAU6lHXBEWxxz1gyRpQc
	 I5c2Edc+L0BYgky/wyExDpLsFsV60g7IU1T6UTRK3Mz/+NHb10wzsKjZK0exkq3A+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676562;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l3UI8zgGpByJz7DQz0dBjeVLb5/YXvRlOXn9GbXaOEs=;
	b=s+pC9HFK4eZFPAQXR5mjuSQiX/zaKi/t1dtCwNJspao1XfHfClMhIeuybRb2pFFL3tUW
	 azQkiJ/J60XvAVa1hQkvQk4SctEKhGUFlkf57S/vJW/N5R1Au5WHo7PDKZiEd2y9N+uD7
	 EO2w+FG6vIOtTHTjD68Nxb0ywgRt/fxgmi8Ou0CN3NW+Xu0sG4izoLJtdcyh+hChatSgH
	 NMiPM5uASk9IW4HE1AVzbpIBnZitvCq3nzmCOff118l9xoOVUnLTeQskMFiCwY82wrr3a
	 nerge2LRGzQBrCSbegai8kbVCcg9LcGsxeFwPSeUjrnE2lFnkTGV4k45tyynIE1F0Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=BHV2yqCE;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1EE606A6A0
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1EE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=BHV2yqCE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796676553;
	bh=Eo3FCzIoaI7Z/BKZ8C6ds1V39whF4UbIkVUHuuWPPdU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BHV2yqCEQ/jlU67L62/G5jNmbceHWVSC8VVFxPu+NiStcCqJSx5BlMKtb/LQdu+ks
	 DlKzEKymMggHklnBIZP/S8g3OUNIkPdXXvw+vGnN2QWkXyHz6lcH931voLgMvNO8gS
	 uoWVKitYhg3vlql1aSqLTsAkCZqJwN6a4seBjOIE=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Mon, 07 Dec 2026 21:49:12 +0100
Subject: [PATCH v3 4/4] tools/nolibc: remove the open-coded fcntl() in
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
Message-Id: <20261207-nolibc-fcntl-v3-4-71bcb94f63e8@weissschuh.net>
References: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
In-Reply-To: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>, 
 David Laight <david.laight.linux@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796676552; l=1206;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=Eo3FCzIoaI7Z/BKZ8C6ds1V39whF4UbIkVUHuuWPPdU=;
 b=2FFaFkPN6DEcndRtIM4+Bzd1OIAfopfgJ8Sf2ND+xZpNsymcDpA5p9MXHqXvybadCz1AfNvAI
 xg1i30akniPB9tqkvRg3dQM0XhfGWb6J1HLTsfv1EdAOGSL9oPrVbTN
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Now that nolibc has a proper fctnl() wrapper use that in the dup2()
implementation instead of the open-coded logic.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Reviewed-by: Willy Tarreau <w@1wt.eu>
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

