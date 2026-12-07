Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669862;
	b=uQTvgxwAj3lnYjHdqBCfGcUBMTpD4BQPdGZwwu0oGWPssjIp0x3mrmiwVf2b9VHGSsQq
	 /8tVmxwyQSMD3uoBGfcXdqfCogdURDkOfAZl+AUFeTcleSE3v7LKi6CGQT7HJ/fKewG2d
	 kO0a8nIkb0BmZhgIGAog0T8HcfgdStdeUBWOGkKZTEkTUb8Nz/zBMtG64CGFc31r4jZDR
	 lydzzjyY1jf23dgREoWjRw5ugutEP3B9BbRvNOigrvRO+Zn2Oh3eIlPYV2Ub2psALjj6O
	 gTlM075Tc0ba2OTcML0UgyHOVFt1/aspZWx7bKc9bPMUUk/eB00Ohui3V8y/pQTVzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZKq41wH4hyF9X12FXpMilhKW6Q4d4qrwQYyOd9BPoZk=;
	b=pdK8bGov+CoKWLrJEg/rZs8z+vN+EuMHI4WTHSI30o8Kw0ErZbvaZX9YCHYLxLroya6A
	 l9YxF03kkCWqLWQASSUrbmgKSh+mrUJDrDz0BS+IRNvAe+MDh5W1e0RK3T2lqOhho0p/U
	 LgUkcF0yI3X7DWdeApvknPV+R8iLfTO7rHsd47/0QaP/eb8qn6+AS59v92Uos/V0jo+SR
	 vzj/+OM7TNzvpWfraHSAnx98Kn4Ie/3O7ItCzH8igvszP7gX7feehcQIcIUjh42HW9Z8G
	 lyx6yTBmHkzwPvvOCDMrUPl39h34BJmVEjkzj9p9IwNNpUEuW6g6pozR3SSK+EhUohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gJD45Rq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2249F606A31D;
	Mon,  7 Dec 2026 18:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJD45Rq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E37E1F00936;
	Mon,  7 Dec 2026 18:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669861;
	bh=ZKq41wH4hyF9X12FXpMilhKW6Q4d4qrwQYyOd9BPoZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gJD45Rq/8zuDOorDg+8FQZHxfEKIXx8uEUe9jCWHQhI+Kl98Op2f8HsoXh7FmmgR/
	 J35VRZQ4+UT5EUAxQ7RWBGt3e9+0FnuhRymG//HJK5KiuVnU5iw1fvKDt+X6p6KaJb
	 NagP6LoPPI6+xu3gsCGwrIHRiSLM2MVYqdnFUWPU3iY5Z0jnLUBujxI+GkCODlyfZ9
	 LB5HplPj+mkHBZ5ZastdXJnsWegWIimp+qvmQtAUrzU2kHqCV8952/VyYPTj3Jd+dr
	 Kr/vvx8K6aioXXdNuJslTuuQuUVvrdQpNRTsY3Al57fDZrPieS7YuitkAXLI0Qz53/
	 UE7pUuA1M0Vzg==
Date: Mon, 7 Dec 2026 18:57:36 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/4] dt-bindings: timer: thead,c900-aclint-mtimer: Add
 T-HEAD TH1520
Message-ID: <20261207-countdown-unpaired-84124f701096@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="/OQoc/0Kb/kUdQHP"
Content-Disposition: inline
In-Reply-To: <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>

--/OQoc/0Kb/kUdQHP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--/OQoc/0Kb/kUdQHP
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBoAAKCRB4tDGHoIJi
0vmuAP0dApo2xm6AYlMxEDP575OKonaqbXZai4tGrovXjSu7hwD/U+IGzh8IYOEB
v43TlxcyDNWLuMNWUPooWN7wu0XR6wY=
=UXIx
-----END PGP SIGNATURE-----

--/OQoc/0Kb/kUdQHP--
