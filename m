Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225221;
	b=zGwL1Idr9gFhyhQN+RwI5FsaqW8/hyAsCzLuNzkkrLKvXJl0rgz1NO6ChlQByrW7bHuh
	 yfBCbZ36w1Mz+Zl1jSk0Uq/WrlvhdGL+XVhQo/WupD6hjSUPEJLdYXDeRJDWNfiOyYZD3
	 xQr//YNC5bLffG496dj5YJ8wKwPRgrLCMcqbEIcw8JOXMfth0qQLhY3OE/mNwBMD8gqa+
	 a8M1T7ujBQo+wNvpsAwbr3E6Hwebdk1yTtftRNR4jJPTG5YlhGD70Zv75LCg32aZS8ozn
	 INlCb/UykIBxZ9+eCehqBj9FnyUdNFsiZA56gbLoOVMZJRCxWI3oqIPch58ELhnf6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
	b=qDx6w/YIBrlBtLsCvV5Efigb7n160DXjGf12OGTUBFQNm5gpwcEa3hj6rjGavgataOFh
	 RodrXQWpdcYO5f2CrlJxz0G2QIkloWIjSvF0Lqu5MOg/lhZpdJmYXi/qKMJNkaaXCV7dq
	 DhfvMZn6wa6uPnboDHNTnnMJ82h9Ym2aJTJK9EVvkK7JYucjeofkBQxAdU4L85Ns6IwhF
	 0RgVF1Wg/QmoOdpvck+hudvrIFDatC3Ur5ixq+syD4EP3+m5UodWHc1g9ZYakk6Bd7GHU
	 KZU9BipWLrfp/mbNVAO3JVvuc7/967Rg5hsjHkGOrbWXPRlpSPm5ScRuvOngKO1VAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA3B606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6133007f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=CZY057FwNYL887xdHmjNo7/m/1Xq1NkUgJYfO+YvhSGLsoo/LXgtZiyHkFzLOZ22z/
         2JG1xQgtH1x9i3ctJGkWj/dCx2zA+1PljrvaJ1rJOoJMGh5Fvl0wayqN2qFBkqCUTqnD
         SHrrVXAEBlcO0cyDB41LVtNE7NwMKpfmh2dO05tEU9jv81yNl7DJdiBaRs3yWQTNNr6d
         78K8XF6gEDIgJAZ6lNJMJEzWlw7W1TsWz8VNbBNOUDPx7DaO2QjMVewZWd5cqK24VhTJ
         PffrvnrtSBwuYGsx86aZXEkUd5YvO+nebNjzXnNTD/rb0M8Onc4PuY/wACxpqgeiEkSy
         BtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=eYvQ8csqfNp0IlQ9uAmhgufCH+QC0KMF3CtYtggF/mzE9xDz/cbt67ZfLdn9POUTOO
         1cHuRCmcx4hHujNWTD4Gy4aE+gPsLD6OnihmhH8h9BECLNckSg9xBH/R+gYYWpFblMFE
         S1VTTJsutDSyfZeULsvVJCJO/GkAF5OB5DxOaPqRmuwRHeLi7HcfcthwI+cis5JI50L7
         IfkNjGOicrhlvta00NCf3mEX9Q0YgpiOM110gLGbDrgN8HlWTSMLvZvsU+v0TJDZyM8t
         S98G0mOhlnwHfxCYzsXjHLhMo98w8RO9+oo7UWxPyV2+dnHShEN2u3ooGZZoKkJPQ8Ih
         bzlw==
X-Forwarded-Encrypted: i=1; AL+hErFRC+fwFTl+qGO3EEPImvlp9SeOityaFt8LzvEUU+YLXLDm+HyUvbTi5/AHnGUkALuu9PRX/uLq1UODLt0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UEA5gUHvSNtuuG955Gfzp5+zOqLCepOx/MXGPmKlk9BxZ4P7D
	Mw2KJ8BbT3HYMdUia39P6hMpsZUGVBIMut7Q/EElQj5VMccg9Oslm3I/
X-Gm-Gg: AZFdTZcid26YNJeMf/+XVAaxFGG/pIzWg8HRZTHoDHj5lmFITGZk9ZXTeQ7W/39LvyI
	4EvpSvbRHFN8iK3n3jn0u5uhGz80m2E0zcf0WcpCyZO7ohFykcG8LRF1s6eJlG0bM8TU4ee4+87
	4uVIj6ZMdceKXZzBxjkhCH2IAWKZZvbGHMEXW9dELCFRzWc2kxDaSJmeo8AW58PSG4rh+jqoJCk
	qKSWmoQSYfqbr5yJPQvWsBewI+BtZtaA8ARsjEqxNnUTxwWpB48lhE0JMHsOGQxJxgQVksatwkj
	0GJf4G7EspY1Kmt1TksZ6mnZA8TigdOKDNAEk+BEEh3vQuLgWzr53FtC4OQ0/LvuXcWGt+Sj8t/
	faEbVnkLCWPvb5lUgzwFu4NLJ2XUlQ24qna21tpev1aEbLTi+U7kd9+fArEqbN0xSqKbjXABcEl
	Z94beWXZrDimC6q+gcdhZxOJsBRf0/SQ1/x7YT3l/q3CjyQQuIXhYHh9jFUD6ifENqQzt1o5t9z
	6sof1AuSqYqs2qq7WtbDQWaTTfzwxH/EJ+UjCpDi1psQ9X9D8uhVhhP+X4g/bulYi2RcX3q8ymw
	yxF2fiebmzaXZuvzDSbbptuxhJDBVU4cQoF+CjFPVI3TfE0skd6Xc6d/EnTLiVkt0jEB/yP9v7P
	LSPPgLcqh5kzrSRozJrJdljwx7dRoB5zh67CS2YQRR6ZCMPPP3DOYc8c664hvaYS7Fgb6YT13y0
	jox/DizxscgtONtHD1a8uj0mUcnCw5Cvs2UBN5AMp0vOcibdgyCnr+231cr32g8NtPO8AaHJTVE
	mN+Gjfa8LsZd3DZxrv2XcrHG+enHYshqGBi/1EI2U8el3zvScHiPXOaLsWC9Sya
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To:
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References:
 <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20




