Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507710;
	b=TpnoZqNb6QjwiIV9lUaLR2Qa7XZ22bz6mW66ySM66ER7fY82M/AmwHmrGDMVWJcnX9KE
	 wAUxuijUOminpxHtDZmVqVG65lZG1ZXOZqtX0rrHKq5qv4YiurIFhgs9oOBZReJV+lNXy
	 p0RuSvyR/ji06Snb3T9inV888HtbGqp/+Y6EMHxrElJVpk1bOdwwJIDRhmu9uzdlNG7qj
	 A+FcBp27mwqdZvHNTUZt3uqReygEAqLweAccKpCBlSe2CsJC9aJboOv4DVyBOijIOEMzx
	 yASIN/RYVga6WQ+i29K6g82h+CybBMNYM2S0gUNKVfBAr+mdANOHccP5dhtEJIP3+Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507710;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=3O8sV7ZlBnqPv95MS9n6wiBe1whdStl36X+gW2GFW+PYfXPLO5ww9NIRQi5/ePhh7Rj+
	 AT570IMEdfp1sMLW3cpEbbac2cSmOXO2i91MuPuQqkA8x8WSfV4byPhbI1JD8t+LEAggO
	 P/fSwKr2Nd5p11Za5cGajk/1TcxBbzcDxY5BXIqh030otf0p+jDOsY0Zn7cGyt6o0fy7S
	 0LNGICeauyx32rr7dsmlp0uENccULqVOfqcy/J1ogOeDWZkkbu8DO8IpfaswmEf8fSVYa
	 dk8iN+8GNvAWT4EFQqyT6/y+7+TgkyN3DvVGsMzRzNz1DCEc5o/bok8S+mUqn2OhaMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="gihU1/7B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28AB606A329;
	Thu, 17 Dec 2026 11:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gihU1/7B
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:b1aa:19a7:7038:191f])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 38A402004F0;
	Thu, 17 Dec 2026 12:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=gihU1/7Bnw952XH0ysFzzPWEK6qKw4qHydSCU7mJhtj/9OiOFaP20bgBh1BJI7VvH2mdER
	iRX+Dz7ThY3Aqo/7+7ykYOeJE/UK+w3fI2IngtvvAiPhb+CObmZdUDxsKjMILdMPckNjmI
	BLw44fh/hM7lExXTTW7dySzpzJWRrVlRNlAyo4hx6vOsNoPCS3n9H2rnUIRunXjmvJZA3S
	XKJwZd+IU5Kl50Ys5CWs1c5NvyxoyZMME0cExyKUOAgiHqAw1AODVAzXYnpcRMe21boye4
	8Z57smAfqdD6lrSZf/DAJ8L1z6ITgfTLatWRj69QPftRMlveMT+PtIoIawaemw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797507706; a=rsa-sha256;
	cv=none;
	b=VqUREd6jut098I2BUfwHSr6X6v1D+BTqaUYFH++sKuwP5DmxhxJUVlEabdcHHxKBD1g/l8
	x+GcrmBKcW92lfTFf3M1zSdCjuUlTspa/kH1GkpakkeNQRxd+yxiKQY8CtzMK0IBCSgwzN
	eoRge+rc0D7NXISoYyungtbGKuaclSVRCnVydkn/JPlhR+PIEDmQ14pe/xKbFEAx8TdLld
	a7pkHXHslcU4sAAv2DjAv6aR81FtaEFPyIdEAI1XF9XYTAy0nx0tRWLlY+5INzsE5C6Bol
	O1cxRfpYbi2vSgZtKts0pqJh3olvlRws9CikmjupcYJlrHRk1yCpe4+iODmUnw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=WCY+z+vBQ5JeBvUtdXwK5xrRWiRJ7qON1fRI6jIgSxf2NsDOTYiuN29/9dYS6k1BiNyhvG
	24dgXI/qnpOh9Yx6y16qEaVI0+5ihOqmLzVpq13HRVfK/FZ2WTtE81Ecm9VUoz+LnI9vAR
	OGQtmRGhHvD1dQ2I9+m2Md1a8PvCes04ne/O+V5kZeGQTtCuV4robLx1kwH9bFtxa7qhnq
	+uA+wQcGs9doQeM9g2SA5wgNxXCXnt3BLDN82eIWvicTe0n1hynDTlErwkGI6uRTWrcu6u
	LutC2M0j7APf158lbLje8OBPuk8DLe5M+GELmgMXKQI3Jjpl9WCIYGegMekVew==
From: Freimut Diener <f.diener@pengutronix.de>
To: wens@kernel.org
Cc: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Rob Herring
 <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
In-Reply-To: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Date: Thu, 17 Dec 2026 12:41:45 +0100
Message-ID: <877bh8t9qe.fsf@pengutronix.de>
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
Content-Transfer-Encoding: quoted-printable

On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
>>
>> Would it make sense to demote the console message to info level while
>> retaining the warning for DMA channel acquisition failures?
>>
>> [...]
>
> I would go further and also demote the DMA channel failure message to
> info level. There are platforms with dw-abp-uart that should have DMA
> but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> impact actual usage so it shouldn't alarm the user.

Regarding the second warning, if the RK3399 example refers to the
PL330 limitations discussed in 2021 [1], I wonder whether a change
along the lines of my 8250_dw patch could address this case as well.

With a firmware-independent way to check for named DMA mappings via
a DMAengine API extension, as discussed with Andy [2], we could avoid
the warning on systems without DMA mappings while retaining it for
failures to acquire described channels.

Would that be a reasonable approach?

[1] https://lore.kernel.org/linux-kernel/2163516.Xs4XyuuM7S@phil/
[2] https://lore.kernel.org/all/ayEsfsfHKgkOdvaJ@ashevche-desk.local/

Freimut
