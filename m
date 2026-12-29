Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509620;
	b=D6ebBilamymJ7gJpwrwUeRvsdS4iihv1L0tFqy+sqaOkcq5QWUDXBr16H6tDyb3sWhNM
	 GuOBdHFG5DdL8xy8R8FIddOGnyl1hSus8RM+dJvK5Xej5/JMdSNS/2oJk3aJv/WYnzvIT
	 raw9AdJx1sSuaUkVAUcle8a84DtFqPumjdAuBC3UL0iQqyefpnHciRHw5ieUleebE7Y8S
	 UPEwVRcFIhW7V9KGwSFfgWsm3ZYcvl7GDv65MV8kw7xbAFPJsVXV1xWmMewP/DvxzBaQD
	 TGeji3B01s9mEnVAkEf4TmvwA6k3giugGJ8ePdnwjkpMYfnX6VP3csD5tFcrIRFMdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
	b=w55tYsvcfGHK4RhXSmeET0lirzXKQ3TZ2Pll/8dR82Uv+RAreaHW+18e4jDg87SDahub
	 eLeMfzI8nCffGsKCmfycyppHtM+KGJU99qympWoZ9mrv/lZT+BVvg9dr8GL3KjS+orISc
	 Owadr8bi69reWjNTMrJOcHbVnP0px8tQjIiry9CN8KUPa55rJm0DU8Pe7uYs0WU6G6sJi
	 4iVcnsNiF8c7xkIM125hirBAVVhZoRmAd9uYXzPFeu8BEHeoL9czgWltqf16yWGS6tRcS
	 r4Uk5e9iiDsB99T8O+cCvmW+pG005eLO0fudt4ogIF0MAAtg5ivGTzqKyvTRam2HvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atIqOukg;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611B2606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611B2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atIqOukg
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3620059a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509619; x=1799114419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=atIqOukg4YUxLDf9JefG9XIl+VCJ6lRcOQ4+2WgHBYyDiQ/2298yu2IIzl1ENxvKYe
         AuyL2llcLAlquwjpdlrqFHe8GexLTujqtn7e7OTDZwJSJ7kojw1H5n66rFJZKqsD1ikn
         SAcPf576TuB9UPwud8gieVSRlgc+0GwbhgEaotcQqN/AW7a0h8GaJ9HN784Pc42hRpwD
         +1rkM6mb5+y4Hg6eyeLEgqCTWxxXSiA6iS37OjDfn0yDtvU7mSvUzuZkKia5sJQTKYZq
         lHBEQeYwpZBfCZ0DCsJzBTc9KK1wE+cxxPG1OcpHq0D8SXIFDDZNKgLR7MYSnRS9p1oE
         6Jyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509619; x=1799114419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=WqhWTcq2DnOT1tC3hXdgkfnxxj4bMmRI2acxhpf66t4q10UDY6SK79ebI7gUEDS7KP
         cgPY4NWgQ00Uo4jOiF2XyfZLLF+hIVg+G3JKMQDtIBq62FWpslVETOtr9dF6Q3oj9Ssm
         5yca/PrumxYQ4t7FlOKI+PeUoRigOPbsfEJCBsLD1nyQm97IGD+k1R1nM6K6PqXLP+HV
         ouNd+Ia9DeVgRQ6+zFsnzeXsYgTFs/QapwyQH8NiUD/Cb18/wC/xXtiDz8GSJ5pbLa9D
         m21rzubFBbyEMPgVvAYZ3/LK38xan6h+XUWdkXpBTmCCIndFoVrkdcUU2pIBeex+KkCp
         jKhQ==
X-Forwarded-Encrypted: i=1; AL+hErHUnTN6YzjW5PXa2QmvYpaFp5jOhkWBFHHq2RGP77hWk4G40MUgZrHnWL5olZ6bFQHbQUOSH47sWU6s26U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ87W1ZkgeG1ZYp4/n03AibmhUEbjhJFjOMJjTYfUhFASUcycl
	oBc9VfMyYUYkGd8W5wp3lVBenI1Zk0leDZ2q/o1Rrh6/YCzFPr26XMTC
X-Gm-Gg: AZFdTZepb5GLvIjoE9qElsmBTu+1DNEa/vTyKcEN1O3l2Suvxsau5K5+F2+U30tbjoE
	L0Yepep/tn+D0jsM/AnqPM9MEp3fGgcLkguT1u7At25NNTMQ69gpzmhbFiedwnUiN92GgUtE767
	OShEYEGjTIqJPx0LSY6TeCL+a1dOPASZqzqh3WWgovCrXrrvy8qGP9jpYfm2nbzsllkK/VJOSUD
	559s3MufSTHVcgcoS+X4FgdVGHnB/A+27sJIYIFcbN5f62suCF6IkmmGSoYggBia0p3BDXqbIyZ
	660EuBP8A2J4a1uxYQXcJk4Cl5IMGnEJFRITjD5BZFSGFy7CsJnuYyDlMElSoKSvHu5SCZfGAo9
	rZDmLFhzTM2Hfqb+TWak3JuUbeijeOWnuuqJvgB/8Bo0d573Kv3cyLc6ePDd9G/GmZbZG4IGV0e
	SgyIlLD1HQAgH4gb15HmcV26h7CM+VqB1Sn3Aq/SugTfkI+B63RxlKqPpBK9Lz4d6vDA54KIWMW
	+FyJF4kCdJEYTEOIhTi5ekUSk3UH367h1u0Wty663bKcBLeF6a4+ar8864n5VJdg3Dcy+ftIdbB
	/UJFGhsnnamy3+AQU7wFIo0hJlK48aaOYFGcaNqMKnWpsfpfHPVoFaKJ
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr17173717a91.51.1798509618606;
        Mon, 28 Dec 2026 18:00:18 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm10626436a91.2.2026.12.28.18.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:00:17 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	Daniel Palmer <daniel@0x0f.com>,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] m68k: bitops: Use the builtin __fls() for constants on 68020+
Date: Tue, 29 Dec 2026 10:00:08 +0800
Message-Id: <20261229020008.1283396-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On 68020 and later CPUs, __fls() wraps the bfffo asm of fls(), which
GCC cannot evaluate at compile time. Even a constant such as
PP_DMA_INDEX_SHIFT is computed at run time.

Use the builtin for constant arguments, with __always_inline so that
GCC sees the constant. Keep the asm for run-time arguments, where the
builtin can make _find_last_bit() slower. A multi_defconfig kernel
built with GCC 16 gets 1.2K smaller.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Link: https://lore.kernel.org/all/ayLAE2gDYMPNG-i3@yury/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
v2: Use the builtin only for constants. v1 made find_last_bit about 2%
slower on Daniel's 68060; now lib/find_bit.o is unchanged by the patch
with GCC 8 to 16.
v1: https://lore.kernel.org/all/20261213072819.2694518-1-shingekinocore@gmail.com/

Yury, I dropped both my __builtin_clzl(x) ^ 31 and the xor in your asm.
The xor saves an instruction per call in most builds, but with GCC 15
and 16 at -Os it makes _find_last_bit() slower on sparse bitmaps: the
loop runs one more instruction for every all-zero word.

Daniel, I dropped your Tested-by because the code has changed. Could
you test v2 as well?

The ffs and bitops KUnit tests pass under QEMU with GCC 8 to 16.

 arch/m68k/include/asm/bitops.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..8536caf2fbcb8 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,8 +549,10 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
+static __always_inline __attribute_const__ unsigned long __fls(unsigned long x)
 {
+	if (__builtin_constant_p(x))
+		return __builtin_clzl(x) ^ 31;
 	return fls(x) - 1;
 }
 
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

