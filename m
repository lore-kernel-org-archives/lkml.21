Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841473;
	b=B5djFHhmGgwUKDdTI2+amRTZ4eCkuDVhhFzegRBRWSLbnP6WvqBLrCKdHaxI/axfbDao
	 9v6/MxZkiuHUyaFqRZHhJLkmV06xjnpWmMLMA3+/vWzjk9vy393rmS65yHH11HZcDvmwE
	 OgHiU4pofPj9SiSXCHV87ABRqDZo+ejGXxeGV/yjJtSXNBBZmHPt0vJHvnYbrTW8LGVFq
	 pQjccr7ZmBCpyF31rk59PKOKBnJ+FhJihchzg/0ht7aeYwW/lvmnC3hzadA/2lOwzVLn3
	 nFxO3hLmkSXIxhQtuAifhN/YVtrQy03lc6+hXNoHEt9FIl5C0V7HwMGAxRou799SIvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
	b=Dw5jMvbMCld45S+8cOTeHBku1/bxPCK5Iv+dDBN8LFkEvjp4uHVZMAgKHwt+67stw75v
	 2EdLQKsrfbyJC7cBd3AYi77WLbwKhsVd3j+in/07SkyM1Obpacd5h6MNGdHBHIMwCZjJj
	 YMcpagCWhd6wtYsvY4cDpLcKt2n4uQ0KuTdR/29BONi1LNIf+p8xcRPJQef9c/FupSuvv
	 QhNUbKwtYXLzqm+kpmejgfwmQ0n7KgLMaRSR+/enow81Mk73WkskCaBgWqZWT4tYz/Iba
	 Ep/ma/hpKt8ovqvpApKRHEPnCHabY8gSGE5/v0nJiGXRGv2RpFNnTa4kc9F75qM92CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SRPizI2g;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA35606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA35606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SRPizI2g
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c52640e8b95so241830266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796841471; x=1797446271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=SRPizI2gbHEginn2SAcNscpmVvbpAkdh4H8TW/I37JAHFxh4WDL7KWfVTUBwYKRdCG
         0KcgVLnzUysArde2Xgb1vFE2XXlxzVAN94lGKYq+CqtMvLKJHfjkxDeYwHY2A2iG75aH
         ja8+O/gok6sEh2cDHRESyh0otmf6TCIXC5kzk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841471; x=1797446271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=yMvhPLxQ1EPYQp/nYDiTKcA+L7C1z2A9YOHv/yunHVk1LHOsVomvhwfj7NmoQUhtTK
         EtJ3EH7Unh1elLo5EpUlpC3Qs7bDmbA5M7ECW/zg1avoe2hKt+d7Qwe7XuxwsN0epP4m
         KY+ypX0WriB0xFWh99bDhco1OPXsJBRc0kxgmR+jbUXfPyYZqusNE3O9VNbNEN143g4Q
         z+nZXZlXGO99rqE59DIImG+yj/0Uoz2Lh+H8jt9vAdKPVbof9ejHeiaSCq0n/99gIheO
         3bu3kyqSN6MxJUnWp21GEF0Rw5VAnQyd95Oz0lNhCdGmLCDd0OQoZ6H7kj/HUyHjBX4g
         KTcQ==
X-Forwarded-Encrypted: i=1; AL+hErF85hKkq2FzOS42v7WNt0WBGNHtqAZaimxWEr2/GFNJZNspoc+JxW2VVLY3aBndpjLlyo5TyrRSv8myhFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXRlasxCrEXtQTFApUHVmIky0aqVy0Ys6RHzxyx3uShGe1V37C
	h0nLJ9ReewHacXbdlgmkr41cumA/R8Vk2DdLC27qfPgfU+J1961nXisE8X3kCbQHQymibZGK/nc
	fhUl7i2f1
X-Gm-Gg: AZFdTZe0KrN6YkDwJ60cK4cy6mQfIR6UcSYZufcoE5algjssNiO01goGl7C2AsXq94o
	PW05C4Ey7ld5ad9NGspxAAjBUsMg4QDKkEK+FfTasuWXNz/v1cfEhxHjwBHPhmkaxsncCHxr223
	85GrdBdR4/2cf0vFT2W2dKbmuPExIO9J1SyYSt1857vbuKXzXwc3VPQhzhNrtpa5jxsKFs3pzru
	1kI3G+6xBty3JZTVat7aYMffR7Q4K6pm8PM4hlaP73pYtsyWFGWMTeMVX3Lf87E3YhDB94bMvSo
	yuiT+++QXcGgDcH45zEoToc02qkEC1qywiFr08smUhGep0MH0nf6N3/u5Bpjc/DA/r7dvvtVW4w
	/2dz6bffrUowOEY4JFaN/ok/eRGPQx447DRKazD/FBYA6Ym8/Be00+id8XttvQsYENOyUZy8PEI
	E6uNWjAYL3bC8fsysh5vWdqFqEKrHmUwpPi7WL42Tlh/oftRoyGyLFjPLrlRL3wPK/l1xORmofY
	E2S/YYI/xD07Cz8fA/NnDLC4MwMrB2A/XhNWPWyqB41PY9mleAAKR44fMl7rxquyMpmS1XUpEl6
	sId3Q3/ods1OjjrqyWrrGmYufsX2of75yCMYhLfL+lmYfwBLoVgCEcgHld+djzAFEkk=
X-Received: by 2002:a17:907:3f8c:b0:c51:5589:355f with SMTP id a640c23a62f3a-c5595cf161fmr320179266b.5.1796841471391;
        Wed, 09 Dec 2026 10:37:51 -0800 (PST)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com. [209.85.221.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm103039966b.34.2026.12.09.10.37.48
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:37:50 -0800 (PST)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso788004f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:37:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHk3hScbo2J0VQyrGYUqfe/6gpZGygAs8tG4lrNas+NYmWqRAJURBzC9YSGGiURL/c82ZaRnqU5VVjDDrk=@vger.kernel.org
X-Received: by 2002:a05:6000:29d9:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4e040259e0dmr5289829f8f.5.1796841467707; Wed, 09 Dec 2026
 10:37:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org> <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
 <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
In-Reply-To: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Wed, 9 Dec 2026 10:37:36 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
X-Gm-Features: Aa3M54r4XwUYSo7zcH_F9eUjrrHhL6iI4J0m-OJ2qN3bkLIhesvRX7W_gHkpEaQ
Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tudor,

On Wed, Dec 9, 2026 at 3:45=E2=80=AFAM Tudor Ambarus <tudor.ambarus@linaro.=
org> wrote:
>
> >>> +  The "host" of an MBA instance has full access to everything in the=
 MBA
> >>> +  instance. It can access its own private set of "host" MBA register=
s, the
> >>> +  "global" MBA registers, and all of the "client" MBA registers.
> >>
> >> would it worth to specify that the global registers are read only?
> >
> > Yes, clarifying that makes sense. In hardware, almost all of the global
> > registers are read-only identification and configuration registers
> > (version, mailbox count, per-mailbox buffer sizes, etc.); there is a
>
> Can configuration like google,{tx, rx}-queue-payload-words and
> google,rx-payload-words be discovered by querying the global registers?

Unfortunately, no. They are a property of the remote firmware. The
global registers give us the total amount of memory present but the
protocol agreed upon by the remote firmware and the local processor
decide how that total memory space is divided up into messages.


> >>> +        mailbox-array@5240000 {
> >>
> >> mailbox-array isn't a generic node name. Shall we use mailbox?
> >
> > I guess? I don't feel super strongly about it, but to me it feels
> > weird to call this a "mailbox" since it isn't a mailbox itself.
> > It's just the overall container of a bunch of mailboxes.
> >
> > Do any DT maintainer folks have any opinion here? I guess if I
> > don't hear anything I'll change this to mailbox@ as suggested.
> >
>
> yeah, I'd keep mailbox and mention in the commit message that the
> parent isn't itself a mailbox provider.

Sure, I'll change it to this unless a DT maintainer pipes up and overrides.


-Doug
