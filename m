Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989395;
	b=xPRnwgOxCH79oDL9b6K950UMVkPZg/wv2WDNcw++41DG0MeO0Ne9tyd0A+wTS6cbzE8M
	 3wm2+gLkgYnU/cZZYBtmZRJLqyf7D9TXMFm2GE1J8L8Zmtx/RhH2EtXn+00099FuReiNV
	 E0WRUm3ecf7Wahz8QYvqKLtclzbvwo+7ZT996LMma0dVGedEoGAyPlvQVEqbTlblmf9wN
	 A+8v8e0BO/XnrjJg9/YFvXV9VKy/LcKlXII0+c32yxaUF0pmonuVjw468O95WsfAjfdKd
	 MpaSuxs6NzQqTeffq16KDHZuv2FDzj1WsN9MLQ/Ezje90Psv/cHPXjB8IOxXausEleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
	b=ZWf0LxoyExQ7TAVmUNx9Xf2LhazkEeCdygmQvCItvG8ZzHMJaPSCLh6pNM05rueDyUhq
	 6MMUY2RatFdDCovArbNPUPNAArDj9jyH3Xe9OEuhys7sJ39uktfjwtXeIY44yx6e6YqCw
	 g3D49sOB25Ele0i5apKQqmknzdIceDdEuQr8d7O2ijO7OB2RtSyT+0ui8WzdYshNjIJFw
	 8IR9kEvJaxnsIeN4uEs4XB4YyYJ7zI6ff5Ll1GjX5te0urB+DVI1Hf7qGwCoEkVLgiHls
	 Lm4qEJzZyFTEdaeCEzDidSWGlR/yW+No0pXGvaysLm8UH9FQV3IZPlfL+DTd2CLQI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="XZk/FKdX";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85029606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85029606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XZk/FKdX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso4767485e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796989393; x=1797594193; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=XZk/FKdX1pgwR5N2HNn1gxPW9DeVgkcsz75PFhHZ/f/nNJlrWstFN0vWFM/V2zt+ID
         KtBZDZrBLAspdaKt/LUFZhqlMLxuV9Lu86kLeEdsq5U0t8jreESL/JxqMtaCBbpVhMIY
         PF6BNF2VKF81BBwQnSGZjz3AqZZUAD/N/DTMZe3s5j7FFJXW6ScHsxfYaM86EYbFPGoS
         5ocFCM55Jf0iPjZAjnrnK4OhLBXXVsx9wWfom3FM8AAANlhSuQBPqCtGbA2/z9rXUJ6A
         j9NTiqqBPM/5pTy5IBXUzqgxfWhu/cmMkXxj4iQB2vm6b/eRA96fyO1Tma2BbQzDMD9G
         C4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989393; x=1797594193;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=rwkZCymKTbJmrCV+uEnln54/df3SLh4ZVGrk0+npifndT+e7qnpQEFBHOO1PmvXY8e
         eM6hgA5WIiYdp2X+lgU6rvGSyavoD77OM+KcM2DQ46QidoSQceuVNbDSpVZfHJB/0Mwd
         Z4Ia9oOd8zpon/6LCFhhfTDOWRVwE1L84vLr/HLU+zUoRLgbvrKiJd6nscZWZ4UhYIVm
         HFPdFLyzTB2O5pZL2gJne7X6AaC8CSJXR7dD/eBopFkAy7jrFlk4neM9vYCO8BJqGBcT
         BgDWy1lAzFlgE1xEOWyRgUv3/qhUxxnWFX6wiB5JjHnVMKRY1w5IrHlVtwJVJtUxvzPy
         0/4Q==
X-Forwarded-Encrypted: i=1; AL+hErGIILi7HHM9ks8ecN8bKVgGWZNPZqS/LsQ8sBElrrE/J9AnZGPE6A/NqvTlnV5W4DQH5+AfU/DkhWFRaog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ln8I7xOVMPRFjhCbyX9H5MIGyX1AXZQdgKV78gtqgXTPrwkEP
	1n+LgiLYDgKUbwkLqSGOTM2kYqSFjWD3YrJhu0Bz9ObcXo+x3XXKnus/Bh+n1d6VIf79
X-Gm-Gg: AZFdTZe+NvyINXAkExGGbqxNR6jLJcm9uJ1oTLklyAubtD7FbcedF367Gb621wi6fte
	uIVRJQekr+GZrjzlHRyGNEHfaz2Ouu2Q8cCQR9dKKPAPadXM/JUxOC8YiHIsSBFvrsSdwkmwlBq
	w+Kh3jesqqRXRcgIY+rC5BODZeqo4Zo6ra3geoFX2wqKubDY6FxRfhx7G2zKuXpEbK/EePmEhml
	YVaOf3++FYR1l6Rh83eR/cmRBAYbsOs1w+5gm8NsOgYLLg/RJfCcImcDK6eH5sRX4smeH50+shl
	SFRJzJGUO0cZhIzDwz+D+2UBUCzgAJjWa0OfDcD7fkT6dQN4J9NNgd4iuYMG6nnhLNgOtqhqxWl
	IqZDM9J1S2QDj/8afZRKjnmi7LB9uHO/n1tIisYK+oId4eTAMR/qFzwiMRTw2u/DtZAx9srDyid
	fJOT/0aCn/rMUT7rZuYehub3fNTvlFgTJu6cputiYwA1I42u+JzGl/ehXJstlQKrn57EXx27OFp
	fMRt/BuyPJSBhYzdSikmAZmJgg3ZrtnziQXwofgLo2O/AtujO2QayRmcnvRKYbB+dpIMTZWoQig
	rPnuUhQDgtgDG4W65ZSAXIVTqdMstjgQbMz/i+DE+65Q5592OVYyua1/HwK1oWpD5ftNlky4jEC
	oVZ50kfsV
X-Received: by 2002:a05:600c:5013:b0:4bc:259c:fac4 with SMTP id 5b1f17b1804b1-4bc27a2e996mr41463165e9.22.1796989392898;
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a2c6sm3816799f8f.27.2026.12.11.03.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Message-ID: <998c5de1bd5d11d470b127c9ff1dd80a656f4b40.camel@amutable.com>
Subject: Re: [PATCH v1] openpromfs: fix out-of-bounds read in property_show
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Jiahao Li <lijiahao1@kylinos.cn>, davem@davemloft.net,
 andreas@gaisler.com, 	viro@zeniv.linux.org.uk, brauner@kernel.org,
 jack@suse.cz, 	linux-fsdevel@vger.kernel.org
Cc: sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 12:43:11 +0100
In-Reply-To: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
References: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 17:37 +0800, Jiahao Li wrote:
> is_string() only checks that each byte within prop->length is
> printable
> ASCII or an internal NUL; it does not require the buffer to be
> NUL-terminated.=C2=A0 When a device tree property value is not
> NUL-terminated, strlen(pval) and the following "%s" in seq_printf()
> scan past the end of prop->value, leaking kernel heap data to
> userspace via read() on /proc/openprom/<node>/<property> (or oopsing
> if the walk crosses into an unmapped page).
>=20
> Fix it by bounding the string walk: use strnlen(pval, len) instead of
> strlen(), and replace "%s" with "%.*s" plus the resulting length so
> that neither operation can read beyond prop->length.=C2=A0 NUL-terminated
> properties are printed exactly as before; a non-terminated buffer is
> printed up to its last byte and the loop then terminates.
>=20
> Fixes: 3d824a46b721 ("[OPENPROMFS]: Rewrite using in-kernel device
> tree and seq_file.")

Hi Jiahao,

> Signed-off-by: Jiahao Li <lijiahao1@kylinos.cn>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/openpromfs/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/openpromfs/inode.c b/fs/openpromfs/inode.c
> index fb8d84bdedfb..bb8b28c28425 100644
> --- a/fs/openpromfs/inode.c
> +++ b/fs/openpromfs/inode.c
> @@ -75,9 +75,9 @@ static int property_show(struct seq_file *f, void
> *v)
> =C2=A0
> =C2=A0	if (is_string(pval, len)) {
> =C2=A0		while (len > 0) {
> -			int n =3D strlen(pval);
> +			int n =3D strnlen(pval, len);
> =C2=A0
> -			seq_printf(f, "%s", (char *) pval);
> +			seq_printf(f, "%.*s", n, (char *) pval);
> =C2=A0
> =C2=A0			/* Skip over the NULL byte too.=C2=A0 */
> =C2=A0			pval +=3D n + 1;
