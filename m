Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216854;
	b=ZDs9sD/nhOXBB07yoUH9dOvZxLa1rciebjNd8Uy7rKs8d7ZfwyF2g8WlBpVIr8ba8Jyk
	 czLBO7PADVoiOSS4O/fZ9ob9xLdzDGwElvPPzkrsF+W6vveQNCOhOL2/IB244f2Sdxc6C
	 JkMLHfRWwMPpLDhm8MZYjNPalupsYA8DiuEN87MDXfZzuvtQUNpUTJembixlzN+We1MVG
	 bYeA9Vio+aDaoqKopGYbnGm1Prq5xkhDz24dzNfokXlpspxz3VNg+sks40OHEEUY085cP
	 wP3H3h9o+3JqFpkfHr6nLFHw73uY33FKw1Fz3qz7tI4xwUMqA/Snk3ZtOw2xDD3sLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216854;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=n0MObJ5P913cfpixKHXBE3JNay7xnFg5Kex+XHFJ+Po=;
	b=iO/59mj44VnsJgaQtk8dH93qGq2eugsjfo9k89BtLfSEKjF5J/CbSrPffMmvFGIitj2l
	 nCPG6+7+9AF0NfnpAZztYsTbMxob4aA6NFjsCotR5GNYM7UPxQA67SbtRsMeFd6k48cbB
	 nPJO8WrK76sGY3wj8exfO/Y+tEYzN00kFNaYIB8DxR1O/AKscpPq9nMUwHg5f0KuQKiL1
	 3A6E7fDZaWERW5K0aZMB/aWtYKRp/lMgce1K4lae2RxrNVWYNgPgwHKY6eU3yEgD5dUsW
	 XVe9aO5IVpmfHTtSFHJ0T99qm05v59texSldkdlp/iEx1Bvoouyt7z0eY+4Vup16Hlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWf8mE4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28886606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWf8mE4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC311F000C1
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216853;
	bh=n0MObJ5P913cfpixKHXBE3JNay7xnFg5Kex+XHFJ+Po=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JWf8mE4LW49o0tusn9vit+Yoq7KJrdLTlJuyO7NqHIxi3Snss6jVL9E38f3PS3FCK
	 apOD6K4jqViz2YbAUtvl2K+e52XRUFScCErAvAVQf9R5WWHmJRHKbcTmzaPKOK69wL
	 xfvYm2rtbcTFrt0qSTxkz/zHWCSAu8li+sEFWxORs+fpEFjqoRG11DOyijnwISIpCs
	 3xS//cva3t7ql81BcEClRSM1YyJLUFbiiWVhoKiNXTAnfdmhyhiKEbdPj4m95gjMcV
	 RT/3Yw0STLddO/AzWw/CzPdOqvao+TaFJriiOCWzekZgx/sV/8ghU8GA7sGgjvYFTo
	 J5+b8d0+lQrVw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c511c0e2826so1517205566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:07:33 -0800 (PST)
X-Gm-Message-State: APuU4Z+C70C4sd66hfhTafXkZ4mNS2XAFxcIV1Q9s9Nes6B+zWwn9UqD
	eS9uT73MEVfqjuzb6/nXdFr1AFSJvDj5zwBIYUo5gFvPWD9tb1btMk5Fh5Ml5ykpGZi0N28thCa
	geWUP1kN6aWWXDlOIMJD9WXP7a23h8tI=
X-Received: by 2002:a17:907:c641:10b0:c42:e6c8:e494 with SMTP id
 a640c23a62f3a-c513ab47855mr2256432266b.37.1796216852416; Wed, 02 Dec 2026
 05:07:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAEsAP5SCZhWqJI@sirena.org.uk>
In-Reply-To: <axAEsAP5SCZhWqJI@sirena.org.uk>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 2 Dec 2026 22:07:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8UbOXit7wgYKC0nc30ecBQm2D2NqJspLcVbiab0kPDrA@mail.gmail.com>
X-Gm-Features: Aa3M54oU5ql-zXxxXl2-rCuGPH3URtzu6wtEosqb2Crsch3OZZqFUWQrat7uhlE
Message-ID: <CAKYAXd8UbOXit7wgYKC0nc30ecBQm2D2NqJspLcVbiab0kPDrA@mail.gmail.com>
Subject: Re: Missing signoff in the ksmbd tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:44=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Commit
>
>   9bedc53d7438a ("ksmbd: reject a short NTLMv2 key instead of truncating =
it")
>
> is missing a Signed-off-by from its committer
Fixed it:) Thanks!
