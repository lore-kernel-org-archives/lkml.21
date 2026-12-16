Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436751;
	b=QWTATbGXI5+d8wxy6DEnxUc4XzZhURuw5fNwRIYHzJXoXuOs+ZOoOWk9nDQbY4byipPx
	 H6X+U/N5bDkx8htEgeijdw56hf3+xE8kV/Hfl+LuS0uIRM7IFPmixxYIcnOMK2fHjCLnO
	 /LUP9VLzfBavDq06trRX0NMHJLTpseT+yJ7e3Pg+nEiVVjqvXR5XY0U5sFDEjzHCuAhRr
	 v9iNoocpsFeKEdm6wriIjck1Wdka3DIwhl1apuE2iE73UzqskVw31V+RrM6VSMQGnD98a
	 3Ngb3cteniASFimHJpGSDfzRlSsBaClHF9+BLrn3jFL1778Ok5RqE0Ws02jke6nBHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
	b=rfV1r/u8DetssnxzkqhOwBHSCKgiznokzGyqSccaG0i4apNY4OlVhPziBDYpLuZUOiFb
	 3QAvlnIMTN2REXz6alyxFM1tuyxuFT5AvuJFSRhF3BdHVZdwh0hLfgfucFYydD3JfbKR9
	 krdJkBJ3Au4yqFLgI6udgHrzflm4li+4vakS65uBOeyuxvzgW99pULZeG+FulKblyc14g
	 Z6GCtTOPK1nKjVBdB8xY+ZDv6ZgrOS1zNwQ8b27icOPdLS/y8TIZP7PzT+e039IuabjbB
	 gQkfGRYaA543pFvJMydDvOV98eSq5KHAON1PCT2wbP2ZQLM3GEY14noAqKS+ZapTWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICcQMUH7;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BDE606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BDE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICcQMUH7
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b2069b8551so20306531fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436749; x=1798041549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=ICcQMUH7vB88yYUaaVVZdA4HUcbf+Bo+0A7VCKVMS8CbWuLAV6wQvH5Fccv7U+Xy1L
         2dUDYLZc8tAIt7WNWphqm2tajptVtBkC6IQf2uocegL//Gv7OVP5PjK4bwjK2mPcMcxe
         8T6XjCo9Ym1OpOgLoMkULXLGTx/1wXavuCo3yMJQsLOISden7GinSWitOZImQJKGXyMm
         spuFnY6rzLJgbFtLHBWmcTMQlOQclWylcLyGIdWDHn/29EieZTDyGAUnNoByWBOr5ABK
         NHRZJogPVO0gahCOrYQOeCfOM5OG/uy6N5VyrBZ5KtO8Q0N3UG3paaqcYFoH4BUM0s56
         jPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436749; x=1798041549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=rAtthCEpcA5VZ5Uv0A05R/IDpqXoNBmYJeeIbPwJFhpEXXxYxXPaojVY7dihOqdXkd
         vI9bamJbNy3YHNyvtUDOJPJw4ctZrj8wlTFf3hXTWOXHTkba+xmLUkaGl89gpdW4c7Rb
         ejjOmz5ZgV+PN+6wxcDEP0fqJWtlISalw2rCh0h08kzDJkd9RHkpUgFlAZ9vOU2g2T9q
         m7GkuZFiski95CNm/fS5Q5V/V357D1/Jtc3Y+HNQgihZsviYmz+hYYScFovrIbQcADlz
         hx545ipgahJ8gTnhvV/BvLz1K59TDJccUiEead4tWX5KjdkvLAI2ge3YQAR53bYpSes9
         o5BQ==
X-Forwarded-Encrypted: i=1; AL+hErHhj7jb/UUug5lht194lkmxBoxN/JLr41wgvUUvtsB/p2nN7P0UFgmpI6NAyMQ4eiC3mXZkayumdlo86Wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM/WqqXm7POOhjJXT4xaz/CLcUQGmEIHZQ9UY+zfyODHL5P7cE
	MZFAURpTN6DyqB03ZFiIgYlnuZud/5BIQEunDtxpygpenxV3r6k6vSYP
X-Gm-Gg: AZFdTZfBowBSWHuT/Qb2oDt+ROCsONklUa4/YdEGxcj0UnC6Da5mDIvVo6LGUIMuRfk
	uXu+28HdyafshBR6BaPkn0mvHLtWt06d+W0GYkGgWNtAoSY3XKecbKnr3yYIcymhFdvDOV+8e7h
	bYqUVl2ckLrTZ41UsRaAziiQ3v4bekAClHbdSyld+ybuSvz5Vis9ypNSHMbl2s7c5aVoJqieOOI
	NiMZecwfUg90wAbMqrMgDyPbTE078f7Th/D1Jzwe638qSqUDDY2kRx2BRVOn+PVz/w4hHQtwaUj
	3SpAnO8i6pOswJVRVIiVnmuqw91i+plo7HM/nDZpSipjcSMUumybbfhtfS/Pi60fgRsfK45kTCv
	UyXorPWnS4DLn3tvwPax5LOY9OWo2DMRzRJwTsp5NAaZZ74EMyg7VmKXBXR79YTloQdQJsbF+tc
	dMjxdvSwDCAISkJqEe1llFNzZd2GkNeYACiwWkPn7unT9y0dVx7rNIhLAc1KKdGfEw/aYVubN3x
	FExI6NBqNXQoIl6J8heipMCmC7HnGGnPxZu7mM548PUIg9YuaUFAjTSiIR6dU5ZLRCH5w1jQxvN
	QJurmnTgzeASNiHjZAmAtQXKkKYy4nAyNBXh1yYEZkJLmzqOmw6by03HJg==
X-Received: by 2002:a2e:ac18:0:b0:3ab:4f5e:3edc with SMTP id 38308e7fff4ca-3b9c930d719mr9981811fa.15.1797436749012;
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa8f2sm7478581fa.2.2026.12.16.07.59.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:59:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:00:27 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <368146494.20261216230027@gmail.com>
To: Alexey Charkov <alchark@flipper.net>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
In-Reply-To: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com> 
  <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
X-Bat-Referred-Message: msgid:CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com?to=Nikolay%20Vostrikov%20<anergo@gmail.com>&from=Alexey%20Charkov%20<alchark@flipper.net>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[PATCH]%20arm64:%20dts:%20rockchip:%20Fix%20USB%20Type-A%20wiring%20on%20NanoPi%20NEO3%20Plus&date=20261216163304&size=0&uid=1603&baseindex=1584&action=reply
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Alexey,

On Wed, Dec 16, 2026 at 12:33:04PM +0400, Alexey Charkov wrote:
> Why phy-supply though?

I used phy-supply because the Rockchip USB2 PHY binding describes
it as the VBUS supply. You're right that USB_HOST_5V powers the
connector. The PHY only senses VBUS.

I tested your suggestion on the NanoPi NEO3 Plus. The usb-a-connector
node worked well, so I'll send v2 with that change.

Thanks,
Nikolay

