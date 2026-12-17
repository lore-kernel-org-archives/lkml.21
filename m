Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513138;
	b=pwDn5rwJiCRVSN9dfNZJCwxWTauOFJm3i2dpJIFVsP8GYEuHXGfO54/wBOSqUcg7eD2T
	 9kqzTHijwY0Q4SEBq1rV/ITG40MtWoMYS4k0nPbfQXElquQYiqeyhMKN+5ME6/+ynZwki
	 cyGGDKtU1DYwehBEpdMAwRPz6YfVkKW/tAelae48bcFJEtejNlNdCTzTgnahm5+vM7T1B
	 BRAMxZnrqoHZxybjwcXkIKmRF5mrH8Cnie/XnN6aEwnOAtspClW2qhrHupgNWEB/F8nEX
	 MLSQlWsMEVISQZjezAsqRG83klHXLWDSTVQ3NX5I77354W47wGZFGxcm1IGNb2Z063w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
	b=n4XMZIq8XerLragOh+7PSgIHNIZKtFhJxbvRRIXsubS45+2QcrRqrCzMRbzAWimF8H2U
	 LEb047feOjF4yxhmsZLTMhoyefN1i4aCRjtGETkU7LxbS9v3w0yFpl8K9LVzw0r17UvVM
	 KEtqVLO6IBKhsfl4k9q0zHvrMl+nr1Arqf4zx5xvMMrqlhEXhnXTeTTbzYPAWt2weJ1EI
	 T89ZTBkE94j09+yxG53StUkgt149iCbF3c4khyKDmv1fOT5f/MYXqAE2w9FETuQog5MTJ
	 cbU6GpzA+XA43otoMIOBCOCbBBrZpMf+y8//2Oxq4JbXfklWOEL+0AsKg4lVpJVSUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB71606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB71606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec721089f9so381900f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513136; x=1798117936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=g3m7TJT+c88UTZ0q7FVPoxQTg53Bwg+wkPkofPpwMpXY0IYk0ZqgI8aYipRYJ2f2hN
         Vp3nmv5II0LGri48HzHKofXDw0T6WHfqEvESSMsI5nrAy/zLxlQX6jMeZ2NJO6xIWR5d
         l5RJYGO8HB39CHKIP98ID9BWgL0KdO6mBbwmOAhIyLeUF2bVgyWbFU4uWIwI+ubflVy8
         VxBie9Ib0cKcFSZ93gimP/EQbiDXJIazuNt6oBa++mQe3bx1t6vSIXFCsIWD9lA7qF5k
         aiy7kCvzS6IF+6wzPjZFXv3Gf10Z3aqiHrKddP3iN8Y49CqmcpYzsU/Da1PW8CF4t9Kh
         bvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513136; x=1798117936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=SEiCQ9eWA/olM7/MUSykFO23ssCwgeL1JfUStiBzF3p1tuwF5F08tDCZIBQAFOPY8Y
         fVYy+Fe4VhhW6Fxl0c4ib3jWYgzTIV38c8yp/wsRWlkYy8ZAfHvfSRUL9+kJvF8V5epm
         aaZvXYN2BoVrmCjWMQgHsU3pS81iFCaGRvfZyg7T+QJQGF7SoJG9jHWKIpWCFd+a7u1H
         RZCjV764F4t09OR9jFvn+SFlsty4+7CUhWTUZZBEJoi5CEMISPBe40QWdCciLr4Vd8aF
         lyIAVxmsdVisS7+84teElnk50zXDRUZWOVZBsPbVkX4mTkbNfk3Jk1SamQ0g51dWIBrR
         E3iA==
X-Forwarded-Encrypted: i=1; AL+hErHZojiuwLJTO5vgM+yuXJw7lIMz3mGaQEs1fS85X3Jir+yr4JG5b3DZuAXCUiRTPpo8QPko++5f3mMqocM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn8tksAkxQ1Lk6o0yQIHYFdWDneR6De8cuRcVe3KvyX64DO1u6
	RGLLwefcNxS5ma0Rf5LjIMXvYFuxbhWumJ8GMNasOI2QZUZIr4t8Ojyp
X-Gm-Gg: AZFdTZcNpCqiKCrbLyyjKQf/dhLKHxczIWVT0k86pkCEGoykshu4wyj+sOdaIh5RdgO
	xwfJeV3bvHr2C6L7rmOAu+2N9SNEcsJHzVRCkFepYtmfef0qJ3Rj2FtUyCcRJGcK+EXCirS6ihF
	sggYPF6jUfwEDyEoY74eH9OOO1hb7X1uLFcWbUmeAGgMG6dacKAbqvoz0vBhszwygkFnctDzSlr
	UI1EismTFUjZ/aIke7DU2qfjXYkoXEl4V3p8FlO9dU2uo1HNzZ4yj32BBjwhJxyayE6LWzhCAb8
	uO7xVOH+4czCcKqmtyyrL5Ux7AQfP4HwIuxnSGguYS8VtR36L/gR1Y5oLxY2/Kj54mnsJHXkyKG
	UMfW0QrP1nt+Ccawotf5ZNlNkHHe6DhJm9u9xe+AxYDCwiXT1/0CxJOty5xAYOEmD+rboO1hBUg
	XcVUcoNydiLWik5zW+YDLucGZA5C5nTt/o6+TbMoDkHc/5oN2/amKe71PI0r0+064FzEtrMQVpj
	ykIu6VByhlQw89rwtxo4n6OEXcIicquRexoFRFXD1SwfZhHM6IUqBOctE+/DGHjnIun3RZojkfx
	gvSPJ0nFZ6GDxc2UlxsWOoI6bYAogiQEhnkWnB73Fj3yNWSLvDetWLp40mbfKERJsNeKS2MOQi7
	K9JIZueJTxbw=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr7030726f8f.6.1797513135945;
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm12576981f8f.24.2026.12.17.05.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 13:12:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Max Filippov
 <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, Andreas Schwab
 <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>,
 linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261217131210.0c2167de@pumpkin>
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
	<20261216213059.23508-2-deller@kernel.org>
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

On Wed, 16 Dec 2026 22:30:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong and does not reflect the reality.
> Most big endian architectures in the tree have an own copy of this struct and
> store the 64-bit value at the correct place (high/low layout).
> 
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so that
> upcoming patches can drop the architecture-specific headers and switch to this
> generic header instead.
> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.

Does that mean there is some 'really horrid (tm)' code for compat calls?

David

> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..8d496ba5423e 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -29,6 +27,15 @@ struct msqid64_ds {
>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;

