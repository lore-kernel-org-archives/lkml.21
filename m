Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697034;
	b=rO9XuycHuVJ68eVjk3dZGZ6jlQ0BrmhtTZaDbtZzqf2M0txVggqmSTTSZRP6m1V5udwj
	 fs9dQj6S8PZbTqe+TSZd9SnWFWzNO4OdVP3FKf2q2aFuNl6xPvTtqnZM9IawPUbm5+T5K
	 FV3XsYLw64UP66IeOzRZhIl1e4C6TBH0VHMhPUvU3EiUA9Rk7GhyJniCpntNkvsiLTCiv
	 LvYo48kCDrAWcW0+LWc4mI9FK7uJV6ogJbWC1KjKsNJwfgXsixGH3c++YOQhWRB+LTOFc
	 3kb//SwDH6SY8nj3YlRihzt3KO7JNynfINed5gtdWsgA3xweMefTYrro4yDn6w6aYcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
	b=sMQj/RPeUK9GsAH8FoWij4SxJrcdAIIGsAl6xdyK2os5P5JXEQDNe6MGKqeJCFz5wst5
	 Tkj32Ok+wUb2ti448e0uCfS4wbnMeU9nxNnv4Nfe+LkZZLWG54R1bO//+xEDEgs7ktP2b
	 CRpomVYH76kd7/dnGVbuStcDRz3zYVaNVd3QLNU3ZUQnwqRZp2u4U8/fZsgfUfM+UmRwQ
	 IHcx1cvfrMhw541rwLm1bi1KuMkJqk2bxVgrZ55GoPaFyTtAUYQylsrMkCwoCqgZfw3h6
	 wzeNvU9z5raa0SjFZmL6gy6fdLTfeoaL22Y/nmWjFBOM+s63rrc1RcDzMT3dX+BxjCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DFB606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DFB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bca9e73e93so1224151fa.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697032; cv=none;
        d=google.com; s=arc-20260327;
        b=gitxS28QrivpPCN2fVkz11xe0OwF8Uh9oPiRckaLcH6druXE92JQ0YmZzYygVJrq1O
         DrkpBbflmkjb5xo/v0Do32DgZIW31c4ATjzrfqv6jLx+Lz79hjtpzfswz0fTduhaaAGf
         XLnjXQ+qOFtDI8z3qE21VKjmP/AIVQNYQWqVzHmDd17Ohsc7asR4EFeGPuDQF/xEwdPM
         dLO2tMHRnhbvMgeocBC4/qyx/wu2JYWSD9JU8jY3+58LriaJeVecvCmw5a3c4QlI7mkA
         LNjmHMGyhy8PetXqkTKyLWDEi8BUX2K2CXmjFC72V1KvLDSoRnh6HoEwEanMgDlD7x3g
         pfNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        fh=SALRgovikPjGPgn61bZoAHhkESxu83jkvYxv2DD8owQ=;
        b=WZ6Yz9e7EoqR7BbVaCO0S0yxG3aG4Sjda4vzrGYswBXMK75/Jowwot9zoZZWTea8E+
         On+Z0ATmAS4girYiJOLsGbEdjUdPk+DN7nKTNTBYiEjP8Beyxg4N3dSRvdT4IiupvVTr
         u//RxJCdX6lGpowJf+a6ROOFVyyqs7XGmCYPhZQcEW5KCUxPI5pt+o8g1X8oF+YbeIVQ
         TZuW8A2xAFAtDwkcPalWxl8yDKehbIuSJeDvL/FbfZhLt11nC4xOelEtE7TU9GtVGFEq
         r6EoQUElOhLYuqn8Bw+Be5GvyfJjjLFzFxyDyDF0nZqYf7Lssl3q4CTxVa9R/wm/Wbpq
         +iIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697032; x=1798301832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=FuhlF16Ewezo0D9YLh7yIZ1o2oa5oNLtOLFsypse8bu+gJ84s/WeA8iqS0n3mTe3T/
         /I8bCGNWAodsiUWrRd7RynH3lqRTvRx1Nht6+MhX5AWieb7LhzmG4kRLfTk6rzQgXOgs
         7/j6joRLnviX+ewBvcSH1JzCt18y0bN3h9zmLa6YZWYcGKXBLt4s7P0cMLobN8rG5q0w
         ofIJA+zz/QofqfDNXI9dJB+8lRZcu90AwFh34q1UxBPQ776tDD8NpvoF/giLbxxlIU+z
         6YidYCZROL/kNx+FleiORXzk0ATcwvzu2b/flAya/L2w9BqSlXpVGoziQhM5URfYDZDc
         SjoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697032; x=1798301832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=jlsspPjpgzJx0kRPvD13gSrvBynJTO9RSvZDr0kNJ2xOYr2+FbqfAUG7JjC6JnpzO9
         H7b3X9cWC9bMMVpDmp6p4TBOMWs0d5PD/Id/HN5W6oKYuqOYLAi3tdarqyMJiDrdD7HE
         CA386ZIS4yQpV0jn06eBuHWUbClrcrUJEqxu1UQKK4z7w2ZyXvTjbkjjaAK5xx+y74f6
         OUddDE6df91RoDSxkoPojTsNvBPxb8T33+0FXuIfPwK0DloMu2sTqMnpo4RzmzEnMB7y
         ALsKNmN/sCw7TZMrfHZmIgaR+RUwDxdVRxsTDZvReLyRL9aMgjrLkCsSODqfVsKT7d0P
         jbtg==
X-Forwarded-Encrypted: i=1; AL+hErHGgE0SAoDI79aVsKAcYHgqC36A1DCM7J2jiiZtdbERcq//BzX6k3869fxOIBt6K4FWA0vHbJjsoVkqy0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhLYSzz3aLVGTyc1Fz7wyI7IHHbaf/QqliQ6wReUU0PNIWrAIs
	EE4mDOJ3xAVgVeYAOaAlonZ3+f5rtP+xwydT27fwN3oaDbxLhttq4GVGQB7mbyCGkQMHfkW39nR
	P6e+qtigKmAiZN9g7w0HrygOfZ6fpuyE=
X-Gm-Gg: AZFdTZeCjQrIJQ3UanmxRt6LWx2J2Lay15hHWlZqD8mtBnlceuBA56+hejx4AfknKn8
	fw9eafe0+eFczf2HMi/HjaH6C9dJIkGkuCaptnwLS9c4Dw4uPD98xIE8x4ghCbSbfF/TKSSsIby
	u/XCkv0JiaVTn0qbNM68BjGkqxfXJ1LVvBphtGQsnyn1sLuinnEnomFIcEBYjvgYJREGYS45UJO
	e76ZuE0gCVXTDaoa3FchHA5CcJ7e0V92lqjmWSdpzXGi9K+qYRYDU8yzs/bLNtflfrmElsC/ZV0
	5zbm/96HSmfLgushlH78xL0hBkWFxZYPDUTgbM+2unokKazjET1C2Xvk5Ane0e1meu8xLaUASYk
	iH/HXGNYZxIl/tjy1/NgVG/amTXgaEMty482SNKrfGvN5May66DP9OrjM86CUCzcK0OnwRsegU8
	/akQdsDQjzpeviwmKfZHCVB6FVj+qu8oC/c/yt0f84h+Ls/h2tRFv7nvlRTLGKWD2hKdtY2ep8i
	M7Yc84fGh55t34zWdavhA9g1bde+g87Iuak+8ecCv/TCBNYKJMdBSnVIbemgcCcdYz9888UlUE9
	Ns/RdT4v6bs41cVrfHkm4xkQtOVjzaXUra6iWQzj
X-Received: by 2002:a05:6512:3182:b0:5c3:7e6a:2e6c with SMTP id
 2adb3069b0e04-5c58073a89amr452875e87.0.1797697031529; Sat, 19 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
 <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com> <20261219165142.0b80fcd6@foz.lan>
In-Reply-To: <20261219165142.0b80fcd6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 17:17:00 +0100
X-Gm-Features: Aa3M54rlxIOnWvhN5USZ5xyZOJWtH2heM0ZCMlAK8A4iaaG6H1brh9OY7svqhdk
Message-ID: <CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:51=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> The conversion into a table was intentional: it is easier seeing it
> as a table than as a list. It also makes easier to use the javascript
> to filter it.

I was referring to the anchors going away, not the table, i.e. it
isn't clear from your patch if that was intentional or not, or whether
it was considered or not, and thus I replied here asking about the
anchors.

> The description is a lot bigger than the actual fix, and it was very
> confusing to read. Just 3 or 4 lines of text would probably be enough
> to describe what the patch is intended to do.

4 lines are not enough for such a patch: 4 lines is already the first
paragraph + link that just answers the "why" of the patch. Then one
has to describe the solution at least a bit and so on, so it cannot be
that short, but I will shorten it.

(By the way, a diff being short or large doesn't imply the commit
message should be short or large...)

Cheers,
Miguel
