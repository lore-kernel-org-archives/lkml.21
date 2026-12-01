Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168492;
	b=i+H6LuJUH5KGVZ0UA/srSVQDHQ+nQox/q5lneIEmhGNdzfMFbcd4zADlJMPI07dPmG9w
	 41Ov4tAughFpB7rgtAI4ZLdxmN2stMEwBnhNkTepIJriE+FKu/df+6K7s4bIbQ2CJVkcM
	 UHWUYQ4G7B8HEHsMQhhFwODmItNEGgtJpGkfWF+FCQ7pU7NAy6M3QGhtynhliQO3OCezC
	 HbAcJ/rp2xUZIIBJGWrN2K7DLCAtb3OTwSQsCjcariCMzEsviXzItYTS7jmD4M45k3E0h
	 mr1jj6IHK2Qw7bldiaeEF5JUZLDObAH03iLViU22V77ImgcMljdFfyX3DP6gc4fUguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
	b=kITYQIrUxG/NjgXR6vNJkl9yhtAyl1TuWlMCCWmSDyQzMyrS2XRvjkQm19xjfZAHiUxb
	 yKc6Ohx92Rd6qioqm4G3Gcbe45Z4pIhOEjx6II/KvL7Z2HydvCOMD0a4z0qiuR0VM6Mtu
	 IaGOnY/ud/n6BK7zY8/cBdCMoFFiDyJjrcRLAc32C+6TJ8OHmUMO1O11w3W+qvFBucFoI
	 aRnbEs5RXCASRbN1heIo20nrNYLt64eMh8BrO0wPfAxaTJvo1bMscKX2FYNhEKan8Hp+e
	 /KfMcSo08FeKYPKzSruhKLr+ypx8Pe711BGCKru2cj/5SNJY9MFASqM88RXJ3KFoe8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pam3ljpK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21C6606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pam3ljpK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso114472955e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796168490; x=1796773290; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
        b=Pam3ljpKT1kKR4PlFtnfv9UeDtOCkQ9wNkE0MkN15B30cS8MaeXlbDWURXdbF8/w8t
         zJo9OrbGfCR0RTb4+ZdwN1PI07GUBs3a0W3717q1tb3GKeQUIIXSJcDOivNMEnh9oLhF
         HVhg7ThrqtoTqAptGoBa2hdizZYONxIpXDEmF+A29sY8+RheTf5xUj4f3KKt/aRnU4jj
         ZYDP6VragxRPlhQSZNAhCG+DcoYC5Pz5RQ03eVnE0T18vwOPF2d8kTfmMXFHCSP2OllG
         JsUbslyLodL0fqWiWSXEGBi647Lpd0leb7QVH0icrhryOWz32tb7poWY7y07GHfN0R+K
         bCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168490; x=1796773290;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
        b=WRDlG5Gi6kOpZlZIcjvn3FNRvPXP9fZ6gqtuWpZkc8FP1aqQXM+bhBsM/Yfi108mwB
         aL7wSCR8R+gdEsk9t3NXaHKFm7qfsNfTz81GGjYGoov1bYuMi6fPkmG5qcurxje8LA7r
         p17x0k38UP9VxhT/avKdiyDoKj2qwEqmfRlT4yFfYI8sBP3mytdJQIAv0kDjTDdujzMn
         fYxsgHpc/Yy0/yEuxoPNKwX5ntuVpCwjKudOXuC1j66ZCif7LVa2iKema+voD6MrmHis
         SL5ZK2YS7OjlioTv10WlI0bveLjc0I9Y/HoBStglEJ5J5P4MSYrb132Sli3xHPeZWYGq
         jPjQ==
X-Forwarded-Encrypted: i=1; AL+hErHDNa6rab1rFYAPRRS5M9O5gIyxKHofzDd6OYO02sgeR+hbqvlEUjwaxQh0Asq8B4hLjzEZZtHRRMugXvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Gp1YVklofLGDKrMvIzbvzjx75YI/fYntp3CIDLCm5PKvQh2+
	hd2WiDijz8tzJY6ThZ4gJad/8ddsAuUTwy4MjiMkniHttObDX6iHSvfM
X-Gm-Gg: AZFdTZfIM6kuTldXa9I12lAQ6nr93CuWPQO/FObfmgIuPLTs1LgaMMTTG6XnxX1o5Gq
	cciDPKA1456pLSEaJq9AHVZ0uDCUsAhUD1IPOu1NOOI2p/pq966o8n+i1VD8k7uW46IowWVqw8k
	ALLCsNaQOv+gAO/Yz+c7WJD50/BvIbWJl0MAmJRpSlRjX8pkDlSfNqvrxzM19u9/GMi2vKEOf9n
	hfo/TIdzqiwem18IfxHUk90Y4Gq04/6iagFF3iUxgVhV5ZmCiSUHezRmaR6ceaNksoeZed/XmX1
	dTDkVgub1G+Z8CljSE7wde8bNmZIMAq/SoostlA2DfUFujSb1MYUdp90CS1uJlGNnwTGp0YuPJQ
	475tQXEB1iDIqnBnSPciVpwtZdXqZWB8OiGCSMY0sJzfiMymWVAPWaTESdDJInEyXuhDpEYTLOG
	xq9r4NfZxxBO1quNGCP4mfgxfDh9NjRXVPeKZEnyvoFDOnpVSu2xzy9ysRu8NrtEhOiz5vedoOR
	O3xAY8+TrFLj9WaXdzCfXxbQEXllwVgf7rJyrcrKujcF9ECG9K1naGMWWZ4ciyvJSuoSn3b3KSn
	VqiourKuf5ir3UsMAnpW9xVSiaJ/HHCexKcMFBVz13P/tCrWMLKXcaAdb6DHm2zJAroe7qScoOG
	DjSSXIGwIKzm+kH9dqF2f
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr833083475e9.30.1796168490168;
        Tue, 01 Dec 2026 15:41:30 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1407772055e9.13.2026.12.01.15.41.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:41:29 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <8cd28cd5-3bce-4cfe-9c04-026a4ad1810f@gmail.com>
Date: Tue, 1 Dec 2026 23:41:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------u00PdTH40kNNLOj7STA0O6SH"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------u00PdTH40kNNLOj7STA0O6SH
Content-Type: multipart/mixed; boundary="------------E0w8gAGOIz0rib4EwHmB265m";
 protected-headers="v1"; hp="clear"
Message-ID: <8cd28cd5-3bce-4cfe-9c04-026a4ad1810f@gmail.com>
Date: Tue, 1 Dec 2026 23:41:28 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220106.12362-1-info@daylightlinux.ch>

--------------E0w8gAGOIz0rib4EwHmB265m
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Hamdy,

Thanks for this, adding support in this script for 'visible if' is an
improvement.

On 12/1/26 22:01, Hamdy Abou El Anein wrote:
> checkkconfigsymbols.py does not recognize menu visibility conditions,
> so undefined Kconfig symbols referenced only in a "visible if"
> statement are silently missed.
>=20
> The syntax is documented in the Kconfig language reference and used
> in the i915, I2C and media Kconfig files, among others.
>=20
> Include visible if in the statement matcher so its condition is
> processed by the existing symbol extraction code.
>=20
> Tested with single and compound conditions, whitespace variations,
> ordinary depends on and select statements, and comments. Running the
> script on a temporary Git repository also confirmed that an undefined
> visibility symbol is reported while a defined symbol is not. Checked
> actual visibility expressions from i915, I2C and media Kconfig files.
>=20
> AI assistance: ChatGPT identified the issue, prepared the fix and
> commit message, and ran local regression tests.
>=20
> Fixes: 24fe1f03e4ef ("checkkconfigsymbols.sh: reimplementation in pytho=
n")

There are two problems with this Fixes tag:
1. support for 'visible if' was missing even before this commit,
2. adding support for 'visible if' is not fixing a bug.

please remove it in a v2.

> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
> ---
>  scripts/checkkconfigsymbols.py | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/scripts/checkkconfigsymbols.py b/scripts/checkkconfigsymbo=
ls.py
> index 9f7aed98d91c..183c4f835bd9 100755
> --- a/scripts/checkkconfigsymbols.py
> +++ b/scripts/checkkconfigsymbols.py
> @@ -24,7 +24,8 @@ SYMBOL =3D r"(?:\w*[A-Z0-9]\w*){2,}"
>  DEF =3D r"^\s*(?:menu){,1}config\s+(" + SYMBOL + r")\s*"
>  EXPR =3D r"(?:" + OPERATORS + r"|\s|" + SYMBOL + r")+"
>  DEFAULT =3D r"default\s+.*?(?:if\s.+){,1}"
> -STMT =3D r"^\s*(?:if|select|imply|depends\s+on|(?:" + DEFAULT + r"))\s=
+" + EXPR
> +STMT =3D (r"^\s*(?:if|select|imply|depends\s+on|visible\s+if|(?:"
> +        + DEFAULT + r"))\s+" + EXPR)
>  SOURCE_SYMBOL =3D r"(?:\W|\b)+[D]{,1}CONFIG_(" + SYMBOL + r")"
> =20
>  # regex objects
> -- 2.56.1
>=20

Just a note: there are actually several other parts of the Kconfig
language unsupported by these regular expressions (but this patch / a
revision certainly does not need to add all of them.)

- Julian Braha

--------------E0w8gAGOIz0rib4EwHmB265m--

--------------u00PdTH40kNNLOj7STA0O6SH
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw9bKAUDAAAAAAAKCRDElYPCBXNxILv/
APoD0In9Vs33MF2TR4nOrythRdm9MnrHYWhRwb6Kb9lwOAEA0d6kbuw2SKJZrg4fukDyhNqrBIW7
U8odvbQJyQpoKAY=
=wY2t
-----END PGP SIGNATURE-----

--------------u00PdTH40kNNLOj7STA0O6SH--
