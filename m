Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102973;
	b=lQqULDytWQZ6Zo70SX5M9o4jZ/y9qp+pkLsz2W++yI+fyzEqFPxW3Scnjxgwt9Idv3DH
	 6HkLM7JydqjORPi+nwX9pfkFMYL6zMXQ5gK6RdAtFT92hT0fe3ylkEyuR14eUtGdPW3xa
	 Hq5WAiZYXV2I1+KhW3YWvU0GNcKvo5o0VKiyP3+d6RqZpvZ20e1aeYG9vnomjrifvOBTi
	 1IrIYSCSTyzZOgJnC+v4ECnPr8337nl8wY/a3JDLrStCtByABgI6KHN/X3ri9gkSr86re
	 s69xQ7JgYUnXAWD9Fbe1CIINkGpbFlp2YOzzYGNZjULXYTg7Ed4Ezne/zmHMBcAjAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102973;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=62Znf7qA2UlrRcvC9X6A65k/JHUAz1xNZo63SJYsHGU=;
	b=YNZFyda+Qhb34NnN7LhD/7EXqMbYjEif33bmNr5NNl2T+5sEQnT8VYeKAOyu4oAE7g1C
	 4P785qBkyhgmq+J93SaqrO2DYmPnpZn9k7TrBbWtT8XSq9HHioR8Z8KfSPsCsF6Km/j5h
	 r4LH9bzYpeqpXfwmZQpGcYAU8EuypHR8cwRQkEz9T2OcSEcTAgCQyKePPdoeeoMZqLTxF
	 4wi9zIyEPDeoO0AUzfA1Kj8GRLm4airWBLawTDjWOTCU9+RPY3cQMrma8fu3uPbfeC6Rc
	 ZN1NIvKYfc0pGCti2SvGjGDQ1EITd67TMLRItMNM5a/M0hB5ST3EmXHsPPEYktmKthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNo1gw5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1407606A31A;
	Tue,  1 Dec 2026 05:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNo1gw5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255411F00893;
	Tue,  1 Dec 2026 05:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102973;
	bh=62Znf7qA2UlrRcvC9X6A65k/JHUAz1xNZo63SJYsHGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aNo1gw5w7pbuk0lOpmoV2uyZ8+muaM2VBbOr8pmn5Xu/DT8L0CzhlZhrJ5qmFStFg
	 f5BznM0ESzsehvT9ibJyWQOZPcQ5WXnABmaPwDo+yWN7k9yln8kzjClab+He0UIWYq
	 80Y6ivOXMPKiM46mejURM5lhQHVuMHXMYdB5o/q9uZ+4IJ7tzSgb4KEImPGYCpHaCV
	 HBZe2ckPK+/rFpWERIE/KBRq2s0Kai1X7ypdgmCgMKslzOnGmfaaGdIYt+NnnjIZ2u
	 hzd7SAW44LQWPLi7tzTXN49Ad6PE5HUUIo4H8q8I1jo0mg5DfARpNtwZkt7OGN1e1o
	 yNVzK2/gsnAdQ==
Date: Tue, 1 Dec 2026 06:29:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Karunika Choo <karunika.choo@arm.com>
Cc: dri-devel@lists.freedesktop.org, nd@arm.com, 
	Boris Brezillon <boris.brezillon@collabora.com>, Steven Price <steven.price@arm.com>, 
	Liviu Dudau <liviu.dudau@arm.com>, linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>, 
	Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v5 8/9] dt-bindings: gpu: mali-gen5-am: Add Mali 5th-Gen
 AM schema
Message-ID: <20261201-horned-auspicious-nightingale-bdd80e@quoll>
References: <20261124161952.1053586-1-karunika.choo@arm.com>
 <20261124161952.1053586-9-karunika.choo@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124161952.1053586-9-karunika.choo@arm.com>

On Tue, Nov 24, 2026 at 04:19:46PM +0000, Karunika Choo wrote:
> Add a separate device-tree schema for Mali 5th-Gen AM GPUs.
> 
> AM_GOVERNOR controls GPU frequency. The GPU node does not accept OPP,
> cooling or GPU supply properties.
> 
> Acked-by: Boris Brezillon <boris.brezillon@collabora.com>
> Signed-off-by: Karunika Choo <karunika.choo@arm.com>
> ---
> v5:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

