Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833484;
	b=STLBsMlaQtp+WugUOw6bUKmU3biNTPJqoomgOBWLj2v7wSH5z36euChGU2huft/TrmUs
	 aNSEyQRT2Bq2H60WuafiGm+tOE0S8Ir1W/54vKfXkkrF+sXfGaj4OekNVknPMPr1w+paz
	 mv/Ae/kj7qmAvChnKtq2jla1g3BKoYHC85pWjSmZ82MYsiij2aWelodUVspGUG/QmhzkQ
	 2Hknhaf2tvLwaCWwq+0W5KBb1QdP85fCA8IoHU2tr/buzLtodjZnjNu+sWZMBc8MEEOfq
	 0v1tMvUMjyhNy/aGwJMFrd7fqSCUx6Lh4o4OYyaNgHJ+V0yxkBrvKqiTlb+EOy+YovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=eQxdwgE4T+ttBEwG2mM/WIfLbQEVWbuQy5bYHEEXh/w=;
	b=G+5JgUSlu3aeZ3Tp2jbdHWZsMdjiSVeYL/82amGLKf69gwld9FzcmRIyIqWo8ybIuR1b
	 DYO4YGmD5pTV9GtfnXX7av5wUxJVrUjWzkRqGT5Bd2VhqrOlp7ZrkFz4tCq9Y6uUkSLyV
	 FOvwZVLK2YQLvSd9M7hwQMT7i2BDKSTx8wontJ/KsjsLoAWWjnBQ+Uh8/4CeIvrYf9el+
	 1icWYr4R4sdGoi487BsYkvgGTN4rQb6qVbBrY2nR/vTJw9iiMxbP8cXVu53US7rE8ZQEJ
	 uh712prA4Ro6fYs918mJDSncZp+5tYLP8vD+vkq58oTq9anf0jEiXh0pAm/AVZ9CPXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZ+tBflU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1D1606A31D;
	Wed,  9 Dec 2026 16:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZ+tBflU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B281D1F00A06;
	Wed,  9 Dec 2026 16:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833483;
	bh=eQxdwgE4T+ttBEwG2mM/WIfLbQEVWbuQy5bYHEEXh/w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OZ+tBflUboIwyLv+51QhyWfzzz5mJ8pw8/jK4pg89FwIAXI1UdS0YqKTsgyS0nLyA
	 HrS0aD5F/U2zfM0/uVaG2l9p9u4uvCu0oXN8LN8PzzOvlTkLYtcM1SCFuBq25Aj+Li
	 pQyueU0OtzIiCQ5d2WZR+JlL0EzTFicl6R3eeBqrH2BJivlzCbk3K/mz8mzeO08Z1g
	 RW3TkHyuUOenuHm+1ezF2KVKTpO0CM/W/0S4wCZ7DNrcSHLpdxsaE0bd2YfRLN2LVB
	 NqHu8skRf9g4eNCgj3d5O1tohNuOA9Q4fay9n5ZkYhpNPL3MivKxULYGniQ15FhW/a
	 Liac/e4Chpvww==
Date: Wed, 9 Dec 2026 16:24:40 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v1 0/6] mfd: max8907: for Lee
Message-ID: <20261209162440.GQ12361@kernel.org>
References: <20261127164044.285910-1-clamor95@gmail.com>
 <20261209151852.GL12361@kernel.org>
 <7A07CF6E-2914-4BDB-9B84-9CED991139F7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7A07CF6E-2914-4BDB-9B84-9CED991139F7@gmail.com>

On Wed, 09 Dec 2026, Svyatoslav Ryhel wrote:

> 9 грудня 2026 р. 17:18:52 GMT+02:00, Lee Jones <lee@kernel.org> пише:
> >On Fri, 27 Nov 2026, Svyatoslav Ryhel wrote:
> >
> >> These are all MFD related patches collected from my MAX8907 related
> >> patchsets.
> >> 
> >> Svyatoslav Ryhel (6):
> >>   mfd: max8907: Remove platform_data based probing
> >>   mfd: max8907: Switch to resource-managed versions of helpers
> >>   mfd: max8907: Convert to use device managed poweroff handler
> >>   mfd: max8907: Add restart handler
> >>   mfd: max8907: Add ADC client support
> >>   mfd: max8907: Add ADC cell
> >> 
> >>  drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
> >>  drivers/regulator/max8907-regulator.c |   8 +-
> >>  include/linux/mfd/max8907.h           |  57 +++++-
> >>  3 files changed, 193 insertions(+), 115 deletions(-)
> >
> >Contains a Regulator commit and still does not apply to my tree.
> >
> 
> "Regulator commit" is a build dependency, hence it cannot be separated and picked independently (if Mark pickes commit removing pdata for regulator after you pick mfd change, missing pdata will cause kernel build to fail).
> 
> Send a link to the tree you are going to apply, I will rebase and adjust everything to that branch specifically.

Next should be fine.

-- 
Lee Jones
