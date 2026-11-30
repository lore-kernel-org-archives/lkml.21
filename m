Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038617;
	b=UYUc/ZtKFEweQmThprRfYhgvh/j9AdPCQ/9WRAEtjcR8j1MeqDI2hL2CxGJ2140VGGfH
	 TubQWyNh5DP2WhnBxcwklg7QTFnuXGaviCpeXXkyhCJ+QpGCpudVsywXmPdVjDz5yVpC8
	 TagUelES7Wvq2oTKbA8mTVtrAx6aikHqAB6ScC5d/zY04ch0jXigCXTjh1kVZe47Vl4Uy
	 l++y7v1qfq6qxBEm8aniFKTOa/oANacY7+wBxix0tIvHBxnoXAPzUEVYu+W3WFnZYVu6q
	 sdK0Tcohnr4i3/P6AEDkTFVKAgiCucGCPrnNTQ3uIcFtBuKWPzcETAWCd7rNbq3ujIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=BnA4shBf+7o/9CVRcqUrEG5RfIZsny2KrWsN21DNAZqQnQJyhD4h2uBrES6YTZdy4ZZE
	 oGWV3dt/Hpde+1HHVrhdkmhYxuzdaSeZm/16yKt7HsPH9MeWValO5NLZTt2qEW8AK9347
	 81B+6bnGsV9/QOTRPVwvaoHf+dK3knr9zadMrC2n4HfYCQf5HaTXEnstz0eCgEnPfi6I1
	 2dXvQScWG0H1MWwjClCZFHrRBFq3s8XeyCzUmMuZkninCS6LQH/tWzzDHjd7vxjBXjRA1
	 oCrjVOJlGBhJqEP5WkfoZI9Xc8ehXHqN7Wk4mv0g3Jgm1YGawGLOjGAJanrOAo14acw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99CA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso79305315e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=A+mWuGbDASlzie8GA6dU2lhlX7gW9v0P+KF+v+e51TkuqZWEu1FFCBU9dD26LggQKc
         nJfjRBY96dm43w9kHuiwXDoJKW22wdYzq91QAjZRD9pwtEGeSoisDxhLKkVYKwWug4Vh
         YPnC8bgh2dHdggODOdyKWzRrjA4T5a5AWbIwebY2Kg2G7zK3R41wiz0hGIoyCcSG1a9X
         GtVvptCFwNdnEjgEkddn5+p3swM72DDDFHEZkEj77nQKISnTw70nYdztVlHsJAB2l8Vn
         xBudalaj2qST5ZfcIam3biTp3/8AUr8ZBO8Zd6gJKN0EtbXgaKYNa+Yb/tZPcDQXGTeN
         vuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=xbZ5tXRfnFh/HvHaOUazOaML0b+++EDxSKt2KvC211VWyZouHgEpIJVwuXt+gNDWNc
         DnYMaXirZ/z5NBBCz3j1yPwPEhV2MQEirwDjkG2l2UBCLaitzkaAV7BuobgR9Cqs6ici
         0wc4B951/v9JekQlJWiHTzeBDyR4TuOIbgQ1FYEGmNltuTayAXv/tJUQqOHN8sgrh5/W
         2cL0fribl6TLV+f2pHwVsf2Q/DXuYfdlZX/+pxb3ssI5VzW3FWjUO9h4FnTtz0sjugiP
         35RHVWk/Mr6moFdvSUBX1/LP27rbO87mASU89hXoG8PJAs0xv/O9yPEswQ7zPG2+LJB5
         +J5Q==
X-Forwarded-Encrypted: i=1; AL+hErH0n2oKziAYl7Ej1HY3IedqVL3NAQ4mBhDcQul8IfOfRj0mgzXdEHvyBwx+CfbkHiGimgUsnMrbukacgHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rr3Pwoiul1MABd4XUKeja4LyFgAQ0ncFtV6x2lEjp07rcobEd
	Kx1p387ZO5hwk22z/jI0q8Rm3kY23jag8mazWFcDPU8bFCTlJIqBeeqFbrLDCeEdW9I=
X-Gm-Gg: AZFdTZcvacQbMPPeuNZ7poXQz0Bj6zKNv8YtZhiZ8pjHedpZdDtXYEFOrvJEKXSGk+2
	nqKECX8zbTR2yAytQjHl8VUBYmii8t68a96osXaNLZrDQ910Tpsn/ciP9fNuEpN+BjmGn25BtPd
	Wo3xdJEkg8MzEy0L4/llfHm72fsoe8Q94ENtgSjsXqmDcR2dNLCuZtUBqqlXIZHdI0Ut/05wFDE
	dQfQ4zuP1lRL5WEHRr6xhpW0iFFZL9I2D7wCFccRy4oIyNk8O2XsQ0Xer06YUpvV0BDHCWgKYiy
	BfCyTsuGpVPDh9igFrFrS9PIbdn3j9v4BLz8dcEWqaHFvUMbRQW1TU/ZiOGNCHHe5ULpVESlAZ9
	JX8VmWsBJTaF4uBG3mvJZfmh+09RaRU0dRbazlZreMT2cUZCrwzC57LG6gAMsUkuHMSbLhzBpVn
	So4DkHNEePsPlxZgc9WSuk1L3Rcx1exlns+RICdTcpkngyQyoDX9ua0JNffp3ierIkz88dJQPTz
	BlpksNcRT2fXDN4H1vLSVoowaL04sT9YyYOx1TxONd8BKLVkzg5NUma0abcMc3nreFhXOluCCu2
	PGAXaNbjihi7+4DEsr0dPpwRiTiQWkyjhc1VxZ2yPZJoeHDHPpcW6IEROGHt43nsgL0745TGqI2
	YyT1JK6nDkY1LjgI=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
