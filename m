Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037001;
	b=40YQSJV5gjiFJZ+VAYQTDNQu+HytLHs5YvMuUPteUrVlGehNiu7wyME2iVX989t5P7gv
	 NqV52F4JPpSn569yl6Hgr3n+ADX2HQll88PiOpBV/4H2u+7OO5Zkb81T7hBE5+DzMgbhO
	 Nerdmj/3/fCKWe+BU2+sf1PQn4wwLMlUKnbQkQd4hp5Nc4QFfI/l5HmPkm0Wqg0Homs2r
	 h1L/yxhRk8X1cV+5swSefDfqyKGii7q6zuufBXADLn/WmgG6JkZSAdkTCEjff7mYA3TBd
	 v6ONfwHKEUl55HcYThtKK1PoqKxoOhSKfBHBUL5GVd1/gyKpuUweJtHypTci5hbKNXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
	b=ABuIZE1vLAGhffOttvigsX3MC/A2OHxIPzmmj6Bm0DlmAdT3OnKDzh678EmiJk9Dm2nB
	 uFj3LACK4lwWUWXZqPn5lIK7oqh8S5FtfxLt0JwaZCOgmKLwbfgqij/Z6AF/Cbp7pyVrv
	 iGUwRRW6dyl+djzUwoNXAFIMtSAEar349wyMI/EgnhEAzW7oPeTt/1qtjMM5k2UuqILnE
	 9Miksxki/s5SFWj9jxyHFDSOxDt54grFdPneL8McqAo86b272v3gjwIwvVw6pHkldBb8U
	 TJ4sEzdVolqRbgW5Kckn/MuwQCzQrJ6HYkZshUKJ75QkVEh2R4e6GjJM7EX8+cgjCMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwfWMAOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CEE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwfWMAOR
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51871c5c4so9226877b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:56:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037000; cv=none;
        d=google.com; s=arc-20260327;
        b=VuGnKXTGnGSpRe7Fh9AlFp3ZkRAEBdhSEgxhy+4k220GHzlfNMetTL3H9b4wkBDt40
         Rlu/Q/ANn6td3H5cSjzsLOo2picVId60eYkHeWWKUtZTzUJn9U6+AvyrzRy02bmk+zZ6
         IHvRloWCMCA0uBMFBLelY37znK5orkRgcyHd8yqaBE2SWZjt+yFfsXdRHYds4kiDF71v
         ETz0/ZE4S+yl8GzRj5wRhADQnedDXOL2f1lH4JLk+qTVgLS/r5ps+yV7U5v31CMz7y06
         9NADW39WeL4P0zc4E16CYfKHupTtD/CpQJxLn+HYzShcUOquKq0HxApx0SUASjAVyQw0
         RZQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        fh=FGwESvWC6HiyxgiVFpZ99xRc5VY+pCKpVoM2YBk/C+g=;
        b=iVVPIxVN9NMWXWR0Ejx2+v+3uMDcEkkl6/4L58gtPnw5G6AuNRVqkEfS7p0zOMcv9S
         o/Gjtc9OO51fhumE3cuSOtfQLVfdAh2TWL8CtknSFJOCAoHK0QZNXy4+QiIL+UcJ/bSZ
         O7QtTYbYMu6dVcOpRwARy3Ve29qVtC6LifectZO3X2XvfiU7nfNCisXKeovSHC7jFVPt
         ZJWlHucBRBvDTSDFC7RiaaKlsbSEyHWFvqNwB8OFOAg34JnU7I+G5Fe6ijv1lC3ZJBRE
         jX2QgiXmBVFYeKSU0Zvr4nTmSr+GRxnQ6sJ/D0TVzsC7ojwCf0fI30ufxy5Da8PltznB
         z20g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037000; x=1797641800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=CwfWMAORPQf0IkARn2/TTU+Kb5xHvIHEj2y3DcZQ+VV/uKVGg2+bIktWTP50ceG090
         /7lLFgCINSP1vN2Pw/y0m8it0nM5Ms3/NWHcH8o683p23NPq9QUWj81WzqcrM9JsIKIm
         mFL+yH63jtPA0Ht56k43Q1trKOcLs9UgKOJqqh3DM3yUxWvV/0/0gg7th9+iom92oo5h
         QJZvk17/TOcHYDTZsJ+EQS7S8dUsl/qEA7XkS6iDllKX3SPjE90qdI9wW+Pc0AaNAg5z
         6HzY6OHWdHWnKqa5oYMZUbWaOPXHXt/rmFJBFEuQiFLwndLji4oQ9Zj7J1lCJHEZkhCO
         MWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037000; x=1797641800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=M1KHHVMMJ3fFZMF1H7Qd0AFBJJRDcFOjsEB5QUaaNlOdLpV+D2Xskb8hOMqLS+yYF+
         djct18Z93oGE5LAubEvkSwnuqaGrGBSL5902FTHzQLHbmhkD/cN3IoNRpkpQfjUSZdJG
         XgpADqJu7HJbC/ij2kdwvO44VfoXyxUXV7nuC9XbXoQ8mJbMr/f/14cPMGZI62LAlaAl
         NkiG/ok8g0YzdIh8Se/wDFnMM2ZETM2A5iD9OQ9agpS/L/iFwPthaQZzKqJveRaHIpi0
         tijUeAiad4wuB2h5HWuOcC7Au7jou6uIkZuZW6Ci6RRmCC5z58gr0BWm22aT/AXh6YOq
         DgUA==
X-Forwarded-Encrypted: i=1; AL+hErGRyCXAmeVqMy7eKdRASazpMSmadWycTeu13Fg647Qu2KnRckjpZnET5VWvn7osNRbG1gIiUEULTLILDuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGuYfmPvUrbDdi3bhQvcfRlWGVRoiyS2javmXfoplbK2QHrRWg
	TmzHwtQesRENfNg5SVc+WWOhRLE9u58c+cEO+XEmDqLuuZ3dGpyWJDE/TZ1QEqBml5PRXKiWb2d
	aejvaNR7F7I+tAKhsPBkuIJ5tzi+yjw==
X-Gm-Gg: AZFdTZeVP3F2rQVs7uLB1K0Rn6zEIxwNex/XZjrvFaYaO34cbmoOqZXzKzElYahFj6q
	SZDfjaVszk+ryQbLrXFUbYGZbOonvwJ8m7xa1qEFM/HYwfnq15JqSCO9p73GPYSRBQLayvnLDKL
	szo539pxuYG3RZqVTrEUJ2EizuE6moEnMmwNH95NkdXoJsG8m1gn4HTnRjUyiNZfmhYlEN3xg2c
	3G65+7Jrk16cgZOQj9wTcdV5g4d7dbGVfACwNZtAKybi8EvZ02OBcGgacohGS94sjruHL6Jixnw
	Koqd5ZXQY6xwIMnPsiLFD3ZG6Odg7cgezQSsBcFjpFCMRRlwWPv0mMKHhIE1/37p7N8hNUbY40C
	POj2r3crehAaMfAb6vV5/sp4RxfLFp72kW+reHJYNGsPs8QDgtNEvUI/BJ4WKCsfTmaXkP+iIAJ
	sJCDAUadkgDQlv03uvIbQd/q2h3Gsy+tqUgKXUg6Xcy2S7ZmerShv1RnBYDQ==
X-Received: by 2002:a05:690e:4011:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-6805e65fc40mr470225d50.6.1797036999808; Fri, 11 Dec 2026
 16:56:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Fri, 11 Dec 2026 18:56:28 -0600
X-Gm-Features: Aa3M54q-7CbsMnhhhZa4M4RleScWZTiRe55GD0l3kebB5KEDvb0jHE50pjODkO0
Message-ID: <CANxy8yQG6rE0F-T8w+vg+8HvPHUCOksKH=d3wOkG+t_quzW+=w@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Andre Przywara <andre.przywara@arm.com>, 
	Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 06:31:53PM +0100, Jernej =C5=A0krabec wrote:
> > +/* DCDC6 is not connected */
> > +&reg_dcdc6 {
> > + status =3D "disabled";
> > +};
>
> This node is redundant.

Thanks Jernej, I agree to it.
I will drop the node in v4 and keep only the comment line.

Thanks,
Rajan
