Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553660;
	b=NW4RzgTQCkFGGxbsDxsrbn87o/sVXz+VlzQLB5vmIoQ9+dEN8FY5+b1083w7xxMBC98n
	 66BY8KTrtFtTDBT30Tcx+M8ucMLWem5efexGJ79mv7WFU8AOiEjXvMqvogsyqXNZ/AY7N
	 EodFdbH5TspC90HuLzLQp4ngBgjbi31qPeLdPfD4tOXXjyfgvvvqlH+arHUtpbb4+FjuE
	 OdvyMyfGhws7hMNbPjfF8KQhrY5PKlKZZeAESBMp+27GnrAU9I5OD6N/lBh11L9T5P/Uc
	 UKy392S6JeyaU9LbLCHhASNSa8HIrlhkrxiAAAhNxkDjP1LnGHLSeoQPgY5yXYzn3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
	b=4KDhK2WxJAdE2LEMxPnLEC9Qa9OaoQXo5GoyNI+729Rh6dbceKB759BSNuiNYivdjNBd
	 8v9mpZ/7u9J0i2h13Rb3yuCIitKWFfl15mcdRlTXxHCBxNX0hKYRTdYPtZokALkaWx64y
	 LvOYfjsBLQFcAiPiVR8uL4Q5ROHg8ZlwroShI88dkzm1PQ77PaSFW8imOqWnma9aVv2bv
	 fkupKIF0yvwgxqKzvE4F2tXPuU2JF8RcVTvtTJQ4uPBHKFXqqfMeIEoaUBzGaCUWrkStr
	 3d9E58Y15CmEkWOLdXZek0DLPiWgjqV7RGcY3/ZxWryIB9cq4seCUkgcyV0DEBnXSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SqBA6ES8;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F18606A323
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F18606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SqBA6ES8
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1836005a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797553658; x=1798158458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=SqBA6ES8Lhb9pttGRvDk4USXjYMbpwLqxjBNTOdBE5rOFHnzjjYi4w6xl4wQcDJ1O+
         pAvBPmmVAUixngxMJhfci5j2MU9XNny6rodKOG41FboVWscyViVCs2+2yZk09PeR94ku
         u4GwQmpclgn+iXtp49PbEwxTPWpe4KlTbKdeA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553658; x=1798158458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=p/UzRd1NOX0TZfpaTkvLE6O1MT2C4IAgnghEAepFB0/7WxBM7txqdj6Xf7ujlfa6W3
         32+OZe9e9orhZUO06NbTsEuYhOET67Hk3n7U8dvJQIVTuwBnqnFKuRFWS5A7Ex7G1JeA
         /okCLHVJvHFWb6p0G2E/ln+OFUudpeBqoqMWI7+G8uz5uNqNBg35HaqLRDz17FhCcDuz
         4KlNvI/SUhdUsDXmedH2s95qdOxqZNPkG3GwBTXkjoHXKR011GkeEXUplOynyLdV1s8y
         sVaMqntqVlp/vw9kVgeBD8h9ILAfcCH9EL9Uq0ENuNqYspg6twGQKrsk6bhlrMV1r9f6
         jEHg==
X-Forwarded-Encrypted: i=1; AL+hErFSMzOYLnajmT4g9URu0j91Ght1YzuDwyx33HLpFwjdrPKgdlLrhQP9ImEcTc7uVE/5GLsid2BKmd9nLAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkapFdpbw3Ny+YP4Xm+qbJ259FANia95+itPmdz5Vn62nKSm6T
	u3k0oLvI+ETuBo/o2F5rxZIYCxxBQJIImqF+Pn0hzfw31h8v/QMI6uUhQKGD7EkOykQc4SeIOGP
	V2cY3BM11
X-Gm-Gg: AZFdTZcQ6KMW+aZ/RU6kQTTqDBAiB7241+fmphp8465O0teOn4oZTUoN7tjIvJbntXb
	FURR92Sq2msOZHVGofvlBfAdSP8f9sushdTYq6Aue3tzQz/cwgMc8Bn0Dw/rOseoPuCVftd70L/
	ZXhLMc/RbnWimJJm/lltCwwJ26lJxmquCiZ4Csxo/Kl3AP/RlKoZz/CaOFRn92A1fgVj/aNYHIt
	MOved/skGzK8Hkhrn3yC1wfuu3l2lziS5OD6P/d9/+3n6u2XKdcxjFlAEGgHlK2MnGKTVnglWph
	nX2q94wfp7tP3Il7A9B81oVSjjaN+c2colBUGBIoQ6l76oeE2rbUc/LXED2yXtwjpG8EczBA+ah
	s1hiEdDkA2jMYovGy0T450cS2YdFxn9jMhU6MkTW/Qa6g5I9odBqAINSg66EIyg8vHNd9WwGky+
	yVXNX4cQGEfXYHu7PFa7Z4ZaBVwR53IwiReRL7QwCchgiA8nx8ra36QBtsY8iYSCTynuGvYymIe
	ljNd2W+lvKoirdvheyLMpb5rS5jUVJvCPsF8IoHtjNPkycDqIzfoxlvT371pgsJA8IYgKANn9Sb
	bsJzvNhsvjO1BzgwcfGDy9oCBhpPldg1HarA+2NKke4Lor8UgePPKDYU91j31xP4x9/UiPu2a0N
	zZ5n7AQNMXh5pJVE=
X-Received: by 2002:a17:907:7b93:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c56a378c1e7mr258393166b.38.1797553658602;
        Thu, 17 Dec 2026 16:27:38 -0800 (PST)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com. [209.85.128.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm221637366b.78.2026.12.17.16.27.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:27:37 -0800 (PST)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13829125e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:27:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8fq5WwKN81HlSj/4ATHuaXJAOc6LxmgImkRU+fRvdA3R92rr1ncg8dd/ij6jH8LardyePSovm9k3N5VM=@vger.kernel.org
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bd9df4516emr55595565e9.2.1797553655959; Thu, 17 Dec 2026
 16:27:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217073956.16265-1-evers_chen@163.com>
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 16:27:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
X-Gm-Features: Aa3M54rJQI8KToNKS3zcWKKhdH8L--8s5BchnQWhSXlsDUxXKnGYkAzT5JL0sTQ
Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net, 
	gregkh@linuxfoundation.org, jirislaby@kernel.org, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net, 
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:40=E2=80=AFPM Xionggui Chen <evers_chen@163.com>=
 wrote:
>
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> The kgdboc documentation describes how to share a serial port with
> the system console. With nokgdbroundup, other CPUs keep running and
> can service receive interrupts on that port while kgdboc polls it.
>
> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
> eight boots when the UART interrupt and KGDB ran on different CPUs
> with roundup disabled. All eight attempts with roundup enabled
> succeeded.
>
> Recommend a dedicated serial port next to the description of console
> sharing so users can take this into account when configuring kgdboc.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>  Documentation/process/debugging/kgdb.rst | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/pro=
cess/debugging/kgdb.rst
> --- a/Documentation/process/debugging/kgdb.rst
> +++ b/Documentation/process/debugging/kgdb.rst
> @@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only m=
ake use of
>  ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
>  a built-in.
>
> +.. note::
> +
> +   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
> +   If you share the port with the system console, another CPU may
> +   handle receive interrupts and read characters intended for kgdboc.
> +   This can disrupt communication with GDB.

Hmmm. Documenting this here seems like it makes `nokgdbroundup` an
officially supported way to run kdb/kgdb. I'm not actually convinced
it is. In general, I wouldn't expect kdb/kgdb to work particularly
well in this mode. The debugger, for the most part, assumes that all
the CPUs are stopped. While things might sorta work OK if they're not,
I wouldn't rely on it and wouldn't suggest it to anyone.

Grepping for `nokgdbroundup` today shows zero hits in the
Documentation directory. The only hit is in code, which it looks
pretty clear that people shouldn't _really_ use this option unless
they're actively debugging roundup problems.

/*
 * If you are debugging a problem where roundup (the collection of
 * all other CPUs) is a problem [this should be extremely rare],
 * then use the nokgdbroundup option to avoid roundup. In that case
 * the other CPUs might interfere with your debugging context, so
 * use this with care:
 */

This makes it feel like this isn't truly a documented / expected way
to run kgdb, and thus it sorta feels like it doesn't belong in
Documentation? ...or it should be couched with a lot more warnings.

Maybe it would be better just to update the in-code comment warning
that if you use the option, you shouldn't use it together with a
console on the same serial port.

-Doug
