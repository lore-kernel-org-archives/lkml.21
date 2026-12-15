Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339835;
	b=FtQOIAk/SyRD2BCMRb7educ92WoKyxUI/eCWxoen2TpJt8JCiCUhGQ36Qm55nZav58/7
	 7KOcxXGZjRJlswGtY+EZRMF/sAUYpMAU9bNMwFSFnpOvHff6XyaTUfAooQlXgM0JOpgCi
	 SLlKyeoRjJGjiZyGbgMyw2jsb7a98hFO5Rgwd9Dynh6gy/tWVdYLOtQmjBrsxtlH45yv3
	 zRid1OGGCWW2qDTw3AEeMDmp+IjPzx50veUemyApcLZhifgnJeUl4Z0JrXRZO+8e3bDYo
	 UNAhQZEjumeceuTGfnP7NzYqsPwffN2TVYqRixf+enAiZiZ7f/ZvlztsV2XP+CRJ1Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
	b=ktFGdT23pl42LJyyYNhrDBdv6e5eNTTRBPilzhIszS+O49BglAAZYC46V+uuFkvK9P8Z
	 Xy7fHm7aaSVRsKsuI2M/3NTV9FsdlR0NYUFyqGBbngWmTD+ZDgZANK2MyUxNkYsumuFhi
	 wfmHj99Mzackg1wpoI20O7mmLadu77+QTrx0BVz2l+3qM+zzaUxiNWKkFFhR8wNfhHz1c
	 Jv6sTG5yNYvOchrja8DdzWi8a3+FnNnioUFE/a0DxRsJcMbKREvO4VvxEuGMNGfg+nCiB
	 kwix7ITFtLomE0j+Fw21V++xTR7kdms1w+vfe2ab47vtAw9HTiUjw67wKc6u+JolOkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vaw+y/ld";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590ED606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaw+y/ld
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866146dc791so118116a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:03:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339834; cv=none;
        d=google.com; s=arc-20260327;
        b=JFumD2MV5L5b4ZLT1RvvBY3d6FWXyBIqdqS+1qxO4dEv2n6xmkjw7cnLVhitBOFsrN
         W26HkmcwrJeShTMfzSotDe46q9+HlRZI3jSrTz9WY9k34hTmdO43llrNsBRl3zwjuzTK
         FV5c/+KK9TLmHuP3HaTewpAi2EaFc9MDkFW6y9kk08sDeS9k1RdTdavJchhRccofII/d
         DZAumi+sPiZZrZh6qovbWQjXtePlTprf9E426Do4MzIKLdMTMwV1XvdnfKLEbN59DjQI
         x9e9HNK6lUjelvrA2vqSp6CGZcEQiRKsncEwxuIPjSOlsxbs1BsTkUi7X1ExbQRJMDZW
         PKbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        fh=kuguglRquasjrbMyD0aiKhKPf+WFwkSjdKcb9ujRwuw=;
        b=H+2M6gAjWSPQx/u0+HmQHIdWtK6xXK6YpjODoFRTf5DdXQb9lmCJP9Z6egPPqZpxni
         F0kgvY1BtSFfUv7dSQYNMZBThmwz3tlRn4rBHwDuDAtvEFB0MZsmZiJwuuHOXd37PIb1
         jLydeOvbwe+oQHzfO2Z+bV9LXfvVvGbArt7PrBZ0aJzDfy8HwmTc2cQho50ZHHSbs2ii
         bDWQWu2vj9yDJBor5XPXKGn383JetyE10t5aO/0VZZSmUPMFi2PxhF3LCp3K8/C+Ht5H
         vxGEKvGtfCxNeuJ0nhNDQBmpbZw11YudYuHfPZD93l4TBGVwj8G/LhIUAw+GFvevDFfL
         oJ4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339834; x=1797944634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=vaw+y/ld9ZI1d7ZOWlxrzIhKK+BUyH677TqFDbyKjeBCaC6jCaLjy2IAWHkDJvOCW/
         Fg6J9UPhR+cAU3TpvwsgkrYAwQ97R5NUo8bS+4PGYLw8tT8+6q1WDVdJrX+z24BLPQlk
         DbUJlXAi9B0KohRnD/foNpAJ62Mu7t8VoayVv6ACBbBHmIY7iZRMg5texwZuTFcAVd0U
         u+n9/bsCOKLe/Ind+Nq3anUAg+oWksH59OmfgpfvycNECK0E+agEXMSD5G2x8Qpc4KuX
         eCv/pXwRVyJNc5viCmO9BC6WuR4LTCh6sJBOmfSOcdrG5sOlrESqU8tlBxTTLjS5mwLm
         zQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339834; x=1797944634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=mR2X7SNexD6PqFHXLxVUtxwuBfBLFoeVgHW5gzfSz6dqnYzkEQBH58XvyuC53UYk2h
         Gw5dHi+tyk2W0rWEmk+8vpJiddi2V8X/v6WoLxC065dWsPZxDoxoK399eN2uQN9PIbOi
         B/J/Xf3soJYYeXQeAgIcB86j0c0kRejrUkp7oIBgiqtlOWdyaxk+Hq7ILeIOkbfd2MFS
         pn0y+oWw+Hi61FfjJKsUbKrwyMUJR1HQwHzBTgr9v+qa/IzPtXLY9mw44e7HMDyScre7
         xujyr94Ld2DS/k802kgNZyk7L5pP54WZ9xFngvGCRBM7I25xt4FkLc2BmPW2dQycpm6v
         6Y+A==
X-Forwarded-Encrypted: i=1; AL+hErGcJhDGkrMlFR0tNK8N+2p0LstjLATnlD3FroXWj5cS/679U9CS+plKwsL7MfALgXCZeagjJEEqFb3+nd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lMztr4fUM3INcSAMfKOQrSyajeNrRD6CIPF/Tmb59q8QRRW+V
	L7JRHVwAUMDqfR5uRIVVqxWuipjGjqevz0NwX8EhCs9KS0luurVaITG9V4j2KYYvTbptrvClClq
	2bTvhYSVw0cypP02lyX9vbOa9pruKZ08=
X-Gm-Gg: AZFdTZeso+MOI2HmYh7fGgo6ylDAAEqogxwv/gxq4AOlPRWFEP+I99vJSx2t7U7bs3Q
	wcOHrZ43cu4V9jpk1NvuuiR+KZz+JjZrfXyA7vkC4N71OyLDfBSiBIDwp8wK5oydxlIzhaz24sc
	Vkm+EJf7AZS+f52wzpizC3LGQUl3CuIDmClMkAne0uXv2QTQ3zDTY21HJKTd72U/EAOzdRD2bCl
	s+gu665aztvDXhqCD28U9JhQC6zQKoFP/zaGg9uZNPD+fp68kogx3beWywQ62KfKnd0OQEal54v
	EYlAOJo3EOBTMH1C7gbzHY/B7G0stuEF5M5w+cqlsjmL14dj9FsNcBefFLppiOqXkLJzV/1q2Uy
	wfigSK/CISj9bE2jDt/xVHtS0cFWFdD6iKBpzxZTLMqdHjY5tXcE+qo2Of6RootkThdNUL/IDbi
	sn2PyD3DjG6lF6TW0L9qojO6n9rA==
X-Received: by 2002:a05:6820:1508:b0:71d:fb1f:be3d with SMTP id
 006d021491bc7-71dfb1fbf3amr1170093eaf.49.1797339834046; Tue, 15 Dec 2026
 05:03:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-5-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Tue, 15 Dec 2026 21:03:15 +0800
X-Gm-Features: Aa3M54qqBKRwNr0i8E2XD0qszJ85gTdwCjv9t-RbtYfJpoXGrV5bxsENRrxvLNM
Message-ID: <CAAXyoMOV5sZ_kEuZa4tpcvZTkUrddovuq2eVQP3b_S41dBgL=w@mail.gmail.com>
Subject: Re: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm YT9224
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
>
> Add a device tree binding for the Motorcomm YT9224, a member of the
> YT922x Ethernet switch family. It has 4 internal 2.5GbE PHYs on ports 4-7
> and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
> port.
>
> The YT9224 port layout differs from the YT921x family described by
> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
> give it its own binding instead of extending the existing one. This
> also avoids the dt_binding_check failure caused by yt921x.yaml
> declaring compatible as a const for motorcomm,yt9215.
>
> Also add the new binding file to the Motorcomm YT921x switch driver
> MAINTAINERS entry so that it is covered by get_maintainer.pl.
>
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
> ---
>  .../bindings/net/dsa/motorcomm,yt9224.yaml    | 140 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 141 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,y=
t9224.yaml

I think sashiko is correct, add compatible to motorcomm,yt921x.yaml
and fix the descriptions for mdio[-external].
