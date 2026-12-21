Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833124;
	b=eDk7uKGa1XsDpiOPzfI6r8ITxQgQNBqd915phF33RRoAhbNHxJwhYnydQqynDss2653j
	 X0E8iPEv+FuamHRF6tB5Tv1GtpKnczBuP0RMgfQWkneZFxiI5gzf3DPOIrDelAKqXn3TP
	 fd4ZwwgumCdUwZhxA6BBpIr/hOX1xiwpF6vcSwmMS42sxY24mF5Ka0RT9vW8YNyDbknJB
	 vs+211dVxUhmh6lHwMpEfHJ2G/ViudSphDL122jHT8gFAuaFExMenGdkHF0dKMGeVfHyg
	 JEpDpy6eXjcgV3fN4rdN9mXsBe/28rabxbHQMoInsH0Db078/J/LrL8946QvW2mnrgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=;
	b=H34iJdL6I40mBYlATA3RVq9ET3ou+fza9QgsYvjewrhVKc1YSNPlUQmcqyw+aTn2yst/
	 h3GTbK8A5d7j4ZdbTcgZoPCKpk6HEVG3RK4CgI9a2eRYKYk02K8Fd6qQFsUtcPCvyefOR
	 YLDjKW2C6e2Feo0vEMR4AZRMq8VEtM+JWSHrY51POsG4dtVZHLNIrtRzRIUXB2EYJHJHC
	 OHox1Y27OtC7FGzGqddMBm2/5XP3/5jq5FWboo6f6yY7fVAcLix1lfbseyC6YJ4Tv1F3X
	 sGQrnJa50170NWQB2XBMDTZvePQwIGcBeDOaGDHJ26bSVp4P/eUZv0PU+yKNgoJt6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmZ1Ohl9;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6559F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6559F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmZ1Ohl9
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f721f49a7eso3442055ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833124; x=1798437924; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=;
        b=OmZ1Ohl9OrTUwfp54SFnfiXmBQlJzOULx/FElO2oyNRja84L8+bLc/RiKMkjCXWtPu
         Fj48fjTNyj9wU5yoJ4s5qmIeOLM503DuPIvcdN/ZZRXTnmw+NbQPZUY69ekwZtlQzE5p
         cRx3j7sKe+UpPtz+zIl2sUOFYKSZgF6lNDvHMzWpxy6yxW6zkJ2yKuWb1VHF8fvkog6n
         NlKtigit5qVyIACxr/rUf0zgG9ul/femerdLgBThdb+z8gLHUnRRtjn5XCQ/9QXt3tkG
         sSGIoIlHmU8JRE9u4nqgLRKC1/LvXbSXc6ieOk2UVY+CCUgcxOFubt/sK1MJZZwti4EI
         D9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833124; x=1798437924;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=;
        b=oL7snXcdlZltgMlGE+DNinrCytbxbjKpvBpJlNI47NCyQWg0qClT1wOmD7wc9wxpyJ
         MX1ba7GHFmXiMHo+HvlmynQWnta1UX56B9MXEY2wGBxrWzgxf0HR839oMonwTsf8tEP3
         FAJhPztXsGj06CQPC/fFLLhLmzo+ezpNJMzd34TcfOZYFu/6Q3N7pxRLiWnCsEDx7HQd
         ke/xmIA/33fENSfC+yBUsWJRX+HpOQk8ezd55y8IoZbLxbjsMzONmtXQdxu7qLfUCtyO
         UowJGHlzuG14PBvVjVoWu1QSA9yF+rs8j82Glbp8+KYr5we13+b2yikWPYj3qCuZCYut
         AVXQ==
X-Forwarded-Encrypted: i=1; AL+hErGbrW66rV9gO5CN7caFJG0iYe0n7BZX6FkNw/duhbi86xRTvkocQGCg4UyTxdyhqnnCVdkVWgKUrNzd/Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uExNXYgUVp5A7B0+2xN6xbRyxY8qBk1uB96DmulI5+vdCTASi3u
	Mnura29/Bzyj4oBd51nNwn82G4H6KFcmHCYw1HrGbkboW48IfTqb7DmU
X-Gm-Gg: AZFdTZch4KEEEr3n1FJkWKZ36E2Keczx4s0LZAlbi6S0BpFq7Vq06ahUHz8TmsD30so
	YJaHivtjxJObg3qMTd0pc+U7n/jXLBHc449QWgdXNT0XcRLKiXfyovjzL0jQCCoYFiNKozdwYg1
	Ph8uLoLnOiqjA1sIgz7pHDx58p9fxzzc1dHuBNGLKwF2WAXfVZfpHVBEPrBvrW0htj1EulHRj/H
	6wOcMK/xvETgdVyhANgh2uJ67tdFkx0fkFP4jYvV4zVUW+ynT1LaiRiPi3FSb7gxx2ygEkBSQHj
	iRB23mH2kKXZd2HOQx9NQl8+z/0eyVde24UyhUTqc61MC46t7WHne7GRl53zCT7bcJ5vAkaUwiy
	6fI6Kra4EE8BSIXhbhNEQX1Yl6NEvAD7zXWWDsljWiZV4teM3v6qcQgFv7e9pPasewJo+P/psOY
	b5LZx4mcT9R9hwHsW/HmnlyVmpZwC01/XDoF2UhaaMAliBiqnrB/Bah6nhlBsikBhbajJVhso6b
	MWxqA2RA5j6aNgSfYTNTxpkVYnUMY4KLwssuMDWWcOJ3/AoCNLeFIqP+GZjwFdxk9jUJxDAaQKZ
	Qp2WGM/+iX1bApVImfL07uKv+jYve87S17TmSoCl+YfF5G0a0XgykF7v2tJ2hUkKcSY=
X-Received: by 2002:a17:903:1ac4:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f58d0feed2mr46379125ad.44.1797833123628;
        Sun, 20 Dec 2026 22:05:23 -0800 (PST)
Received: from [10.0.2.15] ([167.103.88.172])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm5552445ad.35.2026.12.20.22.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:05:23 -0800 (PST)
Message-ID: <9eeba4c6cc0d930bc4c212bd98b41f0cb66e8e77.camel@gmail.com>
Subject: Re: [PATCH] nvme-fabrics: remove stale keep_alive_tmo=0 warning
From: Martin George <martinus.gpy@gmail.com>
To: Andrew Stellman <bugs@stellman-greene.com>, Keith Busch
 <kbusch@kernel.org>,  Christoph Hellwig	 <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>, Martin George <marting@netapp.com>, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:35:19 +0530
In-Reply-To: <20261220142218.17779-1-bugs@stellman-greene.com>
References: <20261220142218.17779-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-20 at 09:22 -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> nvmf_parse_options() warns that setting keep_alive_tmo to 0 disables
> keep alives on an I/O controller, but it subsequently replaces the
> zero
> with NVME_DEFAULT_KATO. kato isn't 0, so remove the warning.
>=20
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.
>=20
> Fixes: 32feb6de4724 ("nvme-fabrics: fix kato initialization")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---

Looks good to me.

Reviewed-by: Martin George <marting@netapp.com>
