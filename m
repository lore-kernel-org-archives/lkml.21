Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810294;
	b=eM2SuufJ1tdA0TJ4cZkHYmZTKQ3pfC74dFyqcV7Smfy+ZZlJpaZ2pUWGmSTvMm8C88V0
	 VfszgD0Mejdz6HekjsBawK2drlsNzH5ySGVuf6qj9I6eTcyITEPw5hE/HXCXohGWf0sQV
	 90UiCDUA0X/bcFAfVmB6TtIiWBSwM2J5vsVSaw5QM3ToKqte/bL/eoRRXx869+jat/n3A
	 aOwAu0DOdPe7TDDh/cIId9ZSDq5t8W5OSQpr/7ll+mc961elf570N2pTgA1swJDEPrFY8
	 SNV1mqabFeodm84u4PZimI+9xMK1cdW8gUTr0ObYrUSrAl7F1kdiYcpA1wy6xS6rubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
	b=dGluLHGjqaQHBm9zygwrOt09MMK0PmhiFrUNrgmSiCTJVBBABzuJaw6tGaMBQItfqY9F
	 FTe1OJdKoSwcLMBuIcYrNfVTSpHyGYYNP3t4mzyzWXyHacGGUTZRBHHhUYHdbkV1KWy3O
	 VwEN93Kr0iQeZeYFhpW5Zl846vYi0P2Dke2CAM4BzgZpVEu5E4f5YxXi4ZIvnwxHv/vMv
	 1rSMZirenzJM2IOcL1ME1D1XoXIEreBtur6kKsHfqECRdvvVxBCH3uwJHT3YvF5nOq5rd
	 8ZHCHB/ukFJuWn3+sA4oR/x3zVDDs6Mo1q7LAG8ZEipcitB+p1jWd8vp5VzZlvSx/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYRL5CD6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DA606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6DA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYRL5CD6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so329625f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810292; x=1797415092; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=FYRL5CD6z0YC+3I0zvUT7vvgDMOLnB1/1VGay1Y9bYftYhzplm8rUca0HpQrF9I4CY
         7rJxUvtjm7pXZ9JWd0y6nFm+jXzh+qKytKXGrjRvqbSlOznAn8SXXWAiGo8ddX/1wj30
         aS6eTFr9u99lVbhs12ygLy8JMEvnHdg+ZPQvChZ3zWhSlnYjzMazpr7DE8YHpM3qOaYM
         RLOWXpe4cpPl5Ku+o8Dqi13WraHXZpRUomRXaBeKE39ZVhRSYlB1pzVCuuB8wrtIk4l3
         oCzSOzcG8M9HRQr+XcpfKFKh4awJhZumLxGsKxlKBZIlPV2s1M/WeZiYuj1wN+Y0QoXV
         Cnwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810292; x=1797415092;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=NNCAlBAMsX5cDbUPFfMBrM9MUcnO2RqlIKUG3v/t1QPL5FXpiLNz8ittyOFVqSk3+I
         NwqeSLp80KjxjVmvEqqpfKW6NwFUPADfirCsRxz0rKNiUh2QU4+t2926Bg566oJgGBWA
         7uniMylyRzA/WEhWEVKxL/jL0sm1tkKDYePf+qfr7xFH0B5joAU1tvXoMzj7jcYyHkH4
         KUwAeacalAjDLjUVDLV45ZzN+tdnxctNx99EGCrjX+thdQY3O5p8r7jqTcSiJ2NKXQ8H
         L9WOSTrWtlw00oHeAsgu7sIf8BWvNWwn6Zi5SunuIn5VAMpGZju3SMt94EZ1/vvAQ8GX
         6Vzw==
X-Forwarded-Encrypted: i=1; AL+hErHxJCncpZo3TmsueF+Bi23Cto6DLKp7h+PICE3N+beP+RCTvhLiv66LEgvhLXLpPvAIi9R4PhZZY3uMONo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoAs4HL23V6Ez8+krcc6iV05e/glTP9yHyIH/Uml3GyRueZ5CV
	ljAVKLcfgx9NFwnmydXwIGeK/PJhSZGTRAVIIPFifnPrx9hvHkwRjTXK
X-Gm-Gg: AZFdTZe1HhTX0cAFf6Wnw/Zn2Lg9BKKH1KIfxaw7ydBcvzLFd3/8xyoHwDX94fb0spX
	UAfWB+sBHZuRU/iXj5xi67q2je3dH+hyHODKr8emo2enc0oazA9bem1HYef/HqD+A9bLfVu+igd
	SOfQNrc9ScUBZMlFL+MhphNNspN/UKA+IZPuWFyzpqXefNsWPIH5iwxytpNBxejSKcqqJON9/6m
	aw+hQkFXofezRZi5Jj2UMzkY9oR+at9M5SsFEvjLCI6u4v8OVs997dDoU6k2QP3tMnkcENMY2Pk
	nWsuX4M/VtgAZ8tpkGE9gyDR9W5I43zR9TERMxDugU4lP6emrit01UgdGJMk3X5nHxrTi5C9uID
	dzYGGpoOkI5SML9ybwGm2/qqxDDgswoPKXPT5WCe6QgmDghKvGpd/lJ63Fxp477x3T24DPwDEAK
	T2PhYgV85qCSKBqvvKbEb0f3JD2UFspcaJk1sEUcKQyBnKLHZq136f7o/UiEy6Q1ruq2e3qATzo
	gnCv7copkTTfWdCaDowkdB8eveLcyUxbVkXEZmcgGZl5Xrh2QEqe1zC7KzSZkWbNXQEVQVddFjB
	pLPXLHC52AWQR8tg4uD8pKjr0I5twOgubIa578JDhQocCqjUSx3O
X-Received: by 2002:a05:6000:2997:10b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4e049abfbc8mr3141521f8f.51.1796810292102;
        Wed, 09 Dec 2026 01:58:12 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm5003014f8f.34.2026.12.09.01.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:58:11 -0800 (PST)
Date: Wed, 9 Dec 2026 10:58:06 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jens Axboe <axboe@kernel.dk>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261209.e363682beece@gnoack.org>
References: <20261207202349.2805999-1-mic@digikod.net>
 <20261207202349.2805999-2-mic@digikod.net>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207202349.2805999-2-mic@digikod.net>

(Adding Jens to the To: line -- could you please have a brief look at
my reasoning about io_uring below and confirm whether that is
correct?)

On Mon, Dec 07, 2026 at 09:23:47PM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.
> 
> This follows up on the standalone documentation patch by Noack [1] and
> the discussion of delegation [2].
> 
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v2:
> https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
> - Warn that sharing submission access can delegate authority through
>   registered personalities or SQPOLL setup credentials.
> - Explain when to enforce the policy for both credential sources.
> 
> Changes since the standalone io_uring patch:
> - Narrow the credential discussion to explicit personality selection for
>   a delegated file open and explain why registration order matters.
> - Place the subsection after "Rights associated with file descriptors"
>   rather than under "Current limitations".
> ---
>  Documentation/userspace-api/landlock.rst | 26 +++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..0fa4bfb4817e 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -8,7 +8,7 @@ Landlock: unprivileged access control
>  =====================================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  The goal of Landlock is to enable restriction of ambient rights (e.g. global
>  filesystem or network access) for a set of processes.  Because Landlock
> @@ -688,6 +688,30 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +Sharing submission access to an :manpage:`io_uring(7)` ring can let
> +another thread submit new requests that would be denied under its own
> +Landlock policy.  This does not change that thread's Landlock domain.

Phrasing nit: Replace "...can let another thread submit new requests
that would be denied under its own Landlock policy" with "...can let
another thread submit new requests on behalf of the thread that
created the io_uring"?  (I assume that this is what would happen here,
and it might be a bit more specific to say it like that.)

> +Share submission access only if you intend to delegate that authority.

I was under the impression that "sharing submission access" is not an
explicit step for io_uring, nor is it an enforcable security boundary,
because write access to the ring's memory region is all that's needed
to insert new submission queue entries?  Am I overlooking something?

Yes, the *idea* is that most rings are used by a single thread, using
IORING_SETUP_SINGLE_ISSUER (see io_uring_setup(2)), but that is only a
performance optimization, not a security guarantee.  In my
understanding, the kernel-side io_uring rejects io_uring_enter(2) for
such rings, when the call comes from the wrong thread.  But that
system call is only a nudge to the kernel to initiate processing and
such -- the placement of submission queue entries happens entirely in
memory beforehand, I believe?


> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.

Since IORING_REGISTER_PERSONALITY is a separate topic to the previous
paragraph, maybe set these apart with a suitable paragraph lead-in here?

Or just rewrite it in terms of bullet points, e.g.,

  Operations submitted through io_uring might execute under different
  credentials (and thus, under a different Landlock policy) than those
  of the submitting thread.  Known cases include:
  
  * Cross-thread SQE submissions to an io_uring.  These will be
    executed with the credentials of the io_uring creator (SQPOLL
    case), or the credentials of the io_uring_enter(2) caller.
  * Explicit credential management on io_uring using the io_uring
    *personalities* feature.

Maybe that would be enough?

> +
> +If saved credentials should reflect a Landlock policy, enforce it on
> +the thread creating the SQPOLL ring or registering the personality
> +before it does so.  Later restrictions do not update the saved
> +credentials.

Is it a guarantee that a SQPOLL uring won't execute SQE's on behalf of
a thread calling io_uring_enter()?

This paragraph feels like it is "advice for users", and as such, we
could maybe word it more strongly:

  If operations issued through an io_uring should reflect a Landlock
  policy, it is suggested to enforce the policy across all existing
  threads *before* setting up the io_uring.

(This is a bit stricter than what is actually required.  Technically,
the user could also do the enforcement single-threaded only, but that
is in itself already something that we shouldn't encourage.)


> +For example, a sandboxed thread can register a personality to let
> +another thread open a file on its behalf.  For that delegated open,
> +any applicable Landlock checks use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

–Günther
