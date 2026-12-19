Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698593;
	b=lbA91/xspLt0NLdfRj5E69GCmBwJQMSBuo0lEDBZuD9JwTTd+7Bxh5UceVBydw+5LRD4
	 Hozu7p5M1iDPFkCp2Bw1A7K2liOvj9CYYE7im4tde9sGgm4/vtPmQITS0xEX7fYRoBJab
	 LTN8PWmRYqLJi+BAza7lGcRhxP1jKbBk+RL2XK0ooEvuijkdQWbcG1lz4bxm487LfPs6S
	 vM9eB5Ip4PJ+oObkmUYMTd5o8ulpXGOB981NjW5X26cEgfL31cka1AYvp6F91PljQ0KVL
	 AFXY7gHmVK1CeZnnUP0oNPgDpeAeZ3zRE2WnXTokaN2OH8ocv7DuRF6dei7HcBWBkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698593;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KVx9sH9kvrgLbfsw511FAx602Q2hUwvLLUhddPm5r8M=;
	b=xUKOMTiOA0CMI/doF1R1GvVgzv9JD5ifin2Yv2wr5jLDVE5OQKyl2PqoH8wyyeSZAU1a
	 s+75w70E+xt1Thc2tD2I8gwSJvva/udCZCDMILI3MVz236qvQbI/M1ZaxwDoITERIt0/5
	 mZamhS0RCemjrSRsruoDdDWGg+ftSO0fPieyIvzgM7GWmRrYotZx7X4+I1kWcYQrBgYmZ
	 13GqVCuuYeLnaEYxbFLCaYdzFakkQXGDskVIIAdFMVwxGT6VaFL3YL9AZCM56lT1K44lE
	 HA+jPMqGQ1YFP66cn19qKEqM2Lfa+KWXpcSkyRhO2Jw1+DWxq+xxwoyuUvAE4y0VZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=WFmlYBic;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D142C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D142C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=WFmlYBic
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797698583; bh=KVx9sH9kvrgLbfsw511FAx602Q2hUwvLLUhddPm5r8M=;
	h=From:Message-ID:From;
	b=WFmlYBic8OrXcBoHg4uZZCdxgIUf9gOtktSVgxNnCaJjZucMxk9dHKZuWI67j4TgI
	 5luPKo/eC0T+crGUuMizgPNtFbaF45ZnKuUmytk5w6fbj7yna+nHvs/Xcp09PQpmQH
	 hNdzq+Bzn2PetVCanNw3TO/vF5Ec9z2KoJ+8xkBw=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 7795FC06AB;
	Sat, 19 Dec 2026 17:43:03 +0100 (CET)
Date: Sat, 19 Dec 2026 17:43:03 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org, David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <aya0F_avw0D6mqQF@1wt.eu>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>

On Sat, Dec 19, 2026 at 03:05:05PM +0100, Thomas Weiﬂschuh wrote:
> The 'val < old_val' overflow check does not properly handle
> multiplication overflows. Depending on the multiplied value, the
> overflowed value can still be larger then the previous one.
> 
> Switch to explicit overflow checking functions.
> 
> clang for sparc64 emits a libcall for __builtin_mul_overflow().
> Add a helper performing an explicit multiplication overflow check.
> 
> Also update the testcase to use such a pathological value.
> 
> Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/include/nolibc/stdlib.h                | 28 +++++++++++++++++++++-------
>  tools/testing/selftests/nolibc/nolibc-test.c |  2 +-
>  2 files changed, 22 insertions(+), 8 deletions(-)
> 
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index cccb8922bde7..08556ce75151 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -438,12 +438,26 @@ char *u64toa(uint64_t in)
>  	return itoa_buffer;
>  }
>  
> +static __inline__ bool __nolibc_strtox_mul_overflow(uintmax_t val, int base, uintmax_t *res)
> +{
> +/* Clang emits a __multi3() libcall for __builtin_mul_overflow() here. */
> +#if defined(__sparc__) && defined(__arch64__) && defined(__clang__)
> +	if ((val >> 32) * base >= 1ULL << 32)
> +		return true;
> +
> +	*res = val * base;
> +	return false;
> +#else
> +	return __builtin_mul_overflow(val, base, res);
> +#endif
> +}
> +
>  static __attribute__((unused))
>  uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
>  {
>  	const char signed_ = lower_limit != 0;
>  	unsigned char neg = 0, overflow = 0;
> -	uintmax_t val = 0, limit, old_val;
> +	uintmax_t val = 0, limit;
>  	char c;
>  
>  	if (base < 0 || base > 36) {
> @@ -493,12 +507,12 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  			goto out;
>  
>  		nptr++;
> -		old_val = val;
> -		val *= base;
> -		val += c;
> -
> -		if (val > limit || val < old_val)
> -			overflow = 1;
> +		if (!overflow)
> +			overflow = __nolibc_strtox_mul_overflow(val, base, &val);
> +		if (!overflow)
> +			overflow = __builtin_add_overflow(val, c, &val);
> +		if (!overflow)
> +			overflow = val > limit;
>  	}
>  
>  out:
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index a924d53260fd..eba074b2cd47 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -2118,7 +2118,7 @@ int run_stdlib(int min, int max)
>  		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
>  		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
> -		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x10000000000000000", 16, ULONG_MAX, -1, ERANGE); break;
> +		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x33333333333333333", 16, ULONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strerror_success);        EXPECT_STREQ(is_nolibc, strerror(0), "errno=0"); break;
>  		CASE_TEST(strerror_EINVAL);         EXPECT_STREQ(is_nolibc, strerror(EINVAL), "errno=22"); break;
>  		CASE_TEST(strerror_int_max);        EXPECT_STREQ(is_nolibc, strerror(INT_MAX), "errno=2147483647"); break;
> 
> ---
> base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
> change-id: 20261219-nolibc-strtox-overflow-7235c8d740da

Looks good, thanks Thomas!

Reviewed-by: Willy Tarreau <w@1wt.eu>

Willy
