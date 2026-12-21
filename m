Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870916;
	b=xKOINv5kqwNByt/B/c9Ety43BhLS/gSwTS6cVOsnktDBu5rfESaSbKn23zrO/T7OAhgM
	 oafrb3dFarBTWeJ6+SBpJw0SBoG8BatrDTgmD4zpb12jnR98AOpO3jNG3gL90+tg2tZLz
	 tBxNLAXW+/1CYOZ4xrEdUVb9ecaUPzHfqQKn0xiLsHAWooOwOaHiD+/VyZ8L3QdJat1gn
	 VwUsrJEh0iYLZa2H/ZZIfAPhcfC/ihn2IaF8uE6w73BnA0ZUxvc0mesNpi0D1EUkdMJ/j
	 v16Gvd4uUqrjpGismXswfeaVUTYCBzt6zdPNiRLD9+2rYnzoDBJqqhc6bMtBrUZU1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
	b=QogQSeANVDx6SeOuuIqoqEe/qMivIgB4naUVxBXTTIhb9XDW29I+qQxwzKEiN6TLSDZd
	 UGY8hg2LN9wTx88DIRgm/tIJT0sgUJblmguDlOL33au+4hK4EmynKlnnb2aXLDgBqg+/N
	 LpqOpYPeUggfUxpMJKjEF2snwMt8fOufoN9xdiZ7hUf0YeXrq7N9B1C343V2eYVb3tTGu
	 LmDodgnI8/nQfPvw8DuigJZxyc2NUkzNFebG2OvsUCv1c8B2L3CvKC7cfVj1zv8Xc7mZK
	 t38exO/vA+91IvIx5N2uHJKQfMj2m1tG/Zdu/7Jb1XXaIOKpKRCi2m+EOFGJ4wbhBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0272606A688
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0272606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a37de9ad2aso285771241.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870914; x=1798475714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=DDxQq1Imx41Bn2iCSc2GUZ+CLtf/twwwu0IK+RIIeP2edqI0FB7faG1K+rxlRpa8wf
         aIUlVbgm+uO3o31vtJhPng6IA/m9AaAGklCAQJk0iqn8DJnc+HcYuVIY5gNxv9+7PYGA
         Ryh/SKMRNH/EipJr+Wd4K7XNabqeqDiQLJa0FMWIIQ4ijWMEafu2mpS+jgJuGW+RyK3W
         5PnyDPHo0Rpb+5Dt8OA4DuFxIOTVIuhVyB5kHPcZ6ZvkAWcWBJck2V0vX6O2NHKgs+u+
         zSIDmb/I9QJajJnlsyX01x/heu/QuJTURZ37pkdrtNwhQsENmTXBzVns3rjGDo5fMoYA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870914; x=1798475714;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=Keoie3Q6H6esmOE01oga4FGGaq/cRbWo0xDjbFyq+eZFDKO6kg/KQxi+OBa0aV41fU
         s+n++2qtTT6p1iftYxwK75APvRtNPdyeBguB1+UOOCWwqFC2GW+jGMlQ9BvrRkwwTmjr
         PFLOJ4Z7NVk+k+xA+wKc49YL741oWgfkj0HnU++/P7Uzs6eXm9L8QmO5BWUmDYkMneGK
         SqAxY6zwdlpGtg7Keo1ov4bNUjN2dhO8ucGWkLSkeo4OZZtFF20S0v9W9tY1Xy7BPfMO
         CMwtMjnr64BjDYnOqG8sgz//+hkPmyGH2Jso0z7pbeqczcOPa7a2UR/SyGzIJA42d7DN
         4e+A==
X-Forwarded-Encrypted: i=1; AL+hErFeQjDHH4hNgYnFVTbPlH7nAsMeoyDiLc/Tc4xC+8+lOgencgLBJdVH1mHZAzLTsM0qt/NFXTETEVIuF/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BRD8RBIMZ0kFxXPr0ZehrnLkRzceE+Y9tADrK1vh0NoMcQpz
	F6hxvHfKA25Ggg5EVVTTlINGhGNjn17zgdUrVPaWfAhBZRIWrapccDu5
X-Gm-Gg: AZFdTZf4l2PYxVGYQ+/8VPEfMDXrfc8Ua9tvQCcI2FiLtjWxeuuLLrgpLr6CFnuZ/mz
	2pCCASA+tkOqaM4qwC2IXW+2J+hrlrAs3Sxo6p5YMzqpjaCn9qTQpL0BExjAWfyqaHD9IOhHc42
	fLrNcfX3I8PTbAWCqmpG1eoq/KAAdBl5TjV61TmjjE2JnQIhms3c7DjH25TMIdm/doosV0HhYG1
	LG6Cp+FWPIcOfnuxi3MzwbeDUNZj8jazX04Ts0+KT/QBD8z5XF57L8S8Nza8oVIpoLiapYl4XRi
	dZBm1thYd7ZWvWuiPmpyaGgQ6ROHNqbnk1Iv9TMALjAwHnLGj2AMPEBmDp3VpgYLZDvQcKJkPqT
	3EsqmrMYyBiZHkt4rab1bDFWUA5QnZ9WL8ltnpN4qOI+n/rvcAM288GJvo89QorpFUDRT7zWGyX
	HL42/ibYbZ9c6N8DGMlrDZHly6SqzZAXgSaNyTrRs3yNrqWa48Lf47u+XFY4ZnvkHHR4r28y9PI
	YETwgIhlNuz8JhZ2ocaJY7KsvuBwesfnubi4eLGZ1QmGoFKxjpok5PI7GgSsdNcne8ZvIHaVVZb
	wn3jqFHL+Ok6Q8VnUhmvRSKT5AQi3Bgf8iEv3TbYye+DZA+vU3So4CQrJnFp2bLWIPJG97nWTUO
	Ff6NZGPHweJ81Wccl5M0hQWmK5Lr/riOTLHJC81Rccv9x8rG1ogspVqNMjJJHLe8r1BF2KlBaFg
	==
X-Received: by 2002:a05:6122:d2a:b0:5f0:50f2:769e with SMTP id 71dfb90a1353d-5f1d9f4d6cfmr2368320e0c.20.1797870913585;
        Mon, 21 Dec 2026 08:35:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm2245724e0c.6.2026.12.21.08.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 08:35:11 -0800
Message-Id: <DNQK1QG59ITZ.2VJ42Q8VNRIZ9@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Samuel Wu" <wusamuel@google.com>
Subject: Re: linux-next: manual merge of the bpf-next tree with the origin
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mark Brown" <broonie@kernel.org>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "bpf" <bpf@vger.kernel.org>, "Networking" <netdev@vger.kernel.org>
In-Reply-To: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
References: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 21, 2026 at 02:22 PM Mark Brown <broonie@kernel.org> wrote:
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks. The resolution is correct.
I already mentioned this conflict in the PR to Linus.
