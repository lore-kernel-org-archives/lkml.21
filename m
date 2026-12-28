Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498129;
	b=h122wvsOo/dKA6O1AHGlftwBzYoPHEKmk/Y+6KsCQYbwcMPM4yjuOG0v/gxs0zcbj58K
	 6rDsGy9GOxgXTmPyZFmrkOPuNaZ4/Wk9I9ew9NgEPSBgxpgQVHEadMsjUiLg5ACSfdMIG
	 hqNqxRC0QwaiaOqgR+wOQ3bi7QRTVFY8ccussY6WJ7G8eNHd4AoWgT1EPvsiM2AhbjijU
	 ulO15qutGch4bU4aQvHNM2DJwwcvtbFJAG/DZWjXaEdBIKzvHEfep+JJCERD/zdVJarTG
	 1p27zGDgC0bJWUzhh1P7LJzEllAcp4iibSC9anNuqevo+fEZ5eKF5lSKATOoPIDsy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=G8JC8+jsbysviGdwRYd42GyuofQcXKJ3pbHsnLuzI5M=;
	b=Bo14bMPp0cMfdsRSWXBq/5wiQ5CJznNGvWQ0EumFlZM1vikfS71fi5teFcmWWaS1/Rlv
	 p6UWBZuHd+tdowV4lTwnz0IJLVcDbEuJn0mJp0dOVJXTq8DLvQB2X7dQWYkOXV6HDCsVT
	 RruNSgDYiGegyYwd5xGAfl36Ul7JmD8YSLb5+fuY+RRXkWRHiJz9zhoLZ5pITyYNXeqMj
	 +QGh8syfEk11MUulK/pSsaHBovjMdaWUPeaFFwrj6IcpQE9HGHwP1gfRGBua4tfxv31aL
	 3HYoUl7QdQ3IKmzDMJZ4cpu3jG6B1SeCAeFdAPsHN6gFUexIiYOqYUMEjqPESnAvDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Ik2XRAjG;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6346606A6A0
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6346606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Ik2XRAjG
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599178442fso841219366b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798498123; x=1799102923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G8JC8+jsbysviGdwRYd42GyuofQcXKJ3pbHsnLuzI5M=;
        b=Ik2XRAjGVuLkBcQkRbm5qeaVBHVFNBn7N1+O2dMMquM3TcA8MkhW5s0Z4Bcc4PU5cG
         Gvft5O4ACIWQ+8aOmbn3NOvhH2/xP2B621R/LzHhu+hDj8oh9CAemAI6plJtzggWO0A1
         JIiTxC4zCrTpRkIvppg6C+HYMLzP8kxT+yac0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498123; x=1799102923;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G8JC8+jsbysviGdwRYd42GyuofQcXKJ3pbHsnLuzI5M=;
        b=XAx6A+fcqCP7JPQDhvdQP4Uh4OnJuU8z9ZHHox/C4Nvj19f2oGA40Th3Hoox7JBMVa
         H1vraZ+5LV+MT1M8yjZ39uNJmmU+5Z4n4kN+6M1zPUGqbgw1Ym1tOVLSk3f+w1+tFYDh
         Giv/KEyO7V2TkGmUfLjhB49qFU6Aa0/LF2cR7X6UGeZFHVKdK1d8ToeZwohm0bP2fSOo
         3lckynOrPuSKAjnYFwBHP0oHK5gZTOSBuumjLOwrTDD8ZzVPE3aYI+ljCXNaER1lplcx
         pzguZFEUQoaPYqkoM5XgMS9Cc2mq84UbnZkSRV761ARh9TqWWHFZ5M1gLVaBPTMp3LoP
         WPRA==
X-Gm-Message-State: AB4q+uG58aZhb3rLCWDAwcoX9QO1oPImXo6QA/Dknbb15pY9ogymBxEc
	U2/LA7WXbgrLDwhufXjZfQ8JNJNBOdSa20cDs7XC7oilyM8yqEArQNKibnPBw68EkkfBGt6lG7R
	ZWCr5awA=
X-Gm-Gg: AZFdTZdkkJ3S+Upt8mAZwZY8tt1rsmCKxKvXcj49PJ9fLV8ug+HMEER0M/cTNMK8gp0
	FNkDUZZvbR+P9G35AV5kn0eB0jMWA0xFf0iE8AAXpodrnvRLzVsf4O+JAnv50Xx2cMQZp0+KwJ5
	3hTLKYoxKYUzTm+VnTgFdRIIamp/a2zdFBC5AClZjQ+bV3Xz3Ocu3/6OhOrQ6cU+rG/Sz1KW7dR
	058mH+84uaQ24kGx4JEcqMdcZJw2DDR0vYkU2qEUGBTRcrsCWsAsrqBYXbn0eecy1dtpF9AZ1UN
	NmV4rriAHFVGJ7fsKVHDvIwkNyl6PpmxdJTicQo/FDxehE/h+VSnQTXbhhwmzd3u9XSJfhbBEeH
	fwz2pGgJCKQGw972PSU24+Uk9K94utoMlhxuyO0ZQd7hEjGXGGHTmhzmEH3xsP6k4JArKn29gse
	pf6K1rNafHqG25nnTp8Afsxv44Z5gUJZp3txLIWJQjasZ/Z5JRqlkcQAN79HE4MnD+WKNMd0CiX
	i6rzs5HIchP0WAYe7R1uzVpZpdMtlR1jvzOeKz5JXUpOu7eeSVQZwQRYqMUyfenQ4i5vd0m4qiX
	PWPd20rEYqL2AzO5jIhVbK8DCwCZl9ilR8sRFfOGEZiJ94Gl2x4UAea0nzd0kA83OMUIOKI1HWl
	fSXCwuUfyWPkvhhP2U4ztQo+M
X-Received: by 2002:a17:907:9281:b0:c56:beaf:13d3 with SMTP id a640c23a62f3a-c59ea819959mr1284962366b.22.1798498123004;
        Mon, 28 Dec 2026 14:48:43 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com. [209.85.208.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f58b49bsm257797266b.15.2026.12.28.14.48.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:42 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so9121793a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:42 -0800 (PST)
X-Received: by 2002:a05:6402:42c2:b0:6d6:47d9:40fb with SMTP id
 4fb4d7f45d1cf-6d647d9435amr7258003a12.38.1798498122504; Mon, 28 Dec 2026
 14:48:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <52f17d5d-7422-4597-9653-497370255294@I-love.SAKURA.ne.jp>
In-Reply-To: <52f17d5d-7422-4597-9653-497370255294@I-love.SAKURA.ne.jp>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 28 Dec 2026 14:48:26 -0800
X-Gmail-Original-Message-ID: <CAHk-=whfLKW0vwzMCmcmemUCbyWpxqJjpD2F6_B4+p28EjuYcg@mail.gmail.com>
X-Gm-Features: Aa3M54qrjNKek1WY-zd0-pZ5ypW4CSfjoTu33wSO2ZEdRt_fZqUKcsjQIjtnDKw
Message-ID: <CAHk-=whfLKW0vwzMCmcmemUCbyWpxqJjpD2F6_B4+p28EjuYcg@mail.gmail.com>
Subject: Re: [GIT PULL] tomoyo update for v7.5-rc1
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Dec 2026 at 06:38, Tetsuo Handa
<penguin-kernel@i-love.sakura.ne.jp> wrote:
>
>   git://git.code.sf.net/p/tomoyo/tomoyo.git tags/tomoyo-pr-20261225

This has been merged, although I don't immediately see why
pr-tracker-bot hasn't reported it as such.

            Linus
