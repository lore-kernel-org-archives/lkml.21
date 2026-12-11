Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956713;
	b=a+aN5L3neP5y3VBIfXcGTqV/9XDtElwKknBckqi4lCIRhB8fuV74lQ7/yvkRFTW44HZM
	 mljLycpede4TX17bkxLWVN0oeFLpZa3w8BJWOgZjLUt4eYSBvobvg2fwrOtsg7SimD6DO
	 L4yq1jkl+lL/1O8oxeWFWjU6NslpwHPz4thvx9EquzQFZnuI3Y0hcW1PgMoknf8RrI2A/
	 FCQLw7WEKDH7XBl30AymmUJxUQFr52Q8TWkaqYWNgRkZHxvkMdLrDWzaNASJD2heIpYoD
	 Zn2JT0cFrMLXrYVpKB5rEYLyNggspRQYjN+0FqLfSc8bNaC8yMrTxcRppJxk0PVvS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956713;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6flauwXqwTE1eEZ78OXgX4zXvzZnQAaZzM/Ot2QJ4ag=;
	b=XO6/d8p2MSFT49wz0nOehI0DK3NrHDUUW2nphtkL4h90BYk5URYRhkXltWngsau5a5FM
	 FPiPQa97MHeYx515SkeKkq/eN31+61x3YD+KMPSjQh1/QxOnLhu/896hKbLVP6wdHXlIz
	 02ccrMD2uDp9brHVFMurZR/VWM0DwjPSmm17O+GdPgTQj97r17OwmMZt0jfbxEc6Eg8Af
	 cLAAlJ6irjq6Z9z5bd+m0LKyYrCHKs3AwvlCfwxRje7Nun0P9L/K2Ttt78SnahAxrORm3
	 yCAxLFPtADvCMlCgSG5Fb3cPiY4NwATvIZBpFYl7UinG3QfGGNQs3rm+aNHw5eJBOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="dl/Ek1G6";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05BD606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=dl/Ek1G6
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 25DE140E0225;
	Fri, 11 Dec 2026 02:38:31 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id xoBauqF60omI; Fri, 11 Dec 2026 02:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796956707; bh=6flauwXqwTE1eEZ78OXgX4zXvzZnQAaZzM/Ot2QJ4ag=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dl/Ek1G6ZSqQoQZZT1p3JiU9WWIim+xKrT6FPEAqHvfzRm6RqWhOwOxTvLWqw3fb4
	 YcpxgQ4/j9SV6co9/BArezUog/UXNhiLWSY6DKLkLJyE0jHl+rPNB/5AuNehy7A2lB
	 T5h7MQa0n9SG7kwU4P8JOjtPmAvedjxmorjjhc3NJ5Cj0YK/dHKIwAjuOvBflZp9l+
	 +bl2l60hEqpHt3YRKAkVnQqp+ocAsvYiBy6asGbUOHcFbppwF66tTFS8LQfj5vY0D5
	 bLu3vJjRpAR2TmbkMEKHyW6KOTUwxTGfdPE4IQGDTJyKtWighW8vzWkN0CQ9kgT7Yv
	 x43YocgEUR90u2yIg0cQZ1BaX4wkeOii1CKmKVylGUDe6XvIRQghgcQLrYWea1DLR2
	 w4Rjc7Yi3/p9cszqmo9hJ5L46TjIsLSW6XRlUc5nF9uSC0yxNp0S5YoIuWKaPwOLnZ
	 bRvPXl1h60N+8N4eOZa71+Jac7WruKv4Z0p7CjxoENKYekZqElsrVS0vAGz7xwphVU
	 8o2h2OPzTyHw9D9FQDRaO8y/8hykCaGkoCj3Oj/aXCzV6LEyio05u8AiwubUpxvyh6
	 HEANrhWVNlzSB442dq/+m2dimhBF+PvZ2zQQsNJXsdkT9d8W17f1IlxlYo7Qgkl2IU
	 TioJ9POlnWOwfWPhw4EELfqs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5617040E0219;
	Fri, 11 Dec 2026 02:38:19 +0000 (UTC)
Date: Thu, 10 Dec 2026 18:38:16 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>

On Wed, Dec 09, 2026 at 09:03:06PM -0800, Paul E. McKenney wrote:
> However, the cases in which we have used were anything but subtle.
> We are talking about NMIs that run for more than ten *seconds*.

Without knowing anything about it, this sounds to me like misdesigned firmware
crap. Like, being completely void of reality check.

> That is well outside of the variations you quite rightly call out above.

I would love to replace that gunk with our own code.

> That way, the variations you call out are way down in the noise, and it
> becomes quite clear that this knob is for extreme situations, such as
> our NMI handlers that ran for more than ten seconds.

I'm proposing a very simple scheme to start with:

let's say that abysmal handler runs for 10 seconds. We record that as the
longest time a handler can run. We know it is the longest because on the next
run, if it runs for 9.5 seconds, then it is within our made up limit.

Now we say

	nmi_panic_timeout = 10 * max_duration;

that's 100 seconds.

Is it insane? Absolutely.

But it should still be an impossible limit even for a handler that runs for 10
seconds. Famous last words.

So we set it to 100s and whenever a handler goes off into the weeds and
forgets to come back for lunch, we panic.

Or is that handler never going to hit that limit and then slow down the
machine for 10 seconds constantly and the whole limiting won't help?

Or should we make the multiplier configurable with a sane default?

Hmmm...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
