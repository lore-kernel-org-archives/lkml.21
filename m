Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310863;
	b=qy9q2XQqJJE4o2NhhA2LArfWejLPdMEkrR5PosLel91H9rWJp8f20aUjcD+ASWKBN97J
	 cCtKsBROOp9MpExzQY/qZbt6Ch4x9JbR/GtOJ50nc5sV/NJgwqYC8QQzmzrY4kFJxunYl
	 QAW34K+8rpw48OZtRHgi3atLj+aZ+0Rd4fWOlG5EyJMp8LDbT0Cee6yBDpLs0CMxEWllu
	 RBaxJ0Dq3iuMvq7HJ7IJMXzzdJwI+GJgZnmBJ1CLfGjzJkl/oo3GhqIsM5w5sVLXZNaxo
	 jbmqnx4RlED8w94El0XsUNO7skNWmO0AmXwLSymIA1LM6zsN9jCzYsbL7Z7AqejnyzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
	b=zNgmVwY/CHuVES9ZNz4R5876Om+ixIEa5lh+U2PYhb5b12gazp+DaYvmwfS4QeFv0Jo/
	 3aW0zXPeXqtmqU5qxvWTFUlz4HmjLDQUcoa/Lu2ToZs5XmUyW8jZ5MlbpfIhsL1M2xH2W
	 RESPD+pSpHS6sSFSUhgHqICdPirBbbmLErT+GH+5ZtuBIdTFUjIctGRrxPw9iryiPDGaY
	 aeheLN+kIbO6T7Jjo6UVfQ+8cyL5zI/CKLobXh4i13Ayh5ieQcTWtNmRiko/uI6FUYaYg
	 icG/5KTelH35xmNKj3f6iSxm23WUkz3sTWVEU5NFjXHA8bAttdQ26Ytu17S7ciPkKuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9136A606A683
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9136A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso6361801a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310863; cv=none;
        d=google.com; s=arc-20260327;
        b=qionf14n33pfpSe8v1BcICqeg9ViEE6tMWM5Ci70qtL23at1Ns51f9xBQGYhiu6sbl
         WT36ypaguaob1U23IiAInI0vuFOrVnEX3SwxrIBowuVp9QF2xJC5WUcHOVIUd7WIrKUH
         5QTuFMXjWRVMMFKBA0kvxQrsXvlBG68hKbvkj1vAPTplKWzjKXBEyj95em5K2pQtra54
         z1lsQAnT6N4FGXWR1yxmH0tORX6zFdIPuSGp1BMoN79W08JwFGpxGuejOrDLx7qgrPmr
         T6GwcQmEKDoBrtzOohEoFvs69MLrA+l11A3S9bqF9cNJSCeOiPpOSxqZCeE/7g15oB7y
         YdFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        fh=z45eOGVGxhx8FFG9D1ihEo6qBiLZdnZf+x4ccaaGDZk=;
        b=ryYjGQCuoKu7EgauVuTGPzAE5+sAoezLxTQcWgEwziWakweGxzpeD7KqIRMFLYUwcv
         DHkryBrcnx3uKCDJ9X4WjbAdY4JqKRz2VpQ1jxsTbUZ81gHyFL4nwAyR9Xxg5sF6Ymeh
         qrkDYdpb/NRMYSiV2gy16WKIipNWWCSV6cPB1EL2QErKwH/ZPvwmvl8fctke3Ij7bEFB
         0jxJLwm1ro1TK1laISCN+sohhQRYr3JRNVK0BZzxJU8OkUQ/eHGJfoyk+O5mKBba9yte
         W+ADX1octoLYjdEUYULNY7uMDH/H4kvjVcVVyPtmNWrDcRdoS7UxztUaVaRxILfRI0x1
         dCKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310863; x=1796915663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=pwDqWUFZptzNjoPTkUUk/5JzCmXs4pcXSaKTJEKCdCOqE4ivWArAg/s8qnXXmjtQ6x
         JEUmwUBToVqzh48Auj1NgdS5EHFHakleILoQfEQ9bLC8hPqYH3qB0t0qUvN4W3BSdOby
         nD/BL+L3oZzEt6ojEH/hg8H8wydIiKuGR4g3QLGX7btZd+3YXNW50gpKZteS6OKyuxbL
         ZaNuqffEz6Ujvxhz7ORa5M030ccEe+qHE8146s4c9BZJLNnAaICmnyChUYIGTsJGBD9p
         kL2EKmzKcwnRJ6CRyiVYGjsKrNGGR8GZVROjmmnRFQwzICy6XBUcP2VAC+w0erMAgOBT
         3ppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310863; x=1796915663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=BmxZyvf3OTuCjhxOa6VE8HHkG+yINfd6+xo3X4GWowQ+0NuadsJewS87p1DSbEGQti
         QZ6Y6HxhGmE9Gj37p7JSiSQbFpRUk41xj8Oubpi7VDDQo1CchevAEFh4zU/nXPq3Ijiy
         Ivy2sFdbJjJqC6v8lUR1P+W6AchfI104/V2A1WmScRr6PhfXXMDaLIHh/95pwYd8aC81
         jby66fFDTUsO+zX1mWspMqqwb+mm3wS4k+qmd/F7s2nKNAskKSw6yp8NXoFsiU04L3u7
         1JTpuOjmAJVGr3OVqX2OkxNOd5tLpzp4NkksFRJ151QuDqiEKjDcRhfwPdHRZ5GIU12f
         yFyQ==
X-Forwarded-Encrypted: i=1; AL+hErFGlTgwvOusfJrDjPjNb2R/c6PVqZ2EbbWS+iYdrTTIafoe1U/5KB1cARUADq2M2Nci8If+QrPcSSb9sIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uXnp9STow3X1HG8HFfB9hZOGR79kzcato9u2CGpqtc4FexJ9V
	7PE2xTzfUpmB37HcSuq1/YJZk5ULmuQ9Cb7ziNB5irwL//2x69XljJ1uVzS9QyY5md200sfEt7x
	bhcJ4BSaqfJrz/pO435tSY+t5uFb0uw==
X-Gm-Gg: AZFdTZfHCw+3vJonzjk5GdqdfjeciPzJrW5/umP8NCQ9Y3Kx2mbpWkg+jBShm3IR4na
	huRzQhxMxQmKY/yuUiFWYehY+myoCYNtMxbunoAxOnbWHgd+mNgh+t8SX5HiUiobEbuXHKNlJEJ
	KabxIwbLNclI4GXvj+Rg898zYXVtZUJ5C4qcGeKTDZScRys6fDilWgHB+I5pSwviqXPWIQeLxjG
	gbTHGpimOC+TNnFlIihPgD+3dFnEpBea1pv4dOGA9RDJOih1S5h1rQ1j4hRs8bX+S4PxtwulB07
	lXFnZx3OQhuoSi0xy3zlg4S5d3sJOK78BHZM0g/UVPrSdUi1XCDW02BlMHCKYOfoOkUQ1hmpVhD
	vsHRnM2ky9ta5thnKW6o+YLigIaIRLdT08/Fr
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id
 98e67ed59e1d1-3b41c97c45emr45948373a91.66.1796310862650; Thu, 03 Dec 2026
 07:14:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
In-Reply-To: <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 3 Dec 2026 17:14:10 +0200
X-Gm-Features: Aa3M54o_yBOpLPyDaSYlr0cIN0k9s0y18TjSwopV9y9A-cWOCLVJ-o2AW53yYjM
Message-ID: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

a gentle ping on this one. Is keeping only the optional pvdd-supply for now
acceptable to you, or would you like me to change something in a v4?

Thanks,
Asdlerto

On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail=
.com> wrote:
>
> Hi David,
>
> thanks for looking into this and for the schematics pointer.
>
> I don't have schematics for the Galaxy M52 5G, so I can only go by the
> vendor kernel's device tree. Its NFC node describes a single switchable
> supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> TVDD are referenced or controlled there, so on this board they are
> presumably fed from always-on rails that the OS never touches.
>
> With only pvdd-supply wired up, the chip probes and reads tags fine on
> the M52.
>
> I'd rather not add bindings for supplies I can't verify on real
> hardware and that no board would use yet. If a board turns up where
> e.g. AVDD/DVDD are switchable, they could be added then as further
> optional supplies next to pvdd-supply.
>
> Does that sound OK to you?
>
> Thanks,
> Asdlerto
