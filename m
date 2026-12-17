Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527307;
	b=eaMVH4AOyNOApaWHHLEk9BhEy6q8vOQAeBQpub675J25r4orEuB9uZ1QZfRJXIlHnCMp
	 RZt9EQ6pXLQ7dgfxb00oRZQUNz5AJtCLyBPSvrN9SGnwlYLg/mmGvQ0xEMPxbVTz2KsDU
	 AdiMmNrshAz5/ruB3AqyXGCiA720td7SNT0FMtrnktmLuVUOQWvOpfGSGf5dXDulR+b+D
	 4Hc0De7GbZ6pA5xbE3PGKkAWvm0IoCY12IlosPxs5n+zJO+TTEjMFeXXLDiSv0VtRKEeo
	 ZKTD0RJPYfK03IZMdAmmMjt9VcrjnLUb+WfLc3EsU2BTtgdk6osnuM5X8g1sFKHgLmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
	b=r3gYdd+mXe5KjF7dkcPlZJx1l6J0rQnfG5fVna1h4czsp0ouKEovv1PVhoAP0+/c+cSF
	 aHj4WW5clOnOCfJ79VYAE47HHkxKDMz7isYw9XGPpgkCujLJbT9jM74VpwgNwdpTg5Qu7
	 sUubnJKhL8cHM6sGeOYAdHdC70wUfSUf85C9Y3DcH6paJan9yTu4/R+IeWFzSLftC6P8D
	 +5px8DbpYk8YemlGotuj+jl1zgcxWMe6bs0Os0MmA5VZcpdJ44G9OcRnsWl5QO3ngtw3i
	 oG3YyNkRaaHXGLB20+KtJ2+ioDQo3Jm5lGJ+3ES5MSdqBu5S6e9X/I7D+9hhFxsKy0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFYVykeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E201606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E201606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFYVykeQ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so167890466b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527305; cv=none;
        d=google.com; s=arc-20260327;
        b=XfGgizoL9XtFS4fKS6B1qBwA60P7gVwbZtAi2uKF3vk4XbMWBwHgB6ffXiuZ2lyZad
         JYbgDUKsVdHf8AmamcdYkQJgiO40xGI0qu18IjdlpvqO+WCqYMJVpdqKk+CZHh4duZGx
         KLgr9uL93EfM2U7VsEl3NTbUxYoPrvHTKTinZLrZEAQpKGATOBYGYiYglOsG9jsLNGFJ
         upafNSlf9G40WNdZTU4LRo9+FflcZYQyXQvVM/7aWy03R8uz9xwsD8qRtDeUGOPybMMY
         tocpZ2OTOXu8X1bvvw67TTy4TcgcCjh+wEWls/4sticfGxRZOU9LmSo8N01kZfLxnb1c
         NzCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        fh=WuVzb+YnKv+UTmBh4zpvODn2oenHiHvt+SrKwX3mPk8=;
        b=BtB9lt9aEAkD4PsOQOZWQ+RVBwHw5hnW0bEaoXCNP4PhWUYf/Sg9xAZ1Fa1rkQbCNW
         jti1a6qfzZn2e0o7n3ou1IlVx0LubnLbU7+GjNZl3pH649a4TQc/5aMG4WomwWLU6b+e
         D0+Ay+rvZQEv09OvJcQ/LeVKUW5pkoCISXaG2//fx+WqmqoeASpeE2kMST5LwMxauk81
         jK2Q8AgS2Y5Nediq9QUkLxNULztahAXjX/hMg4Et/ioEnXDe83DhgP4MQR7de/y6DRr+
         Uw0zGaIhRAVH7lm3jhEnK5WYepNV4c+hpMYU3AKUjgvFj1D9r5Kwf3UoaEvVD/lD9PJs
         mZAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527305; x=1798132105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        b=vFYVykeQZVJW/HsylGqTxRPT8NUAQbX8IaVpO2TNZnYyqhIVddEYls3J6/FTbxydp7
         sMiNp58tmxpPOeeAuFHzlHXvK6kllQarkVWTQTQXsOQs0rDyXs8s1qhKCrh7xPLUyPzI
         yQnDNSSZGEbaTHEAo3ZwLkNo+YYKmi3n4u2+f01R4lSeDiHjqfQXVBdvnFiI0hx7cTom
         DByt9i5VwjL7iEaVR7UCCNDuIpGN3BDMVChs8IyCshl0dSHSezgpgdnJQwmrYtnWSveV
         dld7BqYBIpk0TCeFIPY4Jx8Wy5YAg4uX3PXBDTDghT4ZlC4ezT2LEyPE+zhsMXTEJ/qz
         6VpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527305; x=1798132105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        b=cLO9sHkj9ufdOwM5uIadHCjy+lM+OFJSimnl1u4KrrnynfCwSVsI8uttbVHSk1l2z5
         VREMz8D1zba96BNr03LjxVG1/1eoj8sUAPpeqlxh72PQjZlmOp03KEcnyjj2uGEwP1Vq
         WUNS8pMHeB53HhYL6PBV0nPkfBtOC6HrzmmCWFxY5+3E/L1+9xlkiajKfLOGVV5Vmzwv
         VIXMAqeGLG+PrZdeP+wPZi4BvkMSmpEzBbF7x+htQQ8hfsBZVLVYKLQgUYFrL6OQIPzE
         +f/Lg5FxwwVtAfJzpJSlw6axyT/pizrUjqBvagUEx9SLNN204tKDxan0IJADZHRxV/vf
         mLjw==
X-Forwarded-Encrypted: i=1; AL+hErFL9nDrN/x/Qj5hf7v+R+ihZVa0bR0AIqDpIRomiFtRy7uTiDM+VVl3vmtJldFG2ZndMUEP6SpNQyM8P5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGlkvbR72XPBJGvQ3lOjhLM++R6rBeAME4aQzIZu+wZNCdHN+M
	8aJx7J/DiylITpMZkpfTXvU+TQgSzLqaw9avJSbIURFTqmRAA5Pcud+32JMP6PJPYYMDPXjnMb+
	lYi+qYO0zVlPwcI1xb8bxKlY45O1ff/M=
X-Gm-Gg: AZFdTZez5Vx4Br+PkGqPMnH8eEFY//j8DRyzslwrXjzMFZjasTUMlbfxWobgzZb3Kcx
	wSwe6Ax2yOfAhV2sFUmjxjIuCAJqPLNisDVCrCLW9pIDF8Nzec/0MThl+Hp4oNlCtYqzTc0Zt9N
	eVL8p87lcCuZUghZyLD8g1lPmubiVkGK/aZtdFmJwn47znoKExZgQ5lOx7jAnjU8XtK5bCJbht3
	Xk9SYWxPtMA28Wr5TtXTPaWUoDUduxyNdP7+FosC2K5Ghf8po7cBaPSZFYXrNYz0QJ5NsJq+rvW
	3MwJNhfBfFYD+SgS9zqsncDRYMnywOyexqmhUJ7Hr3y0a+9iZZw4RrJSzIn02Tkfz9UjDRjlqLh
	8MEov8E3V3OaWHUYGkvLLWaCqpCtV4dfm/4WZUawT4wO2PaisVI0hPToyd8nxnSQGDlq9rxiLka
	PK1abeCTFPqjzyJ4xi2/FavbllfjSwq0fAFcblUF1Ro8r0ZgXKkW37Ut+Aa/solwRi
X-Received: by 2002:a17:907:94c1:b0:c55:88f8:755 with SMTP id
 a640c23a62f3a-c56a3764df1mr191632866b.42.1797527305237; Thu, 17 Dec 2026
 09:08:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayPvdAOy6NUdTAgv@sirena.org.uk>
In-Reply-To: <ayPvdAOy6NUdTAgv@sirena.org.uk>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 17 Dec 2026 18:08:13 +0100
X-Gm-Features: Aa3M54qD5qyfUX2PEdTZhex90NLq2jn8xAgtUQOYOFA5wsPMMZmJLHyObWZ4pHA
Message-ID: <CA+=Fv5QPSpbJjJ1zVrj_3XOHZ52Zc8wMgP_tCPF_gaXV8bhvbw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the alpha-magnus tree with the perf tree
To: Mark Brown <broonie@kernel.org>
Cc: Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Matt Turner <mattst88@gmail.com>, 
	Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark,

On Thu, Dec 17, 2026 at 3:19=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> Hi all,
>
> Today's linux-next merge of the alpha-magnus tree got a conflict in:
>
>   tools/perf/check-headers.sh
>
> between commit:
>
>   916894832f20b ("perf regs: Add alpha support")
>
> from the perf tree and commit:
>
>   d2e9d78b903df ("perf alpha: Decode ProfileMe raw samples")
>
> from the alpha-magnus tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc tools/perf/check-headers.sh
> index 5e4db2a693769,de66bb1487549..0000000000000
> --- a/tools/perf/check-headers.sh
> +++ b/tools/perf/check-headers.sh
> @@@ -37,7 -36,7 +37,8 @@@ declare -a FILES=3D
>     "arch/x86/include/asm/msr-index.h"
>     "arch/x86/lib/x86-opcode-map.txt"
>     "arch/x86/tools/gen-insn-attr-x86.awk"
> +   "arch/alpha/include/uapi/asm/perf_event.h"
>  +  "arch/alpha/include/uapi/asm/perf_regs.h"
>     "arch/arm/include/uapi/asm/perf_regs.h"
>     "arch/arm64/include/uapi/asm/perf_regs.h"
>     "arch/loongarch/include/uapi/asm/perf_regs.h"

Thanks for resolving this. Keeping both headers is correct.

Regards,
Magnus
