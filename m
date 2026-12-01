Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163673;
	b=Wy3IxoukXqZTPcrr4SOcQaRfF7O1FrvkmVVyHzIHAP0+2bwvWLvwWo393QXlSrkVtH4q
	 A9TxnA1DktkRByiWgatQTEbZfssrmF6NonlUnCa8FKmOyVS0fc6zDBeOfEmWMMlDGMPmw
	 Ag8aPjz/e+CLtgwcyu/yuVHfbsvFzGpk6WCgOfh6RMuqr/SlEShcIgy+nhiRRsVTKrpfl
	 CxZcHsK6lXKItew/UQg/RBN4LPc+WY4c8YQJDXXU3jkM0QWzq2BYgqgLHXt52FIKu9aLN
	 RTefLzLKWCjG8/DJ6NsTQHq5CcHtBnMY/II1QS0JkopbbLGV/V5kCbhRz3FJzhuC+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163673;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rnlKExP0gqj2vOJzn/jRRv8W1Wqe1lKoekthNzFAh4M=;
	b=g4T3YxYMzS+CS6fgcVsd+yeMYupnShubbu6ihJQ5ZTCnVHXipV9TY/Zkt3K52bclnwVh
	 ovbUHAPjqsljX6MutFbr53oiLqtGeiOSMyplxkZi/yM9OmD80BXdDMa/tucoBg0D1XYgM
	 bsvUh0HbMhDVso+RXkfFO/ty4A/TzPei5tz9juAdCTPJm1sU2s7ODs/quWtNJXQQovKjK
	 gJ1YYHcMCuS0CyWwGwKi7Ik2Crk5crebRiANUhcUWOjNfFOlnQmqJ2XdqSGzP1qcU+Ya9
	 arl4PdZtbRFBDAPh4+3F5m82WmBzVHqHROJ3pfqIAWlZNPW1NCZaQSXMmAGGpi7W/Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG0ibubi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED591606A323
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG0ibubi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903C51F00899
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163672;
	bh=rnlKExP0gqj2vOJzn/jRRv8W1Wqe1lKoekthNzFAh4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MG0ibubiP6qHdQ/ZyUYOkQ8VzLKeU9f0pqWlZ3QghTM22SCYdClOXDmN2+65FUixO
	 IgmR8Ny64U3o0F5WMaNGXImL/Bk+htvNE4rxdnTWygKoKQ4FRIVEU4qQ7QUO3XUcic
	 /Esk71oPkc3dViYp0D78p6v02cbWdFnyXsIIriIex1qW1fON7svdlezq1ls4FrPT7p
	 bm7iZEhal5VFaQzOHs0qAjgGfHgPw53etylcR4UQyjWiVK8i+mX8oib6QreG8vUheC
	 yIIh0DQ2IL6jDz4byQBDNdMAyoDIYph076OmFz+5rnDqTuGJdGye7S8bN4X0ePA7df
	 LdUhmQLMN3q2A==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5bccecba199so11955990e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:21:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXOGDESQKk5sR7mV9QNq9SKhRWJEmFa4eG6sDjcHSVSdlQCObwxS29591wfcAvhsKeex0eu1IwFmR53N8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vsORaZ9Od/t/Kk0gmPkHPg7qYiuZ5Sp4bRf042NENeBumI/d1
	FqBBkskPgT7qFlUIJ9rT2LSl1Ok1hO9ZS3Q54kAGo15JqbLiS4p8ApkBqZmcxZHKdlh1Bu3N+sw
	69yoPA2jOPM2QYVUWNpvODJD1IZ/mQTU=
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr6441379e87.27.1796163671412; Tue, 01 Dec 2026
 14:21:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4> <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
 <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com> <20261201221002.GA321099@killaraus.ideasonboard.com>
In-Reply-To: <20261201221002.GA321099@killaraus.ideasonboard.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:20:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmr=NRkjQnzzdZrkg6XWBGAyiUG2FwMntyAgJihermBFA@mail.gmail.com>
X-Gm-Features: Aa3M54rOEzAEVka5Wx7Axey6xpENgv0tjnkQJMl6nadGAJoSmaHdzKeoKGN9dPQ
Message-ID: <CAD++jLmr=NRkjQnzzdZrkg6XWBGAyiUG2FwMntyAgJihermBFA@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:10=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Tue, Dec 01, 2026 at 07:40:41PM +0100, Linus Walleij wrote:
> > On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern wrote:
> >
> > > Although the documentation mainly discusses hotpluggable devices,
> > > our device is not hotpluggable, so this is primarily to handle
> > > the case of an explicit unbind, for example via sysfs. This was
> > > added for completeness, but I would welcome guidance on whether
> > > supporting this case is necessary or whether we should simplify.
> >
> > I think you could simply set .suppress_bind_attrs on the device driver
> > to make the AI review tools stop complaining about this.
> > It's probably best since unbinding is not intended.
>
> I don't think that's a good idea. The next logical step would be to drop
> support for unbinding of all platform devices to work around stupid
> fuzzers and review bots. Unbinding is a useful feature during
> development (and even in production in virtualization use cases).

OK good point, I never used it but I might not be very typical.

Yours,
Linus Walleij
