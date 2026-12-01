Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150457;
	b=BklRa4ayO65FSya/63/fdLbwU6Gd7pwLOVeNLZkSVHfTc8hw64zJUTKwWW0EmCcZIJes
	 3juHeGaFPEbJQIbdlwgL+Kv2zQIgY7Qaht3ibGGJTOwXRiLdmRtLSsg3gs4z774n+eDW2
	 31/hKmmOalByII68B1H0MyB89qux/jQiWJDN97e0Kbb1faNyHHzECFThbEjt9nzEuOtXF
	 BL4ygyHYiJkHMsArcIUjJk7Ux5YQzMLn01750VoCaOziLz3LelKJ0QIVnt/pGB352LsTd
	 VB2bhnuMRvwp8SgDvkALxFAPZBkYlV1ky/QvQ46cItUAdO3BnjRuZ6/hVHubGqlnY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150457;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	b=mS+41z1PCNFHR5PLaHH5YvzdKpuDo3I6jL6/CwKVK+iqeZsW8FNor6dgKQoRl4mRSweu
	 igiuKtiIkbFtMErkR7QPggwx22EGWzDv5UQFZ5r+nfuTf9g1PgDMdvZx5/6CEomLZekZC
	 1Ebl4n3RDx9wYdGi9JbP1l3yONrXvra90OXDpaha+WZOBmg/xoJgA7mi1MrnlA4iToBna
	 rYbvnOugzD6TY1yQVLaYrRYoMAwuS5oaOvHs3vhcaehOdFkwx3xJl1c2Yk99ssjvm4/kb
	 Ac2HfCF7y+wUuWzy4iYxOBlOPgAoM9iXUDm2aWaiP0GDVdFKiIby8J+/KjtbXo3bUSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048BE606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850CA1F00897
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150456;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BUcfxxmnoHE+Ox9l1efcSxVtQ2BDFFKsM19f8EoAeZVKjDr76hTjNhtfnPjfle/p3
	 2RBh4ECdEJ97krW4lMrA0MZtQ7QQTXtlRT6R2BpWbr2SkO8DQSWubnuOcpglsm4l+z
	 3x5elbGDkuhRQHTnps/WMKYDHLbluU56wDXo4KwY4SDS4/hVEKZPTJmWhgf6IJsxVl
	 zrPZWiv7eLqa4DxthSOAktMIDxZrjBOFBeVIXgNWy1LzKqyLFd9/kIM9NDiHPYX/pl
	 rhNu2FPmlXwDEV7Zsqdrs8hrTgjhNrzV+rbdxl9AeAS3OQNf5GB+fcaxSjP/JJMsk1
	 fgzuZZ6g3PzwA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c126f80426so11419711e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMRapIzvUGTnv+zfDzxrnq3q8L2+InBYcZ8YMlCFudkTzaRqFZtNLaT//OsEKt86LUhKhe7yv1hNECwZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kuKkBq3e6Jo2wS+x+mXswmHBG2OWUST7qZf+6LPg2U3gt1GoB
	bHgU6Muvwv8zoFBYNl7cm/4DY1XEr2xJ15yX/sHT5jBwm+7vJsnpjKJQLUg3dIGnY5WOgaIeKl8
	4FKM++5NEZ6BIbVOxIyEmrKjLvJnI14M=
X-Received: by 2002:a05:6512:2c06:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c35bd94fb4mr2261828e87.62.1796150455382; Tue, 01 Dec 2026
 10:40:55 -0800 (PST)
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
In-Reply-To: <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:40:41 +0100
X-Gmail-Original-Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQAUKAqKhxOmFuER_3IKbB2j3GdrTs_kxYSE_kZ0reCIvua2YvAo1Ps_8
Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
	dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> Although the documentation mainly discusses hotpluggable devices,
> our device is not hotpluggable, so this is primarily to handle
> the case of an explicit unbind, for example via sysfs. This was
> added for completeness, but I would welcome guidance on whether
> supporting this case is necessary or whether we should simplify.

I think you could simply set .suppress_bind_attrs on the device driver
to make the AI review tools stop complaining about this.
It's probably best since unbinding is not intended.

Yours,
Linus Walleij
