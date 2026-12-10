Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929298;
	b=VF2loY7mSO/Uyy/JxdHP8/ZrQx05gsYFER6B+WATYDxS3wZ3/+HxOcthvj2Jm7EyODPJ
	 4Y2KLL6oGw9KEWSAzLJhilU5FB0q25pujhk86Gk6pTUKl0rAUxBDJug+rsK5sxT0DfDHT
	 ToFzz5Zvf6p0dh6ZTvRAcLZwkxyVWzXMVspiwx9y0pZRzGDp1hKLi4zf+sgx9KL3JFUUC
	 i/CS+kYeLwxC9/6AjqifkelVNh3vcxE5W9G3dEp35amMTDDPJlHintlcYIXX5pooN5RKw
	 Op4cxLpB0SS90I/SVB1UeJo/Lb7Chzq9ZdQy4akomvrwjvCqtp6fx31sEBNdAocdJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yud8t7zPy2WglVMJQ45bO5DqXuaawF1+wfZEivPoACo=;
	b=nu6hNWm8cT/JVYqnpgo7SszqJ/bHXYatL8DNerpbYv8V6y+/vs/9kjNMQJPdPDFK14Qo
	 hU+c2YPhmhh6H7xWUgtDwXkzPjlfA9SZbqFwXZwM6ZnNqXm5PlUA2Tj1NhS8Ygipc4efT
	 kje+xEWxpt+kLG6I9dxn6pieviy9h6Z1T90UrqiDoaoU3KqDRiEvBZ+FJYM9b2DPtFQV2
	 AJTy8AF1DsNr7KLL/GdWdpkdeQtcmQZvuu4rzww4OE7JiyLhXJouyUQby+HGLCKeaPtcE
	 yGikZYskd8ayiXfpidWL7/q+eXIyWRYeejWLh8l2npt1G76kNnfJiJ1FGPX6dZE0oUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etG1Cjos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E308C606A31A;
	Thu, 10 Dec 2026 19:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etG1Cjos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DAB31F0092B;
	Thu, 10 Dec 2026 19:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929297;
	bh=yud8t7zPy2WglVMJQ45bO5DqXuaawF1+wfZEivPoACo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=etG1CjosDPau0aZ4UvyjoA5mwtw6YdsF4OhHW/Giud3eHW+6k5AtC+718MYCEm5/y
	 hiuA3GTYNnBQgTJgWcDHqQ9rOuM8Pn/hPTvmhuAq6y1xxAlRaqSwRX6sPc5rivxI1/
	 Ninzf+sgpx137dBQL8hWAlWPW/hnUK0RGXru3xRt7jwHEiugRxZqTWwg/yJ3Bo/QTP
	 XgF82c1pzlE8j9ltY1QO/AyoXpOD6qJTfTU6gnZ+CTNK0o7AcNgdi04/wp4isAg5ei
	 tw77ytinWtwqNhws20+ITl4SX+DXGs54oIUDOc7N83FJlChjYNrN2SNLIGSC0zpqS+
	 ccweGjHCqvl7A==
Date: Thu, 10 Dec 2026 19:01:33 +0000
From: Conor Dooley <conor@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: tglx@kernel.org, radu@rendec.net, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Daniel Thompson <daniel@riscstar.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
Message-ID: <20261210-amigo-deviant-aef5ed4216e6@spud>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-2-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="srft6kdbS8lGXGaz"
Content-Disposition: inline
In-Reply-To: <20261209202354.2239914-2-elder@riscstar.com>

--srft6kdbS8lGXGaz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--srft6kdbS8lGXGaz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr3DQAKCRB4tDGHoIJi
0i46AP41shgEeWq0ajjw1Ub3FYHdhOkgbnzCnrm81TZxk9/7ogEA3FMbDhWhUjZw
f6XGITq5IxG3mgS84QgI0qMJZisAxwk=
=vOYK
-----END PGP SIGNATURE-----

--srft6kdbS8lGXGaz--
