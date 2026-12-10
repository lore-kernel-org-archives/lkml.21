Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928110;
	b=Yo5Kf8D7mtvM+Dgm+3Bda/FUFCXoS4WzkBoNXqfyYTvTFiEAqofZnBkSvcX1bMVuOEs9
	 Y8x4N/Nnb7/BCRcE5emjbduIygqZ7t/wlYWpprfJuwetesc8FVJ9GaciU2Tma18Li0grf
	 Q7jjzBKct07lt00qSlzxTBl5wTg4Ekcodi1y5yWoKbLEnKaSxyZLIC6XgIeP/h2z+4vqa
	 FmBtP4aJqfRlvjbbq9rXXNP19msNCbVIPde17VzdzxS0+Fha0BhBCPHin17u8TKrmDTKC
	 k+79R7h/jMWGGB/jBSPSt9wT7b4WA10LzmGtVm34dJ1ggpcG8OdKPjKzwfVJR1VKyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=plQL1SJo/hJxP3qriw8Avg0A29XCUV+s+UX50C+gMA8=;
	b=emKyArM0zSla3MUsygHRtSZaNjlM77DNcpu96BDtcpGRlECMDDp9BD69Efh6dElrJC+k
	 uO7KdLlVIfZtUSrkW9Wbj1yGFXXtfeI7EKwoTVhyH6xmPzpHOH34YkYs/4a51mITd3WC6
	 ADsW8sV8TM3HihqwjjTq95OhxWb5G6yqTa6z95GP7qkezjrbNnMfUvnF+aP9LVxmNMDMS
	 O+gGrR7qkeHCga1U9tokHxqUt/+W/mbxOWot4zrqeLfLZCThBSY5gNXu3wN4fnMK5rKty
	 LxNgFxzvJYan9vNMw+p0k4Z/mJqGmT++82mhfPCgf5Afj/FcJDGibX7LQNntuFbYCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpmniN2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25A4606A31A;
	Thu, 10 Dec 2026 18:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpmniN2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 454381F00A07;
	Thu, 10 Dec 2026 18:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928109;
	bh=plQL1SJo/hJxP3qriw8Avg0A29XCUV+s+UX50C+gMA8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QpmniN2U+xT5bSKnaw+PcLpiglE0BoEaQ6SmAh5KfAgwZk0A8Kv9MaqFYdz/6QpcB
	 EgZP12ezm/W9hUodi9UoJI2KaANZSohqaQJ78sPKTZy00aDox0wD4VovOv9Z84e+n7
	 ib3RU/egjdK30W+Tav67RhaqMupHRq/AeL12+nDhwA/dyD8o+eOWRtnZWJKT5mehZR
	 DtyyFw46+5VeTGitVYXuK3btVedTfl6aTH1j8Mll7qkqceYVPSa/FSLbLUysLtvX5/
	 gPuIKqKHDPv39waDsbfYvXg0M/EthPNPKDWgFKn5h413GYn/H47pmu7UdI8nnayXTA
	 H/9SrLVguvxdA==
Date: Thu, 10 Dec 2026 18:41:45 +0000
From: Conor Dooley <conor@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>, Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Message-ID: <20261210-bulb-trickster-b797aabbd67e@spud>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
 <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="gKLzKtHncHRMl93Z"
Content-Disposition: inline
In-Reply-To: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>

--gKLzKtHncHRMl93Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--gKLzKtHncHRMl93Z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxryaQAKCRB4tDGHoIJi
0uzpAP9OhW4otH7c0U7F2XIA8Yg+9xlVg3BtuyEkyR8yyt4TBwEAvaPhvWgmtVKl
zE8p+gwmXc6kdK8B6+i8f44rwSAD/go=
=WdXy
-----END PGP SIGNATURE-----

--gKLzKtHncHRMl93Z--
