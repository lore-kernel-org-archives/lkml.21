Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672042;
	b=wczkZ3QJr3CKaMQWcxn6B5xPpGNoDcX0hPa1WTniAi6pNoPNIfypn5P04m0BlWznkgb3
	 EhFYlcPTGddtMqjMHP+ivtex4v39YETdbFNnlEyHRmr5u/3dtRKyzqh7LH18Yl8fNPJf+
	 HiuH2Uw1wCTsxmbRsym/AFerrLqG/ukhPQ0K40vgcg+uEpEV2L+5LpxMaeNlDzXRFS/J2
	 BO1x4381HF0NraZFfBrwg3SNf/5LLBqrLeBYl1l0RwVn0sJmCeEzeeuu3ATMklsRp3edG
	 tQDWmSEn0crGKxwx8MatnxsErgd9b5zlggt1CF6nXL7sNF77qoNc4N3bU/u7jp54uqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
	b=jzGBzj58uZ+BulsK8sIUOBTZa+Zv2NXeMm0aEM3v79fr+ZKYAB6ibqruUPfWfb7GgDSK
	 NpjH/BZz5OMi1LlP+99noLednCwcKfc/uUbqjC6I9VozTJNVCkGPhZwVibZnj/MvzM7QZ
	 x3sLJhtBDdS8KjVpLMLUslgydHxhBbi3/8KmwSiYwNJhXXRKG69NPsXrc8CpmQziG4MIi
	 IpZaOKVDtlS593oamz1JymF0Y2dtM+qyvsjfe+DtOK10fMZVRupLu+W/YcU+Sn13YGn7u
	 kdsK4f1chwGX3vt1xu+p78lMubL6YEEASjrAaUbgipHGxt+ZWmCiAlOoy4PoSmbO1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hvTt4AVF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72BC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hvTt4AVF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3142078f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672040; x=1797276840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
        b=hvTt4AVFBXI2FAujf4N6qR1PNafJMyrl8ECqm4wYoXXlSAr7HPOXflWR+wRa37nZn7
         SedrAAT0qsPOajFbeitnyjHbV55N5ZNLf5eFLbj2IKDxVU/cSnzlbp7JkTflVH6Ni/SR
         56dI7avc6FPSjDDrm0wYhbEF9Sk3O3sQMG8NlMQd6i4TujjWeKAKI2lzvgWC1ATOwI1M
         /J99qfjxQ+QYU1D3sZ5Qa73SI/P3KhJ7XZ8SWijSkq2gyRV0L/JtgTivUohcI785SJ3N
         N+eSvgrpm+G6fC21rymP+VG+AdCQ68y/I6wG5CxUFmc6jqDiDmfCgpx5CmrAGUvq215J
         GQbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672040; x=1797276840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
        b=YsgZyh1OCNRnHwK2yIyCjwYQwdv5RL2YHUmfgAu1EQ0MRXsP5aNlxmVYaZVuhm+kOu
         MTzPRKMD8DdHhkgjCbeR0ma8CKVUsa4YytLKDQKRdAxHCXxSaeQFsFIiCmgT3uwdcgmy
         ZwqYZwZK4lB2yoxFQl2GJuD+00UTe3kBNWRzwuYia3CF6igDsnA5ynFjM1oFQkCbbSU8
         xjP47Z53sARIEDs2aZvPuHzKETMD+xhTtmIaCtgFPQvzmD+eSS7eofbRlsEmo0QnH40+
         8jKBT9lIM52nQ4n3FU3XsUyddgXC69/+F6mPf0b2DPAtb9P/FYYCQ71yAXv0i6/RkCbz
         U0sg==
X-Forwarded-Encrypted: i=1; AL+hErHPYhNDViVsYlSPsS/moxS0m+k3JZOPjiw54E78EXvhpuY8AFy2u6HDwA7KM36ek+uWu48iABxuzLxn924=@vger.kernel.org
X-Gm-Message-State: APuU4Z94ad3qAiEfLxkoJAw0rIChtufAbon6p8Ad2vH9++yq9Rusl0IM
	z09qQtruU+/8Ch1TUtO2NFx1vS+jj1zdVk5+IzEFrf+YRrIaV52GsQJI
X-Gm-Gg: AZFdTZffv+dSTjAKjdUrfmt0lqpWyVc4Mo8ySEGm1+vj4p4zrjCples/qeT3p4VE7+u
	hlgcFGlqmRPRx2Ac52hE1zUNEu+OPqzQ2lriEDt/OQYYvFyDfIh1z8ub2fjERLa8anloB0vhx8V
	E7RIgogJcf8A+GIKHc+LZeJ3CLnmJSMVqckqCRlAljQEau45qfeb/7qybIwzK/Ma4OjPfARgzGG
	KmhKiVxSS+05smqA6Hwej1eXtmLtk022jFJ+nLvRaZb6/gEMSFY+CMK1Zp16uItkX6QxPMYKQa5
	iDXjv0MpnQBri6MbPF2LbiX15EX3o7NKpe75v0AgxpcnQ6viOExefPLNqIU8yP3FDT+2GwYlDbY
	gCKXKO6+V+Q/UhJHciuwXeh7JnhZItOxVLan+IkDRjEAqQoto4rI+Gfnr5TlKgaien2LJNsUyBk
	F/ZlCr2tiDktFkU+dkEAXomT3yZM7Qcl5H0tkCZs71eVsBcdg+FSwBHnsnmSdEMgBZGGhTn5k0I
	aYufWkWLAQNbmNQnwhqdonvdoAe8oXSPMElRTKW848l01U5mx5Lk+HOkMSnLRC56rBlLF6jRl+N
	WGZC9PAkMTVol1AGHN1PNb7Ax2ArkUZ9kzxSnjOoqpqHxhQ+6IVcd9lTflcr3BGJlM8FEBR45qG
	cW3UWFpfLfViCNG1UA24a2qDdGyDibEObmXuzZbPn
X-Received: by 2002:a05:600c:6612:b0:4bb:e287:f4f3 with SMTP id 5b1f17b1804b1-4bbeb896132mr222781305e9.15.1796672040073;
        Mon, 07 Dec 2026 11:34:00 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm26099049f8f.33.2026.12.07.11.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:33:59 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Graeme Harker <graeme.harker@gmail.com>
Subject: [PATCH v2] m68k: delay: Fix rounding of short udelay()
Date: Mon,  7 Dec 2026 19:33:53 +0000
Message-ID: <20261207193353.1754593-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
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

__xdelay() takes the high word of xloops * loops_per_jiffy and only then
multiplies by HZ, so the loop count is truncated to a multiple of HZ.
On a 16 MHz 68030 (loops_per_jiffy 17792, HZ 100) every udelay() below
57 us becomes __delay(0): measured on such a machine, udelay(10),
udelay(20) and udelay(50) all take the same 8 us, the call overhead,
and udelay(100) takes 67 us.

Multiply by loops per second instead and keep the high word, which
truncates by less than one loop; __delay() runs one more loop than it
is given, so the delay is never short.  As on x86, a factor of 4 is
moved from loops per second to xloops, so that the product
loops_per_jiffy * HZ only overflows above 2**34 loops per second
(34000 BogoMIPS).

Measured on the 68030 (1 s of each, timed by jiffies, interrupts on),
time per call before -> after:

  udelay(10)     8.0 us ->   18.4 us
  udelay(20)     8.0 us ->   29.4 us
  udelay(50)     8.5 us ->   62.5 us
  udelay(100)   67   us ->  115   us
  udelay(1000) 1020  us -> 1080   us

About 8 us of each is the call and the 64-bit multiply on this CPU.

Signed-off-by: Graeme Harker <graeme.harker@gmail.com>
Assisted-by: Claude:claude-opus-5.5
Assisted-by: Claude:claude-fable-5.2
---
Changes in v2:
- Drop the ndelay() change, after Geert's review: it made long ndelay()s
  16% long (5 is 2**32 / 10**9 rounded up) and gave short ones the
  64-bit multiply.  ndelay() is unchanged.
- The table is re-measured with the form sent here (v1's table was
  taken with xloops * (loops_per_jiffy * HZ)); the udelay() rows moved
  by less than 2%.
- Finn Thain measured v1 on a Mac LC 630 (68LC040, interrupts off):
  udelay(10/20/40/100/200/400/1000) went from 10.8/19.7/37.8/92.3/192/
  392/973 us to 11.8/21.5/41.1/99.7/198/393/980 us.

v1: https://lore.kernel.org/r/20261113143832.168233-1-graeme.harker@gmail.com

The 68030 is a homebrew board whose support is not upstream; this form
has run on it since v1 was sent.  Build-tested on m68k master with
multi_defconfig, sun3_defconfig, virt_defconfig and m5208evb_defconfig
(the CPU_HAS_NO_MULDIV64 side).

 arch/m68k/include/asm/delay.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/include/asm/delay.h b/arch/m68k/include/asm/delay.h
index 751712f8beea..07025e117bfa 100644
--- a/arch/m68k/include/asm/delay.h
+++ b/arch/m68k/include/asm/delay.h
@@ -57,14 +57,24 @@ extern void __bad_udelay(void);
 
 #else
 
+/*
+ * xloops is the delay in units of 2**-32 s.  Multiply by loops per second
+ * and keep the high word, so the result is truncated by less than one loop;
+ * __delay() runs one more loop than asked, so the delay is never short.
+ * Scaling by loops_per_jiffy first and by HZ afterwards would truncate in
+ * steps of HZ loops, turning any delay below HZ loops into __delay(0).
+ *
+ * As on x86, a factor of 4 is moved from loops per second to xloops, so
+ * that loops_per_jiffy * HZ may be up to 2**34.
+ */
 static inline void __xdelay(unsigned long xloops)
 {
 	unsigned long tmp;
 
 	__asm__ ("mulul %2,%0:%1"
 		: "=d" (xloops), "=d" (tmp)
-		: "d" (xloops), "1" (loops_per_jiffy));
-	__delay(xloops * HZ);
+		: "d" (xloops * 4), "1" (loops_per_jiffy * (HZ / 4)));
+	__delay(xloops);
 }
 
 /*

base-commit: 49ae098fb83e7f2d3112994aa432a81f6f532378
-- 
2.53.0

