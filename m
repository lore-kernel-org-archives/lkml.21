Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393286;
	b=YOf9RPSxs2Zmm+LWAWnY/fcEOaNEoRe2DIeFJQHoBIdeURISBV1KXBzaa+LIScoz7t4f
	 CtoXTVAc+LPe8nLwuO8YR+eEhKnmlQpHDNBsY2lJiWI7enwfm/Ah8Eu3lmm89oyea1A8f
	 qDqonl8NnuJzTdf8rqD4RcjFF9UJT8u+OuPt8IMUfCvhZi5hwIUQdyl02Q1BQuUscCiMz
	 x3stLro6PFs04+we0amtePwHeB2bgldxR/DelcqGJ7hnJNimsWalRu0Jp9/kqqEQU/ZPT
	 0St3gqXxH2Nviwz4vj8yIceCvMzQvDFCIizyJYaQp9XWbyTRKfhPR2J5WpzDNkOGbqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
	b=msWexsPl0CUdKPoVEXNcOPtjSv/PWFwGaEgyJ5KCB9Vem9VUZ0FhNr7FL34d/WtCdMf7
	 ZjtPqkWvUH2bId5lR+DswrTbfRNoLkUHceJyTz1lI95uLbqFh2uSu019q7QV66BD65Wux
	 keVWnX/XzcLSrtk+BCEHIfgss6GYMuLmHs+rNP44EEAB4b5rmiTeFwtewMnTv+KNPbQxi
	 ZFISYTepumqCv4/5D3CDY+MFjo8SnKUPa96TCo+cZaqjOme7EXtSl7Em8ZO+PouhhAMxQ
	 5vplbV6z6ZjyQCnOdj5yeCu7o3/sDjIvzj0LJzuiyIY7jcrN7vCkYLmX6eMo1ind5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQkKGSA1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC4F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQkKGSA1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo716225f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393285; x=1796998085; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
        b=bQkKGSA1ZBaAerl9BSw030R5I/cScwf+iOycSTIsgj4t8qDxJP6kUgM4daL8XR04Ep
         zpcx+sUJko7QrAbjTn09D5ANjTd6g9rENA4WMwEl//ihUuc7aj56hkPAmYC6wkFhlTN5
         h2dcgGkMerF7F+Ay7QIPnpm/lfUM7VbVMhlO9OdDCqE5Hc5fI0gD7a2G8y8D/Ws16IdY
         NKt5iBvUmLZxQqRChqZtYQNLz951AupUlkj2649TUR5YTKDEE31pp27MaAQSRvOfcQnP
         G/yDDyBOVmUqOaLH8eSIkgmwJRotmoUHBY3xquhCAjiPyTHxJrnNwXvy80X7byDZopj5
         F9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393285; x=1796998085;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
        b=BD/+xZQrYv3imyWZNOX2/d7SumUzWZ7w2epolf2pLcVJ4/oG8A/q6XqctTpBfC3GvK
         mTOZVjmHdtLKeQ63RYQ+Rf9czsIkgZQNF2lC+wUl5BiOPXjShCsw4nefj+sd1F6/LQp+
         0L9UhosI/uYAiOANUjsz3ZQKniqP7T55BUWw9kPk5nrTdJ6yLIOEgH6D/CwQlT5AqnIW
         UyU/KzezJ14KWccJ6rcoh8NWUJ4vpA0yBAwxNwJq11VwM9G7KajDv3OzKEWWGppv6GuU
         oxqACewpm9yfiA27shqH6ver6z2CJpMuHXwpnONiySu3GCFzwEoZfQcmyOG0XAv72s2E
         z+yg==
X-Forwarded-Encrypted: i=1; AL+hErHjIl9TFrRTGj9EpF/TCFVpR/Wq86p9FjUnewOKBgzX9IHYsrtxCMHoGOKuU9Ri1odLrOgPW69+IU3RC2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5xcZ3l4dAl1fMHoUz9K8JzQHVuMB2JyC1pxMIIp0w9PQGwAFz
	XzavI0yAOoD35KJ0UL+MUbiHiiSRJ85ndJA3SRs2jDJkV2WPX4S1hvta
X-Gm-Gg: AZFdTZdmJTA/L3JATdGPUHjieFeC7kxCG3tnujXM2emFwhUF0mZe4D2vnTroi6d8kdV
	+VfWiL/cHbLkop9uiSlPsPMv1T0w9UCYR2z24VGHKELPx5lfV3TzLMzF3zjWTlfqqXUdbAFQ+yq
	q0d0/ES0lLaIHol52XDBd+xK0i6QZlswryNs7VSdEJ0S/ez/fEC28tuKptp6oFhrj2ySU59TsSJ
	Ax2c+JdeLeI15tvm2le8QcabVqXLywVnWwDMG20wegnN7zyxTV0vnHlBFmLNDnr0464sgAMxgtn
	2H84FfrLzIIOMb3blz1fkI39pTEgQeDz+OrgIhooNY4Lizbud/+82JHeg1tU8Lu/4GeJWj6oWPu
	3lybiE67JXYU+YHe659tlSmXVRhyICAXwIbh+/XpldM8TA+NExR3trn/aycpIeRZfIGikwlUH+I
	0XpYkbjlAyo3sUaeAWwRm20VtB9jy19r/g3qVVdM9p6j2KxrGy+eGD9MxPb4Nkf7i3gS+kAl3xc
	lXEtrW2YqDCK73n+CXjyIqhrCQkyTnkQ90hQUNh3KPVXHe5wtfashFtHQlDsHbk7HljTqQ4/0Um
	o1c/DaSa2wiPPDkIEDiyEyc6l+ZOpT7Mu7pthkRxv2fe998+dwpEhXQhaBUMy9U4jz3rOafUnL/
	kcwEdhio8TRCun0jlU6uA
X-Received: by 2002:a05:6000:290a:b0:48a:f4d4:e1f3 with SMTP id ffacd0b85a97d-4d1ea1d5cafmr5362830f8f.13.1796393284450;
        Fri, 04 Dec 2026 06:08:04 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm5333007f8f.40.2026.12.04.06.08.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:08:03 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <e9e50640-7067-46e1-87ce-3bd14357fdb7@gmail.com>
Date: Fri, 4 Dec 2026 14:08:02 +0000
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
Subject: Re: [PATCH v2] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ipTy1kQyhoIziUcomWyofEIO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ipTy1kQyhoIziUcomWyofEIO
Content-Type: multipart/mixed; boundary="------------HWl3MKb3T06it9c6llhGBh1n";
 protected-headers="v1"; hp="clear"
Message-ID: <e9e50640-7067-46e1-87ce-3bd14357fdb7@gmail.com>
Date: Fri, 4 Dec 2026 14:08:02 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261202131558.6820-1-info@daylightlinux.ch>

--------------HWl3MKb3T06it9c6llhGBh1n
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/2/26 13:15, Hamdy Abou El Anein wrote:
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
> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------HWl3MKb3T06it9c6llhGBh1n--

--------------ipTy1kQyhoIziUcomWyofEIO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxLJQgUDAAAAAAAKCRDElYPCBXNxIMSe
AQDLIBc5JsraZ0AjuGzgyKwmFvuo1I99wAwz3mZuDSyH6wD/Wv9sXl+pa23YmPdqgDn1oXFLJke8
8PqKiRo2JCc+WwA=
=Pkft
-----END PGP SIGNATURE-----

--------------ipTy1kQyhoIziUcomWyofEIO--
