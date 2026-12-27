Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407376;
	b=N7v4u7K6yvSRES4TcKMZzZQf8mq38PPymR0H0B8npVCuN+f+OU0UE4D4T1bvHpHz5dge
	 X7BSWr1s1oASJdRt0UhEfkz3ghNw+A9jtwoUWZ2DzrkcJbYw9E9xl16Sxc04pC+lfdi1j
	 ospCBu6Bx7JOkAqTvF87IWWZstrzCWdsi2j1HDh9Wpp61o/PcgXr/dEj+qlzdwYupWqLq
	 Wadcrnq5EvssUYWEtPqNC6QmibBWNlSVZDZSiuxlQIdWmoTDWDU6u4lhG91WsUT9bSyLd
	 wuG6kLyzGXTocugyIxjcQam/fl1d7WlXBPZTueDbf1Gd0YJNsw5/qYCqKW9LFdcd4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407376;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
	b=ingxi6bBDY7nA6ssWulnWoMMRHOtqdLo3niZYAyCh+ekNdaxsgcgM9i/bt5GtO1UeZqO
	 LEnjrSILWlx5Xa3CJdbnA9ynkqxnHFLHSORjkZGR4ipMd7k8NGnr16jwNKxJ7O1XboAQ9
	 ZKnJMArKCAz/a+6yzh02AZGdLgtD34jwUjE40hQRQ+v45J+zIPD9IZdJToTLf+16yBSU8
	 G5oUi7PAuwQGRL1LEeIMwSa9GgXiIIPcLk5LwolMGSYNXaJ/aA2Rk/ZTIkgISlARj2Brq
	 BJULbWpVDE3vr6OlJabARGXW9G9LvfXPJ4IEgAZse+QswTwXcfzN+QE/A7/aYZS0qRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A71606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866530caba5so3273906a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407375; x=1799012175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
        b=UKsyi6ILTxMmbE0RHrMHuJVLTZegXZ2OHxaHk+2ZKQZL1I/1BqFqNtm3w0Mw/I2vIl
         R7OAQXeiWOhpc3f5+pguLbRduHKvb2mJG3jcyBaceJx5LrGWG22HyobSXinEdBXV4lMv
         0TUA7uwY4P/WNpDyAB7kD3ntlvimsDAkIEIseKoqISO2rBLC5XJrKnxxjHStYFsFwOIp
         lClO0RhNKNUteZha/yTgiBWZer62CAzsW7Rvf7gN87RY4ETwQHW6IHLU2KkzkDYOBDEc
         64ZcTY3R9STbbPEFJ12dxv87zQOv3LcfX5eThtyjbmicrOGBm2PYAUOe2kHfxVjiQYQd
         /Cxg==
X-Forwarded-Encrypted: i=1; AL+hErHTFOaq88CqJRJWI19S5YQsT1qSX7/cDB/lpe2STh7zGwzUcrqHx2uTGlBJimWc87Gl76nh6wfL+S8APD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSALm/sOhbj1q6ObjHezYhoLLLyxFAsBzxTfmvDF7FCWgmxE0m
	w1umHwBU/2vOYv7AdmkFGqtdZsWu9dwKDA6qgGdHFiL30Y6jMRWIEXCrmbgyRvKJ+HqIdQ==
X-Gm-Gg: AZFdTZfBgGE9DvMH8//cxnzKARkaKMFv2uwE3MMXK5btipOlPRncucFqdL2u3e3ToBW
	DIgTjyiMI3x3bPjxzAGYEaVMZx3qFDgaxiH4dFBt/+hzCc7l7h3yNSBqNttefRB454ZihDhTsDA
	49VGr7JBCJ2WBHMaOx88uNPHtL/xjl6Pn8aW9L7xhG65hEO5uhMybU08D5riNl9DXuwfbh61YoU
	mrx0j9mxycb2I1RQxdnNzvoeUEc+53s+hWUUo8IdQ7qssshKBL5OAd/90chO8we9+IL33funKWs
	Ns5PQL5odznXCYZa6N/iqDL8FAK/AormULsYF8KGCx/E2Z0Pplk6MXU2PnrW/NATDFialdXjrzE
	wKeb7iBV1lFrxw79fpccCBBXJajgTimaKzVyDsCzOzRojrgf2Vm5ShZJPekC5FP7k9pEty8s1E/
	R09CRL5v4DJqn/eoUIBqRq5bUFHGpfvH4hcKyYzR1IkzEg1pt4+JreYPrVoxpWDPEBhAJzETE/T
	ceRLsCyEz7WzUuv0BvYKEyBdbZ0QZa+7g1rJQwwZm2oH77BVZOca2qZ637CmUd8i0KCgH/bAIP1
	Dt8v+qctEpwVAO/zkXWNWqTgMLs1VImJtYO2JVV7A8RKJUr90kLhdORJ5z9GWIgk6Iln6R8t+C9
	IFgefCg==
X-Received: by 2002:a05:6808:f05:b0:586:484a:41af with SMTP id 5614622812f47-589a34472b9mr14997596b6e.50.1798407375256;
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com. [209.85.161.46])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm18221562b6e.13.2026.12.27.13.36.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716b58a4365so2544702eaf.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:36:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFBXV2IyJ5EhxmQ9CmsWZEZHYxbj12muCj6Wd56tJSqPzE2C1OXZxQlPFVldU6bAT36/HsjMwTSIGWddUA=@vger.kernel.org
X-Received: by 2002:a05:6820:f014:b0:732:2911:9747 with SMTP id
 006d021491bc7-73ac78c34e0mr14422352eaf.64.1798407374824; Sun, 27 Dec 2026
 13:36:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226132834.3387637-1-rc4d5a@protonmail.com>
In-Reply-To: <20261226132834.3387637-1-rc4d5a@protonmail.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:36:02 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
X-Gm-Features: Aa3M54qZRpGJp04stqJVJl3jDU2G78O0LD6dIFh_EEC3i00jQf7bESj_rO-_ag4
Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:29=E2=80=AFPM Ryan Prinz <rc4d5a@protonmail.com> =
wrote:
>
> pkcs7_get_digest() hands callers the digest of a message's content.
> Its only in-tree caller, ima_collect_modsig(), checks module hashes
> against the binary blacklist with it.
>
> Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
> digestion it wants itself"), ->m holds the data to be verified for
> signature algorithms that digest the data themselves, such as ML-DSA,
> rather than a content digest: the raw content when the message has no
> authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
> pkcs7_get_digest() consequently returns -EINVAL in the former case
> ("No digest available") and the signedAttrs blob in the latter, which
> is not a digest of the content.
>
> With authenticatedAttrs, pkcs7_digest() has already verified the
> messageDigest attribute against the digest it computed over the
> content, so return the attribute value in that case: it is the content
> digest under the signer's digest algorithm.  Without authenticatedAttrs
> there is no content digest, and -EINVAL is still returned as before.
>
> For algorithms that don't take the data directly, the exported digest
> is unchanged.
>
> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digest=
ion it wants itself")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

Besides nits below
Reviewed-by: Ignat Korchagin <ignat@linux.win>

> ---
> v4:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v3:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v2:
>  - Resending unchanged together with a reworked patch 2/2.
>
> Verified dynamically in QEMU against the current tree with a
> detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
> pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
> under the signer's sha256 instead of the content's sha256.  With this
> change applied, it returns the 32-byte sha256 content digest instead.
> The certificate in the message verifies.

Instead of this description it would be better to include the bash
script with exact commands directly in the commit message or even
better - add a kernel selftest.

>
> AI Disclosure: An AI assistant was used to assist with the analysis
> and testing. I have verified the issue, the fix, and the test results
> myself and take responsibility for this contribution, per
> Documentation/process/coding-assistants.rst.

Many developers use AI assistants now, so this disclosure is unnecessary

>
>  crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index dc9b69478a52..1a44b70ed9d3 100644
> --- i/crypto/asymmetric_keys/pkcs7_verify.c
> +++ w/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, co=
nst u8 **buf, u32 *len,
>                                  * intermediate digest. */
>         }
>
> -       *buf =3D sinfo->sig->m;
> -       *len =3D sinfo->sig->m_size;
> +       /*
> +        * For a signature algorithm that digests the data itself (e.g.
> +        * ML-DSA), ->m holds the signed data rather than a digest of the
> +        * content.  With authenticatedAttrs, the content digest has alre=
ady
> +        * been checked against the messageDigest attribute, so return th=
at
> +        * instead of the signed data.
> +        */
> +       if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
> +               *buf =3D sinfo->msgdigest;
> +               *len =3D sinfo->msgdigest_len;
> +       } else {
> +               *buf =3D sinfo->sig->m;
> +               *len =3D sinfo->sig->m_size;
> +       }
>
>         i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>                          sinfo->sig->hash_algo);
> --
> 2.51.2
>
