Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858492;
	b=ete9+68v9PcpSHdvWLpC7YIUnnlNUqpqzCt7qjG+Bi8vifgN72CHNSMmcqjc2XDBAeMF
	 T2y/JhnQosAQoSFDdix/QlejBphsxUUww2N2ypmdOHJru/EeLB0L4HDfZTk0yQg3TcnAT
	 wSI2S80Ys5dGt8sQa1K1tMufPz+Cn5XgPrgxrqJa4gHl+EIRTirU2venSpGzAcnW70a4+
	 CGIzg6xRmSHR/qX8meOkY69IjPi7OCziJJR/JWwmz1M2XY+SNXjfmkSK6+FogD82TfJHi
	 6GCj/RaI3ABwE9vYuJOV59Sc4K5jMrhoq8USOLQ1bAxx0x3VRkRHcGR99dkBpXxfpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
	b=x6WdD/ZpiOBZ7klbtTzVN/RAD++/WHQF5vos6fkKx7djoj6/8h4vi0XZesA+DgwP2Iv9
	 19ROzonIsLhkZMP+XUiD1SWpSKbO58QlzAfZaMydW/RLtkDMkfocPxkLb15cnNYndQHt2
	 AEd9c/yWE4z2f+PwP3/07KkwdNs4+GlUISeMlXkPBPBy8mQXlr0vCjY3jy4FqD9FGCg6F
	 vZwuWHYfOEnv6cc4qV9Eu2tE8iC3VlebM4WRKSnp2a/CCRtyTRRzpcszDVUEH3+oDjlS7
	 YPHdRDn1cUkgsfGGkxo6VQirVskAHdSg0e1G6/xdi24hhywufTRvX4aguXL+FK35vqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mgd6WH67;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D946D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D946D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mgd6WH67
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e5b2b411cso1143301cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858491; x=1797463291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
        b=Mgd6WH67UTOz3s05e7dG34sLrFKZSkItwhVX7Rie9DNiHHCFoKRFp27Njw2bUYN3Ju
         ufTc2nsw+E9tZnqh+L914E4rWMHwOFbTScR2HssWYbq1Mc59+u1hQBNT/cs5mH0YkTH4
         YrAJNwqy8AN2BRrvasnwTi9TzwBfXS6GjVd4+YSzRu6/cU/g5XiD8fQc8+0dLVFSYvIh
         HGkOYgR+UayZWrjMjRXHxXeTvalBe/rnTU/64amYIujzF2Z3cvgsV6E4EAM8GEnDG20i
         HyzSa6NFu/vplCjGwVfZ3HpBJtrvQ8DSZImkkTiXgBXz7PS2kN/qhAYGBaIblYtUoK6d
         3ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858491; x=1797463291;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
        b=HD+DQgW1wzShp8n7gCaKHDXUvt8C6JFtkJEDuJ6rzOvL56p8wDLwsqlqFrR4u5gjtE
         fnZrul4yWNh5EdNf35xqgtBCwptyvX/7bQ/xvsRc/GP9mi4fKnZQP9zYNQGIF0kjtoKr
         E7wWd4LR5VB62Vt437wivL4oUyKI6/iL8aku6xoQ7mf9worOWfw2eRvOnxHlS5/E+4jl
         fvVBeGWr6g0lKHjjaRJqO+BmvSZ0GvRDCksNvBk3eLB1+NjZIwKUC0OHtJjzhak6l6g1
         Ffpg+JUUXTr3JRYNfvaBJ/sxdxgV4Dui6oRJeHqkAmTiwJAjVT7/GGgUmZM4gIcMPrdL
         hRXQ==
X-Forwarded-Encrypted: i=1; AL+hErFiNQgyFU7wIuTqmYv/31nMi7DjCU34AwhPMwJZC9HXAPbqNq6WNOSDIMvJrzaxRsIlNyda9DC923f0gfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9fgIK1VJDOzqSdQbe/OHZYzdGosUYF2fVPeMjAN8PjO7gF4rw
	9hXGcVEzbGm/44tYFh2qpbG7AvIOrUZjf2uKRRNO/MBv4xo8GGsdw3ZaGMZXPeJXdCndjt5yDC6
	T/JJ8Xm7izw==
X-Received: from qvbdm13.prod.google.com ([2002:ad4:4e2d:0:b0:921:d9d4:b805])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:992:b0:55d:bba2:5117
 with SMTP id d75a77b69052e-55e7da67efcmr60201981cf.57.1796858490628; Wed, 09
 Dec 2026 15:21:30 -0800 (PST)
Date: Wed, 09 Dec 2026 18:21:30 -0500
In-Reply-To: <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de> <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
Message-ID: <willemb.4bbef8fbf0a9@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: dsa: realtek: rtl8365mb: offload ETS
 strict priority
From: Willem de Bruijn <willemb@google.com>
To: Linus Walleij <linusw@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Luiz Angelo Daros de Luca <luizluca@gmail.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"=?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?=" <alvin.sipraga@analog.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@pengutronix.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Linus Walleij wrote:
> On Mon, Nov 30, 2026 at 2:23=E2=80=AFPM Oleksij Rempel <o.rempel@pengutro=
nix.de> wrote:
>=20
> > This series adds strict priority egress scheduling to the rtl8365mb
> > switch ports.
>=20
> The series:
> Reviewed-by: Linus Walleij <linusw@kernel.org>
>=20
> Yours,
> Linus Walleij

Thanks all.

Unfortunately, it failed to apply to net-next. Oleksij, please respin.

Error: patch failed: drivers/net/dsa/realtek/realtek.h:45

pw-bot: cr
