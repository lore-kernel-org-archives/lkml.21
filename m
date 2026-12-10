Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943651;
	b=2qnEpRvBn8vqs278IIK2UvdzX6Jj4Epb0VQWx9ej02xTxSash8mTPbIXD4ik1HvM/fgn
	 gnDLEgGou4UVSTa2h89UJ85JXx2Hfo8Ea7RkjXGlocbMdPiLApSvJeX9c0QyOeaWnwdbZ
	 A3sp7WOBxb2RVjIsczTjXA9htvbPm64mZDbaVcuf4RwTtdAEeGEu9fIXQ5raqUhbwAcbv
	 anQDfme7iSZszqvPlLSpXrHHKg4UJe0ruWUCeaY6qSXY/JAEVegCU3C8PEJi9HpI6VPfV
	 NtwEWxOUk7OH7MrhZK4dp9/aCvtrFtp0Pk3ZbQxktzoKxgMAlMpk0QRmDG60AnPVhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943651;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=;
	b=TSlzn9tMcrXsdR13iNdhGlWiqqATtGeOI5OVofPYSIbXCtKjhzZAuMDNQPetVX70sMLk
	 gdqhvrAyXgXp9QIE51YuZMN0cY1YQwdN8Q0gGehz98svSP63DYJf+67ipFw8WRq7try7I
	 2bmgNCQaE5egZUlIPaTCuITAVzmwx8VyRXFYAb0JqUxE3QmPJWami+W93hI7P2hv2vvG2
	 VfzsEBXhNIDUkzi1MjqzQzmvNFjkVU0WCwuMyFK7kEktUFC3gBmmJpz+IuWdtokRhCnLq
	 6S6F2lCcJM3k2S+MkqT7p9g4T+wJKlukCqzeIZCNNL2n+S4m/w3ppCondupGDWal0lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6nypmdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B79606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6nypmdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6241F00A17
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943650;
	bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W6nypmdhy9rPSeTf+v7fVW2Sh5iFHYq/spQoiByfduVgWtZ4ySOyEM8liDRNAeBL0
	 05mOLgdXyTcvm4ekhp8k8kEZnWxc4SR7b6XVEAaVFwHj1rxHX3HJHJYf7xy/CiiDgz
	 H5l//nfU59W/qg5p2aEFGLQCvMSORliL7hUDrQ0fRWL/8njnqWmHdmAR3mlPdIhFF8
	 DFLPfkggUuj6XKG4RWCGFXrEREaWYscZyEQ3aayCr9jE7iOAwhDq908G+zrPqQ91Fz
	 Hdszk2gAg/O8C730rqOsaCDAAgGbHH8g03cRBFAaU6eQp/XbKAF9VziqNWO1N6AO4T
	 I/73O/Eg4F01A==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c37939f91fso8151e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGt+AAVXA70UsqGlf9zbNDb23kFQA6gCkKNHE+DwgRjcxYb0sMgk7vRt66dzBVSiTojWpexti8YEHUc2jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpohcj2xc2KZFqywC0sDHI7rC3FXXKD620jicwOUQ7pE6pusPG
	yHhw5G3iHKqcko4DJsoJpXqsgqbA7nwo4s6jMpAb301/nAJ2ngKodmNOqIuoOMDbxGKkA66Jkwt
	uvvkQcOokIi3Mcws0bcbrdZjgrXj6HFU=
X-Received: by 2002:a05:6512:3f1f:b0:5c3:2502:b504 with SMTP id
 2adb3069b0e04-5c506d15ca2mr27187e87.9.1796943649565; Thu, 10 Dec 2026
 15:00:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com> <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:00:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
X-Gm-Features: Aa3M54op5NCizewZsruI7ZBT3r1tFMNfgNOos3i4eUkcPHxpfhZGSr0O04c25sc
Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/6] mmc: mmci: allow variant init to return an error
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:42=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The variant init callback can't report any error, so a variant has no way
> to abort the probe when a resource it can't work without is missing.
>
> Make it return an error code, and abort the probe when it fails. All the
> variant init functions return 0 for now, so no functional change.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
