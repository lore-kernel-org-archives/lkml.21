Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796579876;
	b=URBdEmr0q645aUL3uQZhdGN89Sohck+z40/dJS5mHiAhq5Vh6wFvjtumBkYWredGNRJQ
	 NAdaD7E0YmFxRvgBqH8RlfnJqFwIncubtyxMnFAJPs8YMRuW8R6njo/0mLa1R89jzK/tx
	 r6HNZX29sbBn87aSNj1799zdebOaC149bbpEHjHt6hpdJH+gaRbMJzzH1sNwdX1ZOZuB1
	 C8xE/1Fph0GywAH4c8Qo+MYuMX+waJRWhR1UV5InPvBAGrAI7BfKlt1XRDCXAszAUgCUE
	 vCWI+fokIH3p8/1f0UZmxmsN1Gje9dFEHzJqEZfTVH2x7LaFc0mSNEE5OxugjqxLteg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
	b=BRPH0oUeZ0bU/PV0ErlDruLwu0eGUW+vm5P9PqRedXux3gwkAcAyPbwX8QfvstpT6tgg
	 +hByOElL7GjyrsuW2c0qErp/Xqgguh6JZYSJoAo0XqFaeJZRiqr4XIsyUDdK27XjL8351
	 f5OQuGObaaufxReJiV7UdLGc1IuV0QV5CbCukV4yoLt3tf63cks9d4fArQ+bFF3q28nua
	 8tEYXH/RO5sHT9vUD0PR2ysVBFxtu7dgtx8f0Yxb9S9dzt6XWOQfOuC+9Z9eDsPM9Ema/
	 ueLIt2LnhJfA/0303F+afDEv/4cZGiRkrIqSG5vEpOZlkebI5eflBgjK9Wf29I0XeNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qN/u/2KA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A63606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qN/u/2KA
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b016e664e2so6682461fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:57:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579874; cv=none;
        d=google.com; s=arc-20260327;
        b=rL2QlTM0eedt9+uunFv5fBQbPnv9ZDhyR5+FIJPEiWLyBWEh6vEIrs1OGDWGmeGm/d
         FGCSxQ3+YcxCxNydzunRM7p2niXGNZFfsl8gTwiejv9BXaIKjfz6VBfPBcxia9dyyGUz
         nsVwYkbHfSBnk+Ms3CHnhOSSsyniw7K9jhRb9sCUkn+l+KIz3bYl+Utfn4xkERXDJnMP
         /KI0y05twekpw7ZhBXDoB5ajLrC3zqAo3ekp760VKwOJBnrdakiJQHQukexFImOk7NPb
         2MaBJE+FHKMDl05E5ZruxHFkskCH6HdCGYQq6iqGsQjRAD2fe7wwmol88RqQA9GC51+P
         aOLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        fh=2Ql0PzIQz+9G/lKHFYeNIUBDqJ2Q28B/w/X6lSUn/vs=;
        b=W17DrQt+KGjaOUvellRI7s9u6Z9a9r+9MY3zuak3E8mTvP6drAiOqbU+BG3a9dNbIz
         GDdiKO0ElniiVlmKgw3dkJNgQcRZtbDNouJ7qVGA8eclwpCBwaeil+iBLW6O3cM92jrF
         GE+2eRGmLhwjtqb3kab2t5Zd5mZeBR7K5Zih41xV5BjT9z86v5nh5RN4cTYL2NCsDSvz
         B/FHNdf3WPRkdsGxzK9Zt1Pe8d4dFZZLntWyZOCADVRwQ2sJcirjPEj58ySEqiLfZm4h
         ghhVypa0cVOBp7e2Ks5yGiz+wWPMZ9AFiW2ZP3CpuQjvCRyrPGJcBllSXcDwNHx8XjMb
         dViA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579874; x=1797184674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        b=qN/u/2KAe6Sk48023DhLrQsiuMCap0gC7dZ7sk6X0EJ0l7nQ3sY5wgp1bQW3oohXxr
         PQnYfJ0F5rROl9qlc0b1vXu71HYzICeS6uKSM+Dao7o6AGX9pHQpfIwXBzn0zysX51u8
         dTXIufjrQJWbetZ0YWmDrg+Mi+PcqeO0w9MISnX2vIG5EJJcJwG52j3c9b1jdvN70xW5
         m116zrldfioFbfGquL5P3sF3o98sdbPHGYFKlsf79Gwo+yZXuocFYN78QPEj02yr1nAe
         J2WIEh76OC/62GPh6HVkKQdRKT1rGX0M1brjQSZ0WjvL1Bu3Gtlb3I+m4EKrFOrWoL65
         mQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579874; x=1797184674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        b=wz6ngVLZQRePzLtnJg8H3CnxlbJgftfXBUos423QrFnwuxBUGSKcvXqVZsA/OEDPu4
         J+zjwdXf3dVpvDm9gvocb9LPCBbkpGx420P/bd1NN8VGQpjtRzo6PP0Kb42SXgAVJhRq
         fK8s1lgqrH+Zpg6WmYIFEIcb9LE+Z9mfywT6jaQ71Ccr2Rtlq0uHxZ5MN1e3EySipiYR
         9L/h7F51OK3MUUEVEWDIspCsnpVpiFgzApMflYwU+nEBzqi63uQfScpKkTyDZT2Cl72o
         flVeYlLnlLCgCekQJnDOWVVr7vN24Bzp7xoBAWbdoru4LPLWL/Hr5C4n/ZclpmzLCZYh
         Wb1Q==
X-Forwarded-Encrypted: i=1; AL+hErHveTi0hLjpVQHEEhi/5VzfDuWUWCrqvVlPxp11Vz/PowRWIu6DMHNrdkg7VLMTfUG3wZZRDnQfYSGRALE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmb/dtw/16waSRbKa+UXF1iSHgVuLuwvNXTUvufnNQ2UuV1c7u
	NVhz0hiQSNTkxAAybi9hhU3wpW1vVFi7mLrbnkOpodoxe8zag3q7Uq+ik+oX7Gq3kU+7KXOTJL+
	OEXpm7DVr05cR1vIVpxZcL6G/zGj7ttE=
X-Gm-Gg: AZFdTZdCMI7TKqWCL9yB5w/oy+fVGddKN1mYN6rMqZnmjsZi41j05+zgOO5PJx95uYT
	71D5H1V96Ra7UsyWmatRCvea2uVIjPRzy5114lq19sssR2lT/7sI3W/42aCurVS8CpQZPztGver
	xp0V1ydoPooUnlDl86fbURe/SWHTv5Q4ug/BKS6uMsA7SUTKKGVbVkBUJznSRYbUcKhgoohxstI
	Vh48QoT+gn1uxZEdhsaYEogEAC+540LAnan0RasHcxa3bRvSrCoDUYHUa8GwYNtzzubJnhgZ6xX
	zFbdLQYADmrgHHUnfz28ygv3W/WpVrC+y7sQPKLHn8XgOWYT4oVBfMX63lGcqGYUuOwtKkIIDTU
	XJDHz0QBvxZsP0CgvmRy6WbpazHZARTmoWpv2Fh4iJaL+lEN9mbtHeGqhtWk4wb5ZxLpiCUlZMH
	WqFfdoogIO9nD+bzb6uVtmGQbAnct/eFWIkUfYqxsicJ7DwIBfJ7bZ
X-Received: by 2002:a05:651c:1550:b0:3aa:e460:a1e with SMTP id
 38308e7fff4ca-3b0043a4123mr20873791fa.8.1796579873507; Sun, 06 Dec 2026
 09:57:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179657960712.3307.14196001563223534204@kernel.org>
In-Reply-To: <179657960712.3307.14196001563223534204@kernel.org>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Mon, 7 Dec 2026 02:57:36 +0900
X-Gm-Features: Aa3M54pNu1rnBXbtS6yI3hoGot3gd-BehGDR0aT9vOUOaZBNMiD-Dafy-dvHOVY
Message-ID: <CA+Ln22GyeLNnuP6R4OoHoeUBWBvZmb5BZ9iq5DrNJf_KYJzj=w@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=887=E6=97=A5(=E6=9C=88) 2:53 <netdev-bot+sinfo@kernel=
.org>:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

I was investigating random link drops on my R7800 and stumbled upon
this (likely) typo. It wasn't critical for my problem in the end; in
my environment, EEE was just unstable, so I had to fully disable it.
However, for setups where EEE is desirable, this bug prevents the TX
LPI from being enabled/disabled properly.

Best,
Tomasz

>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
