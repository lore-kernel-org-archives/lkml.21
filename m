Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377418;
	b=fnGdzL7k/7jC+XodYoYIDw9qKI0IqnKAKXQvGQKSQVXfqPFmBpEr65NvHrqmO07GF7B7
	 JmwBWLNPQXWdbF849OFkYS/G6S/xLbJhzZi1Zpq3M7tDc5IUlZWjOwxjccXVocbtewhCX
	 XkO/TcrebuJifxQ18xn6ZbmzuvQRNzDUnkBV5zjGNOgLyxDB2QJ9dKkPRvfUXEvE6K5u+
	 3+VJRY7qGXm8Ht4sW7PO7u1x+hT9Xz1nTx0KhEJ49YqAn85z0GY/lHVlqZXe2skBoldtK
	 KGbDAIb6TtvX1EWMzVETwgayyeWtI4qcx+uvj3FOsr/4eXigE/8R+t4LySDNVT1HUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jZHKwSWbcC31GJOdKVrDxFQsFAJYrj9FZl9XcMnXljI=;
	b=4fa8gs/I0sFmyuD6yBZkyDsdnGzWq+P9cRPgGJFIfruc0BwFAaYw06qMc7NmY3a6BVVm
	 jkq02wQd6IQ8Df1k3fEdBCa9BRLXr3xJSlVb7Kd8IJAHKaJoac3T28ebs4Yjs3riTjNCf
	 eHSb8vLbuB97Hh+dkVjLd36oVWLyJgAkP53F2vH1faV0PrCeVbI1mN9rAilBFUiOG9eYP
	 uyT51hafroCMCXYWMZkr+VPTYEGABPnnQVXLmEXS/qyjdvzlWpdrG3BU33TztOl+8dBr3
	 olz+wXWrYzsNgipiky0u8wTO1RzwJvXMLorbR1/ucyHp4LntmpGrsXU1BThszJLDo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASUw98Gx;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58C0606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASUw98Gx
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1355365f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377416; x=1798982216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jZHKwSWbcC31GJOdKVrDxFQsFAJYrj9FZl9XcMnXljI=;
        b=ASUw98GxBZ+s80Y8iDkXKtmaiP/a01vFsccX7ickLaRA3wCr7UqK35iL2GT+WboMv/
         mhBEULikvvujVt6DlXsky3XlOAgZSv4d1+m1Tcwc/tdQNCp1rFwhxBlHy6qMIdRV09la
         7tiHGfK8dQW3ivCfY/KCxMdc3X9DKq/cFUBRGRPm9Gcd849rnF4RfaSS5euANH4BPWnI
         Ee9BvgsTLpglbRm4dl9gDwYUmZP7bsZ3mVrYcdK158umw/QxzM3Sy7Y7bkrM4AG2iJa1
         hJ1eeUmepRPT4LFV3wrMEiAUdewqVMev4HTILbTLGfqwswRkzNSXhBjCZwANeGI7w+A+
         JGuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377416; x=1798982216;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZHKwSWbcC31GJOdKVrDxFQsFAJYrj9FZl9XcMnXljI=;
        b=giPulMI3EsSZTkwIBjL8iTHwpueYgzkx4iqCHbqD3cERtm1B+2jC+ouV3s5vV3w1v3
         zQ6wmfUfW3XHQZvOOcZOFPfBE5mtUG2rDUObS5Lf1dOgqUtZBXjSyzNfmqBbLr7SMiwF
         SJxMPI+uLjPVrh3RJsB1zQgzlCtEBPvhOcAE5t5hs1JkPSQjUqtDclBVCdmlminl44pF
         t+VFWK5pMi+TJTh5KMKwrxwBgq9TXO6qJsYMmfff3OxuaZh9kEEPiNAxQa4PgrhMetza
         eY1MJol7TZOlkZtI6GNfjIf63FyInkStcpuysaxmoXwH2yb9bi+TgxrddM/E/R4Pxq7d
         DLfQ==
X-Forwarded-Encrypted: i=1; AL+hErHGkz6WMkxDbn1MWu1GzsuHYxDrFotAL5YHeu8VSjtaZENFfIQaXKbNZrkPvlcUZl4bLwK/7xdBbQwIa6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvwqP5TburdWrIaS2sxRjTPDha3pCJuDKA+SImynMM4tOYYgCL
	dnmy6pCTNU4F+9cXYli5mkfSJe0z+sbduUjVbfRJZwuBIlZlLtMyV2Y4PnjOoS/M
X-Gm-Gg: AZFdTZcqTrq9Cmu+/xbI8A5mmeeJIHyfk1UpT2nX1gE+Z53sDJVr2dWhFzLY5vdRP9s
	rI2JYYMkuL68ZiL/Kd9DuJV9dFnWiPkfzDDu5B6ZlaAWXkYoW34StPmH+HIIIFNCEJGYhQZItFz
	f7pVkVtM5knDERLDmi5i/X566orL5fazeGbUzIULBP+WViNxCntmDwZPBjPjUWe1fRDaxWCOMz7
	JwUo57+0jcOuaxc0MIs9wNlO8nsfmuUrrBh/blA3w8BpN1a54cZGqDk6kP+8prPz0uss27k3WRT
	+SaWdoOC+RSt3D5/SGTsO2P6I6Atc9B0Mg+2wa3iQ+TnbvbUby6crbYuDahWS+HFtsUNb3R1m6D
	n1wtwsGGunCMUFt29xIFPWt8roFIYDhYisPL2RXIrkyJiBURccSKxzOgVe91JQSwr38Rpl6k6oT
	yxrNjMIBlH6OtS1XDocvP3dkxDDvZ2A+6tcYlXfDFM6udEDVr7efmiY6uQ5+RFbYu9WlGvFA8T1
	UX9CR3gb6Uk39Lg+3ylJvRHnu6Ga2qQmEV9HR4nGW3VkMVy4f2Mkwgf0RdftJFLlFDy7qSKl5P5
	iJDLc7i1APmEJx3MyONrej61dKgFxuoUq3/WsjXxZSJGu4Jo0rfIp3RzdvFXa+VtdWMuqtGAfqT
	V1X4ZmpvWzRY=
X-Received: by 2002:a5d:584a:0:b0:4f1:4aec:1622 with SMTP id ffacd0b85a97d-4f14aec1803mr19180466f8f.3.1798377415806;
        Sun, 27 Dec 2026 05:16:55 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm33707723f8f.7.2026.12.27.05.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:16:55 -0800 (PST)
Date: Sun, 27 Dec 2026 13:16:54 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Bishnu Neupane <bishnuneup4ne@gmail.com>, akpm@linux-foundation.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
Message-ID: <20261227131654.46ca1c15@pumpkin>
In-Reply-To: <ay-1iDYbM44SpT19@google.com>
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
	<20261225205848.4282d3ba@pumpkin>
	<ay-1iDYbM44SpT19@google.com>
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

On Sat, 26 Dec 2026 20:39:36 +0800
Kuan-Wei Chiu <visitorckw@gmail.com> wrote:

> Hi David,
> 
> On Fri, Dec 25, 2026 at 08:58:48PM +0000, David Laight wrote:
> > On Fri, 25 Dec 2026 19:38:52 +0545
> > Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:
> >   
> > > slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, the
> > > trial-division loop does not run, and the final check sees y == 1.
> > > 
> > > Return false for inputs smaller than 2 before computing the square root,
> > > matching the definition of a prime number as an integer greater than 1.
> > > 
> > > The public is_prime_number() and next_prime_number() API serves small
> > > values from the cached bitmap and only enters the slow paths for
> > > x >= p->sz or x >= p->last, so this is not reachable through those
> > > interfaces.  It is a correctness cleanup of the helper; extend the KUnit
> > > test loop to cover inputs below 2.  
> > 
> > How about (untested):
> > static bool nothing_like_as_slow_prime_number(unsigned long x)
> > {
> > 	unsigned long y;
> > 
> > 	if (x <= 3)
> > 		return x >= 2;
> > 	if (!(x % 2) || !(x % 3))
> > 		return false;
> > 	for (y = 5; x / y >= y; y += 4) {
> > 		if (!(x % y))
> > 			return x != y;

			return false;

> > 		y += 2;
> > 		if (!(x % y))
> > 			return x != y;

			return false;
> > 	}
> > 	return false;

	return true;

> > }
> > 
> > You can ignore multiples of 5 the same way, I think the sequence is
> > 2 4 2 4 2 4 6 2 6 4 2 4 2 4 6 2 6 ...
> > but the gain diminishes a lot with each prime you ignore.
> > Starting with the low numbers has to be better, you only need to check
> > the primes and they are much denser near the bottom.
> >   
> If the prime number API were used in any real use cases or hot paths,
> I think this would definitely be worth considering. However, AFAICS it
> is currently only used by drm selftests and its own kunit test, so I
> wonder if we really need to optimize its performance.

If the performance doesn't matter why bother with the sieve?
(I didn't look at the sieve code - I last wrote one in the 1970s.)
Just dividing by increasing odd numbers sounds like it might be enough.
Skipping the multiples of 3 as well is trivial and removes 1/3 of the
divisions.
Going up not down is also likely to find a divisor much more quickly.

I just tested this version - seems ok:

static int prime(unsigned long x)
{
        unsigned long y;

        if (x <= 3)
                return x >= 2;
        if (!(x % 2) || !(x % 3))
                return 0;
        for (y = 5; x / y >= y; y += 6) {
                if (!(x % y) || !(x % (y + 2)))
                        return 0;
        } 
        return 1;
}

gcc only does the divide once when you do both (x / y) and (x % y).

David

> 
> Regards,
> Kuan-Wei

