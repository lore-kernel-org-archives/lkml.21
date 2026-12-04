Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413571;
	b=PEG9bLhhm0mZWV2Oi9x+/ItyAxC/61keZtuRWtBjtF25ElOdF9R1ASAg0g9JnXt3Z7w3
	 v8PgN+qC0nj3eMj+l0E6uk8HOI/zX5VSVlEd0KA2uTOT9pGlnbyN8yAwxfV+ZTrOI2s8Z
	 eagwv4A2P2GYmlYPQ2IPJysN9kIfDO5ZozWCL0VxxnsTnMIUYvrz5ky7QuYTKGbEUe1uS
	 5rWHMP4rm7EDv0oPfJBy6Cmw08J9peZnfRwvg1QhcUQL4pvzpb3dAo4aqMbFVknzzOLDP
	 +iCOPVXmpYSTvD/jvVCMCgdWXhrS0nuRFquiSvfl+u7UTVitOkMziBIFgT/R4ZU2c9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413571;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yKn3oGQLuzoUT9pBeXHrYJ8fUDw3WxscQ8OmofuavGA=;
	b=Q3QRJDlboVatH4B86YyGvckky8Ekhe5u4dlxd6rzfic+gaShymOyVIvW4O8QvgHv+gcM
	 rOLw3YzPjR29EuwQgQQinu/FhKJyzyOyiuLOEJELaiwSEyLrjgBPFs0eJbL1WCG33LF2N
	 tXfWmvxiZbzvwk7WMguNlH6xKd2nOS7MqDgqjYisHZ4F+bN+Gec1wXU3At6Yh9rMaxTGt
	 z6IFUXnid9dU4sGY000uNbb1yVTOqsKFygl4TmC0XGqdfiNYP3YqHqQqglhq1UzDce6jT
	 E2E/M17bqqA0gMrJyRynb8AJK1npRryfWElFt8eP+ykp23XLYCRAbICyVy61mvFsA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhgwVx20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D716E606A322;
	Fri,  4 Dec 2026 19:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhgwVx20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240271F00936;
	Fri,  4 Dec 2026 19:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413571;
	bh=yKn3oGQLuzoUT9pBeXHrYJ8fUDw3WxscQ8OmofuavGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jhgwVx20DX9yGZwzK0DI/uCyVqf2zof/fVZZUGmEoXejyvTfHqrR2Bs3d2llGpL5f
	 BzB0fU6OHgrEOLuquXTddq1Ncm8Fmm/W6CDcNRmxgthrVAv6+1wzqZfQ5+hqWeDnFT
	 DHcrmyPKe0yabPGl7NcGqPH+IcXRbUzHGborxW7dE3ePU/m0ieZwff/4BrS/xDY2rG
	 Mb1cqTpyQo+LQ4ZWNfVEcxQIpx77F0v6nPUhyyeLCb3TkVBX30pGX0p+hlaRYb5Wox
	 R0Lk8Dxanp/dGp/Bfw6PETDO3FG53RV1R91+N5pOxfeLCmbOBpqEW8I6KVZHjgOAXA
	 Gwsj9ebsoGNFA==
Date: Fri, 4 Dec 2026 19:46:06 +0000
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
Subject: Re: [PATCH net-next v2 2/3] net: ipa: add IPA v4.1 register
 definitions
Message-ID: <20261204194606.GD192805@horms.kernel.org>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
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
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>

On Thu, Nov 26, 2026 at 09:14:06AM +0100, Robert Ijtsma wrote:
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

