Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218324;
	b=sC8k3oy+fvMFFSMLINjtRbvjDvliOWBwM906dWg3QIixz15ol5Jp/QgwlGVKPJQ+kmQo
	 vYng2ChV2TTaQO6TXNi5DGI259CEF+CKs+Ckuui+UIi+yRt6iuiKYugklk2V9EDlDYHkM
	 vvN+rUC2vHPS/QkzjBYn6s3Uww4+P0qOQwgIviUWQqlJUx2dZJzB4oUoexmAjlALiwxwe
	 4FdqOA/g1ZtTyUMnQhOBYMpc971pc7ilDm9BPfkwx9Mmwb/KqB6R4UnRv8/5HMI4CieV1
	 eD2MpzAc64PRGkgKbYPszbbbzeyFahNPg9NnfabktwcCrDDa4RVczb5z3WpCU3Y1k4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
	b=O0pVDoWK/UE8DMJ99UH6VThcAh6NP3ULTjsLKvJtE/SFjRoosOltwXfHAtfD2JDMstxr
	 01njBw1RE42oCaWpmijfZwv4YCfCivepzwMrwT1x5adt+2BAbBu2JL7L2vXUZl1NelRTh
	 wZT9ptJZ7uJhRGKg3IAob1VssdmOGeNbq7uOPPBwa5uEBICgFwSjOw+OsvuQ5cQK7/b4D
	 HFKm8cBcU5WWOBX888M8Hd9gXu/6RIukcma9wg3LkWUK7/oZKrDF2ISQRAiZJkYSP+4yh
	 YBtfRTQ/b/o+3yqURkrWnMT0zSgWPumpBJzfuM1imwFEg6gbyY8ZymFYr8kC/HHidNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9H7TEJZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81E0606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81E0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9H7TEJZ
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae3b5b1027so10705351fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796218322; cv=none;
        d=google.com; s=arc-20260327;
        b=MkbetvAG8cmIcN1l+yf41nY0uxXMPLfnw28yhe2LpnAMdGUxwvLuwAqkVuJHsrraxl
         JxHdcuPsee8EPFv8pvtHODGZXKCCg8u/P8XSkrzvp7YTGHiVvtJz/pQvDunqA2XLSty/
         0ZADmlS2h9+0thoJIZAopTBdY2WHdidL7vThe6Ag7e3Zbp6PJAhQ5U9LhD1wIeOaHUfR
         G8IeuJ5nOwve5uNZvpVza8a0aOUzkmisaXgsAhCNt4jVYQnib/Mv0c7AEiVDKfSzBMvd
         TS1Qh4ZB/nYc0pk3B/XD1CeC1VhguFdRvUib6WG/guF+VXbSYqr/u3FfyTMmJfN2NBla
         VlBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        fh=mkjekOL4adj/99fYV9LbFLrLVZ0eZusjHMjOzmhwtGU=;
        b=iQRSpA9tpb7IzFjapByz9XUNk/o4mkektX2qx1HZZZpRquboY01LgGuvQJahgfYm/6
         KYMFCZu4FFUJ1/8+9B88QA/JpXlXVpSiOn0bPK3NoW20n4XOOSLK+yqU+EyPYN8Xx8Wy
         QP1qWupXI1yzTeocQg2VGRXk95tL3m6AXM5+WjI42GvUl7rjrUA5hXICrLSTby26iyRt
         6jZ9HIjNztgkk5KIVfNpPVEwXP4RUEA3Zkme5GCmWrVyiiTkoa43kZXKGsb0tyYpEU4/
         RispcJmrIXoEqaNZJTcR3J6mB9+EgnJEay9Y1vZAaDshFnjz30mT3llDkkG2tbJh4Av+
         j2fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218322; x=1796823122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        b=H9H7TEJZ5rMBHiNzJoFM21o4SolNnrHqqQ6MRa0HnSiGqlYQPkp33lATUQUi7J6Y1A
         4IcupCLzXLh2SHDLJV8nmZ8qiLn96x9/0EPXPR1v7FBT7tp3XHChxduwadT5HYq2BC74
         ZRZSzZTsYTHHQZ/Ny2cx2NPcSYO1TI4xTl//l3RtgPcZC/kqMUb9dklA9F02ZkvzC9gM
         4KhoQTrA6A3EvKyHm4DQrCqGHd46snG5nwhO3H8vSaVat3OL4vujeTpPRWTDfXpJ5l5E
         J6BduzIxtVO2HY9cTDTpmuGbxrf2ZDlCcmSJK0dvbNF97F5bHV6e4VJdmej74haqCp58
         0KBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218322; x=1796823122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=114ZBg5wfzejVYYB3lRK/7r354smpvb5iR0kfdArEgE=;
        b=P8MzwDT6j/F7PUhdX9UGsnlVtgcCcu9JscKFEUOWzA6Qjp9zDrBFBhcMX04W4o4yAy
         p/T8BCrJ+w+KKCIFs1sF0VgMi37EaEUieETUQ1n3cdh546A9nProsKADgEK/y5kft1cf
         1FtlDYgeikS8PCeDueRu+uGJR6kKKxyb88FgHQ2gnRvixUyZY2IxWGByi58yupIkGd8v
         x4vheEeFXJt81RlU9CV8L7iBy/Qe4rAOEk7Qj8xiLtS3kkrmsrrwSUW90wBA9vpeFKvZ
         0LK123+NTTYg78BuDh9STqq1Bwl92/zT2l5ve1m1czB4wy1wdLp66s6Y68/Soharhv6f
         lcjw==
X-Forwarded-Encrypted: i=1; AL+hErGTFjFht1QEtRdwNtdTRDqIc7mxKMOKJHHoeCfT5XFCXxaWq7ldjB2RfeoMCrA7ErKKklquO0C+1UFB8u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GDRRqjTAd43MmPZL9xRQs11h2JoDWtZZQMPEZ1vHbV3ghTV8r
	AofevQ2/kTGA13VCwZ5LWdtbGONoK54QpTUVyRgbe/08etFa/X28JM1sM7b6SjtByH1LHTi9+BJ
	/0w2JunMINVGnnLnYOFQ+fTBm1MEJzRE=
X-Gm-Gg: AZFdTZeTq6ZTnMmqfHUWpioAQCbIU3GbOoV9Fv8xDTWPmY2WbHzDsB72Q6PnDtEndDy
	77xbgy0fjnADCB0pjoSWcQkeMlObPt6Q8FcboKrCsSLKa0yKKkVNK7xp8b29r2kifOVuTKnQNmJ
	ApGXRezlE1viZ/ncalM6NkJkLZjnc7DF9ywEe5lClzYAyf22f8ndVvPsTEw01PYqinCkeoWkvC5
	s+hdpqwlCSXmTi3NZMBf5z3sOj5flNgMirtZnQaPCIiyZwNQFaNFi8B6ANDT7D7855JQSvB/vX/
	ZH0TIwow+zdfxsLrThDAflCpEr6Ub93jT5iMeWdtj6vyotCL+ji2i/EHAd9wuJjZsWSOZhsJsqD
	IFhrnv61TP0BfY45707xAhIeRtUAXU0YYTS4hxgKp83EaZ//D+0t9jK0jN4RpVP0vsqs3QHuFIf
	13C7apXhJjcD2JEyCfDP4rVLZICNJ7oPYX4CEDoBWchmv+nkYe+LZM53UB6YYrPNl5TmWxU9qrg
	6riAEWXvfEUJFy22OaR3Yqpaow/I7I0GRNC6iBl54pCUfw4K8lsoYFALo2Vovjg0CTUbHNdYg15
	dxSzbYOtxb8p+Rr23Oc=
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr14927915e87.2.1796218321833; Wed, 02 Dec 2026
 05:32:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
 <20261201211840.12778-1-ojeda@kernel.org> <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
In-Reply-To: <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 14:31:50 +0100
X-Gm-Features: Aa3M54rYSesQDYEiBFACvugcnEqM-EeIVhJpjNIsPzjOFWGwm209YTjBQo7B83Y
Message-ID: <CANiq72nLEdHKE9MKony5zhsVE29oJeQttEOzM19SdoUP5TYoAA@mail.gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching width
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, a.hindborg@kernel.org, airlied@gmail.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-kernel@vger.kernel.org, lossin@kernel.org, 
	rust-for-linux@vger.kernel.org, simona@ffwll.ch, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, yury.norov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:23=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> Note that this is going to create a merge conflict with `drm-rust-next`,
> some of the Tyr code has been updated concurrently. It's a single one
> though, and taking "theirs" should solve it, so more trivial than I
> expected.

Yeah, I saw that once, it should be no problem.

> Which makes me think, there are more patches affecting `num` than I
> initially expected, would it help if I maintained a tree and sent you
> PRs, timed to avoid such conflicts when possible?

If you want to maintain a tree, and send PRs, then that would be very
welcome! But please don't feel like you have to do it just for
conflicts.

Conflicts in general are OK, and Linus prefers to see them rather than
e.g. trees doing backmerges, so delaying work due to conflicts is
generally not needed. And if it is me seeing the conflicts, which I
think is unlikely so far given the trees I take PRs from, the same
applies anyway.

(In any case, if you want the tree, then we can set it up in a moment
-- I usually offer a quick call to explain how PRs usually work, but I
think you have done PRs even a decade ago, so I guess you know how it
all works... :) Though I guess we could take the chance to do the
spreadsheet one we had pending).

Cheers,
Miguel
