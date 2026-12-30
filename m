Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621070;
	b=P4fJpiE3Y6YUNY64/rPlTf7XEWIycNbXr3FDRbnnf7OMVgQD+M4QHWfW8PL7f9MGvogM
	 /JvBB50nt8Kq8WK4XaFhMlEi44sGSdoFZn5/ZMlck6wL0Q26PZ72u9x3axq/oks/iKIg+
	 GMeUk/oXE5sFgJ3cd3Llcezmf/IV+UDsehcXZds3By5c/LWW1AZA5nzVKS/f/7FsEdHW9
	 jkT9xMYFeVyEqywHjQ/PPC+VLKaK0HhdmEitFdyjybizFugJnnRkrma5vd1s5RuHN0VsY
	 cpZJyqP2ZooouJnAQKsWJqJz3Y/rKL12cZlmV7SVALCRRE52gjVPqNOf8QQvJiuV6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621070;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=eRvizYXrq25kfws46kqwCFQFkgKjC+AOpx7hmsULpjI=;
	b=i5QM9yTMZvdQSAt5u+XMMYfifxsJwRMpm+hW8YgQWJ49ROOxKh9xE0h3b3idOnPoBLC7
	 8C/BQ1xEevO8t3ky8EBTPMnLI/w9pNeFT6KHo8fIX0I9kIVn18sLU//WkxjD9UhMhCI9A
	 YnvwpdP4xyto3TBlq/XpTKqjETR00mpaewLCzF8SIJGIjwlsGo+hN5IvYwprvFTfsLWpT
	 8GxDIgXotd6xibP1lZaPDBou9kqvznCUq/dhCXtBC8sRR4a/vDJUe5490M7mcOOCKWrJn
	 eu4Vlrp21i/avS+koeMHPK2PaLkExYns1h+fw3zPoKSK454Fri2Y9o3ZODLz5TajfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l6wm4Zt7;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA9F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l6wm4Zt7
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7AA387A015F;
	Wed, 30 Dec 2026 03:57:48 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 30 Dec 2026 03:57:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798621067; x=
	1798707467; bh=eRvizYXrq25kfws46kqwCFQFkgKjC+AOpx7hmsULpjI=; b=l
	6wm4Zt7uOzLoIfJ91aBwABkx0lYzXk6mSTzfzBWk0bGdZ6LQ4dPERuk9saFqN1SY
	tcrxFOWLjxh5nRIke3FuFVdchBE2LoV8be1phLt6j6SbaqUAwXprb8xhef50nwCC
	wb91u2VsqwviSJzD/MMY1lZ2P04RSU0AEdwQS/lhwIAiow5ZtSaMRJzR1iA/tjer
	NeVSq0oCcjf8xV4yAo/HXcNjoY2DcK9FmSgOJ1wdWptPfu813asGCr6LemI0nDmr
	trO//om7Y2rI3ajLab5c/+tYOO2jL72xc97JUZOhDLInyBxKQBmLw6PpH9shKPtM
	x7qGFsQ1unBxVGxOqZSRg==
X-ME-Sender: <xms:iMc0a1sRsd5mOu3kuDdz26EtuZKFJjxhQ3WcZR_agi3Y1UE8Axi6-A>
    <xme:iMc0a5T5bqxR9xu0f67Dn_R5-lJE-wdMurWfnNKTYdxZGhOIF8d8Ru_fNCiYFAZ_1
    p4GAemfsQ3wL8vBikXXlr_4KpkLFMur1fgS4CZpfWN-lWm6eAfrmoQ>
X-ME-Proxy-Cause: dmFkZTEezxfkaVWlqbi92o7ncHZUWL/TB/SakEtvtfsw4pDGNPHEgkUJCAxbx6li18OWlk
    oRx8tJRyJx/5FjGT79cqHjkmdJnmFBjAQKfSfPauy8b6aDZz/S8rIFmEWTY1ZVhrjlSU2R
    5stxcSA9dtFcMJmQW/TWiapL4SWeGX+uyIJfpqfGQI0GQMe1IDIpld67OSuMGFZXl9UVS2
    BmGffAnEvhjsxP0bCjWUlpYOjVtJR8vHechak/MrMzBYapZxWM1jGerDtRdOmTC+LmIWsC
    NBtB9s0+FlyGgKl/OrsAcdFHsyk19LZXc6eJYVnRTEkVrE3xKgOgiHjGsP8GGMVrBQBMB3
    yv7RfTtu8sOb1r9ZutVUzLNEt7EFIIOGaglb09lLKyyQAPvj8Jai4qjJEaWSGiYLljM04T
    shcNPEqtO6tX4EuZgDiSJzVkJB7AKlcTM3e5PmqsdKKo4pjB7qu380hW0RhEUPjHaWlSIu
    2Gp4r64r02TRo0d1DaZnP44OH5Z2XDA8lPPOiFZxtfTYlcSEAGjaMavunp9KCOzCC00gfs
    qZwR5CgY/qHJTYCS+3NL3FjzK3dmJUzlYrz8TQgRKs6Oj3eGGlBgsUV/SheWIkyhqEuRqI
    ryrX+gERB2YT4V/wEQXcGSw0UjtBgB+iFg78yReLtUzs28zQ4qsZbf+cQSng
X-ME-Proxy: <xmx:isc0a_HzSF18DcM_4l4KwI8Smw3QmigX_iDCh3hUfNGHLQm6sh30ng>
    <xmx:isc0a9DRFbLXfFMyy8I9GxWV2ARkfaLXqhds1oi8i9Qzgb9wGn_c4g>
    <xmx:isc0a_UJQIFtTv3geBj3Nt1c9LEe0yyaUcOkSaRRZSton5t4XHyPCg>
    <xmx:isc0axq7X4f6kG6CgJDYzqFYIkQPmEOf3NYXns5Diz_EYssbJOlpHg>
    <xmx:i8c0azFNRfdn4ymU867BR6-tbw5fs0TTP0KJqYz7MsbBozAa9avbbOQD>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 932ABF800A1; Wed, 30 Dec 2026 03:57:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AYX_YRKsjd3c
Date: Wed, 30 Dec 2026 09:57:24 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Stephen Boyd" <sboyd@kernel.org>,
 "Miroslav Lichvar" <mlichvar@redhat.com>, linux-kernel@vger.kernel.org,
 "Ashutosh Desai" <ashutoshdesai993@gmail.com>,
 "John Stultz" <jstultz@google.com>, "Thomas Gleixner" <tglx@kernel.org>
Message-Id: <1aa4fd3f-7bea-4403-89ea-a66d929d5054@app.fastmail.com>
In-Reply-To: <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
 <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Arnd,

On Wed, Dec 30, 2026, at 09:42, Arnd Bergmann wrote:
> On Wed, Dec 30, 2026, at 03:24, Ashutosh Desai wrote:
>> diff --git a/kernel/time/time.c b/kernel/time/time.c
>> index 9d179ba93111..7047d575dbaf 100644
>> --- a/kernel/time/time.c
>> +++ b/kernel/time/time.c
>> +	 * With a remainder of at most one, truncating the multiplier
>> +	 * loses less than 1 / HZ_TO_MSEC_DEN for any 32-bit j. This
>> +	 * cannot change the result when rounding up to milliseconds.
>> +	 */
>> +	if (BITS_PER_LONG == 32 && scaled % HZ_TO_MSEC_DEN <= 1)
>> +		return (j * (scaled / HZ_TO_MSEC_DEN) + U32_MAX) >> 32;
>> +
>> +	return DIV_ROUND_UP_ULL((u64)j * HZ_TO_MSEC_NUM, HZ_TO_MSEC_DEN);
>>  #endif
>
> DIV_ROUND_UP_ULL seems way too expensive on 32-bit systems. What even

Agreed.

> uses HZ_300 these days? The last Arm defconfig that referenced this was
> removed in 2021, so maybe we can just remove the special case
> entirely?

FWIW, https://elixir.bootlin.com/linux/v7.4/source/kernel/Kconfig.hz#L32
still recommends HZ_300 for NTSC multimedia...
 
Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
