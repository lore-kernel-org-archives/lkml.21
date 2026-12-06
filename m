Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583069;
	b=Zgkz54+V6wFKktTyuw4I2Jmz/1HRnAAfcDAVa2m8/O+dGjpKUrdjd7LR/W91o9vE3Ds/
	 QxhzbTr2sXofEB5TXj9exrKK4WYVEXurdCIHHNodJJc32LWvKtejhnqYh8hMRm/EDva4/
	 6lwzSTEngbuJw0OP7PYz4IzejYs6dUanCyBMIsfayynXhgwyjf1zwlFiOvIkiX/njE9vd
	 xX4WmwywrLiY3U73Yu99LNvf97cXKjqCkVVB981e57WOE/PESqv7VJ1/S9NhwGTQXQ5aw
	 GrEFAaMez9oLlQ95E1wPSj5vu8TxwTsTSNwBgXuu+jb9/6sWz752lXXkQH9yJcCNwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583069;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
	b=LkYtAuIr3dMLIeE1jBaBkRUyi8W+C0Quv/cMJ08ELzzxE5WHPqYmkEh6N1kggidC5F2m
	 i+jnqMOiVJev3HIWMYzYSiwt+GU6cHtnnkSiN6UJ1IKgzPZWF+XbjSJRMIrkBRXurgwQH
	 /gOWfAkwraAo1oflbyQqQAoUWRl5P0boE5M9R8zAmadizeTx6G3AuVVQuwyuzZJUtGYkn
	 vecQpEnPmihtNXcDW/4o1+cwal9BGHvGYN0fuB29HJaZbTFAvwvCkN9hVGyS/Hiu8mxgK
	 vdCUUI/nENU/4QGjitdCnFOVc1aYeCsttimjWsFUxp1UlaQAi80elxsoRGBfJrK22og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A324E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A324E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-78fb1fb9508so3096251137.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:51:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583067; x=1797187867;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
        b=LCRrBZRBMxVDtdkDIh/5i05nEZA7bIYQaGdZb7SZhGHEyHghYvGUZqF/GZUJXkGPLt
         fnmZM4hHtmL6cC9GByCrUy9NyikXeSVmZYu7v7/51rZr6TlkXuM/0fMcOo2dM0iLNnQO
         bMAKE9zZwSOujaPy4MX3xZj0e7No4qgM4f/lMgZXPsCsZCStKu8uvlFnoSrE28VB6Vu0
         64CeX9orjsh6fJO5jBb4KzPQJJWlwO8sgOAWcFigcjm27z0xEaQ7RVjdDA0kZkthGIjU
         NlF6rLPjFR4+yIjEKi+dSpXQKo/I0g5mfKpkrMOrSQQG2tyi1lzOlWAZKJ/rNrTCU55I
         jj7Q==
X-Forwarded-Encrypted: i=1; AL+hErH/txGS31Nnb1frKxnTjSjsBss90iYJzABQ6uMUFaWN7QQppyzhyuk74wMhRpm5tA89f2ZNZidxD82pGbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsXOO2x8LuPN9rIhf97SMB9t5pNtxTH+8UBHtAiBTbU3Gwyq1Y
	XLvE7ZA4Dg+llawzYIKBDIKdW+zNfRik+I+47n1uSFJNReMpW1hC+H3SKcIDFvTF
X-Gm-Gg: AZFdTZcWCEONuhD2xVuipnuRkkqVyxdIXpaQG24Ue6ogyG04D39ZJrSAhVDe4HbKbVI
	ZZpk9yKGQ/VCGHf9zAhGYt036uSG44t5MMYFvBwO2MfKAXPXpq72c6PbfkZUd+eW+OfrKziDTHG
	ys5pN3IEpYKn/UlwpFx0dEbsSuPP/605xYE0KTt0tLBFryyXPu/0LWtZdxNB9Mqrbt9Idg/lbqn
	3GL0jN62NEkxVLmQbk5acpe5Xd7RBmkWCx+PL29sKvZZjaQ1USEpiKltGNi5uFVb9Sf95D4VluL
	mgR/q8/egPwvO/neC7nNsduQx4PSG4KXP2QsP7cQgFUU/pmW3KX9NtiJ0TSyvuAw04Goldx2VrT
	Oglge5qyJ2+qyJmWBd9CoEjO9r4hjF7S5tG9PF1DNHg1JAnO36tc5nhnCzOlZdsA+KF0Z2L73SN
	sRYWUJyi9bGfEDEt5x58TcskIlo6vQd24VYVGq+FhK2mQX8hqpjdxlBCHR+6tLY4NmgPAVoPZuL
	TV16IFbz0yJ1rFK0VMGEdnSUNRYyC53OdI9k4bZXxsWik/lhqh/MVaihz8NuEydXE0LikUHdWJI
	BUHCV+v3b4FfnFssXm8lQRnRUavCpejHdV0+GbJbbAZu7IRF+Xcfa52LLCMtnSalnnvRBQ==
X-Received: by 2002:a05:6102:4408:b0:7c4:613b:2e22 with SMTP id ada2fe7eead31-7daec806c0dmr5193998137.10.1796583067534;
        Sun, 06 Dec 2026 10:51:07 -0800 (PST)
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com. [209.85.221.179])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97498c9sm4527456137.7.2026.12.06.10.51.07
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:51:07 -0800 (PST)
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f02c224215so726534e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:51:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGX4sDXsWlpKUQfAh1LIPNaGR4Wb5FRJJ5SZvd9vVhsxq90UA3c6fA5eUwuJbDrZaSpFAmt3sKI84C34iE=@vger.kernel.org
X-Received: by 2002:a05:6102:a53:b0:7db:1b97:9798 with SMTP id
 ada2fe7eead31-7db1b97a77dmr567029137.16.1796582595429; Sun, 06 Dec 2026
 10:43:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126170538.3471057-1-visitorckw@gmail.com>
 <0eb06d3a00f2e4d56c2f25db16eb8b02160387281fe455b0e0e5d7466492657e@mail.kernel.org>
 <awiK1SMNCNxNipjQ@google.com>
In-Reply-To: <awiK1SMNCNxNipjQ@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:43:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
X-Gm-Features: Aa3M54p6MFU_fbn5bOnMqFEnKqVIMZcfoK_OXhhOrL-7YHLKS_r_OdKwk9TGTOU
Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
Subject: Re: [PATCH v12] m68k, bpf: Add initial BPF JIT compiler support
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: bot+bpf-ci@kernel.org, corbet@lwn.net, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	gerg@linux-m68k.org, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	marscheng@google.com, eleanor15x@gmail.com, jserv@ccns.ncku.edu.tw, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, bpf@vger.kernel.org, daniel@thingy.jp, 
	martin.lau@kernel.org, mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 20:39, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> On Thu, Nov 26, 2026 at 05:45:05PM +0000, bot+bpf-ci@kernel.org wrote:
> > > m68k, bpf: Add initial BPF JIT compiler support
> >
> > TL;DR: Nits only, no bug found: the m68k JIT hardcodes the tail-call limit
> > (0x7021) and the 44/48-byte prologue jump offset; suggests named constants and
> > a check so later edits don't quietly break tail calls.
>
> I'll hold off on respinning just for these nits and fold them in if a
> v13 is needed.

Thanks, will queue in the m68k tree for v7.5, with the hardcoded
0x21/33 replaced by MAX_TAIL_CALL_CNT.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
