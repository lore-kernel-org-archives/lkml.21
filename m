Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535805;
	b=ogLljrjuwgvknS/ASZR+deXW1WPaNaikmfn7Tc1BCx5pL8pmK+n3fb2wbm/5/1oF8pmk
	 brX1SCyzgPn5adVqtPs7kbA+4LZzl4bcLpHNFWp0Jn1qTJA6D8MpGdee3b9Jll5w2I0Vk
	 hiZiRSgF37bwktTiOruT8THv6nt6L6LIsNo3XBtubXpO9Wicodn3tsvauLpOwvQwJA3OT
	 k4Dgji7Azk73JD7cClyNQ6xYuM9ZIOPJvE+ljULTRI3ncJ+NyBvLu4I1Q784Nd5EhWBRh
	 VcqnZhMdd9elRhCZDHxmsxJY4FhkSXvcebIK8Knv4z5WPzB5KjZkITiwkfKu1NtcEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535805;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BxT5o49HXea+iMWWUUHF49FkRfDOArFdfTrfLf7Calc=;
	b=yXAgBstgOdhrzMxR6+g4xnWqqMtXhSAfCD+vajIAgSo01+98GYB82ejyVNQN+9xS5iU3
	 2rliCZ9xOKKrTpMYeinanWUpqZZE9fjZsZmSC7sBb6cX5DW6D49o/LwsbChGDYbd1Du/S
	 Et4Hw6LxSgc2vn5YIZ/vqCsHukL7KwVPNo+xEK6xQ/Il1+KzPa33tyT67KjNGIHbuTY8J
	 uPXNW1A9ynPoYo/mB1U41OzWG4jF5mVm0aCiFGKQYVNkB9YkBp0ywW5v7QGb9a9XInCq5
	 N1rLNJHJTlNW8jRrasY3sf57BpxRSrxKh65EK6XQig6OJqUEDRndxsxyeFWUTPYrJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YnV1N/cl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7112606A689;
	Thu, 17 Dec 2026 19:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnV1N/cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287D41F000D9;
	Thu, 17 Dec 2026 19:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535805;
	bh=BxT5o49HXea+iMWWUUHF49FkRfDOArFdfTrfLf7Calc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YnV1N/clHRjTwmCaW+vl3Ntn8nQ7hhnZkai9ori1A/I68hw4XuBhLWprgi5Hxloyb
	 ShyHfVmPH5kn5rIQF1ON3Qiw31MH05zGgnhW6/t+9U+YtEXKw73X0P+a9HIr2FzVAl
	 VCoysrHOs3i6JdlD1iNBZBhEe5nnqzYkouk61L+2+0asnVQypnhgYp8B8D7fO3CXJG
	 2izxOxI+/474EQpfcTgluRXqINYiDzE7AD6UBDOsx1RfOjO3trdxYrTSfzn/1sxSaA
	 vAL4hQq4m/XBTbKFsRpNI1Zr910rwoXaqPp2VbZmzvRhzn9csEdxAc7EoKS8S2rc9S
	 oFv1k8LkoGMBg==
Date: Thu, 17 Dec 2026 19:30:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Message-ID: <20261217-churn-proving-54f2996beaf0@spud>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
 <20261217165244.2284702-3-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="sYXkMDYtePlX/WIW"
Content-Disposition: inline
In-Reply-To: <20261217165244.2284702-3-weihong.guan@gmail.com>

--sYXkMDYtePlX/WIW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--sYXkMDYtePlX/WIW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4OQAKCRB4tDGHoIJi
0vN1AP94vBzlHj9yyecgJe0OlHsQOICCEeunyCbpbMHvw9StVAD/bsSe6KRF7wF6
XDOQx7kkq36yhZxtGPCxkjoaWmxCYAk=
=KEmZ
-----END PGP SIGNATURE-----

--sYXkMDYtePlX/WIW--
