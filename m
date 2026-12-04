Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418532;
	b=cweDW9izbei4YY09Zhp6EFzyMUXUow/Y6Kck9ZxHfa7gOByxX+UVPmx+fQ7KdhkjAuAZ
	 v9TBzCJRCOyFlXrMdtD4JkSB4dQh1pfZG/oXItTGjtF1jH+xGcY52D8qWXOTqS/lP8QZZ
	 SLhjg/1g4LKXgKbql/1vApMt70QjcL6axuU7Caa0QquKRrHRtLR326Q8osjADOlLgEqIj
	 OhZL8NhVj/lH8gjPegMp6NpOW3bvz5JlbA3jFC/dI7elcKCOl/WZK1VbIxO6Q71x3dnJZ
	 CJ6cBj/25K7vUmCWTzDNRZUBTaXJ7Si7ouQHYx5c/nN1FrpZaTgCC5yu+/aUra0mX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=JUMuoXn6a0bxCOdSEqpoM1NjZI/6ipmlrGMSfe0IqbI=;
	b=EXo8HCfH4k1EqRB5rLGL7sLR5AYld/B32zsr7GFblnmKmRwcUlF3SOAgv2PPqFXw58F8
	 joDgG3E+IjqeI22EUYf/PX1DOQq8hBdONJUJsLxox5rW5pudHSXUy3u5uzFZeuKFaE3zQ
	 JYgW1RK6PLWaVvjmgbGNMc5FxctSCJ1QW6JHxI2N4AvcFsWC+rsmxpihCwywwaxEGMRMJ
	 3MUCOYwBR4j+4ZZ/ozy0sVjqB99OTrYyEMskrb8nSv+/fjRthuLQjOKBW575w7RO2FCnM
	 3POrVpHDW3sjrBsLKj5Sx3pBjGlnQ3kJ0kQxYVwS9HGQhEk9lzP2sLn3529zvClxR7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WNQ+/biA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D7F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNQ+/biA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB51F00936;
	Fri,  4 Dec 2026 21:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418531;
	bh=JUMuoXn6a0bxCOdSEqpoM1NjZI/6ipmlrGMSfe0IqbI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WNQ+/biAUHhC6nlfjcdEKnqcP2uXLrhBqn9Bf0ZMr88FtIJ1zd+8VVBN5DFajlorR
	 qhTpNLZswAMzPpQZnMYLFxMM3txpYzQQl1Ve6o/qn2dBKXUk9nzhRQhkKnHmR2Jg23
	 rplTBHRY6uDGp/6qA94n+jOURTAxYGvZvO/FBbdX/iw2YZz2F05pDK/pfSNE0eLz9w
	 6NUmK7YgTaBJ7qiT8bwekVq0l/2ncTPiTq5V0aDqZyhQ1VdKRXziRBKRIb+8DFBDBt
	 q+6RUiDeG/oxmWonMJXoPv/yIiErLB8IKq/NaRahI+7vyr4O+PpfMA0sFPQSh0yAZh
	 uU1TDa/RhIG5Q==
From: Thomas Gleixner <tglx@kernel.org>
To: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
Cc: frederic@kernel.org, brauner@kernel.org, john.stultz@linaro.org,
 toddpoynor@google.com, linux-kernel@vger.kernel.org, zhang jiao
 <zhangjiao2@cmss.chinamobile.com>
Subject: Re: [PATCH] fs/timerfd: fix stale remaining time after disarming an
 alarm timerfd
In-Reply-To: <20261118094613.1799-1-zhangjiao2@cmss.chinamobile.com>
References: <20261118094613.1799-1-zhangjiao2@cmss.chinamobile.com>
Date: Fri, 04 Dec 2026 22:08:48 +0100
Message-ID: <874icsn47z.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Nov 18 2026 at 17:46, zhangjiao2@cmss.chinamobile.com wrote:
> @@ -247,6 +247,8 @@ static int timerfd_setup(struct timerfd_ctx *ctx, int flags,
>  			   ctx->clockid == CLOCK_REALTIME_ALARM ?
>  			   ALARM_REALTIME : ALARM_BOOTTIME,
>  			   timerfd_alarmproc);
> +		if (!texp)
> +			ctx->t.alarm.node.expires = 0;

What's this conditional for?

Aside of that this is just a hack to cure a symptom.

Clearly timerqueue_init() should set node.expires to 0 unconditionally
as that's what an init function is supposed to do, no?

Thanks,

        tglx
