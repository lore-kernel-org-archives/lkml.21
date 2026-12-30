Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637771;
	b=D6jWPU+g9TXuCxZaxPT0jiS4PL2jgROFyc7xh8TW937pTyeDGWtxThR2omdszyNA3Dlr
	 dvAflleThgnikHppnM156n02RW9UuEVzAq/GAQJufJGLAu/MeBay+di672+Sqj5dHHqbP
	 d9mS0sLdLZ5zTxSGPLGY2oGf+eLxb3LokjiZq4o+UWGB/TpMGHNZWuLBFEhsrJFAic+2U
	 JYSDKbbbFI5QwPWTxGSoHOJ58drGdUX9EMMrztdndNM/3Y2ZBu8eItvHJZ69ZM8Sv0slE
	 X4mRTDf/qBrf9b3H3OI81iJ2UlcOcb77C3ihg01xNZQpVsxmHkYtfr9xw9WdYlOiVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
	b=3qPpqNsMt8KgQhX1myWY+pONYb3fsnJJHll+IN+HbvOP9q/Wl+MGLj+ptKMbwnFfl9Z4
	 Nx3OCWehAwkd7DjuOQVL59GNLg2dyZQqwNCh1wDwuTO+vewF3UwygzJDtZ3aRQYZ2AEvv
	 hXk9GK921XI90QXjdFgPNe3I37u+3TcvU+0kdQd+B2E/IyTI7guHBEMf5mVgfsvIlYUAK
	 teDDZV5/5qUbGSd2iXiDLcmL9haTU9Jbq9EtiZVKspdF52Rdd9Unt6q4/GpZviHw+V0GY
	 Wa6nZ7omUe7MmYKWKsM8i8Bgdccpma1CGJGKpgl2eJNbNmOeWEJTrNYN207RBu3ZpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUKLUnql;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA10606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA10606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUKLUnql
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so4763003a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637769; x=1799242569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
        b=qUKLUnqlPHRILEVQgZK07UEjCUs0MKbPUBNlPSb11VJO7SMZ2e5dL0kdNPYy3oX8Zg
         HbcqwI9mMyYSR5Kc5Meqk+GZmeP0oe5KMKdJwmKzsiw8575oO2AGh8FbMMX0i/ANxpi9
         YcaJLZSIxwTNVTljV5uFUiP3pdGHHL1Vz67EzOZAWU7JePlI3FQNa1DyrqtnV7Z6+vAQ
         3QEJPEVbQriLCHBI0467EgvF7Btpr3qerZ9p4UMo251RVnoyTdvJmsFuc/dIBKbWnpBi
         EYVPICzSl34oDhJo6oplAAZFivPY/w/MThq+zpQEXhLYtiJ1oUY96m6NXxx8diz27/SZ
         x8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637769; x=1799242569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
        b=Jx2VIV1NFmuWujCXIFEJLZPxhB/u1YTTjCTEV7bqBgvUVZCRExQGBhosexpBaimwx+
         6/ujv1K12maF547HtUzYAc0x961HZOUtM16HJmjpTbe9akymVE2N/DWj9IaQRpWcLIhq
         1UaoAueJTnSscfWyJStnqE+2lgTbGjNBW8p9XRArJj9V58CbYa4MC8gH3mXNj3DagsE8
         fp4VDfR7iEAEp92m7olHn2HkHhJjPbvS3CnFubfzizB8e5k6v5kDIufb+o98hrF7ORhi
         8trWwqbgmpAxx8hy0QSS8h+wQwOssQrCWvv+AVnOUDwW3OPTAS7LNyvxnyWYvKy+B9pK
         qgRA==
X-Forwarded-Encrypted: i=1; AL+hErGNhyIHDt7u+zAfTJpXnFx597+NBusivYZJMbHiDfg9Tp2x5UcwEJT7PaxYcVrz5KYR5Nh+OVtRcQjriJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA/wNvAc5GU7OWtLK0BzsL8hODyIHs0eGYKtI050ZE2Xd2boJ6
	gizRu0ENTM/8LreYmXk3bdogL0cYPIa6gwZOPpYy1UjRoBNMpqnEOOtg
X-Gm-Gg: AZFdTZfygM7t8N2422X/s0HX3z32naCYso+/I/dzXHYDTXhG22ccJcSQKJ3xop2VUIj
	wsew6sJXCP9mveBX4kmFnm1tAcyZi54c8HmP8DO6x5/zjG/1ZO26VFIJvUXfi6SsZn5+4HpHdME
	YwAHlejzWap8eX567J821VYZ4b2jfa2Vxj8txq/kQv1jtxhEOOXCycK7jVBrgIs26rkDa+NpUIK
	bVRHWzkb9gsFIhRlWck+A0i9fejgufnJhadEQoaTisTYSOrg2oX8uFxQfFeCKvUkS5C36lzIiRK
	5O+pGx95ecW9av2vexagyxJ6CyE3wdsaFvEk9wz8CEKx3WLyB93/s15WVHUq4Uur53TMtmHWjuL
	qajU5nIQBlYd3LkcRZgUgmA3snF/pPCstlD3ieiL1o1vhRbnfd9GvEF+3nCD18O4rc6t08hhTDC
	ihjDayBfSFNfEtE8ldgwMz1GMJqX1GmTgLjcNx6j47BZWJgzzNeP5q8pHYndPyKeoS3wSh08toy
	ErLrEoiCZFrF6LnwVPAiCVcD5UQ1T+lCEi5tGUXNbu/DKMu295kzZj/w743rzUZJzW/Yi0APUnc
	SoP9TjKbcNaSihqiZM3JzqzT3bB+X9mY0+SPZb74snOSa7LAXBQi8JkToKgR4UxSgpbPAPmIOhG
	s
X-Received: by 2002:a05:6402:1ed6:b0:6d2:a41f:d080 with SMTP id 4fb4d7f45d1cf-6d2fff8efccmr13995600a12.25.1798637768728;
        Wed, 30 Dec 2026 05:36:08 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm7272221a12.10.2026.12.30.05.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:36:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	f.fainelli@gmail.com,
	florian.fainelli@broadcom.com,
	jonas.gorski@gmail.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: dsa: b53: enable assisted learning on the CPU port
Date: Wed, 30 Dec 2026 14:36:03 +0100
Message-ID: <20261230133603.402089-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179862879263.2435140.7388729602025454213@kernel.org>
References: <179862879263.2435140.7388729602025454213@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [High] b53 and bcm_sf2 do not isolate FDBs between bridges, so the new
>   static CPU-port entries apply to every bridge on the switch that uses…

True. I tried it on the BCM4908 with two VLAN-unaware bridges. While the
second one has an address on a TAP interface, a station with this address
behind a LAN port of the first one answers none of 10 pings from another
LAN port. It is back as soon as the TAP interface is gone.

b53 has one address table for all bridges. mt7530, ksz9477, lan937x and
yt921x set the flag without FDB isolation, too. It takes the same address
in two bridges of one switch, so I would accept it and describe it in v4.

> - [High] The stale-entry bug remains when the station moves from a b53
>   LAN port to a user port of another DSA switch tree in the same bridge.

True. DSA does not pass the move on to the first tree, so the flag cannot
help there. v4 says so.

> - [Medium] The exclusion for switches without Broadcom tags exists only
>   in b53_setup(), which bcm_sf2 never calls.

True. v4 sets the flag in the setup function of both drivers, depending
on the tag protocol.

> - [Medium] b53_setup() turns assisted learning off for the BCM5325 and
>   BCM5365 because their CPU port "should" learn by itself.

This is still open. On the BCM4908, learning on the CPU port did not
help: the frames from the CPU name their egress port, as Florian
explained in 2020. The tagger of the BCM5325 and the BCM5365 does that,
too. Jonas, do you know if they learn from such frames? v4 leaves both as
they are, only because I could not test them.

> - [Medium] A peer behind a foreign bridge port can now fill the switch
>   address table by using many source MACs.

That is how assisted learning works with every driver that sets the flag.
A station behind a LAN port can fill the table as well. The bridge has
fdb_max_learned for this.

> - [Medium] The fix does not cover 802.1Q-tagged traffic through a VLAN-
>   unaware bridge.

Nothing goes stale there on the BCM4908, as it does not learn the address
from frames with VLAN 100. After the move to a TAP interface, all 10
pings with VLAN 100 from another LAN port were answered. Between two LAN
ports such frames did not get through (0 of 10), which is a separate
problem.

> - [Low] The new comment in b53_setup() says the BCM5325 and the BCM5365
>   cannot turn learning off, but the driver treats only the BCM5325 that…

That comment is gone in v4.

The older problems are in the DSA and bridge core or in other parts of
the two drivers. They need patches of their own.

Kordian

pw-bot: cr
