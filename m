Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509775;
	b=PIyMIsCplFOuYsuQ3dBEVCSE/IciD0lc7VyfdDyuUScQ1whFwDlQDI0mDeBkLemH4dzr
	 HtMMcEiJTYk1r8ZyzGrSig2i+9E9Q7TvELjvISnraH0hEKLEWzGeYbchWLBeS6EFyTnUr
	 TAzDUoOkCi6vF+org7IevGCYZSM/NpdjISlbsw7Obp9S+QSeNwwKhjWlA3w2IXst0d+N7
	 ZpDT1AoTuSUWdZ6wx3E4coZSLpfbcYHJ33BGTxwSvTNOXdOzBjfeRECLc2wbf/+uge+wA
	 8SOlV3gY6Qyj4OfjJB8eUrzWG3waQZ9lSx7S3/KxdYADhNwGNmnw6bnwYeSZNCytpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
	b=pqdcRXpqwSXPpABC0aQg47JwC42ElEQUUrhOvKFh19XdCe5V1pLn6G0eNDywLepi7WmF
	 U0s8m5jD4mT8AzO87adVcfk9ZjwAuWCn/MlKX6cqo89Ug9IwRrwTrw1F/N9QVy4+ABgvn
	 mfTT4Sl0gAr9wct0aAlVw4djo4OGJKLiMwA/RVc+Iqosk4TjR0D4P110mZK7mnLidNeqO
	 3nX2gzNaODzlHz/E3FBQbVfifD4OyG+iJYhCaJPsFpw6tiZjTh9ffj5V4Be6hIkrOPCZe
	 cu3SzvmudpS7nC8gs7V1vE0i6BLbqjiM1yu5Ir3+Esa+A0H4gZhIzfZjgpnj9oPt9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=C63XBqFT;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC5F606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC5F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=C63XBqFT
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so873320c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797509774; x=1798114574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
        b=C63XBqFT+yfYX+6rU2rF97vxL1nsgWjp2+y6qd2OCNZG6PDAXRptDQK5AklPMZU2N6
         faGUo8iIJin383MOSOJpDyDQ5YwvL5MHmvXwbcevqNU5HmICs9jpnwBIm/dfUGC9/rMl
         mASFU00ju8qKyqSvUt7Y0QrhbYi15G1GKLWzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509774; x=1798114574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
        b=kk9PKKuDuUpbylcRlHsHZVdLcDenAnjJzVkOnxoPio1NgHyWGPChxVGbjhhlMAXxLX
         Eyg0mSoqs30/XwoLB4Ff/WDXNSviSZxtfC0/v1kwS9ejXtN0UzAe5uhaO1XJAJ63qQCa
         /SkEge+1v0qBslO0+SLYxtImx7Gb1jQ1oopBKJfNkCQMPa4vDgtcgAGxSnU6fU9F42uS
         vnN3tz7mUr9/DrBej5whgE5RDpmBEyP6OzTAd4ohNHMVbJ6hl9a8Dcx2z/3WvZpZNesI
         c7p79tokz8yl7vYV9js6FZPwGeQHlIh+ZKgGabRocMfepyAKBCzS+PuPCuNym7OhCSR/
         zQsg==
X-Gm-Message-State: AB4q+uHrKlCWg8GUUZeAwwZyHj3NjjYuEdyZ8CpPdNtkTMu9y+BKAeNT
	tkZfAzRil5uO9XsK7/ILAZ26yG6m9b6/5AuCZvy96ACwbih6ibiprmLtMUAiLlZRyi4=
X-Gm-Gg: AZFdTZcffoHPiuRG6fvAI0ZyJeGy/gYnlhTG2Qfmxw4lXDZ6Q/8BDHHy0mxtlbwbQqy
	14YPy4FoTzFqNcoABJ62llqbsWHDzvlBeG0vZHdemy0bQUd7ETjyg5E1wNj0kh8PdApU8eerMnT
	sZ4MnRRWu75JpTX+C4w2iJb2PVj77Dp1aqel/inSzTSscHB6cWcspagpoSm5jRNC0KR2Gcb59Wd
	kL0vZSh3p2Sgwljl3mzkB5ntn7jSejDLKhQ3PMFWFDIVUepbye87znkvWmh4U0VUQoYgp6G/28J
	zvIeVuEawe4owSLklllf74FQ3sUDuM2KN6IWXTFy3cNvUgWJQzKtyFs7XVtttZoIP6jmyhrZvdV
	4BaqkpRpOn37OHJWBjH/5EphVB54K4o1dTDhif/ENcZ1IvzFEvhafQylmD+x6MrPgqDug3Cg+e2
	Rp6ERXyS3J6dtcHHrs8jKxP1hQq206Ajiv7ODpsHKwyoc3qTPx+NoJ91igvS0LedBgA2BYKEZA8
	j4X36OZciXEBao/YWY10BZl76+rDRS6Ndtn4qyX8qNGM2BGj4/a92y+sP7yvX8df66owKh9y5Gf
	3O3pHXST18EEM/fFMZgPJ8L/x/dAQl/abFUNpnspNGftYaqP3dwv/wnlSXMf+fMdxNhYIJM2HLh
	nwqVeZ2jFVkNCGXXGLXd2DFWOLz+5cQeeIEwH
X-Received: by 2002:a05:7300:1826:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a71e87ecbmr2274059eec.0.1797509773923;
        Thu, 17 Dec 2026 04:16:13 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm12185083eec.2.2026.12.17.04.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:16:13 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v5 1/2] tools/nolibc: fcntl: Add fallocate()
Date: Thu, 17 Dec 2026 21:15:54 +0900
Message-ID: <20261217121555.4185061-2-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217121555.4185061-1-daniel@0x0f.com>
References: <20261217121555.4185061-1-daniel@0x0f.com>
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

Add fallocate() for allocating space in files, punching holes etc.

Because the arguments are 64bit there is a little bit of extra
code in the wrapper to split up the arguments and jam them
into the right places for targets with 32bit syscall arguments.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 tools/include/nolibc/fcntl.h | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/include/nolibc/fcntl.h b/tools/include/nolibc/fcntl.h
index d4b6af60d4cc..74344a8e570d 100644
--- a/tools/include/nolibc/fcntl.h
+++ b/tools/include/nolibc/fcntl.h
@@ -14,6 +14,8 @@
 #include "types.h"
 #include "sys.h"
 
+#include <linux/falloc.h>
+
 #define __nolibc_open_flags(_flags) ((_flags) | O_LARGEFILE)
 
 #define __nolibc_open_mode(_flags)							\
@@ -71,4 +73,26 @@ int creat(const char *path, mode_t mode)
 	return open(path, O_CREAT | O_WRONLY | O_TRUNC, mode);
 }
 
+/*
+ * int fallocate(int fd, int mode, off_t offset, off_t len);
+ */
+
+static __attribute__((unused))
+int _sys_fallocate(int fd, int mode, off_t offset, off_t len)
+{
+#if __NOLIBC_BITS_PER_SYSCALL_ARG == 64
+	return __nolibc_syscall4(__NR_fallocate, fd, mode, offset, len);
+#else
+	return __nolibc_syscall6(__NR_fallocate, fd, mode,
+				 __NOLIBC_LLARGPART(offset, 0), __NOLIBC_LLARGPART(offset, 1),
+				 __NOLIBC_LLARGPART(len, 0), __NOLIBC_LLARGPART(len, 1));
+#endif
+}
+
+static __attribute__((unused))
+int fallocate(int fd, int mode, off_t offset, off_t len)
+{
+	return __sysret(_sys_fallocate(fd, mode, offset, len));
+}
+
 #endif /* _NOLIBC_FCNTL_H */
-- 
2.55.0

