Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689550;
	b=HQN6wd/6x4/0XbFuVbJN0NRh03LFMuIMO+6qrtLNi0DA1LP+HVW3kK559ELmKKoKT/vm
	 UHLlIyzfhn94730Ag5ozHy3+F3bLHYuo8lYJhy2MN061CBnx67uHSc9nel2cInhyn05oV
	 o2cOHWEgRbrdfw2BTBJMxWlio2nwXiHqAjfuPPR1dv+hqhTQOGA7xdctRV7c0CS6qsNNP
	 jkbKq5r5HJ08dU905u3yFC4Qbczirduwf7RQyqKamAdm/lMPtkQs/pqKlI3A7p5J9Y9f/
	 EGG3y+GSZTVuKRMGUeyitIHFOxRD0BKXLbfjDPDZ25kEXbGD0Y3Ce8mC0lfbSUpfvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689550;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	b=ZmL7xEqbYBItB5P/kBBKxCsM/DD1krlzNLxGpd7htdFSGOvXsNp++xagdEZUYCiWybL8
	 U1rfQ6TrJ0s3Nd7D2spgy+B3lX2uDWwM562HHrMKq0xtb8kzuSSsJW67881Jpkz0MZ6cC
	 SiiQK1+KNwWo0VQV0UCyUQn4WXsnXxYZF0zKRs3AT7DfGhBzfPBrDPqpYBKUmsxLTqzsZ
	 733tnoDBZt5QQt4ipyO+ZRDYMwfrTqHrUAkir+k3q51PgLmiz8KnY2U1Ok+NjKaKimqzc
	 b0dXD3ELI/bm6CVZM4PbjX1vrgxMK7wahdiVx18hvvlRQavxQChsEqaadK4CUyHGICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G9mxyF2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEBD606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9mxyF2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92131F0092B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689549;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=G9mxyF2/ZB2aOvVDi4n52b337cBfpO5heAi48bqlC9KLuvpqUaYTv1+yjit8Gx4l+
	 fwODcci0PvCuQI/kV9BlCoxL2mkItN0z7AN+LO6ZcoSdZ7LxOrm2wmG8XyShWDR1ZY
	 suWReuztAHdEZNhvrBDyTj4a9sGIYu8S28pv18Bp8uKNGMIFThgv6dm4uMTIrpCn1e
	 6EH5B3ToPnDFRg1ctTSANp3Y7/JlGq35H1JRLaIyGInwgmypNbq8uNu6bKZ4IpYcrp
	 cHAHSNOCTFHGpZc1MfHU5OxOvem/qgJrR92UigB3yHAGh2302xc1cWd419t+JQoyqy
	 Xwp7YmEHRQB/w==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so11954871fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:25:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHxgHZTYU7ns6lCrWFQj1cAmbD5T6qkFO+ruSM1wh5zfWgEmGCU5mHuXRsJNl/sX3Ua23HRemnsmk2jJ3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEkt12GRfsRClZQd6eixyWQ721b3kv7+zTMVYlPJAg7gUf/M1i
	04hzNOgmNuei1GM9us6UYnmJKApXZf5X5BPonSeiO4wcRN6F8ZAzclkwyoYpIynGxuc2QZ5DHUh
	srIHvgTRQJCvORwQTcctiKqXLUIlurDk=
X-Received: by 2002:a05:6512:3a81:b0:5c3:9ca4:bf60 with SMTP id
 2adb3069b0e04-5c39ca4c13amr1480504e87.15.1796689548765; Mon, 07 Dec 2026
 16:25:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207051459.576858-2-krzk@kernel.org>
In-Reply-To: <20261207051459.576858-2-krzk@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
X-Gm-Features: Aa3M54qhjQKbRn-EC_CZOsVRUx6Sb_8CebcG5pZ6slE7OBJq4MNy13nRTghhrno
Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
Subject: Re: [GIT PULL] pinctrl: samsung: drivers for v7.5
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sylwester Nawrocki <snawrocki@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:15=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:

> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung.git tag=
s/samsung-pinctrl-7.5
>
> for you to fetch changes up to d795f062a8d693600b8bda45ad820ac39ef2b9e9:
>
>   pinctrl: samsung: keep bus clock enabled (2026-12-01 06:00:04 +0100)

Pulled in, thanks Krzysztof!

Yours,
Linus Walleij
