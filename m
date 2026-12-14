Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244501;
	b=3BofrwCFjoJMJvmbIhmyV0FDv1+G+M12SX9lV0UUUmRb+AEfavXBse5UBKzTc/FX9LgV
	 2jidPh4+CHyr/b4azkGrtYP8ankefWXSb+6FBlmuKVPEdqd7LTeKDgm7GqoEbOphAMiD4
	 yJzGxABDFIkVZvXd95QgAdG2dBp3hORv+KSYIcujZ6GgNC+cx6CKFLVr1k4tBt7PTAA5e
	 sS1AKl4RIHXAABAlIV/Jh+bntSukF6kkg6Gw+bLgHtyc9k5MRDl961haFUWvLxF+zocRD
	 UdoPDECeulrHAsmdXoEdl+nZqF2a4aJ7RKC8sgv/LakIJqXQ8eAe1IDUfCK9ff35FbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
	b=1f2Qp+O9r/CJ1VbFcGKhfEoEjdjjd1JjwM0cHQBVCHfJC3QsgFx0EqkBMbWOfGAdFGbo
	 3oR6/++EiGMNVJ1v1LMj7qz/Ngl64aEE5bHmVqdWoXqJxTyz/JB/L8bnTiVyl0qqg8vd4
	 YP0I9eV8dfv2thyGJv5ysCMQAbJW5fsOST2GHcPXh3QMAgaLwaULhZY2NygkyGCO4kWlH
	 SXTrolHq2kNtX+Zvm0EkA+XUXMV3vJ1wiM/NZ8l09n0C81/giGSs9+51Ja2Mu+VM1torh
	 bHSdKosqY9q7k6OuqYhsGQlE96TxeI+dVVQVU/yOzLLQm5+BzAUZniNb1vwB1fC5Liw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D910606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D910606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2700897e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244499; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKLMb24LQX+FBqW8yEFhoEzTU0xJDM56lgo90qTf1zFfSBYT/y/eKHlMRBwDt3jGOV
         q/j+icCHf28QZ5NOdLkR6LZFsIYqktjlRpNvKf+AhtExrsEPg2L9hEcp42vplYiA3tOd
         DuCaoOVScN/deIGHd5XD3DDwWTMN1utfi1IiImWUk+BcsZQ16w+bRZ4I5UVSIIAS/cTO
         1+wWEd5bbw7bEyRkJwVNEV+0AdjpcKKpOcoFwoo282vNHFNm3bJPZQWUplRS7d1hHMS6
         qDvvzwB00CnRVu5an6OjUK+TkBJWkgUZclxIYiD7WCfhwKSyDLOgJTYuM6Is2CqK7Cve
         1xKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        fh=74Kg0fol3cp7Lq3af7LUquGe+lmutmlQ43jjmWyeBDI=;
        b=eUGQuyLjzzvzoAUiTmuq9CxraDrwQjfO7IlreijV6WijHiCoW2IlP0l/YamvAHATQJ
         qWcF0e7KZxMaQVq5yBVJYECfTnpGNdMA0xKJ4oqQx1c8+6APxosUKcEZKOtFT8ojdYAg
         qYTlcBmZm4rqXJpu4ntfiSXVqdMF7BjEVN3NkfTT7iI4LGWW2jcjNHXPIB+o+MRLhFXG
         n20Qcc69xF5A4wTI1q9bXL36+4g85nImmmXwzc5k76fD/Ta8jM3VL8ZIvOF8Hqe0t7qj
         iEJZ/SE1MhsB1bO47CmeLqPrz4s06A2ZhS8ZU0MZS671Em5SlmQo7kNrt9MX2im7FShU
         p4Lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244499; x=1797849299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=DHetIXrLNeYnNf6agNjO5hQ8Pk6R6TEldMFhte2M9b9Xf40eOwddV4wvjTqf/31jAz
         e/GajwdDz9IhxNLERgFmQhaIT4af3p+2G8gIasRPVfypXhWSzIJcqdnJtNI+cfwn3n1k
         gN41N9Ys3DEaKj5OiOQjOTZsHtRrwJWM5S1YHfiDoLDHkp3UrvxZ3gh7ZR2P/80Xyr2/
         lnuwdzfTh/pdHLRmT+wCJBQvQ7qxYtA/VjqyLSUWJA2Y2qy5ab6moDvZBLWBylhg5neM
         eaWvPpYpwlMzh/Tzy16gzua3bfOr7S9gRr55sh6I+xrYoaKbnStkumXA0ukPOT4DmjwB
         gACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244499; x=1797849299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=F2Nge5b1XIGHwupcbERe9woZuQ2YUM87Gas+JfaJu7TQUcnu98sj1eImNkiOBvTZMp
         GnxlpIqxYbVKsMG4yCoh2ASC57aCq//1Kn/bj7oo+6iPG0ZhJ60++jOMeUGnJoxwG8do
         +hdFO8aRzzp7OI0ZjDLaUZlRiIgeEZSFry3jSw+i5L47EfFj+He5XaeT5UfxZG8Jclwt
         ArdDAduJakaAFyv7ESYp0A7uKeDNgQisA6hiIpEK5rhSea2o+Ul1SVw+4NYR59uaq1mb
         9eIvykqA678TyIj6RCdz2AYE6ed6iL49v21Y3RuzpnKOJYG5N2c2szk9j3qzpG62Rwhi
         WWEQ==
X-Forwarded-Encrypted: i=1; AL+hErG3JpgAJfpGp0KanNP29DnpmjdxE8RagcRLAZBvH9prfUz7pFN82sF3oK/41xKufzdyypQQV2gmBJ0XkNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyUfFbq0lNIPBa5o2YGzz/HRyxnP3luPlcZC65/9hGMVYD3IDA
	M6WVrUN5e0CSfkzz3H8GxuTUDKJxJ8qItTjdaw1TUiYirSYrTBv7whtcGhzkczvxP8rsOOcJGFZ
	bH75D4ox7pABWap+iHokLlEMwJbpuzxk=
X-Gm-Gg: AZFdTZfOx1MlOZRoXqY7uE9pMmhDUkQwwMJaq7jC0MW0cnmsXdZ8XsieUH6b7srjCR4
	rGNpZn3iZmOav/FH8sge33QXRnrOQzoUYkAkND4Y/gPxeB8FoH/TTVTgDvELKAjXjJ8GgSxaO6r
	2E9We/LOaV557WIKmlC1axi9ON48JYJZ5BschTz7lKVFbrt5whrbxkTE/7URfriyE39wEsY0yQ1
	e7PN46kCWwh9orJ0qi+tV7yTg8PEtAu+r/HHIQZFkddukpNGI5K7IZT71MNPqc/p9SeGTzfER35
	fO0B0n3bWFm2ya56hH/BiVRIFJgdvmvZ46soWi39bqm96VPYgXKcAPba+jmjAKVOo+hLX1QY/kN
	bNs2RNadByfzfIFs0dSMHtNZ/rSSCMJtBO77zk/zKbeUTnP96Ge6KF7R97hk=
X-Received: by 2002:a05:6512:12c2:b0:5c4:fd2c:2388 with SMTP id
 2adb3069b0e04-5c51280aae0mr1370615e87.27.1797244499155; Mon, 14 Dec 2026
 02:34:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120220330.1067165-1-demyansh@gmail.com>
In-Reply-To: <20261120220330.1067165-1-demyansh@gmail.com>
From: Demian Shulhan <demyansh@gmail.com>
Date: Mon, 14 Dec 2026 11:34:47 +0100
X-Gm-Features: Aa3M54p0tjhKSZukJOLOSpCK6GYdATa3pcEdO-iK2AS3_o2jopjzh7rYpJxcUsA
Message-ID: <CAOLeWCub=9NAqpOMJVg9NUhtaO7JCZ8RxQOzAKms2FcxiHV05A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] arm64: csum: Add fused copy and Internet checksum
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, David Laight <david.laight.linux@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Gow <david@davidgow.net>, 
	Brendan Higgins <brendan.higgins@linux.dev>, linux-arm-kernel@lists.infradead.org, 
	netdev@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

Gentle ping on this v3 series.
Please let me know if any changes are needed.

Thanks,
Demian

=D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:0=
3 Demian Shulhan <demyansh@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Add a single-pass csum_partial_copy_nocheck() for arm64 and KUnit
> coverage (plus an optional throughput benchmark) in checksum_kunit.
>
> On ARM Neoverse-V2 (3.0 GHz), this reaches 39.2-45.1 GB/s aligned
> (1.8-1.9x) and 36.5-43.8 GB/s unaligned (2.0-2.2x) for >=3D 1368B buffers
> vs generic memcpy() + csum_partial().
>
> Changes in v3:
> - Use a 64B carry-tree primitive unrolled 4x to 256B (~21 insns/64B,
>   pure leaf function, zero spills on GCC 15 and Clang 21).
> - Align @src to 16B for len >=3D 272, stashing the odd-offset bit in
>   bit 62 of the carry counter.
> - Add zero-length, 72/256/272B threshold, and dst[-1]/dst[len]
>   sentinel checks to checksum_kunit.
>
> Changes in v2:
> - Drop the NEON path and separate csum-copy* files, folding the scalar
>   implementation directly into arch/arm64/lib/csum.c (resolves the
>   <asm/neon-intrinsics.h> include issue noted by Nathan Chancellor).
> - Switch the scalar loop to four __uint128_t accumulators (David Laight).
> - Canonicalize 0xffff (-0) to 0x0000 (+0) after csum_fold() in KUnit to
>   fix x86_64 test failures on zero/all-zero inputs (Jakub Kicinski).
>
> Link: https://lore.kernel.org/r/20261114045500.v2-1-demyansh@gmail.com
>
> Demian Shulhan (2):
>   arm64: csum: Add fused copy and Internet checksum
>   lib/tests: checksum: Add KUnit tests for csum_partial_copy_nocheck()
>
>  arch/arm64/include/asm/checksum.h |   3 +
>  arch/arm64/lib/csum.c             | 189 +++++++++++++
>  lib/Kconfig.debug                 |  10 +
>  lib/tests/checksum_kunit.c        | 453 ++++++++++++++++++++++++++++++
>  4 files changed, 655 insertions(+)
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.53.0
>
