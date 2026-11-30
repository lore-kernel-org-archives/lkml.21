Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025251;
	b=cVwcePzjbsggKi35MpVEEQjxMaGCWn404mhBeQvnI+Ix3qcdUXIPN+kvor5MPkSlhoyU
	 TbjxCvvfV3nJzV0fH7V2gT2r+wmxt+x1tgJgGHmo6MxXKFwtP9Xm3t0wp0FSMYpNjolZg
	 rQ4p4RkiPmc9hJRhokAqk/9FnHU4dIeDH73qccrGgxDrUoQLpnpYsfKsQG+of8zG/Sn7r
	 otaTSH9TabCrgJb97CZErpD4uNeitlPNMglK0zqTyA6pICZe99TUhEOb1TxYwmNKXMn4W
	 nk9tqlAx/G8YVg4KXI131Tiny1koLkGMgTKLpEwXrHe1lMsZcZr2cxpHFrfLnwp3p4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
	b=VNd/TVP/6xbMSQ5SbYqtkOkPgnZM4g1m6kx0YQvCafvEBWxoFjDIt2q+1Dbxm1bv/N1t
	 Ku5JYpisCWiuEY6gKh9NNcGCogtuKH1HNTwR9qB2JwwjC30nGUlz+BESTHrkMuA/HsTe/
	 Zhvb8sFHESsHnnmvRxYokwH52LOzHe46aNC2Uuf7sFT0aOFepM5JPPQNa2tl5pDE1cIbo
	 X4F9pLVbk7F/HorqgK8OVOGKZX/M+qhq7de0C6b3xqhMJ0MapC9w8YxRDkyPBIvxV40TU
	 gCOdyaSUV2PAjf2rmQxPGLmMt/9mohLzIsJX3XSVmU93aWx1kyQ8JFweg4fhsNogSVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hh9LJIL3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73007606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73007606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hh9LJIL3
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c511c0e2826so1168982066b.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025248; cv=none;
        d=google.com; s=arc-20260327;
        b=nH1BE76iSi+SoKRcnrXmrQ7HHIhGk//Yf/KTPLzfaBT6KEZ+hoI/F5h6FgSw6YQWWU
         Y3u4h1eweFfIlNntH0nOz31/oZ6r5Yy8pklhAleuT4sbo7C20898dhK/+f4tye1LITeF
         2bfVMbBwDGUCBOQVfd9vRj+hH27AdeUAlQ9ZPOh0/H7RB0PG/BmkpxeCvAb7LFWM89Eo
         f/d6i1haSFCITq32HCkUt6UxWWJVjmn+3Wekmulh0KEAeLNo0fU2MoCkPJT3NrrcmqM7
         yD/xPQC+Ng0KT3Iyj/Gz8neshbtBlCNtI8JW2BxVKERd5QZc5yAOS412TMH59Q8d1qER
         45ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        fh=CnzEcy0ggoEwfTSiKGAnZol63eqkR6dCI9TKcGogiV4=;
        b=EF3oji5McK3LbicbmhLeN1eZmKQ/Clyc963CwM98QUEDdEkUM3PwP+sLZyWEIsIOWh
         YdIIN0wBoYycGKBGwjWTmvEeab69zVhUrRyIv/+W7sUR6Ym3ATw+bWZdcPNeZqXgzh2n
         MnzD39t46OUADXYXFuBVMGgReTavhm3bjnPLpUDFwvrpS8VkeQ9tl2Uv0qfs0G71IJha
         fw0K3yw1nSZfcX8eDlA2xl9zcfnmy8Lmw/Owuu6TiuSBpfW4jRkcYCuSktrOOt/8f73y
         9CqHXJGAxAwlojh5yCjVDxwF12o7fdoggoJ886WWdt3NRjzrb53eXYXFZpbZ/X3QHXEQ
         Q/Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796025248; x=1796630048; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=Hh9LJIL3G1ZYtQXPttlTi8IX1/vTdnlZFKrlTxXq8klc0PgMSe73SHizDpqV0VUhUT
         YjS1t6JN7eQYWUXL95VP89ZlfHnzq9H1gfdJ8eX2twiKWD2Xqd2xYqOs0VylpKFPkzwm
         rcu//YJiV89G0ZS16Rt0WS25DQMcQtSVCo5safTIzUXo0f8UbJrJ8fjKFVmxuIbTysoL
         ODD5yq5f97m3uuGgpkyY9yQy6HZUqKaIr7mYA1J72YEKmrU9lb7sRgsZ4mdJBk+5LQt9
         h6CFMrPIZwRYevNDb32/Wwaic+esNcX8u+jSYl+nio9LUPKcWd8gB4TSw1gHx5b8v2dn
         fR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025248; x=1796630048;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=uetlTVyOJBRUCvsdbXigBWaO7PAvzLSX/1LXcHhZ3XWz7ZEWvNgB6gd4Xsx3VlERsM
         n7mDgLsMzj3PpfRcTK3JLTR+MgYg9CPtQ+6Y11AxIdw5v9SkUG5RMBrMx1BubbbTp3cs
         Q2LzhyP9wl108LU+PBQC/EKGda305ksXEQO5UMLpefuMW7uH7oi0wtIjmFmxDkgB4uEh
         fCjZSA18gn/dDPucTa4yFfMWKyZUOqz9Y5rD/3EyNaMZupKnjmbQpTsIzxIB0yZ+q6Jk
         3VFwXu+hg6CmIR0xA1VoPKnxW87YCSI1ZLOrRCJ4T5CQwf7lkna3pXRemWUFk9Mt9CvS
         SUeg==
X-Forwarded-Encrypted: i=1; AL+hErEtdc1rEvrWUUeEvyVMELABq/v62JX1ueiYoJRpXQGg0Os8fZM/+MYF2zZ27c4C8Bhvml7kfN7RnG2y7dg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PdaGUmpKQ7MZG3M4D9Ef/22+lmCnp9eu6JwwmGNaAl5zU5qhu
	IzA9lcwJ0rv6eKiCpjkW2OH86eww9inW26ldWgIW6oJRuizuXgR1Aojs4oQPe4P/kyBAX7Jhc71
	/EcJCuJkJAvDMAlvZEsGjK7CbbzteQpe8nbH9nwKrkw==
X-Gm-Gg: AZFdTZcV4tpqRy1U0Vtu5g0Sg615+KZjHZA8vJJK4VA1bxl9ir7YUKGMb05Qd+mGxXo
	5qWLrpsSWxGPE5ussfSzU2fVhfmIXTa+VbeP6vUOor37St8om/nwratWineGfOxXAnHDoFUDDw4
	u57mW0U2XDA27TfrNCVym3LBMVEb5Y3WMRqt81R6Jzn8zzYnbyTCASPGUYvo2OzbcU0kehRWCys
	eDOi0miRdb6E3LBL8sYIhg/19afA/INCE0MgqqyXYsAtQ+nqGu5rfkgcHqX/s13mbmH3SIStb96
	Q6nnnBXBKZb9nlaZv7LQ00LGYvQ3KqhlHpb4SXt48SuJShuUKaNtnYWgvjXsO0/XIZmM33kERqJ
	QpVoZxkd8VQHwlvAhWmdIwP/ZytEjIDTFEg==
X-Received: by 2002:a17:907:a805:b0:c52:1547:76ae with SMTP id
 a640c23a62f3a-c521547775cmr56793866b.33.1796025248385; Sun, 29 Nov 2026
 23:54:08 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 07:54:07 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261123131101.639643-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 07:54:07 +0000
X-Gm-Features: Aa3M54qRSobt0xopZZKDEdEYQgOnBb7LwRHB71SOhTS1FwALwrmM7_CMQutbmDY
Message-ID: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

it works on mcf54415/stanmrk2 board.

Tested-by: Angelo Dureghello <adureghello@baylibre.com>

With your patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3117512 bytes read in 528 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:36:30 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3117448 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK


Without the patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3125704 bytes read in 530 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:38:38 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3125640 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK

@Greg:

i am currently working on:
- dma global pool on mcf54415 + MMU, right now seems working,
- edma and dspi changes to be tested depending on global pool.

Working all over your last readX/writeX changes (including your edma
and dspi changes).
So got some patches ready, but still have the dspi tx timeout issue
to solve.

Regards,
angelo

On Mon, Nov 23, 2026 at 09:11:01PM +0800, Tzu-Ching Yang wrote:
> Let fls() and __fls() use the ff1 instruction on ColdFire ISA_A+ and
> ISA_C cores instead of the generic binary search in C, as __ffs() and
> ffs() already do. GCC emits ff1 for __builtin_clz() on exactly the cores
> for which it defines __mcfisaaplus__ or __mcfisac__, the macros that
> already select the ff1 versions of __ffs() and ffs(), so no new
> condition is needed. Commit a6260ef84103 ("m68knommu: add ffs and __ffs
> plattform which support ISA A+ or ISA C") added the ff1 versions of
> __ffs() and ffs() in 2008 and kept the generic fls(); the generic
> __fls() followed in 2009.
>
> Use the asm-generic builtin versions of fls() and __fls() when
> __mcfisaaplus__ or __mcfisac__ is defined, and keep the generic C
> versions for ISA_A, ISA_B and 68000. The bitrev/ff1 asm of __ffs() and
> ffs() stays, as this asm is shorter than the code GCC generates for
> the builtin versions of __ffs() and ffs().
>
> With GCC 12 to 16, fls() shrinks from 28 instructions to 8 or 9 and
> __fls() from 24 to 6. With GCC 8 to 16, the functions of each ISA_A+ or
> ISA_C defconfig kernel shrink in total by at least 8676 and at most
> 13266 bytes (scripts/bloat-o-meter -t), depending on the defconfig and
> the compiler. In lib/find_bit.c, only _find_last_bit() changes, from 55
> to 35 instructions for m5208evb with GCC 16.
>
> fls(0) still returns 0, and __fls() still returns unsigned int.
> __fls(0), which is undefined, now returns ~0 instead of 0. For other
> CPUs, the preprocessed source changes only in its line numbers.
>
> Suggested-by: Arnd Bergmann <arnd@arndb.de>
> Link: https://lore.kernel.org/all/dbb44e92-0bc5-449d-9e43-1f93362aa6c3@app.fastmail.com/
> Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
> ---
> I have no ColdFire hardware. On QEMU mcf5208evb (ISA_A+), the ffs and
> bitops KUnit tests pass before and after with GCC 8.3 to 16.2. In
> find_bit_benchmark on that machine, with the bitmaps drawn from a fixed
> seed so that the kernels before and after use the same bitmaps, and the
> executed instructions counted by a TCG plugin, find_last_bit goes from
> 52.3 to 38.3 instructions per iteration on the random bitmap with GCC
> 16, and bitmap_find_next_zero_area_off, which calls find_last_bit(),
> from 3302 to 2864; the tests of the other helpers do not change. The
> ISA_C kernels were only built, as QEMU has no ISA_C machine.
>
> Under QEMU user mode, with the kernel's flags for -mcpu=5208, 532x and
> 54455 and each GCC at -O2 and -Os, old and new fls(), __fls() and
> fls64() agree on all 2^32 inputs (fls64() in either 32-bit half)
> except the undefined __fls(0).
>
> The seven ISA_A+ and ISA_C defconfigs (m5208evb, m5235evb, m5275evb,
> m5282evb, m5329evb, m54418evb and stmark2) were built with GCC 8.3 to
> 16.2 before and after, with the same .config before and after. A W=1
> build of these seven and of twenty other ColdFire and m68k defconfigs,
> each with at least GCC 8.3, 12.5 and 16.2, has no new warning.
>
> The new out-of-line fls() for m5208evb with GCC 16.2:
>
> 	movel %sp@(4),%d0
> 	tstl %d0
> 	beqs 1f
> 	movel %d0,%d1
> 	ff1 %d1
> 	moveq #32,%d0
> 	subl %d1,%d0
> 1:	rts
>
> Against v7.4-rc1; also applies to the m68knommu and m68k for-next
> branches and to next-20261113.
>
>  arch/m68k/include/asm/bitops.h | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
> index e9639e48c6c3c..81923a9fa4494 100644
> --- a/arch/m68k/include/asm/bitops.h
> +++ b/arch/m68k/include/asm/bitops.h
> @@ -506,13 +506,14 @@ static inline __attribute_const__ int ffs(int x)
>  	return __ffs(x) + 1;
>  }
>
> +#include <asm-generic/bitops/builtin-fls.h>
> +#include <asm-generic/bitops/builtin-__fls.h>
>  #else
>  #include <asm-generic/bitops/ffs.h>
>  #include <asm-generic/bitops/__ffs.h>
> -#endif
> -
>  #include <asm-generic/bitops/fls.h>
>  #include <asm-generic/bitops/__fls.h>
> +#endif
>
>  #else
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.34.1
>
