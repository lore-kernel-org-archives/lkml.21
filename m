Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563412;
	b=RvZ8w/nY32SGSLdNuwv9Tw4tXVt+QUvzgVWl5KHKkOCG7nLm9NNin1AOOT5YUkaFQDO/
	 zv6mA1g3i/8d6YEtGINFKL36IfTTbPnG4h9q+r0DQMpsyKyalRXS5kuepcAyDjIFeUGDp
	 mQtAtWD8wp2C+8b5Cygb1JMITD7Vy5CwqQRftIEb1Ocn+p9XK/W3D+4uA0tlW+HZsulOA
	 /mOFXEFRfju2sAaTMU95lpZ4vBD9CTUqtlw6J4Y+5Rc8E34LPoeFXRuhDhFv3t5NvD5oj
	 kkEUPmK0MfRm9M8grTvaSA+rI+mtsUgOlnPuEIEurz6BnvuE0yV12rNbnHcA/lb/Q+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yjx5mWAeKN3vmlRmf4NYYU9UAsv5sZ68ck2X3wRj5Ww=;
	b=Oh/Tdfse1KqYg1Z+El1NlBNFZlVqGvRGSHjRRKieNfm346MSxE/Kh0dEUMf81hmGfxga
	 /du+1cbtz8+mrkiCk5IlMCrbw1ztvqDkgkX4lA2mfD2rlM29608/0sxa8zxH/zVr3B6C0
	 kV6BnuOVDPVZyoWL6NUkmBaqPirU11q+GrDDXhK3lTsTDgcRYQUvYODwnsyKLLMtdfJ4B
	 0s2k7fHMPP8yGrbMXPAhJdLk3IwAtMtyXCeeoyL/skFErlrRPWNdt27kWw/cfjtET5S6V
	 6msNaQREbVRvO8AZ0jfEKDP9lwBAA+HbsVp/qSa5iInQ9BszuW78XZ/Oe59xvFAEjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/l2dONd";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A983B606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A983B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/l2dONd
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b098d8ce5so507696885a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563410; x=1799168210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjx5mWAeKN3vmlRmf4NYYU9UAsv5sZ68ck2X3wRj5Ww=;
        b=l/l2dONduegz3wsgvQs9xgwhknTFl2vGgn9yV4NrDk6YYvEiZKwUtZ1o1EPwsvFrdk
         qUInlyVnHdjMm81409lU2h3BUc06FPNS7F7TqYUdN2rli7UauNIBAY5898JFoKE5sB0g
         +mwp9LwfT3KdSChbs3EIg5IB1yl5O8fFqqqfzcPOFpKJ1Y8Y9xDUvbh4l2/hq3vURSJq
         AEyFaM8HRMt/F4nHfVV+QWwWTkCVxwqxTJVn5EN37Q7f3yYV5lZt0ZdMDzmhifjC8NHX
         dkEW3Qs05bKupUpQUGLgGdsbR8tiEqfX55PAB/zWtjgFHexvCBcq/cusmDP1RFuEZdZ4
         bWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563410; x=1799168210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yjx5mWAeKN3vmlRmf4NYYU9UAsv5sZ68ck2X3wRj5Ww=;
        b=HDtj59/4QeR7NrL77Loh91ooZVA8IMSwW1dd8B8KKvdXMKWPhdhjsOQsm8xl4EqIcZ
         wgiF+wFpKatEltPM588kbcU5Y2vGo02y+qEOiZCw9CTEvtLfO1BDS2nAbGI4WwO3gduS
         0EFgdGkosPt0cO64/ZfxR8FI3xQIJqjmAwkTCuuSNw97kfZ/95PK4HR5aPjEJ/PdE4MU
         swSxDyHyX+5BsRlo4m/ON4uZJFz7RUEJGkOz/JqfT7TUhACLQAygxw2fsMEILGfycXpB
         qPe0iqqXDR0InLx6RIFrMZQ4TAUZKLYW3SkETWQayH+tlyqafbyfS+AwjB8psb0Vk3T5
         xlog==
X-Forwarded-Encrypted: i=1; AL+hErG9ldyAb1Ymdd1BElJ7/PqxqXz0WG3lf4REwLylZqSA6jjHac0ZClIAaBET+KkrQR9+RtfjGtSoUjdu5DM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgYwpQ6RM3OlYBRT5/Nz+Z1PwZmjGCBPeGpdV4qw/c5AsXI2DC
	sat1Bft5DAVYo0n7lVztfBuBZT7a1trLfY4+zTL65STQamodPI/n8U5T
X-Gm-Gg: AZFdTZeHOHP4w9GPnivvay0FRAeyCW+DKT65Na95WRy2+zL8SvpTguMdzK+sF/Vd6sy
	HFXU16Mu/tut42YCFtLOfx0W3lZFTIvMfbc2eZKAjE/e7WQCGhbO2rFfLJlBxAZLZlQfCTzz+NP
	+4/cnFgmKFkOnmT5Tg4nNLt2xWd4SMs9MFaUL4BCmQqzJLwODpRQl+E9ybkztad/6yv87i5A7BZ
	WJhWyi0HR4e0Uoi7wdCqn1ZD2ZJ6Tynsw3lI8z8um53p9rhY3YPyO8T1fd1S+6wMr8gc4Pcx2E3
	s0uwfS8bMRmO3jkx3AK04tns0JaBWEf45RgOsYXHWvVG6zz+YI9ohu/+9Zp47sgQyNwcPAYqYuk
	v1FOXDuWJ4JqSly0NXuRIC+aCzr2LVN6wdR3v3GpiI1UWzTbSxoJCQJ9YN/jcX4XxpvI4B/2Wbm
	ad9bPuXaWqE+5ugy0PdGLJXP6buzIoMuY0uahvej2RCCNn9SYnKl7PBAz7Wnc6Td77nJwua1uW0
	xv+QdeVTdoC72wLvIe5QxV7uV9TdGqy+kV5uPoVC7F793kKoMIBl/s2rXGH2GdeLFtRMiPzpCBB
	xOWH9Z6AdBNEInRn3mdZzlHeUSFe4FK6EkprxHLYy+8Aiy6GlaBFKvPjAe1FU3HXzog5JDoerpv
	XoLFv+fbAoy421cGr/inm0hKBvNN5cSvIlhrJgP8cohoC+Rfc67gISdT5ALH8DamxezTk1Zb5+k
	M=
X-Received: by 2002:a05:620a:4049:b0:949:33a9:8eea with SMTP id af79cd13be357-956267c4ee5mr4367737585a.0.1798563410037;
        Tue, 29 Dec 2026 08:56:50 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:f4d5:5bc2:8e7a:cce3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2350481685a.19.2026.12.29.08.56.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 08:56:49 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2] of: Fix use after free in __of_update_property_sysfs()
Date: Tue, 29 Dec 2026 11:56:48 -0500
Message-ID: <20261229165648.82167-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229152509.GA2223172-robh@kernel.org>
References: <20261229152509.GA2223172-robh@kernel.org>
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

__of_update_property_sysfs() removes the sysfs file of the old property
and adds one for the new property without checking that the node is
attached, unlike __of_add_property_sysfs() and
__of_remove_property_sysfs().

When the node was detached, __of_detach_node_sysfs() has removed the
files and freed their names, but the pointers to the names are still
set. Updating a property then passes a freed name to kernfs, which
prints it in a warning because the directory is gone, and the name is
freed a second time:

  BUG: KASAN: slab-use-after-free in string+0x370/0x3d0
  Read of size 1 at addr ffff0000c0d8f3e0 by task bash/361
  ...
   __warn_printk+0x244/0x338
   kernfs_remove_by_name_ns+0xd4/0xe0
   sysfs_remove_bin_file+0x54/0x88
   __of_update_property_sysfs+0x58/0xb8
   __of_update_property+0x1c8/0x308
   of_update_property+0xb4/0x128
  ...
  Freed by task 361:
  ...
   kfree+0x270/0x564
   __of_detach_node_sysfs+0xc4/0x13c
   __of_detach_node+0x164/0x214
   of_detach_node+0xa8/0x108

This was seen on v7.4 on arm64 with a test module that calls
of_detach_node() and then of_update_property() on a node. No in-tree
caller does that: the overlay and changeset code attach a node before
they change its properties.

Remove the file with __of_remove_property_sysfs(), which checks that
the node is attached like __of_add_property_sysfs() does. The two also
check of_kset, so that __of_update_property_sysfs() does not have to.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
Suggested-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
v2: reimplemented as Rob suggested [1]. On top of dt/linus, which has
patches 2 to 6 of v1.

Until this is applied, of_unittest_update_detached() from "of:
unittest: Test of_update_property() on detached node" in dt/linus
runs into the bug: kernfs warns, and KASAN or slub_debug report the
name that is freed twice.

v1: https://lore.kernel.org/r/20261227145155.70808-2-zhangfeionline@gmail.com
[1] https://lore.kernel.org/r/20261229152509.GA2223172-robh@kernel.org
 drivers/of/kobj.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 71965765f..7042d2b9f 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -114,12 +114,8 @@ void __of_remove_property_sysfs(struct device_node *np, const struct property *p
 void __of_update_property_sysfs(struct device_node *np, struct property *newprop,
 		const struct property *oldprop)
 {
-	/* At early boot, bail out and defer setup to of_init() */
-	if (!of_kset)
-		return;
-
 	if (oldprop)
-		__of_sysfs_remove_bin_file(np, oldprop);
+		__of_remove_property_sysfs(np, oldprop);
 	__of_add_property_sysfs(np, newprop);
 }
 
-- 
2.47.3

