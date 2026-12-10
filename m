Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929079;
	b=DIlnM4Tc9YZwCEwyE5W5bzg58tz3JkvMGuUWmB+GyNHK3T3tZqORKxf42Xi2JA7jkAa+
	 y05ovYQdbXq5ik9Wrqe2MevND8lc++kxwZ5IohZ4HmQRVqVbEoQYW7roUb2XAP7Nf2xGO
	 2fkubdVQLSP803ayQ+mU/BECx4xcKwQzDxlKtQM4U/k9qNgMAUuWSpZbpezkZOXzSFcvs
	 QV243B+xDoZ3McKU6qisx8zPVfVvYw+R6Te3cBkMe/g66RJUZtJdWa3ZJaETUPGu3kVNY
	 aq2yuXDnYc/8QYzRlbgTLeLvL8uc5S4N469t1/80QT9dLsuQlO4muoBEJi0oRyo2bXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CqYIx/17nk4/vO+9ilRPheiIQp/3oP94gGO+qPcoeic=;
	b=GqX0Yvij44AO9thilq2gQ4fwHskeisI5J/DtcZ/YMpqD21fJi1eHxdaZ52Q0KdakxZiM
	 ORT8GXYICsks9o7gTun9jL1lZPKZSM6bFRQg8neV2NVT/v0y+3qMFJMJpPstp6AgEZUNR
	 LacZsHCRSAjU91y0gM5Vo58Vi3bt7LSx22K5LjNFrx4qv4qV0nQhhOV2xDBx7pAcaN9N9
	 c46aSLod/t+gj/2Ny8gIfIUbfx0mnPA6fo4Y68ilkBKM7ASpnqw3WLhZry9Uo1IvUfyQi
	 /SuWbtdJe2q2l1lptNU4/hcD3vahfU+qKfYk7dhjeydTxZ0W0W35t2q+WzfpAwKkAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBpCwiYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586DF606A31A;
	Thu, 10 Dec 2026 18:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBpCwiYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3041F0092B;
	Thu, 10 Dec 2026 18:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929078;
	bh=CqYIx/17nk4/vO+9ilRPheiIQp/3oP94gGO+qPcoeic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CBpCwiYB8ck4i5+N4Vfoax5tSeyfIoy4fn8Zh/juaxf1tRMwVE+o+H2XF+bk+nYw6
	 wuo2XhPdNiynpf+JcerpO71YDDWijrtC63xyasDtA8EAycACYe4kQw2Zy1035Bax27
	 43LJ8LqSqRIoeuxv6e1CSUZB08c6aT7VxSt6N2CgG+j+D9gux6PtpIdVf7gKBiH1lx
	 dHAvQR+iNFInv6K9IpYeLuqTQ7y5edWWjLzOz7QYMzIaAcfrJDh5uxXm5rEd1775he
	 zoW7LDlI5YoZnmc30cvBqVUT2NRhTUKp5O7Nh3JFrlYQsRCaAI1KLS1+EfKWsKqVTw
	 Io0k6+p4sdulg==
Date: Thu, 10 Dec 2026 18:57:54 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add LCKFB TaishanPi 4M
Message-ID: <20261210-theft-manmade-92b06c84d761@spud>
References: <20261210034624.430113-1-gahing@gahingwoo.com>
 <20261210034624.430113-2-gahing@gahingwoo.com>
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
	protocol="application/pgp-signature"; boundary="n948IkJg0t5DoPCk"
Content-Disposition: inline
In-Reply-To: <20261210034624.430113-2-gahing@gahingwoo.com>

--n948IkJg0t5DoPCk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--n948IkJg0t5DoPCk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2MgAKCRB4tDGHoIJi
0qVtAP4s7KLbgqV+X0+Dsi0jJOqBcMfLusjHIcAKjG4OO+q6GgD/avuMQWYuushJ
Jdbj3QQQBDKcjcebCqHggAWARnRaUQ4=
=MYxh
-----END PGP SIGNATURE-----

--n948IkJg0t5DoPCk--
