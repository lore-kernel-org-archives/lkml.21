Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472032;
	b=n6I4JdT9dlLs62oaxzDFbbL4H00xabnHKFkfHeIYJS0wg44mBMuWaXYb6WYWMV6RpMR0
	 8etVYJ90DxpqKthFTYQM2MHK2Zdsuug333UMtpdog8vMZgH01vaGXe4VQmioUYxLLBJsP
	 xoSwd0wOL3wiDw+FuulRzO+6JNs9wo/60slGPkb3ZnhZejEUZxXryabH1iYp7nznWPLzb
	 S+5DA8JOR2UvH4d11PnmqcRpwZmEDX+W7mBBAYBQRr11DqjofFrhyvZFZkxnaAQNu1ruu
	 dXQq0dj0OF8fONOJXXJGepcGP0qQKGE7uKYI6yiZQTljZEegU0iWOaKDdgWWxJ+zrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lGH1t04N1yz5D6T8rnrMzIwaYZ/RgcBXe842JEjy0aA=;
	b=XDVLhq7LZF6jLkvdWXeT5HpIjhxe41zuDIWSJUNe362tbDkGfvY6cW7N4fp8i2avOPgr
	 XX6D5aiMqZu08EUFgdMkJHyCufYk1Ee3HhRDTPlERGmd1rbOFWTyunHRG+4muuo4Qn9RV
	 u6Tu19xvZ2rq+SrxQW4J++hngPZ+yUjeiB+vjJl8kjZhq3v5DFjI2dbYmjjIUc6LXymHA
	 0/DvEeLROdyobNFF/QWz0B/0dD73SnN09CtTMkpHIMHfvhHqqWGOhGNfnmonL1C73oT4q
	 1T6Fc11S4k5/lw4MPPTZ+hcI/V/xU1YAhywNZJqHPhLv4ITV3+/8ye/LKcVSCijnlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FMMW4W2y;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF113606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF113606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FMMW4W2y
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so5006901cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472031; x=1798076831; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lGH1t04N1yz5D6T8rnrMzIwaYZ/RgcBXe842JEjy0aA=;
        b=FMMW4W2yqCKjur3hBKgUMmQ0KOvNjiZj5pKL3lKAWYgpP3w/8sRTqzF5TekFgmG+X2
         f+u2GObYs9QEoNANDB8mW2yshbge2ZH6bb3w3gRAI7N55i13TCEFourapveaLaYle7tm
         mWiIT0yfEMP3BSvl8sFh51s2sfKpxaHtEB5CeOLTKH4aAOP858rS5fIcEL+qK384g7di
         knJl0IPNnKR7W8R0Q1V1Q81HWcSB5dTDy5Pu9IV/GNJ28J9kBZL5sRiCljyoSJMtYFsY
         bqXmim/BgMRbirdEkCHXw6pVVARBFFwpUt1WZKnr1Rbzrp0emBjpRNqpQ2F0ghCiIJjL
         39TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472031; x=1798076831;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGH1t04N1yz5D6T8rnrMzIwaYZ/RgcBXe842JEjy0aA=;
        b=OvRRZ6aXjFu+3Zduz6AISrSz2tFysumpM+6TSDavRx8y3eWWECgUBNuPyR5aJ0yzXQ
         z/ugoHU0OwFiwaQm/2ArXbtSULndyyFI9KbVfQDvd7CKc/RmJodvz3X02SSId/Tw0Oo5
         3HuZLuXMf9cOFzCR9bwZs5X4es93zN/cU0oOO3WQL3KdcD5QHXd7HJXdG20ko2bRZBXX
         lZIr8VfdrRyA+gqmSligZTQoawOcHs1cAY67pVsjrnOWia8vB11I237rMuMnS0QkrCAw
         uRj5NBLe/gMiWW5/3uBiXaeDoCy4zux6cdEjWUXZd+OWpaTXd6ihI6vsUxXzQuE9z93B
         9gkg==
X-Forwarded-Encrypted: i=1; AL+hErFE14sXdyg8Ltj52kfW86gk+81F97HCjoIGIHI5SQEv1Oy1svJMw+vIueUql/I1VDfEGMznkm1bsj0W7WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDt6R4u0klAAWoSWqUAnzO3GGzmRLcMMp2wAMg1jLIPHPoFuAi
	QUizPIMB1mjYTWWqLNaIxTrP5wHQHZ7L0imy1qe0eBs+/+e+j7NjgrGeOrmApxkOt4/f8FvqZc3
	IqF9yF+pxTA==
X-Received: from qvar16-n2.prod.google.com ([2002:a0c:f150:0:20b0:923:e130:3610])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:570a:0:b0:560:2272:593d
 with SMTP id d75a77b69052e-56050a414e7mr2054401cf.48.1797472030610; Wed, 16
 Dec 2026 17:47:10 -0800 (PST)
Date: Wed, 16 Dec 2026 20:47:09 -0500
In-Reply-To: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217014710.637711-1-willemb@google.com>
Subject: Re: [PATCH net-next 0/3] net: dsa: realtek: add RTL8366RB QoS and DCB
 APP support
From: Willem de Bruijn <willemb@google.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
	"=?UTF-8?q?Alvin=20=C5=A0ipraga?=" <alvin.sipraga@analog.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 01:25:35 +0100, Linus Walleij wrote:
> All right let's spin up the Sashiko (+everyone else) review
> storm of this set for, realistically, the next v7.6 kernel cycle.
>
> This series implements RTL8366RB QoS classification and DCB APP support on
> top of Oleksij Rempel's shared Realtek QoS callbacks in net-next.
>
> The implementation uses four strict-priority queues and has been
> validated on the D-Link DIR-685.
>
> The series provides per-port default priorities, global PCP/DSCP
> classification, switch-wide apptrust, DSCP APP add/delete and four
> programmed strict-priority queues. DSCP ranks above PCP, then
> the port default; ACL classification stays disabled. Initially
> neither DSCP nor PCP is trusted.
>
> The shared DSCP helpers select the highest remaining APP priority and
> restore the initial IETF mapping when the last APP is removed. DSA
> propagates global DSCP APP changes to all user ports.
>
> The shared callbacks use IEEE 802.1Q traffic types. The RB backend converts
> these to PCP-numbered hardware priorities and indexes its queue map in
> that hardware numbering. This follows the conversion boundary used by
> the proposed RTL8365MB family QoS hooks.
>
> The four traffic classes use hardware queues Q0, Q1, Q2 and Q5, following
> that layout in the RB vendor API. The common IEEE helper groups PCP 0/1,
> 2/3, 4/5 and 6/7 into the four classes, in increasing service priority.
> Linux is told about four transmit queues.
>
> Example, using actual DSA port names:
>
>   dcb apptrust set dev lan0 order dscp pcp
>   dcb app replace dev lan0 default-prio 3
>   dcb app replace dev lan0 dscp-prio 46:5
>   dcb apptrust show dev lan3
>   dcb app show dev lan3
>
> Trust and DSCP mappings affect every port, including the CPU port.
>
> Default priority is local to the specified port. Empty trust uses the
> port default. ETS, PFC, configurable shaping and remarking, and skb
> priority transport in the RTL4_A CPU tag are outside this series.
>
> An LLM helped out with the series.
>
> ---
> Linus Walleij (3):
>       net: dsa: realtek: add shared DSCP APP update helpers
>       net: dsa: realtek: rtl8366rb: preserve per-port PCP in VLAN member entries
>       net: dsa: realtek: rtl8366rb: add QoS classification and DCB APP support
>
>  drivers/net/dsa/realtek/Makefile        |   2 +-
>  drivers/net/dsa/realtek/realtek.h       |   3 +
>  drivers/net/dsa/realtek/rtl8366rb-qos.c | 402 ++++++++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/rtl8366rb-qos.h |  23 ++
>  drivers/net/dsa/realtek/rtl8366rb.c     | 322 ++++++++++++++-----------
>  drivers/net/dsa/realtek/rtl8366rb.h     |   3 +
>  drivers/net/dsa/realtek/rtl83xx-qos.c   |  78 +++++++
>  drivers/net/dsa/realtek/rtl83xx-qos.h   |   5 +
>  8 files changed, 705 insertions(+), 133 deletions(-)
> ---
> base-commit: e6ff604b0f68b5bfdfd24ba65e2c0d7a3f4d5f18
> change-id: 20261203-rtl8366rb-dcb-2318a5c3c1a1
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>

This series does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v2.

-- 
pw-bot: cr
