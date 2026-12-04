Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413597;
	b=rsHgAgP2L6K7B5jm5Pjf8zwlyp7XMomNMwwTKA8TjEHZ5ETIOIug62iAM3mSRDCHR+/8
	 rwhxEuGm5Gc4qgqNfVzzZ3efFs0Nkxr16FcfKXwRmt4hUdX6ZWW2qJSEzIj1sPW0OfV/W
	 65cdFXjETaD1DZJ4vnGKEcGfSSD3OMLh/pRdgtovEp7K7pLI3i2V4ni6QiBHsvh1tpk+8
	 gxyb64OMfe+bta/gilaXHObrUSSvKQsN5rRlvrsVC9pfJXgMtkGyDp909UAOxKyPk7KDm
	 e2oPdkpjPSttuY3laNyOvuCNAlIe2FfmVZq4mbl8WLhmd3jKeRkI7ew5SpZkma7UKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LnCZp0+RxEpj/SsZEob8YUjkkmKQ9VfCx9Y496N3AU8=;
	b=bdVUgP8f0fqOsYtMNCEvLTsSsqderC/FEQq9hQFs2/4udcsegMftJR9kK/8sJxOXyrw8
	 xL1fitvXyVY1aHDhd862nop33xH12Ez8Gxx27aYhT8H5Q3L00dI5yGGP3IuzsrcLLdcvw
	 pUU2Qmd4N88cfyW/50wtAuD66QKmq4E3pae4Gi0e6/OxbetVoZ2QMpJ77j9EijIqsxKsD
	 aJPgGbIMdiuawaEENXm25VhpcKcAflAAi2RQ38ErA1/GLyD2u7YZEmWddvJ2j2eRogqFU
	 KA1q9Tztfs9kfdBFNx+zTOXODy4tDmQfRWgl+V0844ftYcyono3SwnzpDKsLJrYbFEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSSp2QxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6036D606A32D;
	Fri,  4 Dec 2026 19:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSSp2QxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2491F00936;
	Fri,  4 Dec 2026 19:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413596;
	bh=LnCZp0+RxEpj/SsZEob8YUjkkmKQ9VfCx9Y496N3AU8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSSp2QxG3EGgD3SLxeIW833bCp9Uv10GRLjQyOhcFOaRhVpxXGWJYwJu5dzZufJE0
	 nqoHuDPNlqcD/uIBRx2aooZtNiIolAw0C8ho8DK0ADrX9i8IHseJyd2Xl+a1nso4Ph
	 xoYJHW2+E1KscEqQ1CuqO0J/kAkEBSxdD4ISD44zAz5ChRQzX6nrEYdTBZLqXWXz7Y
	 WhdrXHxRh9PYIzYHnPp8KX56gXWFbXouWHXAuCNUnasw6DOnkdSoJmls+tP04Vmmv5
	 6lCMejigi/iq9Y/aO+lpESO6RZY9kXsMH/HSKeAy+qvQbD4LMB8XQOC74TjEt0LPJ6
	 k02sejT4/kUWA==
Date: Fri, 4 Dec 2026 19:46:31 +0000
From: Simon Horman <horms@kernel.org>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>,
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: ipa: add SC8180X (IPA v4.1)
 configuration data
Message-ID: <20261204194631.GE192805@horms.kernel.org>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-3-89eba621da95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-3-89eba621da95@gmail.com>

On Thu, Nov 26, 2026 at 09:14:07AM +0100, Robert Ijtsma wrote:
> Add the SC8180X (IPA v4.1) endpoint, resource group, shared memory,
> and backward-compatibility configuration table (ipa_data_v4_1) and bind
> it to the qcom,sc8180x-ipa compatible.
> 
> The IPA IMEM slice is described via the devicetree sram property rather
> than hardcoding deprecated imem_addr/imem_size fields in ipa_mem_data.
> 
> Register offsets and endpoint/resource limits are derived from the
> downstream Qualcomm msm-4.14 poipu/sm8150 IPA v4.1 driver and SC8180X
> devicetree tables, adapted to the upstream ipa_mem_data layout.
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X, Snapdragon X24 LTE
> modem) with rmnet_ipa0 MAPv4 and ModemManager qcom-soc QMAP bearers.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

