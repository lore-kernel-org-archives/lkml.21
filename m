Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162248;
	b=BMUDFy9LGyWNGCYdlvmw5rAAlmNkeoSol68AvHsBATRPou7P63N6KJvbQA8c28Vjyo+L
	 G/A6S8NOvMrQUgVrBCOW2SFtfilK4P3thyNxDKCBjKdS8xvLc8QtDL3gt9ktroOqo1xU+
	 f0i9+XNd7TLJKo6qQXq1yv0BbDy2xGcBYjVyNW7saBUgLym53b+/IAuBHwT2J8GZ4SswS
	 t6xY9X7SpNbaPH+JTlHsFCKIMPp/uzvujLsPafa9GTyh0wG749xOWvWUBBee2RCG9KbIq
	 gPtTmVGVDb802Y32E+VSMC+XWCyU0rEkXtZMeZUm61XVa5/fxWIctDpf1L30Ct0Ln3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
	b=2Vnc0D3IAOSBoVZs2kvyXDSNhPtGix90hbX1jlkLZBYdplmUsdWMnRQrsxB2TCHgcnY9
	 dp/a3TAYaZBlxbfBKmptisL5HPGFLglXp/HzHS4ED28oVAdXbvOrX8rvjCv5u0U9KNvLU
	 +fPff5ivDqKQ52B5Bma3JBaT88wscrVOWZJEuuoX5FR8gTYzYbXNU25TIRQnr+2ov0/3y
	 nmhs/anySBfUuci255FpiliC4se4DeG6df3/leWcpdwLYM6s1zK4PHDtdULp5Y7t5x0Xr
	 x2YI5aJEK2SiMwI/SL0yz1mck2oOETUpUfBGFs6zIShkYAV84FFvMZ+Y7QZ/7tXdLrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DDE606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DDE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1323818c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162247; cv=none;
        d=google.com; s=arc-20260327;
        b=fnhsltJjxpQdLQjXtYo5obeZYeqn5OIuCw0QsYc/LssbbVzpzgOzAY/J39v7XH4xjY
         CMT0f8nU/gANkoLlhbbNJ7HfllQU87KSX6vNFxKGrdNh7pHhn/ltfwBCxh5TOIVbaK1P
         0YfyfN7R5m7JdLd1yBlUhwsAWA5zDizGfbsP0B1O+Ap5CYGWRZt3YRmrlgPPcvba73nE
         1PifHV983s1Rh+0rtUeTb8z9gUeofyMmIpvYh71F0uJiYABdS+2FCincY0XOiIQJ4QAG
         JALpyGQBGgjk0xIoy7f5r36Y/CTCuZnmUBiK5jPCroZe1hOeHsE8B5n6S4V+R09sdLD1
         F2MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        fh=9/h7KHfbfL5MrRVdCqPTb4eQRsP85m/BzHiAWSLaQHo=;
        b=N5Bww67WiQWryjX1o1iGyhOabKTw+HoQbMdUureQSPXzj2XvrG1kWl7Y3vsAM9qRm3
         ZZrBJflIN+tsG4ctb66zEVtH8xbmQBjZAR4GA3xQ7BoYlFQdnKFKcMmJtBAszWsUXDHq
         o8DXxrVmWZ9na4R9u8XkG6ARiAkxc80+V54ZkCTIpBZcz4++NVdz8yuvebFir8PDVh8y
         6OId/v6tJ7M24mL3gypNExAMPijzAkiif32IjaSElhvilrRP2AV//Y/PtH9nRzJlg8Nw
         i5srA2XFbgsfcIKrk+7EME+zJ6HlrYj+0YW9Qa+gieHXMImtNNYmIBzWKWO9FWZ48mKs
         hQ7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162247; x=1796767047; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=ii2b6g6zkO9UahmDN23LhZHmuEq60uofLa/W3XkrvrhHYiXxoD02lcZgpQsJn4NfMN
         pLJnNEom0bbwfB3oR9+mfYZjHNQiq43rFvc/3vwYYjpKCjJh6kTkDLdFaDUSJye08JSn
         mf/vJYs1HBttJTfs3AHIqgl4agiArTq6kemX/SEhFMvXK8H0MqfEkH9LNKDCoCMNprCF
         sErPM6E61iKzcGPdksAIarg4xlCBNVElbQ43DRuCuB4NE45gFkWzXoNhxYSYZQ68un5n
         mpSgExuJjaFbB3IvXu9abYGyw3EMyLfL91/VW0yGNzwwboiIbqL9I5LWze6zhooHJ/Wv
         VJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162247; x=1796767047;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=Q0p+aX1p2f7413jfCmGQDSngMejpvD9eNaYZJTO3aG8rX5thWIdeEJdL8zV2pJIzbN
         7O56KXgPkkC5aLDTxSxWHj7KmHA3V+8Hxq2aBORixJyztzz23Srj5K1OAkskvWm4RrP3
         dAkWQZo6eBLEyoCWMiX1VP1NoXXVBnVxfeg5Hzvltv43tRdi7LmSWH0fpXQCneaJrAYo
         uzjXPPon02h3wUCdDQGitgiYj7VClFKsd8D04Wiw2F8SKidnPN6z8SRvovBm+e7EWkMy
         u9/FstVIxeT4Fg5uNjRFQjU86gqG5Td00KszfKEo3HG+/WIsTbb77vP94mnlWhA4tBwK
         rjwA==
X-Forwarded-Encrypted: i=1; AL+hErF4iQCaV7/Ep1/U8+FjnaZlPr/U44gqko49hFMxEA3n6EfzkEgaDVasxF4WTt6CDHsppfP/X8A6EiCpfwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CfV1aWoy3aN8GzALeO9ccsHB8Z5FmLZakoxHGL4JhIvYsBV5H
	UqhNRfQJ/GpUxr6ETFZcCM3wL6IMeAEajElBUCh7Y0Y5RlN2UaJOcdJZdQ5tsq9JButX6pkXvJ+
	H9Xeqv572G36+poZF3umIG0ntl2GXi1M=
X-Gm-Gg: AZFdTZfbCTvSlicRoEkFP4NZo/nVwLEhm31Oqc4APUQeU2HwOSdY4uIHZYOZQs0aDma
	OKkrgvy+D/tI+iS9XZrz92TrHEDmU2CBmcksRgFrOZW36u4xzfsMY0qUpH3rp8qzEICyFV+tS08
	LL8FrWV/4+XZSTUgpQ1Dt28ZdCPFtvFoBpSGEEd7WPjyXyazWJg1NPAgnMUI2tk6d+LQ8qM+ges
	tPpWBGa2kFVlY5d4BRqL3yMhO8/rLzqM5CX0SxGVTxB5ZDBltFwbn2cBTkfVgCfyCXbNncHTYwY
	dq7IwUuQ+ko9AXNPiAGZ8RVt6ssnZgvLdR7LXnAnph3HvuJHUkVh2eVV1REGQ+6oglEqRdtEsEp
	ru9AJ+8VRGo9qa/+a/dGFmfK9pkcUqNBDJyP4
X-Received: by 2002:a05:7022:b044:10b0:181:73fc:e53 with SMTP id
 a92af1059eb24-1b5568e7699mr42009738c88.29.1796162246515; Tue, 01 Dec 2026
 13:57:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com> <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
In-Reply-To: <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:57:13 -0300
X-Gm-Features: Aa3M54rar3UF03rDszFk_CJ_SDGbrhYmj7eoW-wY6pOnpY9WGkeIrOUEMEtnKkk
Message-ID: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Cemin <dcemin@nvidia.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, Aaron Erhardt <aer@tuxedocomputers.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Rong,

On Sat, 2026-11-28 at 20:01 +0800, Rong Zhang wrote:
> Since you need to serialize SET_REPORT and GET_REPORT anyway, we can use
> a preallocated buffer as v2 did. Sorry for the confusion.

No problem. v4 is back to one buffer, allocated in probe and used under
the mutex:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

> > + memset(msg, 0, get_size);
>
> I am not sure why this is required.

It isn't: an answer shorter than get_size is rejected, so every byte
checked after the GET comes from the device. Dropped.

> This is very fragile. Could you serialize legion_brightness_{set,get}()
> and legion_raw_event() with kbd->lock, rather than deferring the
> serialization to legion_raw_command()? Note that in this manner you'll
> need to add a lockdep assertion to the latter.

Done as in your reply to Marco: set and get hold the mutex for the whole
exchange, legion_raw_command() asserts it, and the level is an atomic_t
that raw_event changes with xchg() and notifies only if it differed. Set
swaps in the new level before sending and on error puts the old one back
with cmpxchg(&level, new, old), i.e. the arguments the other way round
from your sketch, so that a hotkey report that came in meanwhile is kept.
Get no longer touches the level, so probe reads it once before
registering the LED. That also covers the race Sashiko reported.

Thanks,
Ciro
