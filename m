Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653244;
	b=UGGUbG7usFag7KslAEHJZ/U3I09xUq92te+ckR7CYPLMXrl9Oi+hc+BFEz6V3Car++23
	 wqzACHbztv3gkj+i5THxMzTWunFw3aWWX9n///5YL5Y/s/MKz0U5ilPz5vLH5UDUPjKei
	 1C3KufFheQ5wZShsPeBe5hS3m2zs4ZkfljyRk2d2HjOVmIbzLKHTn33HPzf4bs4LozT/N
	 nGWIf7rujN3VuYpmy1jj+PZyRRWJmggZTCN/OC1GzYRQeKGHpwqiMBD2uwLmpSvYWSDvQ
	 ruxghdSh7YXHRteDTT9v973rqjbWwFyYpEbmKuVz3SbQ4pbZzwJrU6jn/ip2gNt8rvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
	b=rvw+iH4u9SiVmukDvOidL/+IXAmJhd9Wp2V497iR6IBS1R/k6fahXne+fG0MmrZv4hLo
	 wZYT3H5S5WyS1p+vqINGU8QqUYq9O+4YnCARvriUhePqQdBll8es0r3306zMyUUdNKBhy
	 gXztOLDzbn7buQGZzAox1bMlqRmo4n/Gog1Z5KU3+vYCmzl3safA1jgHMJ6KNKG//ndWG
	 czUJimmoS2aVu7xQXDn6kDOgCIzWCoU2M0DgLWeZaKH/TQUDMPdAtQs43RBPBgkRZbr8g
	 1be/rOAoiN7GC5KLnKp5zYtB2lHd3juSaJZTT69pneWz+Zg/L6FBUmY5HYv2PHdjY0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F6A606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552751333so168315066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653242; cv=none;
        d=google.com; s=arc-20260327;
        b=XO/eYx/Lofn0NDw/IAEhNFfbRp4mnLpLHzEY+21wAeXKdia0V6EPuicXppqD4+yxi1
         J6UpJ/BAoRDj1hPq5I27AHhMPzCZnwhoSmqWrHWgu2lEW6sUWBLfVuc9cRkWXQK2kuTV
         BNz1agpW5rxGfNNI8LlwmfKK27qLAHducN1NiAf4uhRSjrw/FbH0V+Ky1vAzgZnahxpz
         7F3qRTcJir6RQuAGYzDUGTiz9ALCmcDCxmkz1npLvSyYPbPVLn3kjntUzb9CQbNs12yp
         NxKKkGBniWhX2y933rmEWJ9UqHAfTkQt8BVO3ZtFIe6oHg6mlKaqOnlMLJa4E0MUNQb1
         2Syg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        fh=qZp2zlx4Rdoo8Cume5gF2CwsQF7btBxgVPeYhVeRewE=;
        b=iVGu+DIU1zSV5WIEPd7hGfZwMs4z6+BRuAet11YE48R7unEBkQg6klyfqEq3bUob0Q
         UooUaGpl5gKRbNDrNVZhhLxtjpHj0TCJEuHVObrSz/45AvvmyoHPlZNk7Fvo8nhIiLXA
         +xo7ijSs1ukVHOsGlMmPOAXJXJhC/w5GKQZ5qC7Sk1GbzJhQF+fOyyuL4XhThCg0jzI7
         t5tT9KRvoeTdSi3qIFlgI+xd6p87xYtR5opfuxMhIXKTtNGSkhypmA1Q43suoSX2C+xN
         XXMbycqm+6Mncniug4vyu8QcrFsc/eMPNbWkq/ZjME8hUuS7Q0EPNNCGbmwhyG0D+CB2
         tGXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653242; x=1797258042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=S72Qkgrxx0z0RiCYV+eqIdrgb6xMMBnPvoJ/AG1nbnAbDtL78Bn4fbg7jproCPsymO
         b2fS5qGEakC0H88pbynM1aJ0ULm+EZg8Bf9FA8A8itAU3mzL4EbDx+rSK9dC5j1ZIViQ
         GbiNhhL4dBBMvmxq600byep9Ta0SxqlXtxdeWIOJ5mQpVTn8BY9UK7KrlzhHL/YoFSB0
         bi5eNj6Od0rSYqCvRZSzu3RbfynTxurrjb4XuCKH74hwlQNkAXrSVUy91oN7W93yb/9G
         uqL79IYZlG+J6uX7mjLQewfdvQseAvnnDPBTaeH6twJQ+DUeXr0/67MRs/FbGGPz2LZA
         6Hmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653242; x=1797258042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=XKUNt9nnezqdB3w3qeCN1+ff6niG+TxgDQEqOODlaQKC85yGQ4JzUQW8rG5mrG5rJw
         rprJVCP8uTRltCYL14T8gUF6FMyi/pHIMcPzxtUNq9yUbjX8TsqIsktuQKdZfKfhJzDy
         lkbJwiWTT4sdz0pjhWZbLRhxAfWg31DAX9UXSgZvgyYUasEfECIC3EixPRAKOjSf578H
         uayhpXBlJvsiacBM//QgPKYwU8BFgVwxYzfhcSEb2/RPzexYMJ0C9mR44kbjPmq+N1/h
         S92weMO4CRJvOSQ1eI7Na8Ai1l1SDYtqw6hwD6sRXxLWfQKc8csTBv0CHSVUpIFwuZsB
         ZXWA==
X-Forwarded-Encrypted: i=1; AL+hErGGSR4UZCA5n/8SiWp3/3L6Ld1CdTqSov8oshGrNEC8/tXOAears10Q2Y/SL4oUoqcwEGsvC8442q06js8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xHgRKVcdK7WB1lPEdSzlup2SxGlFbC7UZxmq/lDaU1BNU5TNQ
	nX0woQo7JOIwKQ75YhJ3oGcloZeb7Wn2y+vMLmnFtWRwLBcnAanyHo7m/iz2CK5KeNDEodH83od
	jbltTt2br6R9VqSG5U75PyBH62AN5Y9zwBJHJlkfN4Q==
X-Gm-Gg: AZFdTZciDe6DPdkL4WeID7mkgVZu0TVH7Uj9qmifXw4Xk3A5/zGXB/Hom5dTIMFEfCB
	QMOwbJDtqDH+8lqkLKg+jZJuFzSaIvKY/F2yq9478u0y8tV9vEL8qCrIcAkCBNXOhq3sq1RuVDC
	7FTXuym45GBnEV5PQE7VYgXknFmhhC2pRYjQpNUaYe5iaLqzwUjA1MptfXJuJIQy5fbpnIDlibm
	FG/4Em54KQ92wOJgIKBqmcIOiDF3cj5UgTOi6A0gGBItoPkMZ8E2JBdZIcLbJILDPkqosKwJy2Y
	vk98ybnhQ6Xu/CupjbszazlYdMywSePrZU6rsMm8tbsm18GeoWhAmkEJ1mwAdkKB89vUBHkiPSd
	yMSWDSAzi6OunRZfIQEutAiJ8uD5vUpevQyQ=
X-Received: by 2002:a17:907:9603:b0:c51:f967:649c with SMTP id
 a640c23a62f3a-c52624e2ae8mr744167666b.8.1796653242237; Mon, 07 Dec 2026
 06:20:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104236.4179425-1-rmustafin@cloudlinux.com>
 <179551712630.3135.52212996809224784@kernel.org> <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
 <axZykZJDCR2qwSGp@gauss4>
In-Reply-To: <axZykZJDCR2qwSGp@gauss4>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 7 Dec 2026 21:20:30 +0700
X-Gm-Features: Aa3M54p7qfUDGfUOxN-BdcnZLktbFnPjNbZwDu1QJ1oe8GsNGU4Ek2v-KwvbuW8
Message-ID: <CAG6=z5t3qqUdcQLu0sf6gHLV+4bXHQJGJvGn7rU_f7iFoWpaSg@mail.gmail.com>
Subject: Re: [PATCH ipsec v2] xfrm: use the frame's own socket in the too big checks
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: netdev-bot+sashiko@kernel.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 3:47 PM Steffen Klassert
<steffen.klassert@secunet.com> wrote:
>
> This one was removed from the ipsec patchwork with 'changes requested'
> before your reply. Please resend it, so we can track it properly.

Resent as v3, with how the bug was found added to the commit message:
https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/

Br,
Rustam
