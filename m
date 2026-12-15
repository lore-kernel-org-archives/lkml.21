Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329946;
	b=U3tAUVnj8Q42XBVELYficLVrC0SUaKA+VMJsM2Gi1zI9vkeXhipYZxQc7ZOvDyLNyUQM
	 sGhBdNsXPTDja9W9JntUsryOTAtvXR5ersBpK0q5lUg4+0lmR3a+xKqBld6j51i8Ws/t1
	 nVN8185bnv5ElDL2gS2m95jRWpQJ6SMchxiV8CXTjUB6W4JqIUXqLR4mcmZJVdl/UxK4N
	 TNoTaY0QcEuXrhcHY3whrAPdeC8XXRliGZAnW1YPtRucclZsxYQwH11rphKSq2iOz2qA+
	 sQCPBCLUT8lRTr2j3bgETWPnZ2Orq545pIERlmuuMmE7+RVxJaz3/wPGNe9Rzv1RuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329946;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cWm0/a9H++VVTcYvG9y1T8s3+VlkowRSDzkcPeDzwtQ=;
	b=K5LXeGanza0yfRG1uMeUcV4rXJoJVaDM45LB+0Pi/COxyCR3HF/A1l7j9+74GADVuSkj
	 SncBK7AAb2JWT+hLXr1TjmJ1M21OhFszpJVrVByFuxJqvAumC8XzASXMwboRY0XAYDHhN
	 lOggM9TTZrTSNhz3utvTg/09+hL6UpdCEX/ZG07EJa1/3nsPjUvie+UUv3CJvvdKXMmx0
	 QsyjRCZRM0Z9UOyjqYgeBOgrh/lQqRBPiA+WqzZ661+xk20vB31FQLZ+a4BkNKjRnoN9b
	 FEsl4nr77jakN/gVq9Dhy2bkdqyhdal/GmfQC3bBGqlEvXMRWrc+F5Fipt0oepTkqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7grQOZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F6D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7grQOZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553BF1F0156C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329946;
	bh=cWm0/a9H++VVTcYvG9y1T8s3+VlkowRSDzkcPeDzwtQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=B7grQOZeUzQw6TLQq2Qb3A/0qiMqcJcMkVCge2m2P8ZK7ksEOI9OWNhgWt6pjrvBm
	 hddKko6UWGLMKi2ZzjCelBmdGtuR8K8Z3Y2of0T3wXgKhS9SkXvq1OYcKVe8/mDBZI
	 D6neEGDU++pqOV22mO/mY1pCP/qdLECFiCfDmX6mxff6DQ2rKKuzUXvGt1JexDAd5E
	 IC149h3z7QJt4yNv+YKU/x5Pm+WOkJQWTgKUdtFVVJ7H+gm02Et0V3Do06wAMRkNSR
	 Bkyuppc/eOO8smvaz3O2lqQV64pqIZKAZq7zyfVSOiZO2nb50Sce7c8k7K7zXj0R03
	 Ep8gmrlO4MSjQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so383399e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:19:06 -0800 (PST)
X-Gm-Message-State: AB4q+uGxs9CYqJ8TQtKj1pwG1VxbsAK36i6Hc3x33WfPq/NZUHC7fOFY
	tLPpVoWctaOAnJLh3L+nmHJX8EG8RjH3owo11X3RLmVu58byRcktWbK1kQCcLUYI0ClR5/6jYy6
	1aVXcX2b6aTE69f7yfethJTBQ5KSfck4=
X-Received: by 2002:a05:6512:32c6:b0:5c3:9bc4:366f with SMTP id
 2adb3069b0e04-5c53e7d5be6mr666140e87.57.1797329945119; Tue, 15 Dec 2026
 02:19:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214151840.16672-1-jszhang@kernel.org>
In-Reply-To: <20261214151840.16672-1-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
X-Gm-Features: Aa3M54qHCjBkoCXtzHlBqJTspEKDF2HYFu2FqEWYUudnXZRdPFvMAB14rRGuA4A
Message-ID: <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
	David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

patch set looks good to me now, I will ignore the Sashiko
ramblings because they seem fringe. (You can address them in
new patch series if you want.)

On Mon, Dec 14, 2026 at 4:39=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:

> This series adds Synaptics SL2610 pinctrl support. It is a subset of
> the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

1. Are all device tree bindings for this hardware in place?

2. Can you show me an example of a device tree using this
pin control stuff?

Yours,
Linus Walleij
