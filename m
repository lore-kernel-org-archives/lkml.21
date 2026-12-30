Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593954;
	b=1R5d3LB7CRaE7Ps+nlnNuBUDR8ZKKamkIRHnxjZlD3Ovie5g7o9LuQu+MF3FgzLT5Ldg
	 wOeQUIrnVj9CtR95b8cQ9acmcJ0IgpS58RdZTNhZNGR3cHxDviwXA+QWHH/fe2YnTDIU8
	 2joZ35Qa0Einz8bgLZrLIPIrVcpSeSJ5xKUBImUxtGP2j4oEydjbHEMKnW/TLjk3VLXUF
	 cmhX/j3jV5NSrSuXbF8hEvbo5tZMvN3wtMzXG7qZssQBjlPY3sTYxghW9MJF6eDkf6Whl
	 C35Xtv6IXUj4zgfAZohIK/0LhNgMfIOf5A6vDOtM4pmfJU4GtHaRLBN0nn8M2dvJjTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HmHNrPxGBmzY+iELwHLrz8C7AB8EvYrJoHVVzE3MQQg=;
	b=XocJRgwHhe98VXBFWQkEIJX+KXHSLFmNjVhd0E9C0IpBuGgQo5BcCn1tVgGglRn50chn
	 cQnFohmB/EaFsxhr+ZQAzIDjqYTs0MEnOGf1V3+5mckgF/Te2qJz+Xnk4e7SIXUjXRO0n
	 6IZtqc8Ra0AVsOcNBulDtRjEvYTNImIarsExShT32Dh8AubYclYAiIb/CKINLt9xmZHax
	 pYFCKUBchwiQiZk8x8Nuuux2wV3n7lTg+neDIfx5q5dqwnDbj0nq89UHLPUdGNgeFK77R
	 B/rfHOzb7qctLsaz77WVJ11HIejBgDsRdv5umublRDVx54Ya6L57hdnI41qEioWcjEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BZbb26jO;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55613606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55613606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BZbb26jO
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so8749722a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798593952; x=1799198752; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmHNrPxGBmzY+iELwHLrz8C7AB8EvYrJoHVVzE3MQQg=;
        b=BZbb26jOQarR/xXCGuy8qo0oO9ESzws6pCfTwKPF3nUxqfVtulYK91wv94sQ1FnrlV
         ig+Jub1LnIUlMLhQ/nb5kdQGL6yvba8XhJt3iHO6T0UXxML+7ftkAcc3xl6vVidEVtdF
         V/mdg6GYWWvkS63lRLg1jOxzYFZ53/rYITohU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593952; x=1799198752;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HmHNrPxGBmzY+iELwHLrz8C7AB8EvYrJoHVVzE3MQQg=;
        b=i9jU8adgJ9loaP8TAxSA9trFhun6UM7E0kIj2EXBHS8+au6Rzqe9QWnaiJvIgCgJk3
         MS954tihkwAlqd76hOnNMEYtttVaG8H740HTS9p7TQKncNyOCodwHkSzpi+z7lVf2Pk0
         KUMC0kMNIGMB0Ud8TWW+qjIQ1sNUHkvt1osd2wr2yD6P3onnTgIQt5/1RqF1dL64aUjY
         25x26KVJledXk2V3xfPcepXOa4n6rOuf9F4xOIFU0y+1beuug2jV/2Yy4lowBxXT9Amw
         4cQRPoYfuGtyqHiDY4/63qnFMPohr+m791evKXi617wZ9DoP3IJSa+PMrZ0hJAj2UZJU
         ixoA==
X-Gm-Message-State: AB4q+uFP5pTW/7BuImk5bwK4gOWPtULNOJnnUCn7HFa9lkdGDqECAork
	KVGS52RRLM2jAaw6uH3ZSBwt0xQCrH98r8o/vEROSYDeDQZgrn+oJSiUhH5vbz1zzAQXsk4tJuY
	wc870nGI=
X-Gm-Gg: AZFdTZca4y3LGBUYxNP6YNK+aqIs+o726jBebefBBouXsCBd34kzecLKInPfQ5iE/Gg
	wqBvyTVAif+EOOekihSwYxZcONWvTiFT5kY7nPRnqq4ztdlrkG8lrS41wSzjsFbDE4d8UBzu8hT
	tNDPgmcfaJdTheymUCqX655JO/Gh2GLJBNfvIUGaXYUY053fEnLS3FrFCNfHToN6Rt99Q4uafvJ
	L3r1VM7D0zYXMluz0+k/lFoRE0PT7su3cVF5aUlmnH2z/Sd/OhhJszKg+cQszKgO7T5AphP9gmD
	TiKlmNvjeij1Kv75xcVKMO17lgkbj8nIusaQIBhssIODHM2SnYO6hU20Sy7v6cPe67PCHqmKw0i
	VcajSe1TKbl9gk9X1S3tGzBNxOJveq+pdgU4BuzbEKD7c0tdEuZOoEmytwRG2U7/KQYrc4VQBiU
	zGPkmM8Vmlzgbk6kYIoqYjZjDCdOy3GWoFvh+/UaeP6g0Si607Jmg+0e5bpNiqlVoeApEyv8a80
	Pa8mVW3rHqxHhOOYLj6phABGqy0ZC/FC9kAvE4a7C9clUYrBB6syH1kNoLF7DegYCqU8leZbXU1
	mgJNNP/Kh41ufsyvET0lmFzYyF/GscOMxgSuWlqSzMsvwBfEUJD8jRuYG/oHlfURhiIVUwnOCnw
	HmzY83tTo5h/clq/SesW4DVrK
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr1531402866b.19.1798593951533;
        Tue, 29 Dec 2026 17:25:51 -0800 (PST)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com. [209.85.208.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm932059966b.45.2026.12.29.17.25.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 17:25:51 -0800 (PST)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so10730198a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:25:51 -0800 (PST)
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id
 4fb4d7f45d1cf-6d46896c99fmr10719399a12.18.1798593951090; Tue, 29 Dec 2026
 17:25:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <azOCM0QFScSQPCC6@parshuram> <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
In-Reply-To: <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 29 Dec 2026 17:25:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=whGPVoGi94-iiGWDiv_YCUPgETRibuzxj1W4f8PWxv-tA@mail.gmail.com>
X-Gm-Features: Aa3M54pBSsPMVr4Ld3KjAeuR4ErHoLJyYL2UTOiULpsHEw636eeWwEuiKpMARqQ
Message-ID: <CAHk-=whGPVoGi94-iiGWDiv_YCUPgETRibuzxj1W4f8PWxv-tA@mail.gmail.com>
Subject: Re: [GIT PULL]: dmaengine subsystem updates for v7.5
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:12, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> Don't do things like this.

Side note: since I noticed this after the merge, I ended up re-doing
the merge with that change dropped.

And then while I was doing that, I redid all the other merges I had in
my pipeline just to fix a couple of typos in an earlier one.

So now it looks like I did 7 merges in under ten seconds.

I'm not really quite that fast in reality ;)

               Linus
