Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438032;
	b=LE5hHgOMUu5a57CncMX8rOQuL7GiwKDfZEkPaf19+UGemFi/H1aSIrq1cTzsnkuISUo5
	 gVsg77ENsjCdpxTkkWAfXoIS/BqLvdzqH2Syl4e0cF4W/mgNGVYIqNOtofY4uLvze3Ebw
	 WjFEFwi12xxP/kduGQDNvlWUM9jhkpNqROmRITQV2EpPZy9f+nP/ZxJlSx2VLyDemZ2W2
	 WJb5BzIzuq3P6aYo71NFItGRpMJ2COuWOzV1LgDvzjE/NbYaiJ5Wh9HwLNTYted4kPwx2
	 uxADw6/Wc37wfwcLYlkXtGhbaArSVfJdPXVreAKx/oajXyAKJPhvjDboXVYxhQCAhkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
	b=gumfdD9BKYONm9Kj/zcRFVst6HjOxjBh1vzfkY/V+LEbL97b/MMnhf5Y3VvakQzAtaS5
	 YPDAqEBxod5KJaf3RMEy/z+g8jv929F7qz0wBnUz2gLCKQ5Q02sKkg9kpvukZj3R4/+FV
	 TkhACGI22Nd1Mii8Kvq9gpmlb8sBW8Q/2zmLDd1jMoqJij5GxgOF11eAjmW283cJtZwIh
	 /ttPbIMru6l51JlAnrXHevvw1SNdXwy4P0HIawY+JvHUv4WkAffuIymsTpdN8RHdcxrbx
	 9qO+qkkXU/kW8+ysqNlNJYRqPEA1MHw/e2cuUZLzUtZkuh1CZ9dZ6L7ulO+lOvUVjBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OdPYKIOt;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA81F606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA81F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OdPYKIOt
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5578d07096so35851566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797438030; x=1798042830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=OdPYKIOt2To1yVegd+M7eoRtv6nkWLXWX4XFbsoSenqA/2MfMwJkTvxjhPEkGY3OPH
         nI2Zdw38uOaA4D/4SN4n1CH48zsYBuJdEWmDFoPvOfi2XY8XKq9Vhjmqv0I/QDzCOrXq
         lclu+g7jRIfCSdnk6FWy03Q40E/Oab/koDWlM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438030; x=1798042830;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=fIeoexSUpFrWqpW7DJgfj4f7kOTcy2BnrzOnID8e/hi9uvEGnDOMWqMAfQxBe3NIXs
         Zke8XolpoiSqovwx7wp4z0/ulmzr6YBsZ8MXg3UdWCLRGtVHTN/jgJFfoKTg7xBhNxmr
         gvyy2Rxsyu9ojZHWT9N0la1pGq/zAo5t5rvUx65qb6ZWXpH69HUv+l0v0uUnvVslEnCi
         pP6faFcAAjHDeNGRp1gwYEM5yCCgpITGMEIAFEiSEbbC+NaoxXROGTGAot2DZKkuTKLX
         YwbEAtEiy7nA4mgMcCb4WZcrvhVABApq5f5cEi+PZPEZaaN2UKeQq4RHL8iy4aCefbk6
         B2aQ==
X-Forwarded-Encrypted: i=1; AL+hErG+m+EdvayNUUo/qo/Nppm+xZ+/NLGGEASAJbjArZPWr6SvZ0weBynvW8VE3rvx8rawECW57FlnhQVV9zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF91Azgz+dRH2rSTa1s2TL58dd2FL2pW6i7Qot5PQEKuoQo1ijv
	k3fV2DUrcF47va7TXknAMi5fx6U+kaitu/zqLah3btnuAFM7DhKcyYOyNWcUuHyhVQwt+faE5x8
	T5MlAi9k=
X-Gm-Gg: AZFdTZdOHyrA7+Hu4uA3gX0OLR3OPWdN7u6y8Z3m8LspHH7DMILlemdIMWEuxvVtIfu
	XWXVzNWov75J+MF7qRYzaHiqyheQNXjuzMTkZHVyMITjlTT2cGYnD0EyzEn5xmUJvH3+MqNQQZf
	54M4P+8cxwQ+OSgPOk6g8q7pUiG3yZso8azG9Q1/tuely/BMgBU82mP9uwDsP+XDitNA6Wx5IZ2
	8A8YgQAoGJ2h/BklUirJ9Gkky52LvlhhS/TTxDDAKO3ulBorycm8XQBNGP/puPDHmmmnlNzweuV
	IaaF0dGU7lW+4+TthnsOUUf6guCnqtrjuFOYCViYT8c7Ct3M8OFxXWJQn6NayCF0JDiPqA81MEi
	PeQsaQop+x6N9dLfEEaPxLk6tFTJ1xIy+pfOvUMNprtKRkewzq3Verrw9y8U9R3mZgyD9kWxfhI
	njt1P++7VBUOb1h0yVjV+VMtY7UCOnwyAQUW//1M23S8j/3mFx/9/Pka0cyiHyZpBJ1dTEo7ZB6
	0Zsf8Z+kVsKOvwPoOALo2QA6Wd8qW+Ln5sO9PJDmZMIsXb6tNDP5SizxdCJXFGMbeNMx+9inF+J
	6NP4OZiRR1/rR0egVzU30uqDCZhwPzqcKt2LWba3HbT5SREddpyaeOuW422qlEg7tO82epSqm+c
	LcT5E8CLkMobPm7JryvKZkDgy
X-Received: by 2002:a17:907:c1b:b0:c51:37e6:e036 with SMTP id a640c23a62f3a-c56910d2c1emr39166766b.16.1797438030022;
        Wed, 16 Dec 2026 08:20:30 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm94553466b.42.2026.12.16.08.20.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:20:29 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso311710a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:20:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwzSi1rSt/Y8gNGCG36NcvsHl9KFWf2oK62/0pypSsN+w/g5pH02QAsts5PsoR6SWgo3Y73L38yvG484w=@vger.kernel.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus
