Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697256;
	b=fu/9ckl85asnrZzlfT16qo6F8uIgewaByt6TYNZHKz7mWKx055PEA3SC5Uz2f7ETFKY8
	 WHeNw5hk4GbAkyY+qSpAxojnWAB/HpCiVRv51EQm/vXBHSGRGwGq9Ov4D8HLfg4nzolX0
	 6rX5Y0iGqYoejtMmerYKzqfEY84iW0jeh0H8Rvr8FgCNt3FIycYuSjMsKLXTValI/faM0
	 hoHIUYYN1lvswnw64XIh/jd/j2SliinE4E87RxOCzpiABsRrC2QdASokopGAfof9w4E4N
	 dwirQ3AwPOnEOrgV0MSOctO02uUM/xcgzIT3eLeKDbh0PY4nJqqZUnk8NjDTfS7qCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
	b=iXGL8+DS4U3xj6Fg6/I2x+0BWfv9y2ARmCvxrgop4jIxo46gV7d+PvacL6f3lASo6C5G
	 7qOV5J0LzXt8KO4xVZsmuaVMwHgAvxKcvSgXAswYYfLyWBNuJZ6YTbVyehgSV/E02vTVq
	 8oDGlrsm81xvZOw0C/9SuoqqimbNWLVjQ9te0/qwMZUodb/j3UB266v/6EiacHkOrud04
	 JcKGilyhXf1jaETPBX5M2AtjSa5/yEhBRa2AtmTf7jj1fUYD8vATcaFQ+VM+47lWV33rk
	 IeENc+Hr/R72L0gFow98hvqo/F1/jgk7uPTn54X64RliJY4YKpeKkHrTcvEoJfRMy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dTj0tvUq;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9267606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9267606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dTj0tvUq
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5690bc00e9so496713266b.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797697254; x=1798302054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=dTj0tvUqqmZLMxrSFpRV5iXO4jbPm6hhyucHg5KsMyfj4ylXE4TO0BN3uPs03batTv
         pDkHxrmib/XhQi9wH0xfGlW/qsOk85WBY4cl8V32dY3VH2vN9LYCkv7gSTXFHLE1CN2B
         DP3lhgJXmiJQxgxFz0oZtYIqpFoLKIcFZsakw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697254; x=1798302054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=D59PTCpzLvt3wexVVQ5pPEY2P5qtxrP/ls5X9bIjxjMkU8oNDuoJq1xzmbddAYnBm1
         320FoQC/IB+KvMYAO7mOYLU46C4DggEKrXkTPqXy+UC068V18a+z74XeXAe4fnt2iUmX
         l8xcvJLzOvKd0KpcQ7UVDc+As1WmAdCh1PLa4AuHdJtVLtpTRATQVx4HQACzbiV2fdJp
         P9sqce8Ot4aM/T4QmSAOR4pZzuN4te4nZss0uEa6jdeR9fYAsL0EFPiW5FYPPKyvq5yU
         ACAf+81LGpUSo6+4WxoZ7s6bPZIY8m+CCNfeuEuhinwFSmIbc87xrsoRBjRuLX8kFV3F
         PpfA==
X-Forwarded-Encrypted: i=1; AL+hErH9IYPQHFxZ8riv0p7QlGHpB1tCpfPMltQQ4pWvCzxVgpGi80nw8aBWM2/QW4RgxKQAng/sdt2fbLovjVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEApBvVUpb4kd9AXJZQVnkYhCrr45knzPjEGpTpWmq23fE3jXpO
	EdqE2w5yzxMDxyz8Eg19wNB6qV+voLnP8OKe5LxAXf7JjBIMGxJ4/Ihictx2I+Z+09PONfPqU3e
	MgM7vqTd3lQ==
X-Gm-Gg: AZFdTZegclaGsX9K0EyNACu8nh1j4FqHADyhdD0XjheBNdMh32ldlSNHAjFqYZzLfHa
	HKI6GigV2ExGF2t8HAR+nQkw+RyOiFh4fIoVJjO4cwZOrWJvFmkDqxpe+KAmRr5E1klPPLLDL3y
	Pj7KH6JlJh7hIcoG1ZvWYleC9CXKBhUDWz72nMtbvITxST1Bpyv1CDRYRb3cfUO73J9b4bNbO9G
	06ODFM7IMVF2KYqQyKq8sy/QeKjVEgDvhrf3yR1fLJBWdMYXY0y1O/pz+0vhbI8nqhZY5IdH+GA
	viuqJAwP4DU2Ox+h2SY2qonKT9HMiNoibtZG1N1mroTBcH4XWYMMNkgOOcZ3tmIpJzy7UJ0hPCH
	up3qe+3sQnKvxv0+VPuFLetcASlFO7cuxcJ0qSCH2qDxIJNSCoVXvIaIFBpOacAkizB4MzOjVPe
	c0U5cUTo+Pv86B402Qkx0bLtARYM6ELYekD6ncjFJrjx27L3ts5afcyLwkgUGlIu+D68qGBMfeU
	WRhkkFRfLKHYcpmwcsN4/5d/8ajKBQKLobheChIWZHihjFx8hLErd1kJ/MCdH892s67GmrJIxCB
	tl6pQos+O6DG12bo+zHTzi/bEg/gS0gv/1r/Lj+CfHKTH+NujynaUKMjtdfB5NJpGu1HYonpc28
	iQtMLqzJ+xq6AKod0dI8YJqSP
X-Received: by 2002:a17:907:86a5:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c599c200897mr114053666b.3.1797697254217;
        Sat, 19 Dec 2026 08:20:54 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm48896766b.50.2026.12.19.08.20.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 08:20:53 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3680153a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:20:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlOpeboHkJkamWIyFZcgo3yDr4DAtFXWqyBteB6rJ2U2193TxJKOL5ifXTZm1GMlr8TTCD+t7pbF000jU=@vger.kernel.org
X-Received: by 2002:a05:6402:3647:b0:6c9:ad16:72ee with SMTP id
 4fb4d7f45d1cf-6ce6439ce73mr865532a12.35.1797697253298; Sat, 19 Dec 2026
 08:20:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh> <2026121915-grant-food-0328@gregkh>
In-Reply-To: <2026121915-grant-food-0328@gregkh>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 19 Dec 2026 08:20:36 -0800
X-Gmail-Original-Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
X-Gm-Features: Aa3M54pfbApsuM2enrWMP8avIC4BUSdpmKmGRtyMHzpHAXCGvSl64sErYQfmx5I
Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linux kernel regressions list <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>, 
	linux-usb@vger.kernel.org, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Philipp Plocke <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, 
	Mario Limonciello <mario.limonciello@amd.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 00:16, Greg KH <gregkh@linuxfoundation.org> wrote:
>
> Linus, can you take this directly for 7.4-final, it fixes a reported
> regression

Done. Thanks,

                 Linus
