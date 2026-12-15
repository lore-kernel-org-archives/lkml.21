Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329895;
	b=YiSLT3RYdDbyrRVV+Vr8vhfTE7HtMczw8Ery4Tgb7KiU8+wdzE3xyCv7eg37UcOf8EGB
	 X4fvKTRa/0cnb/HSNsKvmENmTpqK4zz64zAeBb4Iqp9kjaII1QpYR7dQk+U9+lMONRDLx
	 Hfs3HlYOxZtM61MPTVde9XWaM9B7tRxu8D88PJU86FrtmkD/39tTdxVD+oe3BhGrvTPOh
	 hFci3q5XjAXpn6aeUpTNwaZBWe+hqOUW9/LsVCHYJRAmVSz+/hSB5lp2YtCtHSjjO05w5
	 GWEQkOaJMpVAOGSMERXLzMK2HEqCHcwfoWX6O+FbL3QvnhM515sUL+geg8PgXWbqMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329895;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z/5jGgShL1hDR415Nd8wecSn//qkqwdNqwqhCt82W3k=;
	b=A/Ia7OAiuQoCDsgYhZ3saJYnRsbWOTHhRrbwIj9YpnXrDfXve6dQ9JawzHfob3zu420l
	 4I54K6kaHcmSmW3fm4Tp2RP03JyCsShaqRdc8Rmt+v6ZNjs66Tz302V5nfq3MSIER46Hb
	 cuO2zAAq1mLD00KTb4p+P2RpGe1FI8OOD138QQW228CCx0HRJYg7McIow9Y0077tiA+Vv
	 w28UOC95JXRcMAU74KMh270UWG6dX0d7l6EiKfX3b7P0RQ/PiE81e3XfPDJpHC01aIInt
	 pTcpZJHL3sBEI0/FTD26jFGm74krFZHtELbAPlAd7UdXkVoIKRreLpiuTPap4gGMj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K4lGMg6L;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4495B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4495B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K4lGMg6L
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EF23143D;
	Tue, 15 Dec 2026 02:18:11 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D6653F86F;
	Tue, 15 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797329894; bh=5JXpnbcDzH1bVmlHI5doeXjuTY0VeQz51hNEPOJ6Mi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=K4lGMg6LzfWdmoJ2M5uMLgUn4wMdigSDvnH+J7PLpPh3FYVJKfxpxF+KQVursYM72
	 yeV5GOTz8VWXSABb+fo3LOr3y39Kg25PbGXCQNX8SnYgLr0y1mXrT43vT5+jsk+Mu2
	 ELNQajZSKKTOPcxPolmwQgHJmmKtpcMh4Hj8FhTQ=
Date: Tue, 15 Dec 2026 10:18:07 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: signal: drop redundant bounds check in
 parse_user_sigframe()
Message-ID: <ayET3_DQvKMBdD48@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-3-bradley.morgan@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261110221836.3265929-3-bradley.morgan@linux.dev>

On Tue, Nov 10, 2026 at 10:18:36PM +0000, Bradley Morgan wrote:
> We already check limit - offset < size right after reading head->size
> before the magic switch. Then once the switch finishes, we turn around
> and check the exact same thing again.
> 
> None of the switch cases touch offset, limit, or size before reaching
> the bottom, and extra context branches off with continue anyway. So the
> second check is completely dead. It has been sitting here since the 2017
> frame layout rework.

When you say "the 1027 frame layout rework", I assume you're referring
to commit:

  bb4891a6c3551f27 ("arm64: signal: factor frame layout and population into separate passes")

... right?

That's the commit which added the 'if (limit - offset < size)' check at
the start of the loop body.

It'd be helpful to say so explicitly, as it removes the need for
reviewers to go digging to find the context.

I agree this seems to be a vestigal check that we could have removed
back then.

> 
> Drop the duplicate check.
> 
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  arch/arm64/kernel/signal.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 20d5f19921e0d..d152735d632e5 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -1003,9 +1003,6 @@ static int parse_user_sigframe(struct user_ctxs *user,
>  		if (size < sizeof(*head))
>  			goto invalid;
>  
> -		if (limit - offset < size)
> -			goto invalid;
> -
>  		offset += size;

Looking at this, it's also odd that we check "size < sizeof(*head)"
right at the very end, but it looks like we have to do that for the
final terminator, which has size == 0.

How about we rework that, e.g. 

---->8----
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b1..066ed712b0f2c 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -813,16 +813,17 @@ static int parse_user_sigframe(struct user_ctxs *user,
                if (err)
                        return err;
 
+               /* The size of the final ctx is always zero */
+               if (!magic && !size)
+                       return 0;
+
                if (limit - offset < size)
                        goto invalid;
 
-               switch (magic) {
-               case 0:
-                       if (size)
-                               goto invalid;
-
-                       goto done;
+               if (size < sizeof(*head))
+                       goto invalid;
 
+               switch (magic) {
                case FPSIMD_MAGIC:
                        if (!system_supports_fpsimd())
                                goto invalid;
@@ -980,18 +981,9 @@ static int parse_user_sigframe(struct user_ctxs *user,
                        goto invalid;
                }
 
-               if (size < sizeof(*head))
-                       goto invalid;
-
-               if (limit - offset < size)
-                       goto invalid;
-
                offset += size;
        }
 
-done:
-       return 0;
-
 invalid:
        return -EINVAL;
 }
----8<----

That way we do all the size checks up front, in one place, so there's
one obvious place to add new checks in future. That's simpler and
clearer, and as a bonus we get rid of the needless 'goto done', which
hasn't been necessary since commit:

  8cd969d28fd2848d ("arm64/sve: Signal handling support")

As a follow-up cleanup, we could apply the same treatment to all the
'goto invalid' cases, replacing each of them with 'return -EINVAL'. We
can remove the redundant line spacing for the common checks so each case
would consistently have:

	case FOO_MAGIC:
		if (!system_supports_foo())
			return -EINVAL;
		if (user->foo)
			return -EINVAL;

... which would bring all the cases into line with the style we have for
FPSIMD_MAGIC, and would remove a few lines.

AFAICT, the 'invalid' label has never been necesssary. Ever since its
introduction, we've only ever returned -EINVAL.

Mark.
