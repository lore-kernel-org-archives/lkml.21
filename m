Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862283;
	b=yrVg3S7c+FYsl7ZOHQTvC6VEIAce8l5Ue0Mgy6JuTXIenc7il53uIGWJyZM6rGZn7Y/r
	 7FW8mIKMV27l4WiQtVcLk5CXSzvoWuDuCO2rPxKr0KL8WaCTOJQN8Uw+B9PCS9q+ai/nz
	 P+zD0E1ijQhTWj/q924cOvFHc3BIRs+Xh0BuKfkyn1IDfZczVeKP3cnJ4QYMBS2Heli9i
	 8hVXauhs1V35nBgkWx/LpAPI6qxgB4kgP8nYiIvIHwP/zkm+he2ierzORVxd+6r+s8kxo
	 9rQp54HS9c+FwzJHuir8xkNbmnJisUyaG7yTxosupvfXkfQA4g4+bRptcE/UaqJH+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862283;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	b=NIuPrUGX0maddVWZQOqUdPsGfI5GRnu/CBQ7SyGDVDUsaiUp2MwOtG9wjvZWArkscHJr
	 +3YuQsoz2SbHZH/OgG1Zf3N5+uy8IkeGpt/tkqI5CjCgAnqVnc3Goz2MDjdq893tBda83
	 r6Oz14PaA5fE/LyrfIJIZT+0G2GGoO1uRiUMC7XNKKd4jpnYpgblOzTa1MiAMkmTh9Jqp
	 3DgL9oRErXIvsyBEl7NdveP14xmYqjnXtcdSIHIycy431Ew47F0IYH+fF/1Ta8Jj+Ta8y
	 QLoN938L+U+F3tFuEo6Vi3vA4ZwRRT09XkrtJB6ABUorHe6VXtxlp3pvYVc+9mabzNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdOKpPbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB88606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdOKpPbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12A61F00A17
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862283;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bdOKpPbPOSUv8TNrFmo5Jf1MjKieQVkmioQtkrSYoHqAIsu9wsS5Q2HMGvKFJnKks
	 2G9881nlve1hRWRFgR2qVrN6M5loRBUZy8adQsfWZzeh1vO3YFryeQbR/fTKMf32na
	 WOza8NOnzhuOtLBZDQz3LjPiej5TIFxSMgEVhJk26griWkVu5aERWeyJ7Omtv9DXci
	 1v/QFycCXYQfVJZc7HhkG7N8ZipsLokzliBVSmwGz2zd3I6Y9dfvFoErQCvdBiC+gz
	 t6rH+jVLI0paa9L5O2+RIom2Y0avofG+GFN+WyIPEUvrizHcicqd7kYV6Fu28G+TWh
	 uYcM7epG/UOMA==
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9214032a2fdso12554256d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEW7kbwElDpRzr1DRbzbfODgX6SFZSxUB4uqIvQiVtWr/FDF+ROxODF/OatOx8359QjtvUFpzKIp8ul/s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmoNiKKj7oDLbJR+rAO3eTdhA7xwiNLmAA7alyzcSqYTC1nu6i
	/gslDLNIUT2/f4nQPL8bClpJWXT/CGwD87XYS86r4DdwpNx7SuzZQCuETtB4y6fGVczbiO58ALZ
	JQi0HWFcl49wxdkyztpAxC0Hrk9CnQQY=
X-Received: by 2002:a05:6214:5541:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-923c3714360mr72429986d6.42.1796862283088; Wed, 09 Dec 2026
 16:24:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com> <axleDobSF8-UO4Ve@google.com>
In-Reply-To: <axleDobSF8-UO4Ve@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 08:24:31 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
X-Gm-Features: Aa3M54pym-1U278VrGjLUifJi07PEQnnjSvGx6Gi4Ln4yeDRTi5LqkrJUd7eWdE
Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nanzhe Zhao <nzzhao.sigma@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:59=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
[...]
> >
> > [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@=
xiaomi.com/
>
> I have never received this email and was not aware of it.
>
> In fact, apparently, SPAM has a ton of emails from you.... gmail
> doesn't like your email address, for some reason.  I'm surprised
> this email made it through.

Please note that Nanzhe has switched to Gmail this time. :-)
