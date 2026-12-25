Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232336;
	b=S2VsK6khvdW9MnYg4tWuI621QDVI9cvuQ0DzZXQmJB28ThJVPICQimYSMhbc2Obq9qVV
	 AUafyvui67CxDRgHCSiwOw6eYjy7Vsm2czvcSERttaP2uwWbs76ok/O4zAzoVXPHOwlp2
	 cfjDOVo2SLzchQRoXmMXT499PBMgjDFI5yTcXxq0QVb6oh4pCO3+37b03Z4+MW7ZBfYg4
	 TXYJAoKMw8W7aGExq3f90MIzPViqIc49hd+VdqG/oZG1GhkppkqLwkHt2kHJ4N4QmQuGm
	 uq5u5PV2oSEMVQRhdSqBqIsrAeFNHL1A1Nr0fyfwtnDv+fEFKu1nrg6CGoOO/9nt05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=em7A9k9elG2VFiHaqvpMrL4oupRjtFL+5LX9KjxRDEk=;
	b=qVrwgQwfh0PRMWfVR1CR7UaGW6ugKwG5BwRzMoPDCSt2PBq0NoAVmEp7RPnlmgs/sjw9
	 DkUZ/PM1zt7ES5ZKEtnWCxU8zxeasEGVfDnxhqr8hm7N4e4VvXi7HBGL4ubfqJ0BYGvY1
	 Fe9vOqmTkc6nBDZR3nGb4HWIt7l+pRt1D7gWomUhgkTySB/inAFqsKQMrY25rww8zVYMU
	 +m0FUXkvJbzPfPlWgEvUS1PcYAPbVjs1h8/+LlNK6dJSYx0h7GD+FTAM4fCQoNRRgVFHT
	 4oWBhc1QTV1vij3B+yQvP5Y3ogrW/eQx+rCD9wxV1rKOTd17aGfGZcc1zTK/bpypj7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxdV7dnx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4B5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxdV7dnx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso28616675e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798232334; x=1798837134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=em7A9k9elG2VFiHaqvpMrL4oupRjtFL+5LX9KjxRDEk=;
        b=XxdV7dnxvOj9Omjt/ZSX3TJD8/mF8dAMFOGwZyHPJyJxFxl7SrlZITcMmkIi/uoxS2
         l2TGOAg64RQiHKdVa/0fXZeVMEDIRF2MD6IhnGG84w4iO9SgrwNyuF3FlIVVF4OygBcd
         Aqa3pUaXAvG7WG7dgaCY1LWbl2OE6FgwYXuTQOdZS61EOD/Slb3CZVH47781tWD/yjb6
         kiMCPYpbT4YR7EMTCalXUit2Ejg0z5Vn8c90L4KyA0lxenzZM3+G35ns1VxyMjoMXGbT
         Xu8mhw4Op/eS3xtw1P/5uk3dz7ioOgsMfm14ghptZsBMxfP03XVKcfofIl4bQtHQkQ0A
         AK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798232334; x=1798837134;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=em7A9k9elG2VFiHaqvpMrL4oupRjtFL+5LX9KjxRDEk=;
        b=QmvtyTMhIt9KBsSFsnoNkXajnKnG2/bNICg0Oot9K5h4sxkSI6rujeaqWlRuLqrNFp
         yUgr+XRH5RSddqlFg+X6XPwTq9wUaw0yIspDIALVGLXn+kA3SHm9WPh2iTJEaYsU0Gjr
         nVrUcCRtcvHoB+wgeMF1Kb0SyR2ozgdudPTd0C0qUeN/TTKYfuPpMGKA5z6YlP9XXGiY
         aAEbD0fy2Y8JJHQkVZMIUMm2m7ywzciYvfh8lDnnnQ1905Xp3pmx5OKlBWZPM5iAPrZy
         SStLyDDvRXXeWY9TDwtGf4+q78WfGQvUyHrFJuXGgYAFItWprlE4ZuBWVh5sKGU/utj2
         s2OQ==
X-Forwarded-Encrypted: i=1; AL+hErE2xzddsQqxlGujkWhJyjptoD7ku56bFcStWpbLK6MQ+M7IesX9CmM3zxryFJcI+Y0gRtuqv3cIARq3/uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJw8usXJrj/XV2psEa9C1a1DqnHffSan19ahejbcEEkkCb8jMK
	x+g11RU9hXWKeZ2rhMFaAi5O8dZiJ4he5QTmHharM5YLoixElWavq2FN
X-Gm-Gg: AZFdTZdHlxUVUuZPHrl9bMwbt8Sf+EA5jV1rUyXCYqjuRmT+DBAdNfZEIhwRHFJ2ThV
	Tt4sd3o6RYgDfBvhvY7Mwmnft0DOk0HtPfMNyeyDs+a+Rbl25xOatwjV5BBqNEaTdsuqjccFJeB
	i5dE4S7GbAXH+qbjyVh9TnKWSOUxX0X1bjT/G9OuEI60tsAKRJMGmKLN12JAKxvsfTDjfSsDDaB
	a4aOVeld6Z1jje/hrtHhWb7oPdhBK/YMq/360Tj1RLMN+JQtHDLdHlMN9hGGB9z9R83EvNzQsDN
	+1fVvTt3OehzfL50HnhgcHj0CFf3xJ6hlM5zBIDTCQEz1OjOwQMzFripJuc/POJwwfFOrL+tTHZ
	WW10eQaQsuUhNfXU0Pjtass7ftWH9M9bu5iAUgEP/CsQZG6ktILaO/qs0+5N361ovjv0ublenng
	ldZj6A2IxEyVPP2swMvaLwwVoBxPEKJSnLirR5jDP5SXVi7xAHX1NxXtQ+DbJ6BDY2HM5qOPRIG
	Tx7J25azrHCb3hKu37ffs4m+tLc94mJmLtFYp9M7R9GENAbEVYyZNNJi8Mdqx6qOXJn9sNLreX6
	S7H6xxvj8ScKwXoc/DUjAcPHNQ099RtxjAh4pv8OfNm80qfONB+KMJyU++G1QvBx5tf54JnRsLB
	PyR+l
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr212511045e9.31.1798232334132;
        Fri, 25 Dec 2026 12:58:54 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm479712845e9.4.2026.12.25.12.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:58:53 -0800 (PST)
Date: Fri, 25 Dec 2026 20:58:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Bishnu Neupane <bishnuneup4ne@gmail.com>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org,
 visitorckw@gmail.com
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
Message-ID: <20261225205848.4282d3ba@pumpkin>
In-Reply-To: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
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

On Fri, 25 Dec 2026 19:38:52 +0545
Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:

> slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, the
> trial-division loop does not run, and the final check sees y == 1.
> 
> Return false for inputs smaller than 2 before computing the square root,
> matching the definition of a prime number as an integer greater than 1.
> 
> The public is_prime_number() and next_prime_number() API serves small
> values from the cached bitmap and only enters the slow paths for
> x >= p->sz or x >= p->last, so this is not reachable through those
> interfaces.  It is a correctness cleanup of the helper; extend the KUnit
> test loop to cover inputs below 2.

How about (untested):
static bool nothing_like_as_slow_prime_number(unsigned long x)
{
	unsigned long y;

	if (x <= 3)
		return x >= 2;
	if (!(x % 2) || !(x % 3))
		return false;
	for (y = 5; x / y >= y; y += 4) {
		if (!(x % y))
			return x != y;
		y += 2;
		if (!(x % y))
			return x != y;
	}
	return false;
}

You can ignore multiples of 5 the same way, I think the sequence is
2 4 2 4 2 4 6 2 6 4 2 4 2 4 6 2 6 ...
but the gain diminishes a lot with each prime you ignore.
Starting with the low numbers has to be better, you only need to check
the primes and they are much denser near the bottom.

David

> 
> Signed-off-by: Bishnu Neupane <bishnuneup4ne@gmail.com>
> ---
> I used an AI coding assistant to help write this patch. I reviewed the
> change, build-tested it with defconfig (lib/math/prime_numbers.o), and
> the math-prime_numbers KUnit suite passes under UML.
> ---
>  lib/math/prime_numbers.c             | 6 +++++-
>  lib/math/tests/prime_numbers_kunit.c | 2 +-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/lib/math/prime_numbers.c b/lib/math/prime_numbers.c
> index 95a6f7960..204edce1d 100644
> --- a/lib/math/prime_numbers.c
> +++ b/lib/math/prime_numbers.c
> @@ -77,8 +77,12 @@ static
>  #endif
>  bool slow_is_prime_number(unsigned long x)
>  {
> -	unsigned long y = int_sqrt(x);
> +	unsigned long y;
>  
> +	if (x < 2)
> +		return false;
> +
> +	y = int_sqrt(x);
>  	while (y > 1) {
>  		if ((x % y) == 0)
>  			break;
> diff --git a/lib/math/tests/prime_numbers_kunit.c b/lib/math/tests/prime_numbers_kunit.c
> index 55ac160c6..d24016834 100644
> --- a/lib/math/tests/prime_numbers_kunit.c
> +++ b/lib/math/tests/prime_numbers_kunit.c
> @@ -19,7 +19,7 @@ static void prime_numbers_test(struct kunit *test)
>  	const unsigned long max = 65536;
>  	unsigned long x, last, next;
>  
> -	for (last = 0, x = 2; x < max; x++) {
> +	for (last = 0, x = 0; x < max; x++) {
>  		const bool slow = slow_is_prime_number(x);
>  		const bool fast = is_prime_number(x);
>  

