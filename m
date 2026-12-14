Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280973;
	b=eQZGLdWTqPmCU7ir7lTckALUS6I1uZPLxmnNV//8nAj3Gk44/rOysdyOBTba6o7220io
	 J+/4S5IJZJaZhhjU5DOACTzTKoj/zojOpf5Z8Jrp2hZqfIEjhSvIqCbknyu8TvkQYDP9T
	 TfJinKY/bTrZrpLs/4LNTTigInoerv88ptt3OrQ8M0OZ3MFIvo/W6U090OXvVfZJyXUvF
	 wRxhGNYAoVpLbf0JUyloWi9f7YWDlWIodTScbktU/l0ZfMRqMXH9rgckmlpoS8cpWYYgs
	 tvOrti9MSrxYjju4TppNaPEHvlIbql6aMDPtmamgznOFBWJwI/47EzOu3R/SiXGZb1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
	b=2m/vOSsD+YQ0zjj5aeOk0Mmwo+awH4UMgsyBFdUpuIJg53S4kISNwQXPIzpQm7CxYTKa
	 OHTAuDS9Q7oLBC+8rWcZwzU0VY714br24y51jgjxqNmqZn0hKJXSjWpZmMhriYKvqTDuh
	 BEWgOx9geGrhQjupbcqxoEWExalQKGsJhSSWGXpl8ZAcPZDSGdB6EZ+3vy8xc0iONg4K7
	 aIN7+4vsUvhexmRUS02E30x2DVyRMg1YSxH+Dzfp6br8rruFbvFVAWnddqC2MavgVlwBS
	 rXcjgNsnnoFssprGwv1AEYijQofVebjHdHWMjErL5Jx8SMu/r/OSW8OioLZkTle+Ktw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D875606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D875606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2626b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280972; cv=none;
        d=google.com; s=arc-20260327;
        b=ILh7zK9c2gGYk5D54nrlm7VxOzegTLIZF3LzJRdRandDMKSwfH0Ab+LBZGu4kHBHBC
         impReYp/O9MXJ8zXHfr2QS9XVdkyjp1DdOnCWbX5BZ5OMm++llyK2WwYyCj4XIzmZt7C
         g9W0LPlzaG63xg1N1NaQ+dNrZfHvwweM9QltizxZ86XqFb5kOJmIWc7jD8gCy2FFL1m3
         fGIP9+opSsxZ9Hx3ooPLZYVzvlLNZYMER9qz/bikNXsadOjp6a2Tnt4mHTVpnh50JuYE
         x8uCr7VDwUCmqydpjemkcX6pORVq7n+5s5Mu7hT6MefWZeXkwtB0ynBUWR73uhtkvbv/
         z+nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        fh=ixayZUEncdOKfXd7BQ/EH42hJGdkWg+eyJTMPAm8khE=;
        b=U9VkuVaf6OEwKXC0RdSd0iIDRHgJa3PaZ9JcBX4qYQGGYxiIk9bajM3qMB/OomscBk
         MsODrGGEO4r7d55Jln6PAeyea+FKYa7BydhrKqhefOfN/JZV5ZZjTW46OwHOHxOoOOBc
         JUtBw6ZPZS3nLTR06vWBEPHFYLLNjroRBh4zNZaNze35qZ8taf3vgvBbMiptZsAcHhIu
         rPVeiY0FnATw7VsMWX+CLIccqBUJSpi319sMBo7rtFkNvhyRjGKVLFQ9r0cCeGXzUsrH
         n9V7RYkKDa8go/8QD7TjDH8rrAx+0VbxnXJsFx10Q5BAiOt8PSbyyoXP0yx6mdUBQCzJ
         LGuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280972; x=1797885772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=KuGEW+T86rg14BwXMBDsYXXU+kV13B+GWywZPzVtfM0dKdxKJ6/QHJSRwSVEjubhhb
         hR/oOZ+mZPSZ9uN/8/Fwg6Ax5/5ecPVXFmJjeiaSqSaf100j+W8VylrOcWGut0gQ82vC
         granVRDEYN4umBuQEZBZXtKYUCHo7/BaTknBraLWPXk3dIBC24H3EWVyOFWD81hPgCnd
         LF0Z9FtJ7CqKXhWv78DH1DEpjaq/WDc76N3C/JC0hIct+Fedtbi97V44ZpwNF9e4YPhj
         02R9W0B8IhY0pFByoLmM2ynewnWXu0XBlgXDmVDbBD5KmQUzqo5P+Pb7hWvbB1xziBxi
         1UhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280972; x=1797885772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=v9caNztGunIgy7E4QuozKh/T6Lh2eJl0Y9tmZ2+3bKoeDi1nybRrUnNmn64gSMoc1Z
         Cy01ndIsnjk0WiOP6ekMP4oWfDL/V8VJ3mnsa6xWA3cBJKab/WxRl/q2Ynew8P4CCnGU
         bFTDIINy8D4euqWdJbCuB+c//9YAs8TndiCmT/J6rSblLx2hyQOnNE+9D8tscZXQ37SF
         Jq0SkDcTRYXH2CSVY3ti2SrNDCeKYMsMUf5a4GkpgnTAOWlS1epp5uHj0uZNBHRxB5WX
         AtvEQsK78FkE+rvNuyYOesiqQXIEelgOKccvrSjnAlirhlGvKsbbCByoqB7JL9lZZwD7
         fG+A==
X-Forwarded-Encrypted: i=1; AL+hErGmQbbsJSXVaC2pQijI8hsBwBD15WV+3sL8+TSSGdMzkeqj/DhTK3aWXnFTycrCKJVgijN1EB5uYK/7AtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/WRpXtZVj1XK9fctJX5vokNjcm0kXGz2mw7/ME+JUH33txYKN
	39u4+ssjwvZV6QkDFVecwVer4VxkiYPBlRtvGIP7AyWOy9GVN0Gq2q0Mg9ppfkaVZpbo+KNDSoP
	4d+nn0SUy7vBGJWQuJVGqAGEfK1DavfE=
X-Gm-Gg: AZFdTZdQhVXfW1xr1jdTsktOds6aSHgq8804YTo0PWOnVKe9KYD21Gtxqe2i7IRIrER
	NjX4ShZT5fKJp1Q47AD5gzs6fqIcMPcdeVrV8lUpnAMpgAz6v6J9IA2uvDjQZf+qr49d87LkHjB
	HlCz8zOvbymYTfsRj7RcHdcGJPfI9mgok6EsCY2BgS7bxiBnWqecboZs4UWEUvO1I1TcyrjYSia
	8/OToXdv+yhe/+r7LFbMcBeCa49br+Nvo13/tVQgWSIDtM7Us5MzPgv/pIDEO0a6b9ZV4Odkl+a
	UIuIXap52++Cqz3owNzB7pafWeMxrMbWKHkazwDxp1hKwZZWr3z6PwYlkEHy8SelcA70XOp9ge3
	mfANoLVHpJkI+vETpewI/QyIfhQQA8L6nOcDi1x4uppaaV2IPbd0EZLsfpvjpduy+YlDfMyzW1b
	86Do6VV1T13nnMb/iTjfhgwL3hhHCkPmIhkrO7HQ==
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id
 d2e1a72fcca58-8e9ea6cd7admr5573841b3a.31.1797280972383; Mon, 14 Dec 2026
 12:42:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120035521.2098757-1-pkfxxxing@gmail.com> <20261211022642.347627-1-pkfxxxing@gmail.com>
In-Reply-To: <20261211022642.347627-1-pkfxxxing@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 15:42:41 -0500
X-Gm-Features: Aa3M54qlhTBAK8Z3U4J8gVkdCR_e7i0usE-qesKoC7Lv__8vZpbatR1YWqN75ig
Message-ID: <CADvbK_eB-PFsfkXxnaGFJJT2DvH7bwQ57xzSafps_dEFSb62TQ@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
To: Yong Liu <pkfxxxing@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:27=E2=80=AFPM Yong Liu <pkfxxxing@gmail.com> wrot=
e:
>
> Hi,
>
> A gentle ping on this fix. Xin has acked v4. Is there anything else I
> should address before it can be applied to net?
>

I noticed that the patch is still marked as 'New' in Patchwork.You can wait
another two days. If there is no progress by then,feel free to repost it
with my ACK.

Thanks.
