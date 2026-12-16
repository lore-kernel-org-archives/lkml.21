Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408242;
	b=DZ4a2NL+/oU7LlrHsKXMuDf0sTu0P9cbKQzBKPk2cAG2uqHrp9gyQld5uPiJa4tnSxGo
	 T4rE8J37/D6RbAc/9ZxKSS15WCgptS6ln5FVRvKbkPkwT3lTfX6+gT+XtgelFUG8yno1+
	 TWnOwJWdTfC+Ay9PibPB9gebC5SqZHn/hKohA6gzfBtktSNRZj35Y2ydb04wfUgUSb9MG
	 xMZ6KCIOnjUeUCAsutYxOFd//aFOYR4En0EzQrx9VoY6r4fqk9RfG4bNx1RY/G0MZcHCi
	 a9jgNxyOdDJ0M1wdpjKjS3vgaKNunskc6lYOY1sHUzAl/nlnFWjh+fI/KdCSAIxIO6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408242;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d660gw6BUjXZib0iRQ/E7dv45lkCIBs1RO61TW5bTUs=;
	b=FrUwqx1u8twlYYmBYQFsKODV+3+DVIPdYsIo28pa03Rwizhi05pCOD/2OEFcY+9WMNOV
	 8Nb2dDCV6nbWpZA0WLNOhJIBspp8rUHJlqPFmNy92IPy1XXsyQxLzS98aKQZ6RGLtnvgb
	 w+vf1PLA/P4Txo0uO8eC5BuA3EtVIPEyQ7zCf7d6DIgrq2cNfIQPPPwMGfJrzHb1NrVG4
	 UWcUfs5ZoFFEX1jl41sTAGL2w2pceoWcW8k95htrF5dfE7h/T/faPfSKhfahsK75gC9L4
	 7VyuV2AsUbkNyDI6OYnUkRXihi9avjO5UbHSIigyAU8Ib5ZuhcCOwYrf1Q1wwWuXe9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BvFCtmYW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23A3606A333;
	Wed, 16 Dec 2026 08:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BvFCtmYW
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:a90e:9b50:4a3b:3407])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2072205A5E;
	Wed, 16 Dec 2026 09:03:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797408238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d660gw6BUjXZib0iRQ/E7dv45lkCIBs1RO61TW5bTUs=;
	b=BvFCtmYWIV9GEoSwP84cw/otOUVP0repsowG1yd7Mxar1cLBfZSgQaJfY+DHsUY6nWKB5s
	/WwAzl9JVVJfTVFkuGMXk89fKV3epjmxnHR2JxdQiE6tFbOy1/sc58hMF5pFX924dIf5dB
	A5U8xEQ53aSjZ/2FyfMjEvYXtNoDwdMhkztcehEutJek8rECk31nOEgfckxlWKjsXDui8B
	y4Fbs1K4jnjavDjaqOlqja/rhJEGDeE/WuP5ubT8WTgR4Pf+6iDSwVtUj5D1qgHJ0CQf5X
	QrEH30Vcl+GPFMeJXXp6ZNvWfwUDZMVkUyqBkfdidDBZ1AfrkNlyQYrAKs49+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797408238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d660gw6BUjXZib0iRQ/E7dv45lkCIBs1RO61TW5bTUs=;
	b=BL0KCVd5AKIApw8lNmqGOIQKVbTGiFisDDOy0Yexmy5dEdh0/SdLBFLTFsxNtOPHxPbFo7
	X81daV42ZwojIt8etCoKDaY/06nilwcwUZzSWaCuvLVLqp0xhLpRmEX5F+Tds3KGC0osHj
	ZierG/JTGQ1MIUHu43l2ZgruX14x4lW80gi3DNV51SWGON2Mxr8FyR8eG3bm5x+kP/yVi6
	a3WE1evMo6gmHzbO9GYT1LrsEdxD06R4uo55QdLZF15QN3aVr5DeyRUK2azGiFyyK1qGLB
	3VoSxBctR5lPLMBDQDmKbvReMdsT2y5/+d5vSVNU0tCBRdl1+8xTua2G96TpFw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797408238; a=rsa-sha256;
	cv=none;
	b=H4Pk1FA/QFGH/rg2RbKgmBRGBuiN5rN/tpVoTazlNCsT2C+t9oytMpcQJvQV9zI4BDtyM4
	6dgZ//97ReOsMAvTNvOXL6fG9+FyYp05mRSqVYPn2/HwvI2BzsGKdhqYmk4L5rT+F23cvO
	cegYWCNxlWEP1Rp63u8g3LY8hCZ42kek8//WStMS1bnlivjPBfW0ZemYqEN2ACVkMFl3zk
	LJaBBmtNlS/zbiLvBsUFK7K4h9mIoRIzEhtzZzlyQotfmJ838g9EeU0gnAZuoz7nB8rLvu
	nKfXUBXhGovNTtphnj5xn+OhWVPtf5ExEfl2ZN0RIHcF+L04Mi/79jbgmgHYfw==
From: Freimut Diener <f.diener@pengutronix.de>
To: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
Date: Wed, 16 Dec 2026 09:03:57 +0100
Message-ID: <87a4m5tzwy.fsf@pengutronix.de>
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

On Di, Dez 15, 2026 at 12:47:43 +0100, Heiko St=C3=BCbner wrote:
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
>> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutr=
onix.de> wrote:
>> >
>> > Remove the DMA properties inherited from the SoC device tree
>> > to avoid unnecessary DMA setup for the designated serial console.
>> >
>> > UART2 is routed to the debug UART pins on the GPIO header of
>> > these boards and selected as the serial console via the
>> > stdout-path property in the chosen node.
>> >
>> > The 8250 driver deliberately disables DMA for kernel console
>> > ports, resulting in the following warning during boot on the
>> > ROCK 5T:
>> >
>> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>>=20
>> You are pushing the operating system's decision into the device tree.
>> Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.

Thanks for the feedback.

If serial8250_do_startup() is the appropriate place to decide against
using DMA for console ports, this seems to be expected driver behaviour
and not an indication of a problem or misconfiguration.

Would it make sense to demote the console message to info level while
retaining the warning for DMA channel acquisition failures?

This would still inform the user of the deliberate decision to
disable DMA without emitting a warning on a correctly configured
system.

Best,
Freimut
