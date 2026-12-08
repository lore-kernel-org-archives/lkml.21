Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715829;
	b=2SZEhuHPv9raYI4XaFQTE8Vroap+/evAQZxO+nYVNdyDDI5n09N7EYKQTSphm/FOfted
	 16/0MEDxzcR2RnswKXDStnFzNsjmMmJp69wYrtfcJu5pDD6GEKI+qGS2fhoD2Qlp/SiyI
	 9w0uXZq6xE4ARxVr5A+N6la90sp61EdYuskdW5NOBKN9Z5rOamTVgg43a9T5V0BLAO0Bw
	 DDM0afbXyZOA3kNiTkIqUGM7t86nJo60egXrQ7Oe5KiG2yxKcRFh80sZmRBireq9WSRuz
	 XWBNN6ASWt7kLFTwSJ0dyTudm1UiSNdqtEsF7m42NRhMj59wS9Y5i8sHM9kzgu5/3Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715829;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=r6k/nVbHimyUXK89LBxw0RsWXBnKoX317OEs1GA4FGQ=;
	b=JUVW2p1MXmkh49vB4+wJOj5FPs829LH8/AO6XvPpdx8Y95SwJ/9KhA+tQtCP2ayTyMt2
	 VUvfUsu2dDLomhlywu68sC76rLezncXz9LLoJt9JgL+KUTh8XjhTheoQU8WRg1vMXNcn7
	 cBOS7wCoTCpK4HxiGO+8WJsvmHXcPISvXzApplOnHE4a0VivBS34TskBi+uYPr7ctYp3c
	 DIsjuh8JRmo2py0t1DphBI2d6bcecm7vlQZhLiZApkkJ0EIOxtlv/J58bBtHYAdEF//iT
	 2XS13W5/3O44i5yqb/BBcvRCizpdSUr0WCl5jU8PYs/BISGD7nm/9X/outmk4fnId7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6gkfvQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30828606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6gkfvQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B818D1F00A13
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715828;
	bh=r6k/nVbHimyUXK89LBxw0RsWXBnKoX317OEs1GA4FGQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c6gkfvQ75cy9sKLkKkW4f7HusFocyjGNgGwcRwmxT+v2ap4QeXGb2v0H/5xzxea4y
	 HTb+2CemW/T5LDtLQO+LUsbDmDNaud9o00qAGd0XyhyXwFdMVj/Gsg2xO4K+pd4RLb
	 wLgwbgIVWHdPyq/UzJoC/Nbi2Yn7SwyrNJz8xpxuPeJpVH7sOLcYqCbdrYpscRI5FR
	 JPBT8DmHgQM2pYSAeXz6T1nz3OxNcbrY46RTSqb7KwHiSxWSu3IQNqpbC8mNWrl3BK
	 RNquVRllZY2OeTE77YJ7+FuOiycPrgNP9PZSxu6vBNf2scmM6I3pQ4GHc3+dFBLl4a
	 KR8zxxBXUMrRA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55435ba668so89467466b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:43:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtxbCygpBFNKRZSjxUDBNQXCOpM+jENmvnmtIAjmaWsbZ4sRq3VrX2JACnqRcsgb6G/p51wtJdoPhrjEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/blNInu1zVXNZYRWXm4F5PH+7cHGdxw1XAGrvgXGxLKGEtHU7l
	31NOcp2cSMasZfXNxZ4BdUJDaOcQLbxp94Fa9k+Y8dlVfcCTWmCy7HvjXRwPkvgOZwsqMA6SkE1
	ryFwmyUl9Owz1iidEr3brXxsBBNifOPQ=
X-Received: by 2002:a17:907:9689:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c557261617amr153055266b.41.1796715827630; Mon, 07 Dec 2026
 23:43:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 7 Dec 2026 23:43:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMbdO7_U_dBYCtYzP7W=+46cQEtT_31MKco5VqD=YSTDw@mail.gmail.com>
X-Gm-Features: Aa3M54oPy2yZVkeZUKbqGQT2pYMu9Bb7UXCQjKRIAqHWhjGQinmOI6kxy_WVR34
Message-ID: <CAO9r8zMbdO7_U_dBYCtYzP7W=+46cQEtT_31MKco5VqD=YSTDw@mail.gmail.com>
Subject: Re: [PATCH v6 0/8] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"

> v6: Batched zswap_store() framework with compression batching

I am sick and tired of this. I spent too much time providing feedback,
performing measurements, trying to have productive discussions and
help make some progress on this. My feedback was ignored repeatedly,
my time wasted, and I do not have any more time to spend arguing in
circles about this.

Nacked-by: Yosry Ahmed <yosry@kernel.org>
