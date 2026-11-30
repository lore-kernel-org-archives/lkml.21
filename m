Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050582;
	b=zOwArDGVrADYgNylY5mzH2wZnPTW0c4QbRrRBW6ZastmAE2JKjG6dG+kji10/X405nPb
	 51vTjogR6AQBj0K35o87XdYHp/9uYMsDViAaiaLcP5iAhW3rQY1QrRxRFIBkgeEL2/8Yn
	 33pwenJzEY5RLExr33OmPPCEU5fjY5ty7Aq8euKVwK09M49Lxz+QLpLI5Tmwmbc49uztp
	 mo/SNmFX82lbaMvAFqVdcGG+PiK9zSJL0cxQAJ9jSPLGsoWdrG0QKTKKzZRHvfp8h/qud
	 VBDvyJG1bxD5s+OL1Gw/7ZaYnnUA42IhJ7PP9ptsBVMNFhSR73CeIN3zpVKBp15co+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050582;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=DJh78ZEkP6TfA7PfDF2j+gFQ8pb6/XmW2UXfHr5ExmY=;
	b=Z7JlrxG6R1O0MqEz4KD9rWjiPzFmUPwp2PfNlNHEGuxLFc/v1iwu5p6bhk2q+p8mIrhK
	 F94Xe4CvmR1dtGdfmJ+x85fhqazBkJ95xgMsMKR8+eBgfxJBOFFTxHHXL2xyqlnxle8H4
	 Dz40QAyZJQEEuq9zljYHNkO/qIFzH1ioVJFoMJaHrPinBuzmPmPsGUhh0NHhkil1oYgaB
	 inKsqtKEfocdqz+CaOSCFVpoYCYwTXcg5Q/AwBADqls1pQp3q+BkWl2aHsUz4QojN/xyA
	 CBTNIXiybBRZiu5SFTYrzDV7y7dRUC4jcUUHsPyz0AAt4jip1E7krgg7PySetKpp8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDcnIcEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2554606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDcnIcEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D450A1F0089C;
	Mon, 30 Nov 2026 14:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050581;
	bh=DJh78ZEkP6TfA7PfDF2j+gFQ8pb6/XmW2UXfHr5ExmY=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=dDcnIcEJvI+fHBB9bRcvgLugPL6EiMaCttCFDbJ2vh1Rlj3ou+luEod40V6ixiHd2
	 1WaKEAxvwVQkZMZEs75q5c4iJSAXDzU2+MSpWRwgmoUo4enEPk1nRsOGNj1p/LuOZ1
	 aF9yC3SYQ8vmsXqG6Qc4yUZ/3FLiaPlGCcUbYfIdTFg1+SNM4+CaXW4U3Sw6uf9hFi
	 3ujDQSTjucfrODkODxqxdV+NsFvWc6wX9UpQGQKxwsYNyhpQ1suyv3qlWUheUlSWmo
	 1zpMly+h2YMOY14D06w4mwwIG4bGKMTtfdM0rpFjlTeZYgqit3DHOkcCqqacLqX/Bj
	 nLJ0qZuZV+QMQ==
Message-ID: <039937c360418f10c5761c3d4e10b5b6@kernel.org>
Date: Mon, 30 Nov 2026 14:56:18 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 1/8] drm/connector: Fix typo in colorspace error
 messages
In-Reply-To: <20261121160725.6344-2-jan.claussen10@web.de>
References: <20261121160725.6344-2-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "David
 Airlie" <airlied@gmail.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas
 Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Sat, 21 Nov 2026 17:06:53 +0100, Jan Clau=C3=9Fen wrote:
> Change provded to provided.
>=20
> Signed-off-by: Jan Clau=C3=9Fen <jan.claussen10@web.de>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
