Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110499;
	b=cqkj+eBQBkrMAbGXvP6fkrNJSR6eLPfCM4dqL2VnI/vl2ukc4PAwFV2z05z0owBWurdw
	 WMOzlBVtz5sgwgW8Ia688EgkZFC7pXLkfsn5NqxdAYoTfaQzCAQI6vcIGoyif8zzs9id2
	 CQAA8nurWr6UlLMnrwADiWKk68gbdDjSrokrqkVwkYArQAqgxWRn4zatA74CI++xr1EEB
	 DsDupgEssX4PTpQ++OWZXmBU065q3T5biWXShg5f6HEsDsZ9mU91u5J8SA2apNE7+CvQY
	 tEKwu5bNtVXDdhdxBntnyEk/PUMab3ye7+nhpWYsTAWx5U3wenaZIP15GQLT2uelw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
	b=grarHHPhqhRmn4T3KTh2rimvgb1LY05Cw7HrUaRIPsyllEqsfrw3594pRZLoOwGU5nEn
	 7QQsZaANceuDghnfPIFwFwIimXMHtAAFE12zlrIdiIqn5Qr3xnz8O+ShFGetQ9QsF52oi
	 g+y+cL0a/hWATyY84TlFUb3DirpmNjyECVpvQHUcY03ufQT7z5sQlXlG6Gf/bVXBJvPFp
	 Y2klkc3rnKwS3lhikw5M/KEThyorpvtOfzBT8R916TsqQB6nIfL+HbRRaLwcFy7H+Bzph
	 8KxpuTThZ2CwjyWzDwLKM+a4oEoo6WZ8J/gMuKy/1KK/f1iYp3BJvfMicjN3VVSsOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x01+PIxy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E339606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E339606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x01+PIxy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1709341f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110497; x=1798715297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
        b=x01+PIxyRhMs329AJYmRhbsXazIm7U565BD2A46IcGybo/DTfjOu65waEaDAQvbSfk
         ce5MF0ymhqmqBzozbr2M2+aOhoAwqF9nXrNbWdzrq3OKsendTIJDHhCEyF4QzbZWRjKA
         7bZngPlbDI1fpRMCYeR77RdvyYavJCYIUHYT9lez3Px8TQUn/ScgBWhqfYIEjPbgq8Nv
         x5U22Wu3DIQiZ3bIdl8WkNuEIOlLf5Q+5EHUVVORdmzWnO0MzU0vZnXWMjRVrmfXzPKj
         XN5pHtVqLwkvV3fC9UZbkY4JRIxwMH9WlLdNWUpqkBbZDHkumFCchOvBKZM1FBzWCDUv
         sysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110497; x=1798715297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
        b=OtI4XeN/9e4B7AOmk9SGQIrJRcvOGFvQZDU25JZvyWQiR2J7CnIrwlqqiPjaq36Tb2
         c8NkXbKHbVhX5yCc5RLuhX/gWgCMe0OjPuUrOePM6SzAnxP97GfgobGSzaEGqfUSl7tx
         VsHbE6B3tePWphC48CLdmB+Zx/o4iRlWcADDg/BYVAa40slZi5HVDeNxhuADLAn43+cP
         1WB5tm+PP74tWPJmfRl9okw2r3RdXmHGzG1FCStz1hpx/ncwMEYe5KYgV++yy9lIh1zi
         uDSWiBM956WOJDo3OCFj7Nvx9pPl+008YniqX2Vql8eTgCaIlWQy9YI9ucistwhCpQOS
         NSUA==
X-Forwarded-Encrypted: i=1; AL+hErHslyJIVvKmHQN1zimOofe2FRhvDns6c+as2o4051t9aDqVBnJelE5JIhWrSxppiN1HOJ+2DtBnV0Q/S0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpe4ZCe4HhieZtOyxBkx4lyLWGNEtIGA8FBZA3MdGM1GYz8EHf
	dyvV3Cue8kTFAo3GTIY7IsgAskD1Gd+9luAW121MG6jwBnICTFY79LSE
X-Gm-Gg: AZFdTZc3/J9ykofg8Hu+HAHnXlHkLjmzkKHSUpPKK61IngG3bYWqLCnfbAJ4NgLAv1Q
	1Q6rTETDbURwm2V0VfyqbgoQM2+sHD4gKQEBGZTm/DRnb6iY4iDznbMHG6zfAh7N2VF6VAGBj10
	m9aXWeq0MzOCue5qShuOx8V/9fznwQpWZGKtUMld9TP9O1nQOA+yofZ0Mm8j6kI4MiWvIbyo0Lm
	/WPVz5hQ3jqNhX9xMEyja8IU01FB48AlIKJT4wRsL3roohPFlA6Ik26frVzDeKceMwM3lJdSA1V
	C53Z/V1uyIav7Ao6LZeCwJWdgNclD64iqzA0EuRmjsoybliDbMmpvqBhzAODDXmwj3sOdhsX3zG
	8SudXuRFVm7zokXGhm1vskcLnMTFPiI4qg5mSYn7iSFoMvSQOB5RBxHmjnmX5AVQ/kPfceDBwQ3
	gKCHbXkQ7QAYTbWEIUv1SKqcKSvj69Wg4tlGr+qkwQhSsewSwUrg1UUcGBdrsJBNOS3FIwlPsLa
	zatE8VEWDzwnJ2MJmEueuZwJwjwjUBC/XFAwuag1QV2nq/dEkFvE9r/EgTlPGSqV6pgx3Tji8gb
	/Zu/rgzF4vCwwjWTXRjre07T7glXWXOV/+Z0woA7bBFcJgJPHlWgXzBHeoXSUKcWMl6l6AzbCIt
	tZ7go5w==
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr13885109f8f.26.1798110497465;
        Thu, 24 Dec 2026 03:08:17 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm34817189f8f.49.2026.12.24.03.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:08:17 -0800 (PST)
Date: Thu, 24 Dec 2026 11:08:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261224110815.3d13a9fa@pumpkin>
In-Reply-To: <20261224072826.255416-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 12:58:25 +0530
Danish Khateeb <danishkhateeb03@gmail.com> wrote:

> If there is nothing to convert, strtol() has to set endptr to the start
> of the string, but nolibc leaves it after any whitespace and sign. A
> caller that compares the two to detect this gets it wrong.
> 
> A "0x" without a hex digit after it is also skipped completely, although
> only the "0" is part of the number.
> 
> Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
> 
> Notes:
>     Tested with nolibc-test under qemu-user on x86_64, i386, arm64, arm,
>     ppc64, s390x, riscv32 and m68k with GCC, and on x86_64 and arm64 with
>     clang. The new tests also pass with glibc.
>     
>     This applies cleanly together with Thomas' pending overflow fix:
>     https://lore.kernel.org/all/20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net/
>     
>     An LLM was used to help with this patch.
> 
>  tools/include/nolibc/stdlib.h                | 8 ++++++--
>  tools/testing/selftests/nolibc/nolibc-test.c | 3 +++
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index cccb8922bde7..c9785ad9fe84 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -441,6 +441,7 @@ char *u64toa(uint64_t in)
>  static __attribute__((unused))
>  uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
>  {
> +	const char *start = nptr, *digits = nptr;
>  	const char signed_ = lower_limit != 0;
>  	unsigned char neg = 0, overflow = 0;
>  	uintmax_t val = 0, limit, old_val;
> @@ -467,16 +468,17 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  		limit = upper_limit;
>  
>  	if ((base == 0 || base == 16) &&
> -	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0)) {
> +	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0) &&
> +	    isxdigit(nptr[2])) {
>  		base = 16;
>  		nptr += 2;
>  	} else if (base == 0 && strncmp(nptr, "0", 1) == 0) {

Not this patch, but do all these strncmp() get inlined and reduced to
simple comparisons?
Otherwise the code might be better something like:
	if (nptr[0] == '0') {
		if ((base == 0 || base == 16) && nptr[1] == 'x' && isxdigit(nptr[2])) {
			base = 16;
			nptr += 2;
		} else if (base == 0) {
			base = 8;
			nptr++;
		}
	}
	if (base == 0)
		base = 10;

(Untested because I'm on holiday with only email access)

David

>  		base = 8;
> -		nptr += 1;
>  	} else if (base == 0) {
>  		base = 10;
>  	}
>  
> +	digits = nptr;
>  	while (*nptr) {
>  		c = *nptr;
>  
> @@ -506,6 +508,8 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  		SET_ERRNO(ERANGE);
>  		val = limit;
>  	}
> +	if (nptr == digits)
> +		nptr = start;
>  	if (endptr)
>  		*endptr = (char *)nptr;
>  	return neg ? -val : val;
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index a924d53260fd..da008684de3d 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -2115,6 +2115,9 @@ int run_stdlib(int min, int max)
>  		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
>  		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
>  		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
> +		CASE_TEST(strtol_no_digits);        EXPECT_STRTOX(1, strtol, " -foo", 10, 0, 0, 0); break;
> +		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
> +		CASE_TEST(strtol_zero_auto);        EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
>  		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
>  		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
> 
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2

