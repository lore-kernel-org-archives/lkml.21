Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599566;
	b=lZ3Ct5hqVx0CMSqBJ/yOBFVRxtATPAyCKCX9eXM+r0157RvTTccj01fIO9MN1M0C43SI
	 a9iaRHD3tcYVi3IRRsXec1rgvbo6cnKvrVTeZX+nU2N6Go1JsdUw5xhJfGFOlbJotdVT6
	 aJSITMHQCbptywq2g0AUaadfY6QBIVG/GJeZnvbioX14YmrrA+4E6MROHQPZCNe9uNrKI
	 a43dywA8Tr4ynkCP9kw8wXeSKE2egzSSEdyE0+2XKRFEnS6uxpgnYcKvlG9mV08y5n8XN
	 exg2qo1LgxzmmmjFXfNP9uSu6HKBKEDqpd+AI3ak0YCT4EQV6D4pl5eXgDeKv63od4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
	b=LqvijHFkEhFjmag884bVA/BhpTdCS6IKfAV8vJisj2guYo9X56zNXQOdkVXZP/nL0WZf
	 HGK2RC36Iiz4J5DfS9G08pV0AXBpAkWurQpKNGWCcmANTI2p9xgSSfJGemS/1gBS4RYu7
	 SnsbDheRfRNpZeR1jDV4/czxzE98hzLclGwQo5pOvn3RJ11SZzS+EwAYFGGWcy8K1SC0c
	 2BGv4MhenZo6v57RzqtN2g85UxXLuexiD85wcj2huDm/VKzTU+UdkCJng1YDSbffqgk5M
	 M6oKbNBlo3orZXAxjTHFpFo94wDuUhc/vdWJHbp18SWLq1dQ8i8UDpKqs7VF47HzgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=asGAQ0FF;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E7606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=asGAQ0FF
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso934683a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797599565; x=1798204365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
        b=asGAQ0FFu62MH58KTVd0H1amFeIOQU03HOCrMksoL1OzwBSfzIDwCBLiFlZsbmCJa3
         k0QtKCqFBw834PPjEsUJ31GtMZk52VFitkGmT7QkvQLqv6x8gYZ+GwMkrwk3/9xdFCzY
         tYxqQjHV2DtANUvOiOsJ/3wVWhBnexDmmBHIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599565; x=1798204365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaQk92ZeEKGEWViWDGXG32Zrw4uAwYFtp9T+vMPmlhY=;
        b=E3ZecAs7eYPucVQamrdLNjNrBrs8fLUshSozxQUneL73eWDE6D2zwEUTM4LnECMQuV
         71/dcGDHKJ4E90CTJpZ/OJkItGHeHCdq9K714GAdd+xR4UJDzUlT3WYZHXI4/MJunF3z
         MpYOur6efT05+bt2v7E/AZ7NYBhZw2nPausochQqSxLNaRGGjaQJdlyrftcfQHLhZUy3
         /wy1tfqFu62prWmhR3iBrhTnKVFykuohrQQecswmTkSLMtMjy2q3yj6vzNOHt35Ic7Ce
         oLSihdv3jy+JyW21O5GaobSOGlMBn759T1nZhCu/yUz90nRJLAD/NcQQKfUSionG2FQa
         sHwQ==
X-Gm-Message-State: AB4q+uE/aqi3b6x2l8UKuKHC8huWK37GpDVTfim+oXMnm0iC11aH6VxI
	VxLmUaKFeoqwQKIy3Vre7oB5YsU1xAja1KCym7dn3Q8wxYHMhdiMXkAvY2wO+a1/JkU=
X-Gm-Gg: AZFdTZeoymt5rzj1Khiz+ZWg8mNWU9DZWlqTPgaKxSxz6+62mdHCVO3Msh4rtkRu7jG
	XRlFPkOh0CU8dzTFWr4o4lE8LzuQx+ltGfP4KewU3vQ0eFhiVm9MxrL6Hp2GrsUmkE/2jJGzthK
	Ws/XR7tC2/4+uo/vgxZ0dlUVJ/flaEkr4ukPabZfwxeeD9DMmX2XqwnwTciWSzkn1ZhJuR9gkIj
	6UIOX1jmPCqTBIa9yyn4LtWSY/Exe8u+QIouGdazyOOpHJCWLrQ2wezzAQCMpXLGpbpl3kjpI9i
	bldEpajJZ7FnyFx6VdGQL+R15GpQC4FfXhd4EuY59/0tdMFUtD+w+nc5OmoqBRWd0iSNeG68Hx2
	SEPEIhhYqNZ8G0TUb/RI+xnpmj5xiFXgbc7ZwmRh74tRgBz7XNvPTJ3ByeHCPVTAoHSMhMvCgPr
	RpnoXsTVQg3ZgQ2cWFe885pfFbSEbYC3MKBQhF5CYutPyhTbo5L4Yb4IkcKB3ljXbUc6qFOsNB2
	NDbJYX6rn/kNuS06xCi6rGLznPdmFMkeqAjQSwnIVhFWo7XvTa2cnFpwB4CsBakpiYz4jOiRmIy
	CLJtJYZamyDC7JkK0J0BDDHdsFNT/3bWg63D7kcmtOnlwTv3n/rIXNw/rGowXpStHaS7vQRP2is
	EG4PmR4/3JybEEt3rHUV50boNnNX8tyPfMUmj
X-Received: by 2002:a17:90b:264e:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b9702a2162mr4300954a91.48.1797599565170;
        Fri, 18 Dec 2026 05:12:45 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22493324a91.6.2026.12.18.05.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:44 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v6 1/2] tools/nolibc: fcntl: Add fallocate()
Date: Fri, 18 Dec 2026 22:12:32 +0900
Message-ID: <20261218131233.89595-2-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218131233.89595-1-daniel@0x0f.com>
References: <20261218131233.89595-1-daniel@0x0f.com>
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

