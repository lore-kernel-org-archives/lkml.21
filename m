Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050638;
	b=fIMS7fdq2lGpy/HxqWBPYkWzMfTUjU2jWzEXbbGOhtLPQgRrAwYrf9cM2Tk1gb+X8mSh
	 eZLVLtF1y5v6Fxm/XwGOQO2UZZPSe9PJpGHKin+7GYLdkFJNyZZdnccI6rLYBTcF0Y+Ws
	 6A+vswjkdWBYNwUfZbguLLZCZ8+BO7clu0+ucpQG8JjWmi61H0Gu5BW1dcVF88CgRhT42
	 rDczQgQVuevy/IK0VhlMa9HxcfWyf4CQkhvcX/95a7nu3266IU0ab/edj18SLLfTjltW/
	 ESJtlGN1JdtMKF7IrJdybSBzWqUhNIfCc6eAf7hgQyjZOk7d23cRvmgDZ0sPp1BQd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050638;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=dYZ4bvbNd5Bt4Qfc9UeOY0XGIlC6i/EFTsNDdyDsJU8=;
	b=0JfjYT5tQLHtSGJWoL7fggBem9vDO19V1CpluqtDu/WuoeN3SzbGKQvBbtOYsD5zbC6N
	 FNnz33jVNCZ95VGfl0oqxLFSXo/9MKAORSJNafif9cBL3C86MxAygqFUCW1sZcW7QNmbc
	 60Ub4N1yzxH/ezPuENzN9905ALZjrU84HmReWoOpGu1jXxsKvVB2gr6RmMgavbOqYRw9H
	 ItoV5kF1QDcMekZRKrC0RITyH8ApFre8fgRsaCTrgodIRkmDL8ht/EBv/Iemfw42KlwNY
	 6HJAlORxlvJ3hF0qZLJdGmW5QJQamwiagnZNQb3BNPxgWtSlzhNwB1dVeoza/Wgf/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtjBlw+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2936C606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtjBlw+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0579A1F0089B;
	Mon, 30 Nov 2026 14:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050637;
	bh=dYZ4bvbNd5Bt4Qfc9UeOY0XGIlC6i/EFTsNDdyDsJU8=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=VtjBlw+e79QJS01/VikURofY8GqGBop9AKWptjjMsZx4LZt2GbvhExcQ6zcuMseq9
	 2tWyzYv0HHC+VVIOhbrCpW7a9nKFxFbTN1UOaLBsdSOzVyOLTqrMFO8V3opA/LRMSB
	 QotFF13cr3+V9DTT6kaZQcERPp2V7HpmH6MMWS9e7XizjCvk6obRXPHaR5c2vfEz7P
	 L8laah3AID9OW/QWPMQ1moryIlZwlvEwklN7L0irmauFdA+dR2eG/tOPRVQfNK4TgW
	 O2nfTMZOHXsuMgkrP5nRsGxjpi2Bml1aE7FIkPNqoCdAWmw2ogTrstav8AcHDgYwWJ
	 jY3yaacE37nng==
Message-ID: <0829550ff12e1bc7fe1c4646bc35d62c@kernel.org>
Date: Mon, 30 Nov 2026 14:57:14 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 3/8] drm/connector: hdmi: Create the colorspace
 property
In-Reply-To: <20261121160725.6344-4-jan.claussen10@web.de>
References: <20261121160725.6344-4-jan.claussen10@web.de>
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

On Sat, 21 Nov 2026 17:06:55 +0100, Jan Clau=C3=9Fen wrote:
> HDMI connectors initialised through drmm_connector_hdmi_init() do not
> expose the colorspace property, so userspace cannot signal colorimetry
> such as BT.2020 for HDR output. KWin, for instance, does not offer HDR
> without it.
>=20
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
