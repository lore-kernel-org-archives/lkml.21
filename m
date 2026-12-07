Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667156;
	b=qq2ztuBbCxvpxpIMYypI6a2unhLcAcMUvU1fKf/kxCXUfkqJSJ2jtTM0i5eq0iM+Olrw
	 KK6E9K8gA3TkF0oaYI5rIIVpCsD7TNTTShTpPtI5FNpfSQXQ787JHXEQnmDDvh8h14xR/
	 4MJt1mSvijc3zOO9fMcoWmQuUOgl744gwksK8FDhImLudWi5l28YKNbhTKHB0daCcuB5e
	 dBUWNNruXD7/B2Jl3SBhdUPLBhTpDN5Bxr4/+gJE/b3X343T8i3yPfj0WYIxdmJLz+prW
	 6+prbNu7XB6j0kkQG37P9fgaAKY13eKb5Am3xbrO/8HBPWVpwEVLOdvBslVnfCX2IjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
	b=USo59/3JmqKAN8nDKe3M73ir0mGp6P/UOo+iMOFFNk3QH6tj6nYkUG9/OZciRPuG/A9a
	 94GW+fwL/tVmy6b+5DyKGwZmMj618yVh+aPLiGp8bE+KeLKKiRiV7t3MQz3icX2AYVKpJ
	 MHRjSa7sme7KqITy6FAWcZI7VyLNEOy4RCQ1zhNL2VKII2c9u+tZkPZfCRr4GVFWJLMMj
	 c+GyhTGz7uTMQyYZAHF5BhSvWjhCfCP9PHJSD8Ms+7284jqoL7nhErBOiuIJitP7I0jEm
	 nILMFxIXl14iKV7tG2qI/HUYh2Ra340SNHQ8cLkALfz0LDl6NJW/l+v+2hx1IA84gSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p34lNu+A;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186A2606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p34lNu+A
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso29288107b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796667155; x=1797271955; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
        b=p34lNu+A1Ko8Z6J9+j6w5FvZkrezHgaJLKpqM9OytFNYB0SZYqAMpcG+MDKMa5ONFM
         EqI34JU29UKJ4Bo0vt7ykVh8GkDeDh3j/pxSfCm17qjiZTVLnlt9cIfH3U8wXN7geXM0
         0lgQ6ht5wAfjv6HmppnXria4l0IMp2PWolWNkttrSSlUgYDzU401X3aFYssBui+sWaCg
         aQknaVl2lvsAcCRZ/nHQAbym9NtrVNpH43+zhMZdAgmjAnl4tekiIOyq4QZ6ONVILbEb
         vE1VgTOJ8jEO+u2cC+YwnCCTtIa+2RltOi32OPz9TS135VJQSVCPG8F4YUZL1rSE0QCY
         eTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667155; x=1797271955;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
        b=BpPtTfebsJ9kUJt7CPs4bX7ZV7u/mUviB0iOKEtPeG/fXVD3zEx/xtjFUF3u3l5DrK
         CQhnohLc1rXb1Ss2Zo0lLbgsG7j/R3DxVeLUs1NylBM0GRCv3m9lrGr4jON2I0VkGlrj
         3MtJ3jZE7iejnzRDKwenkftL3K2EPrMXO2wVgeAmvbgP8xe7cTHDuzKS0ezZh8KdTjBu
         7ymP7m9ovgzAZaFQIC5Ol1pr2LbGbpv6aiqQXP5cmSHSsL6CKzEh7edlSanoTnoJflPX
         xXQ2GBJnHMqQtR6P3u1zGorJa/mANfnQTyUs0ARnWkTWExTM2I3xBG2bFwC7yRWsGvpx
         Fn3A==
X-Forwarded-Encrypted: i=1; AL+hErEw2GXm2wh6jbkd1GJT0IzDRzmM+AL9A7TOzRG2IpNKpUhbgv2dAGBRmIzbtb/2DFFjjlwOvKihJu73WRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXD6aUjjVXHyXW6LvSZQZ+gd2fOqWzqH9voM7aIoxapsdo2ma8
	nC+6Nq74tkCI2qwbjgVN8LQXv9uqd4D2cLfzWVGIz/NrFkUBG2KjbBDOs796zj+12UY=
X-Gm-Gg: AZFdTZcMo9i8uVwH+MSlV8YazknTaPzNpNFjT0tPBNQqTUOhIoU6259W9UCaNfnoosk
	NteJSdIotUOa8kRh+cyc6njVKI2TehuIkepmf+fB3IvPv5sp7Rg1t6Q1HzwGA0NrXWgMmIgmWIt
	/n5FmJRXwnP2mB1u3TY1JZ35SFHQWPffmprmHFDm51YOwcdi4tltsXg5Ug94v2EMlZ12Lj9OdzK
	zSQYqrWNBMuuNWh++xLeJHr+Hxqv1dzVOQI45Us443qE9OhWB/OHFFeUPwCLyj18F1k3OeOAO9X
	742ixLH91BnMI0zoOvVjoFrc1g+k/UP1eCjx3cyoUo11L8P+af4taUEsl2q86C2RwSzVMCMn2ls
	59Ir89O4HLcOWEQoN6ucnMc5oFpvmR395ETxOa+xzQaHQ814v2xmVsOLajrqGFwvyT5dDQg0z17
	WfZ7l3Kr2JvUxe+Jr8J5psvRyA62CjuWMgNES0jccWvhFatngseLR3u5lN0X4qiczTHZyPKSC4S
	TqhbdNJZNW/YdH1GfPent3m/OoDWcpcPIroBCleAd2xrjz1OcvpxmXawnRpXn2jPRoLxCh9WLxO
	0xD4kwfGP/q742DRY91J1TWS0D0BSLElvm77e0Z4f8yMW64gzKqIFFklZGVE6bqaanXsIU/pDNp
	JfAbXEWPsoLF/GGFTzyme/YHErCpb0V006Q1ubkOBupNcCZLldKna1XHyovXiJlWJ6yr3qHAUQ3
	QOJvfN0Me1WIALDX55pJk=
X-Received: by 2002:a05:690c:4cbc:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b660e157d9mr50323387b3.68.1796667155006;
        Mon, 07 Dec 2026 10:12:35 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086625dsm49177707b3.14.2026.12.07.10.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:12:34 -0800 (PST)
Message-ID: <b54c1d943726551072a63dd63a9b490f7b9e5752.camel@dubeyko.com>
Subject: Re: [PATCH v2] nilfs2: validate segment summary sizes before
 recovery
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Kyuwon Cho
	 <kyuwon.cho@skku.edu>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:12:33 -0800
In-Reply-To: <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
References: <179653694340.214440.15590580887677535982@skku.edu>
	 <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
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

On Sun, 2026-12-06 at 20:03 +0900, Ryusuke Konishi wrote:
> On Sun, Dec 6, 2026 at 5:04=E2=80=AFPM Kyuwon Cho wrote:
> >=20
> > Recovery trusts ss_bytes as the initial offset into the segment
> > summary.
> > A corrupted value larger than the filesystem block size reaches the
> > BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can
> > likewise
> > place the recovered data past the logical segment.
> >=20
> > Validate that the header fits in its first block and that the
> > complete
> > summary starts after the header and fits in the declared log.
> > Document why
> > the lower header-size bound permits the historical format without
> > ss_cno.
> >=20
> > Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> > Changes in v2:
> > - Fix the NIFLS kernel-doc typo and document the historical ss_cno
> > lower
> > =C2=A0 bound before validating the segment summary size, as requested b=
y
> > =C2=A0 Ryusuke Konishi.
> >=20
> > v1:
> > https://lore.kernel.org/all/179621427629.2668950.8242567196312880856@sk=
ku.edu/
> > Review reply:
> > https://lore.kernel.org/all/179643157802.1720721.3384841973123776085@sk=
ku.edu/
> >=20
> > The issue was found by an LLM-guided test generator that we are
> > developing as a research prototype.
> >=20
> > A reproducer is available on request.
>=20
> Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>
>=20
> Hi Viacheslav,
>=20
> Could you please apply this patch directly to the nilfs2 tree?
>=20

Applied.

Thanks,
Slava.
