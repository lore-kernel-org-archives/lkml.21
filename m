Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138424;
	b=1oJFJnqwt20Bw1qcWwc0e/KSwb7gmC6abPT3gPYPZ7mZjJ4027jWFNVmUgoix4XfMqhY
	 qz1ZiqDIKBiPv+l/u+HaaQQ57ONrxeXPKPG+8+gsL+1M52DsIVtLFY9FpxA+IhovcBANs
	 kqEzEWvw2tveGw6cpvpBRbgUPMWjpcuLzgsQsUkrWHhsHEpkMIx6yHxuJWMGsXaD+muyG
	 stuf5mGjiNJoVK8GWggzpT7kGtu2nP914q7fJHefQshr3E5FPDAIx5tug030eHbkXN+//
	 sIrejTv7YkFwQvXH+hzMKaszCyExOu38VnCaLAQ0YpQ/JWcXCLk7mfLWB8kIekhaToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
	b=00GBu7w24RZefdB0Q0OUoLm5vyiXMsyF5R+56jWR3yn84xA1C7vFGQfcq7HvF6XhkkJz
	 ZrThUHuavx4QvsDZuxeQ9f3RTPbu9rn/wANxpkSsV2AYRme/OM6UhHPreSM7AKktRXV/r
	 BZCt2aA8yk+KYt9Y67k1bE4ugjBpM0wvZSKSnsFijFOM9WIxvS4BJ4WSIHTe/G7dkOESB
	 j0fLu+QIYtOtIjukWrhaGzAkOfRnsLcUhA6uH3zsuT+osIyXTgGoDtat7+wMz9V6tynF0
	 871v49NxpFLQ5uCVm9JDWXLTBblIVB+OelSnOeKaqC80YxGTwaMKWyCYKzVa9IaeT8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvFscR08;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1FA606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvFscR08
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so900162b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138423; x=1797743223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
        b=TvFscR080HZH7NsHb1XK7qYLx6ytz5BhiCt1akvTTUDwb2YqiVsQMfHTtwVwFd1WQq
         NZFkPDbkOltqkZsTf+LZ2PGJ3+zizMnerX82N7JeJboEzZkhutmIKqdgUbt6VbhtYkjW
         eQwGBsHhl0SaSs10wyfmukGf7KDjaywpBgIF06vn1VUibzMBVPPlSQz000cuLzt/ss6H
         msqAYIxLySyN6bukfeJHvHiC9rqG/aSGao8YAvspJyMdc+joC+pnYcq/Et2wFnAEMw+a
         l61lv8zmUeJqAPEqmameAET7/Ug/zdQL6q5pjNV4CfWeTGnJTTS23UeJSQiKMymwUjcb
         8BjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138423; x=1797743223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
        b=EJm4/7XY+pzJOOONkT2+mZG7HSzWQ0KVLOqfsISLHQnVgUi7CvujIlS+2Owg0o5nb7
         WC+NV78jJcMqi/ogoI0u0dzmenRCfEFKuyfEKthGeUrpZkONccPC3u3X9mLsPcIjAxyt
         zxzdk+m2j2YLqWrmvRVa0KibGjWaJXoHrjG4X64UYdDSLo4Vy7wXBiEstLzr0L4qHqGm
         cyFHwcccSEIH9pgZbYgrDW298VJS7vCC7NUfBwWf8EEqagxxcS7fQ0ytThUPsqGjbfi8
         EPT5IMh/DFka8s9RATyZtQVfEdaxJq//dc7jjUXW4P9eDSdWjZ8c+khzKcxTXzGm9Mu+
         q5pg==
X-Forwarded-Encrypted: i=1; AL+hErHz6ulkZwhgPlxClS7uxhutizD/tfPx/vOApNAhZcbvU72Pq3kTv7yoG2vhDTlwTVklKiih4E3s26V1Qpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnxhIs7W65+idj81HL6ikvRuHAryo9QIonFQXAvqvuoX2T/b4D
	GNWbx6TliqW9nQUE8lmJL89o2S/uQ5tqtQRLMZQl2O70wdRCca0VlgjH
X-Gm-Gg: AZFdTZejusCvuu5avmMrtv3RNp3WdqT/DiatvJao54FVH42Gbki3ZFPK4yqu7tcJQOx
	R7fan5zyCaqXYrgJj9Z3m99X7xN63uw3oE22ZSJ5MAasPuS77SEIbFFW5q5kbr4yWutMhpGZbWz
	1dXmiU/HR59n0ZGAapQxpEhTD2j8D50iYStJwyZmKoOntkbe4+M8owt1tbCgu5tLgi5XdpfxFZo
	UsOrRfDDuVdfZDQgBGI3gEkissvh7f+j/V9+ExRtBbNVHSBKcmwf+8MRA3RXo73ro5sJaQFa06F
	N93TTa9Tcb8gDj2CjyGKub2mFNgjrnYxKb58rAcXRYFyG9d9kCq01vVdp6Ye94MWc54pCWAZNSh
	FFXQIriUAZWJAm+VM99RCChEKHAxUtGHHqhNosXOHrsN1KD+W6rkt0hBTrZotsJQMvrfep0yh9a
	A2sFB2OEOX+LPGQOXuZrALvn/RktY/wqD3vlDPsKArESWK5jFiUnSgEwVTdYeYa3t4heiVQcAGk
	/bIp5yHpnRWKx0M7Ka7A0ZxqwnreZqrjWDmW3GP8Z31oiukReSPqFIRvj5ysbmbhBMT88Nafp70
	MVk/o+OB70MYluejmKBp9AWlFmtJa/9Rbw==
X-Received: by 2002:a05:6a00:3cd1:b0:88d:20ff:15c9 with SMTP id d2e1a72fcca58-8e983576d07mr2380626b3a.17.1797138422977;
        Sat, 12 Dec 2026 21:07:02 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535dff6sm965755b3a.38.2026.12.12.21.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:07:02 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Max Filippov <jcmvbkbc@gmail.com>
Cc: Chris Zankel <chris@zankel.net>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(), ffz() and __fls()
Date: Sun, 13 Dec 2026 13:06:54 +0800
Message-Id: <20261213050654.2617916-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
References: <20261201142253.1986402-1-shingekinocore@gmail.com> <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026, Max Filippov wrote:
> > The builtins need a GCC built for a core with NSA, as the rest of
> > such a kernel already does (entry.S uses nsau);
>
> This statement is not correct, currently the kernel builds
> successfully for cores without nsa/nsau. All uses of nsa/nsau in
> assembly code are under the #if XCHAL_HAVE_NSA.

You are right, I worded it badly: by "such a kernel" I meant a kernel
configured for a core with NSA. For a core without NSA the patch
changes nothing: the builtins are only used under #if XCHAL_HAVE_NSA,
and the generated code is the same with and without the patch.

> > with a GCC built
> > without NSA, this patch fails to link (undefined __ffssi2).
>
> This would be a regression. Implementation of __ffssi2 can be ported
> from libgcc.

It is not a regression, and I should not have put that sentence in
the notes. Sorry for the confusion. It comes from a test of one worry:
with a GCC that has no NSA, __builtin_ctzl() becomes a call to
__ctzsi2(), which lib/clz_ctz.c implements with __ffs(), so it would
call itself. I checked that the patch cannot produce an image that
does that. With generic_kc705_defconfig and GCC 16.2:

  kernel  GCC     assembler  before  with the patch
  NSA     NSA     NSA        builds  builds
  no NSA  no NSA  no NSA     builds  builds, same code
  no NSA  NSA     NSA        builds  builds, same code
  NSA     no NSA  no NSA     fails   fails (unknown opcode nsau)
  NSA     no NSA  NSA        builds  fails to link

A toolchain without NSA cannot build a kernel for a core with NSA,
with or without the patch (fourth row). Only the last row changes. To
get it I turned NSA off for GCC only in the dc233c configuration, so
that GCC and the assembler disagree about the core. There the link
fails, so no such image is produced.

With __ffssi2 added, the kernel of the last row would link and then
recurse.

Thanks,
Tzu-Ching
