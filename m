Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500495;
	b=NYz9qt98XIHDg0lV0gnrJaWmKZdk6quWmik3aPQHXj63EcQ2QJlV8Acof3Dfm3tI6fd4
	 8FTL/0BmqjklaSY4nAUyhLz/1ZYf7bbCO8OXl1gZMND/AKSYmjP144cPy09Lge2PQVdZ+
	 t6Wx0OCj05Xf6VFTB7yV5IMZ7WWtleMGSCDJNIVjAX9+772UQWvwhKXWAiomj3oKZKEb8
	 TF6RgMyKhw7hLJvhUlxoY64hhaEtjX9y9/tjHGV2wtQqDJh8wX/+V0ifyLeCeBT6pznXP
	 ls6kRP57WVU2ZCpk/ZVM3oF+SRv42vq16CJtqL9w6O7i/utP9iwwg4oGEjBZieqrZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
	b=UPILMePWm/IFATzuESvwQPSAM2x/msNRGJNScVmjaYebJgjudqp5cX3zRlS+PfL8LLLr
	 +QYd4+fppfj6fMHtQ6YdWMRFl54LG+8CPdEGq8hMLbh8cd2kR5fxCkUttIrYs/71dXSfw
	 tnjWOkku4S1Au9kmsS2Hv5gjtG/sY+JFA52UfgcbeWdzYMzNkXXIOSnFMze53wEAtm6fv
	 VKo2cksxLioIaQV+VoMbDZXvi42dYfaYTmPwLeTj6vRhgQJ1HP+CoFoQP/1k7JUhFwQaE
	 2wp7meaxkKq+PzOMqVnZGKAPnVZvI7allQ5Y5AwRO8Uk8PNO6vpYDepaTV5iJ8uqNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdU9Pi5D;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C9A606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C9A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdU9Pi5D
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5179025e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500493; x=1798105293; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=SdU9Pi5D4Ps/zeYPabQdY676L4pPyI8n9Way2h8MlXFm5fBwBPM9lhTtntY25kIgDg
         N8yrpplevg82FjO3UNwHHBq+JCJRzigM2k3b3Q5zHLoINcyAT/EkXYnpPLTTZelPNyNZ
         3TyiWSxcAKIN0AdVSlVxN3pJwhXe3zGTStvmnIpbCCcrF8y6VZkcEAmMZhR2oMCHLiOr
         aB0N+HxdyDkkgljrux2x/1+O6e+6XHlxkZh617mXmpRVgBQU1M/Tsn3tu3ZdCl/V8mbq
         GQ6ZQP8WCxtfJYd6wryD6EoNBW9VNrAdx/BOGh12eB+1UFP/BG+wvMUgMR0ASR3tJ4Qq
         u/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500493; x=1798105293;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=TH1y5odvd4G0N4XP66GoKc9dQljujOB9IHKhTLjbcR/RZKGtOMaA86s6/qn1ErqzqS
         1+NMRAQVfjKeGBVzdKcArwYStScEei7Pqn/1j4n60nBIPsJK0tM2RJVfZx6hoyJOMOjM
         UrhJMyCNal6AqkjGnjGYNgQhMOIXNVVLvbTrH3dN1FSfdy5XLW0cQQ0gj82saUUVgSR0
         F/wMLYbE1FS8OrqyrcbNG02FHD81qXtYuysotlsBYGoXiBASDKsxQVQDQ7dXb7uC0l1j
         1RUAOZU2j2Op5Gy9U6BJRRHAZZenDtGmiUNtJnlk5G/aMSKIcaAIHdD0tBGHzjbpWplw
         dWiw==
X-Forwarded-Encrypted: i=1; AL+hErExm7kA5+raRlMerTuBt7x7RXCQ02Y9BsQZsQTY2HIe+6OO6rGewGxs+x/5dG2Hy6C3Gexh/vAKvrrQN1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUIDWvlUD2jtnFwHwFuxtmPE5FBDXd27jYsQnPUSYrqbwZuG9r
	sUa4i5z0rPbSwlE2LVdQqZ4eTpgydFJrcOl8q1j4epXlv534HZL1PAnm
X-Gm-Gg: AZFdTZcDvs7ZuDQA3W2KyE2ExLV+FPKZ47WdGh+m6dSEt7cBu5bwnfPffX9/BVt42KM
	CTTyLKqYSltUENYpXUO4BkDDbeXzrgHUX6l6UQa9RTrJcyT5VucnP0SuWtP1TqBjJeeBi36dFeD
	Sz3e/yYO1uvoPhZXHP9IYb6utMd+UmXJqKNsdZaWwu1/PviChPMnAP655UPaAcFgnPZi7rlBsqQ
	5X/MoFGEu68wKipoWoqcryVmi7FL0q+v3k1mqe87MnAY0OKkhlSsOFwcXNpBSCJ8/tleLTJHb8n
	0SfI9RQJ8Lg+Xwnoq93qFh4vUAVbzH59wZYdf5MDlBd8JYbTvcwi2/h7joMXg9wz0NvRAH9msYa
	baWoo39iYnTACEK2KxN0zkAOa0W25uujBQw3g984TC94e4ydERQbMzm+zhTxRF3WrQpAhlV97sR
	PP3QP9pGqrOz5HtZdERc0nd9mMYHEiZ03/Mx4kma0meAMwswoj48oZ/Y+x5uwLP7jFQB4VYiKP+
	F0BcLLAUIdZ3v17zn6hRhVo0FXqYShQbDzSndFQ1vPZlwSoSHgwS/Ln/yNzK/P70y+XSdKKhhDi
	+8t6/OpmFM8xmQ2MEmJ1UkOUP3sJL1AwiF1mCixhSuzuzXjjH1AQR7IuMZtqz91UNRBpjx+aacQ
	=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr22049435e9.22.1797500492863;
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm101245475e9.3.2026.12.17.01.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Date: Thu, 17 Dec 2026 10:41:17 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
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
Subject: Re: [PATCH v4 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261217.795123beb30f@gnoack.org>
References: <20261216104457.377718-1-mic@digikod.net>
 <20261216104457.377718-2-mic@digikod.net>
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
In-Reply-To: <20261216104457.377718-2-mic@digikod.net>

On Wed, Dec 16, 2026 at 11:44:54AM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.  Warn about
> thread-only enforcement at the setup example, since that concern is not
> specific to io_uring.
> 
> This follows up on Günther's standalone documentation patch [1] and the
> discussion of delegation [2].
> 
> Cc: Günther Noack <gnoack@google.com>
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v3:
> https://patch.msgid.link/20261207202349.2805999-2-mic@digikod.net
> - Clarify that the sharing warning concerns who can submit to the ring,
>   and describe personalities and SQPOLL setup credentials separately.
> - Warn about leaving sibling threads outside the policy in the ruleset
>   enforcement example, not in the io_uring subsection.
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
>  Documentation/userspace-api/landlock.rst | 43 +++++++++++++++++++++---
>  1 file changed, 38 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..9afac00fdabe 100644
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
> @@ -388,10 +388,18 @@ The current thread is now ready to sandbox itself with the ruleset.
>  
>  If the ``landlock_restrict_self`` system call succeeds, the current thread is
>  now restricted and this policy will be enforced on all its subsequently created
> -children as well.  Once a thread is landlocked, there is no way to remove its
> -security policy; only adding more restrictions is allowed.  These threads are
> -now in a new Landlock domain, which is a merger of their parent one (if any)
> -with the new ruleset.
> +children as well.  Enforcing another ruleset can only add restrictions to the
> +calling thread's own policy.  These threads are now in a new Landlock domain,
> +which is a merger of their parent one (if any) with the new ruleset.
> +
> +.. warning::
> +
> +   Without ``LANDLOCK_RESTRICT_SELF_TSYNC``, enforcing a ruleset leaves
> +   existing sibling threads' Landlock policies unchanged.  To sandbox the
> +   whole process, use thread synchronization when available (see
> +   sys_landlock_restrict_self()), or enforce the ruleset before creating other
> +   threads.  Successful thread synchronization replaces sibling policies with
> +   the caller's resulting policy rather than adding a layer to theirs.
>  
>  Full working code can be found in `samples/landlock/sandboxer.c`_.
>  
> @@ -688,6 +696,31 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +A thread that can submit work to an :manpage:`io_uring(7)` ring may be able to
> +use credentials already saved on that ring.  This can let it perform new
> +operations that its own Landlock domain would deny, without changing that
> +domain.  Do not share a ring with threads (or processes) that should not be
> +able to use those credentials.
> +
> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.
> +
> +Enforce the intended policy before creating an SQPOLL ring or registering a
> +personality, so it applies to the thread whose credentials are saved.  Later
> +restrictions do not update the saved credentials.
> +
> +For deliberate delegation, a sandboxed thread can let another thread open a
> +file on its behalf using a registered personality.  Applicable Landlock
> +checks on that open use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

Thank you, this is really nice!

You were right to rephrase it that way, this version is accurate
without over-documenting what io_uring should document, it strikes a
better balance in how specific it is about what io_uring does, while
still being to the point about the risks in the Landlock context.
Excellent! :)

–Günther
