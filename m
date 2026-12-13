Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136677;
	b=1LldRUPcH3CpHVGhgvDemIhDoTGhsCBEzHQiwcYr5pt4gJ8UljI+yzyEb86srXuILh7Q
	 Xk2bYv24h0Q1Xrr/H4C/W/1hMzrrDe4cq1HMCxsu/2MNMWgDiJfGe7KrZtdp9xxV8lyeF
	 FcyKcp+G5sPbUcnTA40HwwZIExvebcq8YvpGv4G2By66wa1/iK7mCRTP4+lwNHXW9JkMx
	 +VpxXGNDf1eyS0WY+9zVHmVc2vm6e2gd7ZKVGKfIBomOCZi46pj/mWQ0KnsGSgcUFE/ES
	 AWFULMIqV2vQyLr5wKDAtmHO7DdBzVwkPlIIJ7nVs6YG5FMIHN+cPhsUNFYjOA1PFgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
	b=NpZD8aBHhdQ58F3v0bWnyjwHp2QhtkLkj7AxkHJ1kpZm8YX87Pe9VyIiMVKqygV8hX8q
	 ORV7XYgIE0cYEFFPyNQsa8ySP2MPfemk6Earl0Ojm7LKlEJzT/vgTk3jpRRIpWb4XnnKq
	 sb2BK2AWd4zGoko2MfKGyzSS8lTjZjpG2Dynl3rsu0ywlwzpSkOOPLJzYqJp7FQ2BZvfB
	 z/Va+F9Mu2abZZnotdtUilkPeriTjNYpv2yifzTJUeCDBMujkBMMni1MYkvm13NS0bKXC
	 T3uSaUPUqNcSaUKdG1M5TuClaXlYqs/JFNjTGrIfyvH77zfqMespRI3t+sss0oMvnWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROKLMp8b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB534606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB534606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROKLMp8b
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67ea52372f7so1771285d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:37:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797136676; cv=none;
        d=google.com; s=arc-20260327;
        b=kJqsfAltHZ/VDDNoT+qoi1gDEdymhUlL32E5lzgiHgAAULcn0GE/7Y6jnDa0Bzp4LK
         HmrN/p3olszuHy+wnkrV+hJBoDCAdukySI2/mulhCfWRtDdHAJ1W5Q5Uvp7994mfLpOS
         g5q5dPIo620NIHZiql6pBhohAAbmHTDsBDQKaLohSmRDajJC2ztUl7XUlZWWcC/yUMxA
         NmvEtwsXTTrwJLI+kIR+fTJSubyWfyuTJdlOVxPend0hcOKci87KEJ41Q83FP9jrygbf
         TZteyvfNB669TpLsllBrmpcpvbQeQp/jZ9QRqvtkpS3gl/yytINIaRujGXJF25mdbIC/
         Uuzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        fh=pTDgBfRcAPLMhXQKTU56KOJ++2GcpXcl+IJZRuSpIsQ=;
        b=AHXZ06k2kU27jC18iSxJt6PhqdTxkWUr54zVDpc/EnrVOq24DqedVRX4B67JVh5mkk
         6MYYK2/UuzTipQGyL4LhlMfYpGTsgpXmeapUNuKHaL0huPRMZVY4+xWn9ZusctbUAIYe
         l6aj55lqwEZVrzHv5t5ENlUYP4M2Cg/hc6R8NjFU4eNf7Ha6W1s4ZoXCr9fttjQFhcF/
         HUQ0GDmcc+aFfO3c1+Y/EnB96cUIJ4e6NuPN4oFGxprmVBSg+VlY0pNlIPWeoFx+EqUI
         1mJ7mJhbkiakMbLOSLj3jPYS4ZpaINQ3wDRv2XWRyJ7IeuhxO7xzx8jP46lsc33T1luu
         LOcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797136676; x=1797741476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        b=ROKLMp8bACCqdPgpY5w+kOENrAmR9Wk4TLSREkYBCS4e8Tlh0QtGuIJOVH+SJ/IBKf
         QygytoZBCQBMT1bWHx3iodeJyQwQDSTABOiM2UhcM7NUeXzwa9BLOdUJegW6fjYKBGgC
         91qlP7PqgOKCFLTtpQq20/S2YXbg1UdAjDI/D+Te3dV1nMskJD7aKbanh89qmfrjS5BA
         vcAzDrElCPe+VJPEdQhgdgOHnCcaEOB14M9I9vvKIrGbwC0wRlnlTwIA3LxaDjwKXTQF
         ARJG/nsxjzIkxI50EIUldetY0s0jYkhA2sc5qv9q0g+q0rpcztGfh4jPnpRMiUZQkkWO
         OHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797136676; x=1797741476;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        b=0StK2a0frDuCdVWZvke1dEpFPXmyb+DOy7oQbIWUONqMh+roXeONuRte0ADgEfJs/n
         /3JA6W9p1HzUAu0Sm9tzTjX6Y4xxJp41jhwYw+qI/nN6ghS33Sx4Cx1kf32TvwQoN16n
         rmYlw5xVWEw0hkMknM0oGrDfn/HxjRmQr/apLoMLQj8qNm4sQrC0b8T51WamXtedAJ7F
         NwyErATqrZRRPmDg+l4URUYrXpYZG45WQ8RWII3GPkvybLET3lslYSOZwJeUu8DmCW47
         zGZs9dc4XqE70qEPrGkLI4gW2SEBKL3UucUEFpBMWfM8ndTKbmtkd/juyWz44NDyRFAS
         yaLA==
X-Forwarded-Encrypted: i=1; AL+hErHQlvV1Aa8Hh7raSImUphgiK4zfVPJ9B3WqFLrDS1RII78fOTY/Np3dkJGGLPvA2N5Q/bjI7OSVtHcLhwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR0n0vXgyvTFPdPJ69ctJPPQ6UsqCJCrmUJuPedPoOeshbCjLe
	/u6nEGt8/7sISjSBFLoV1KLCzMwasVSQhABwBxNHlAfywhI3wWVQbAcLBeMKPn67yNBJ3OAdSCX
	bAaSzj0CL3epsenylrJuSoLoJ4bdi/+w=
X-Gm-Gg: AZFdTZfQB0HuqgvHMyd+JdwonGucQ4c4dV0e3bKnTlaKDDUWgsvawI8CGCYn+gkZ6eD
	wo9XNh5FQ9xvUCsqbc2m4rCYMLWgCNlsFcic64oLl+ScBny0NjvVzzfzQlR+VvejqOeOjN02g58
	J18BByGWNO3S5NThFVUDMW/DLV8prH30fh0VeaPRpIrQJhiFPYBMWmtBjPYSTrux8jkT61ZxAiZ
	hzfiifJZO0p0l5aPCu047OQdEmVvBo6xmfTVUTlrG+jta82YJJrWuCOcHbIYe8iPH41tgYbxMrc
	VyEzCK9kdEcOZV/mZHuX11qVjNQH/W7Q/uvjmtBcmKrE5y4nzf5XaU/SO3r+YXXYZKs0LxaSSLz
	4k0fyDPGbUd0WlIQ2PmxDaDvc390LOTgesgI9bQGtXk4vZ//nINsWNb70/mKdOq4zOWxwTGIwaV
	EeUp7faEbr5dYrWX2ZruMgJ5YhmvNtdShQfl1lOpyLNaydsWk=
X-Received: by 2002:a05:690c:6802:b0:8b5:72aa:4033 with SMTP id
 00721157ae682-8b76f35cb88mr15747207b3.16.1797136675735; Sat, 12 Dec 2026
 20:37:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101194814.188536-1-asiyee994@gmail.com> <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
 <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com> <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
In-Reply-To: <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Sun, 13 Dec 2026 07:37:42 +0300
X-Gm-Features: Aa3M54q2FURH7n-09RQ0r_dlAsaLGhU5HwMl2SCyN8k199Y1CM5xUN4zdUzf4EI
Message-ID: <CAK77STCDLLKG=01-a80EHgObmRX6865fbvX3aZzJ0sA42BLctA@mail.gmail.com>
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
To: ndokutovich@gmail.com
Cc: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolai,

Thanks a lot for reproducing the issue and testing the patch. I
appreciate your help.

Best regards, Muhammed


<ndokutovich@gmail.com> adresine sahip kullan=C4=B1c=C4=B1 13 Ara 2026 Paz,
00:09 tarihinde =C5=9Funu yazd=C4=B1:
>
> Hi Muhammed,
>
> Yes, please go ahead - for the code as tested:
>
> Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>
>
> Andrew already queued the patch in mm-nonmm-unstable, so he can fold the
> tag in there unless v2 changes the code.
>
> For the record: tested on 4ec72f133408 (after v7.4-rc6) with the
> mm-nonmm-stable cleanup, CONFIG_CHECKPOINT_RESTORE=3Dy and 300 pre-create=
d
> queues. The baseline failed on the stale queue stats; with your patch the
> test exits rc=3D0 with no failures.
>
> Thanks,
> Nikolai Dokutovich
