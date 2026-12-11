Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016104;
	b=FlR27V2WEsvpfk6hk1KHejD0lbvUAg9Q4lfu5EYn8uIHMb2Mf2ZPHDZrWpZALQESwDyC
	 iF9ndmHg4TbBAQL67/+MOKa6y/cc5yZ1y7ZMBOMSLBwJKYvIk/bNVltmaNNpoA5w4Abpd
	 f/twVqp8bEH0AotWwdyrwBRAOBvQDTFO7sVK8ggfQplVAxxRKdIJP3w6ZWKFXlGZ1jv2p
	 X7axXVqS+itQ57v6u4tNaptwWzbS42nCGHN7gUJ3hbCDGFVJALdalkVwMQNES0UUWSlBd
	 9oRfEiXgvRUBPyx/Kye/4oN8dp7o55Jc8mQ0BJmb158eDblCDb+NQUym2RbPTzuy8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
	b=0uO/jEoMD3vtOWxH15bjjEFsVL1h0EfhnXxNh3RjdElf+M7K+v0XTCUu0OtxTpwEcsdL
	 2O9avnYRHxPC4nP0YRNIKpNXyrqYn33ArBepH8s9inBaEHnF3mYFe0fFqu9BM0++QRmje
	 Pbg4dJa125Y2BNZDWBqoT5M9aPsZJpvLLKfsEh45R365eGqukvvsfdNxFSS2/Z4PPNSjF
	 tM4IOm6l5+guk5SDcvgw4BKqDCWvC79ErBi61reMKUbABevKSdbYi551+n+qHayn3rbQ6
	 Qv6tghNrowGNlQT3rYekFyESUp5+HHj4AC8esPkqKMRfl4jvaTe9+kC8vtDY1+CglBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=U5PvwfZK;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A898C606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A898C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=U5PvwfZK
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55410acdb0so194589566b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797016102; x=1797620902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
        b=U5PvwfZKbos+4CmPs41qj8GILkPODzgEFJRZFl3E2x/9lf6hCipVUL8bQvutl8RSSm
         KPmKH9yjknHzC1twKtZsFG+1e9/ZOB8HhTY9SHkx2msprgYcrGUWlYH0Do1IhcwZhJU6
         TYLKxKBohVRZZEeVAAUmSWoYcIoWi2i+WL1fc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016102; x=1797620902;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
        b=2DBQeWYYUhz/dUtHuUpR7YxjhKy054tM/xuduCx6j7jC8Y2GWkUuGNY75vZ9aKBOF9
         IrOiiMdXcn2yoa3eYkR5IV9uoJaMvcrnovXpZpa7xsn1ZzOUfa9SSHSdXLYGRs3Lg3FO
         VFWuiX/7gGndzTNk+a4SJTty+ssjmy3mih6k3baNrgNosexN89ZosmpFE0s5X0XYdnc9
         yVo0/eLHCUz46NoKZcw/SlxEU0bMp0/DKDSO3wNPfuu3U86xVAsr2XqizpEG0xdnm91C
         0gl1Vf9EcMLpR4jHHA3uyKlv1dQncJPs3AWmPY5TFOH31aEiAlKdJSBXsx4OwARnXCdW
         TRFw==
X-Forwarded-Encrypted: i=1; AL+hErFyQRtifDV8ZK6bDkWbcojMX+DGTNr6GCOz+XXbqzm9f6ydXZjmTtmLy+4vrc23US3OlhABWxpcank8CRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dSvYfx8ogGS4FJ9HDYeM7rcVjvvJv1hjH5Kjj5V10YddewpNX
	vg4faXNf8wpVB+4AcXIcLm5JrbjtZIkm4g1a9LzwXVl1PbCa4k6oXI5p2tJYH6a2hXTuQTsuwT6
	HRfgocuM=
X-Gm-Gg: AZFdTZeCz45lCMdMVy2B+ICkzx6gYM65vKfukUKD8f2x6IDFMidICQTNZLberHAos2R
	26tidCBCBszX21GFdPbANDwsGzbEI0re9J7eD+AM7JVygG12i10oLCLns5Xj4NTYVbiymTNkCnn
	M84l2dD3nB5d5kaeIzuBaoo1qSzyFyGSXRZgOOpBGixkai0kU5w7qI9Sj7sgksVNGg9BE9/5hkk
	+HHd0iJCwiJrp4F6q08UJ4Vs5hZaV6rzEaq7EnTSRACI9qwZ0O1f4pe+c4yX+Bj8uH9E1A0pCOY
	lOaSr9BSkFs9BdewMmIr7yL44FANsMnVJfvIcQKTWEV7bwM7wChWTwWMcekv+FcOyhZwE5w8+Bd
	fROabZUOqDAqQ65ZED8KfZSgfCJedDPMLE42shvezEIBCWHYlokO1OnELQJgZTmDVQOLQ/nhpdg
	Y5czBQenq1cbO4kwChLw4q7yBGRnqCCfC3AhAVlw5GZM0Y/McCdr/Vggn5OrF978v/735HxwuvZ
	tvDesO5Op+z51KSCf5Kpxnu5B9qemUkb1igpP8Bbqn6LmZtwTAlcywPYuZUmoX9VzAjyrV6Vcpt
	c8gtJR3rEDUvy3OzIjiwe/OlHDwE9eTJg1C4QX0hIPM6wZXlpXgLPPVeXpRLdDsfZkcIpOzkFJh
	iVO8=
X-Received: by 2002:a17:907:c1c:b0:c55:9ab9:970a with SMTP id a640c23a62f3a-c55d111120cmr264742566b.16.1797016101988;
        Fri, 11 Dec 2026 11:08:21 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm115281966b.34.2026.12.11.11.08.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:08:21 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so734303a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0fnQiFhUZneZB+FtLe0EvwTMYh3VexCnMUInrheVA59UXA+tvGSlSmU7zzkgM4azVXDpyBXXc7L3hgKg=@vger.kernel.org
X-Received: by 2002:a05:6402:42d4:b0:6bc:91e4:805d with SMTP id
 4fb4d7f45d1cf-6c169140e18mr2552755a12.1.1797016100794; Fri, 11 Dec 2026
 11:08:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com> <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
In-Reply-To: <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 11:08:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
X-Gm-Features: Aa3M54ryHTq1OWHfyXEx3GoYhYSPuSRXVJ4QBZR4_p04mmj6IrqWLJbcDoNUvkA
Message-ID: <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Bernd Schubert <bernd@bsbernd.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org, 
	Horst Birthelmer <hbirthelmer@ddn.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 10:12, Bernd Schubert <bernd@bsbernd.com> wrote:
>
> And yes, I should not have increased the limit to PATH_MAX, but
> something like 3K.
>
> The proposed 1024 limit is too small for DDNs use case.

What's the actual limit for that broken use-case? I can't tell from
that code, and I don't understand why anybody thought it was ok to
begin with when user space programs literally use NAME_MAX and may
simply not work for larger names anyway?

(And "not work" may actually be "will SIGSEGV or worse", but whatever
- we can't fix everybody who used reasonable defaults)

Oh well.

            Linus
