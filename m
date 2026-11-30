Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073546;
	b=WB+lXY7NWNk1o2VHBNCJeILnQO+41Ot3JbrSPcZzB+0uibX9YdNUq/SKMwW59PA1rroL
	 rBU8As4PxwIMRejfCLQBKlmKOjcscU2WpSKHaoBTesbYKoSLEDjDtYcSNv+PEkmHvXuqa
	 F8ybcga7e+bgmww4WGfUAarw8fm9qdGKG85OoRVsytpNj36xgbugWLSngzi/ZKPxD8Wao
	 B2d34WI5fJ8GPYEEXijpiNzU6GH4rLGiZtCTOx0j9siE3iwuhUc7xYhRg/6+BXWd9UdxR
	 2zjav9sb2J2IanhwnG8EfXoItknCdz7rRVIZoU5nhPNTmMf4dJtbwArKMgVfqMKNCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073546;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	b=kHgewsbxGKVA66pJKuBjWptYpf0wvJzQbHdxiAVpI+vYoZDcE9mW9ng2RWSMF9P5b6QH
	 zZBbGEwidudnh+DwRgW4/5sk8HLpa0uPPa+rK5s7nIQoy0ockN1wfNEfEwCfv9bkwCWuU
	 vabUIvHWZ+VKU+ct39DIR8nblGwRy1Kj3HjhylEOkz03fhLSt9m9QnbIrT8KuJ1W1WIBX
	 +2QhctoMMNS/TJtrqMIBZDdGJ9aWLJz3xkr+i8nXcVz9W71JnN9WGGLFLDyIu999kK1x0
	 IqwWZlJHN2O+qWuXUDdud+vK452JwdTKaRp/wfW7VFMs3ucJ5AIb9sn1EuAClk12C5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D014F606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1631F00932
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073546;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcfydC4dfz2Fqb0RIGiCqyijUzcUZuXLeuNhT3ncjzMN9j2dD/GuSRAouvoZBGfTv
	 JUYn6IQpeLaFR9HUNIENy7GBdozuimpv56QAmorUDLw1vJrlmRxoaapQzKoDHIzgwF
	 NlU4jfFAR2lF1XtAeD6T1FS5K45ROALC4elYzju7wj8034Pc2JJExqFsiaMm2B81mV
	 AU2W8T7WeQuR2QWkBttpp6js+KklqKTSy8CzWQIEEQ0KbIQpgfQoTPuI3hwYm/mIeH
	 s1jr14xQ7PGej4OjMdurgU5J/rHJO8SULUzaQvkGFFKqqkhZixK9SGqSL8Fc3WwEcA
	 m0QySIAozfmDw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ab4354db11so108420011fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:19:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHO/7Nr4d/IcJVPWWSwQiDKlEdozp5gU29QnT7wYBbeKnVNUSP9uPgT5+V8BbQENBaVG/0S8hLtZvB28PM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YjowBuCNccbzbKKnkHEQcBAn5EZbh35WtYEItAZZa303RPAiM
	LZqAgcdmaIMdPEwRrlYBpLjVN3/9voukme8k6d6VBnSn9Sl0ez+x6jAfBJXlovbvZGcwzWE6qwU
	NR6H2b8iv8KQzXxs2Uc7T9sn7cGRjebA=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr4410575e87.63.1796073545090; Mon, 30 Nov 2026
 13:19:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu> <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
In-Reply-To: <av_rHJ5W-mq3UAZ3@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-Gm-Features: Aa3M54pl1ovwhkQCjpXC8zG_GsWMv_zIw_MwExYHWUmzHmBdKT7JHmo_s_U3TM4
Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
To: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, lorenzo@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, brgl@kernel.org, naseefkm@gmail.com, 
	benjamin.larsson@genexis.eu, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, lei.dong@airoha.com, ansuelsmth@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 7:39=E2=80=AFAM Zhengping Zhang
<zhengping.zhang@airoha.com> wrote:

> Thanks for the feedback. I investigated the formatting issues on my
> side, but have not yet been able to reproduce the problem.

Maybe something transient. Ignore it, fix the issues found by
Sashiko and others and repost the series. If b4 can work with
the series then so can I.

Yours,
Linus Walleij
