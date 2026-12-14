Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251869;
	b=3NFRr1W+kgvGHudjxsIo0uaKfJwm2efRZgx7GtPpEmwOMc/ESn55HWb6PoDnGRfsvCoQ
	 xHFimvWBcG+FJo7vqzpHEoHSAvrCfj2saTOg9De+ATwNPEm8Z9FBsxPcs6rxZyswo3+ZK
	 Y6ShMYfmkO8Ayej+sL+1FGR9wumDKBGsmAXzqcaYosABO6ffgVcHv/txX7bnZNWFl3XFj
	 zJyCjhuj9136vLa+1ybbmXAyYHMlc3shkPvrS0rl3vIY3quJfftQK8T9jNVl/OC07caMf
	 cMpAJ5fL75v/uYYKhB1oGCEdNbgN/5WmKxHVslo6CUM8a0Uzdb9ksShWmuipvtK3xxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251869;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=HNEJhRvdzP/xkbCaqzpvJ+GCooA3WimpJ1bHUUO6WSg=;
	b=nJQGZXxpshi+ov6U/JXy7Ewjs11iwfoJJ9B+RmTPC+qAYXpJvzGlbCTBD7dhKbDRFfub
	 5cUxssZoneiaE98DOfb7dPAHrZqK7N2D6pX7DpuVpKZTYE54zwnk2NpJ1LZcd0IF1Aqt7
	 rbgs9pxba0sn2yxByfdnbYwHh4voHWNiRWzef7JJhYKGoOS10VKG6RYsu9LbgUJiZETCr
	 ChqyekG3J3l80AWvbRxqIktyCFOYOXDgjs1wwo2IFGXfuvqZn1w3Ks4E+BhnwZwYS9F7y
	 SPFU0CBsfsYet82UOZOcjRn2mODzaSPvF7AYa/Breb+kkcCUXAaXImuEkJXRAZrb8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMBCKK7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EAE606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMBCKK7S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9F61F01564
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251869;
	bh=HNEJhRvdzP/xkbCaqzpvJ+GCooA3WimpJ1bHUUO6WSg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=aMBCKK7SJyUhFpjcBjD/tf6enhCzPLTObAp0dKqC/TJUvaUtjmUUWLKn0YW/bVeKn
	 8Y8ky9HU7DcgVCuSQqaGVB9DQYHRcfYf4nEY7K8+zwL4Smmd//kDHdd/r/waFeJzMq
	 N8RVLOhB32OsKJdJ/bL2grjpbOLzDT1fFWmoyEQScyC2yz5mUmAMdbqzrSShIjccGM
	 Zq2rvujdVtyUB2zzYR5c+Uek+gPiuhBfpjk4e6ujMaA4Epi20Ne5B3HqAajgVrVTX0
	 +d4pwO8rC65L+axJeRKXQD2dX4rQCx5ha13mFki2UsnjYCU2Pg53QgA6ot4Itbxyxn
	 kW6tR0PMzHJhg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id EA959198003A;
	Mon, 14 Dec 2026 07:37:46 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 07:37:46 -0500
X-ME-Sender: <xms:GeMfawifEIdXwynQOzMwBzkPTdTTDOfR2Wb1ADJv1uXX7osfR9v-vA>
    <xme:GeMfaz2649evI0HSid-k5erG9Cy_tmuey-Ib3M54WdRq2TgedmysIKoGhszr2OlGa
    0WgRzS4QGozb0EigcF56ZZ6vnVJAq7R2xu1cHAHQl1sme6Yeocn45bs>
X-ME-Proxy-Cause: dmFkZTFZQu7nSl4iy86EjyKaFaC2i7DsbNgyDwgD3zLM72+T6cmA67867iffkGcGzuBOsN
    sddqRnNWKtWzQDWoq5CgJQuvUICGTGgWSx7YAvw4Q/Dm4ybBoMa1+1dAxPoRPiqGDJPhjz
    KK7HlMExjPUTnK/Sler9TQbSKEYDZTdncMTEH4oPfB11b4nZ8ansomJ0OsZxZnekGku0JH
    PpUpYhf6EWPmdHGkm6GiP+kF0JBxarMVmC3hL8u7KXocBexfBUAaTjQO0FIipnQygnInkP
    94N2jbSufa2CnUMa37L9lvqxWp5oWPeMzB36CsxCxWM/EjAXbplPlstnfdKMAR+vnetBB/
    rQlSKzTQJctcZRnfg/po0Pb2KHxjQgy/BvpquN2aov3Yj4amP/6tcCeuUEBOtj5W+fxMKV
    v1DuySrOTuBKuCDtXeHxitv7cfM+2OoDx8tKNmumyTKCVjPkTnkBt44LYYjVeFJH8nz/hM
    QbuU5wGNeXO+Me+KeYD/L884IUX/MFLsxn5vIouAbh5Sajs0Hm6F5QO7K2Yzj6En4ZP6HA
    lJyiXGQEN85L7AYKbT0FXdTJwKTeucpHDEtY8TDMQDdjlKB+dHExpKOhQpbsUq3petk1Fs
    AyT6NJioW9ahVtIHLXS4lirhF1kaymG9QKtEeqn+Ldvy3N6s7ZrwmUYrNgdw
X-ME-Proxy: <xmx:GuMfa2Js4D39myTOXRGIOT-jGuyIfhO9ryhi1AGfAikkaC7YjRCGuQ>
    <xmx:GuMfa5l_3C5TdFM_9oEmDcWxwaYbxDr1dpfhS3c3sPKqV3AS9eW7Pg>
    <xmx:GuMfa6PdfOXPcQVWxbOCUH-UylzUEZA21Kean9_GWzIkR1SRT7joOQ>
    <xmx:GuMfa_22u6yD_TTvCuNQxAxTZv9w2ZDdFflRxJPhdXsYFJp1NPjnHw>
    <xmx:GuMfa5nKouwUs2qJ9OnhzaDHQ9sW0cDWKNBfYJviW25mqJCtFavuybmn>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AC308F80096; Mon, 14 Dec 2026 07:37:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:37:25 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Liu Chao" <liuc63@xiaopeng.com>
Message-Id: <376e8e36-5365-4b2a-8569-37b830fd1fa1@app.fastmail.com>
In-Reply-To: <20261214082225.52499-1-zhugl3@xiaopeng.com>
References: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
 <20261214082225.52499-1-zhugl3@xiaopeng.com>
Subject: Re: [PATCH] efi: memattr: compare the region sizes without adding the
 addresses
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, 14 Dec 2026, at 09:22, Guanglei Zhu wrote:
> On Fri, 11 Dec 2026, at 10:06, Guanglei Zhu wrote:
>> Can you give a concrete example of how this wraparound might occur?
>
> Two examples, both with a region or an entry that ends at the top of the
> 64 bit physical address space.  I ran them through the old and the new
> comparison in a userspace program.
>
> 1. A region ends at 2^64 and the entry lies inside it:
>
>        region: start 0xffffffff00000000, size 0x100000000
>        entry:  start 0xfffffffe00000000, size 0x100000000
>
>    The end of the region, 0xffffffff00000000 + 0x100000000, wraps to 0.
>    The old comparison asks whether 0 is below the end of the entry,
>    0xffffffff00000000, which it is, so the entry is rejected with
>    "Entry covers multiple EFI memory map regions" although it is entirely
>    inside the region.  The permissions of the Memory Attributes Table are
>    then not applied to it.
>
> 2. An entry ends at 2^64 and extends past its region:
>
>        region: start 0xffffffff00000000, size 0x40000000
>        entry:  start 0xffffffff00000000, size 0x100000000
>
>    The end of the entry wraps to 0.  The old comparison asks whether
>    0xffffffff40000000 is below 0, which it is not, so the entry is
>    accepted although it reaches 3 GiB past the end of its region.
>

Those are not physical addresses.

> The patched comparison gives the opposite answer in both cases and the
> same answer as before for addresses that do not wrap.
>
> I have not seen firmware that produces either layout: both need a
> runtime services region at the top of the physical address space.  The
> patch is a robustness fix, and I am fine with dropping it if you think
> it is not worth the change.

Let's drop it.
