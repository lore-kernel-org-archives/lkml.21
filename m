Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296455;
	b=JRkUwbt+HdGZJZp5njrQpumD+0qxKE0tS9LZdAZrmgeqFSb/OmSyVQdTja+1CRh3rI37
	 B0ihRYT5sITPecdMGzYuDAkfqxvxVdS5wqZ92cfGRUW94haGtRuNDkZwMxW4kYJPkF/+L
	 yNC3AEuwVLi8MDcmuH9ut8BURuS+SPa5R8vCXQhiSaCYSRwFPC0W0zbg5PZqFSUrpq4hT
	 2aQUip3GTFqJCACvHxeVt7My2rnm0+8fAI4DJaOpdl2yg8GN15hPSThBUTNskSpS26Gs+
	 ddzAc26zK+Vb5aoBwjS/j20/SfIwPN+Ar7RABfQWFvZx/WORUDx1HEvWuXBbeMXzfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xN7yZweE0e1oA/EKYOBMF+EkxoFYJWMXLAw3Vuf9NYE=;
	b=HOKowXXaVDaKmTG6PeaxqlGfyraNTMYJ/XhY1qahFvJ64Ab4bOmCKn4gPMelW+mmFbSg
	 fAFiCXAHEQPRsnuAUsRJmCACqDta+wd9qdtNtPb0bd4Uvn1SgF964lbRn33PwR+mziYra
	 uhq/P0ppCKCdgUcJ+CSbg2Co/lwKsH8Ke2bmfWgL48pk52TjBEHPXBjghEqLXUYQ53WK4
	 tZkOw5SGu+WXHgXFKp+LSMC6Qs5OzX3n7cQicag4gm8ZePU7mVgAZR7EyaMiw7clKi+wT
	 lwxgVjmSARFuePguDA/Ddym7sgDAL9//bbd17AM33EDDcY8rsTX+3s+hLTos14PgsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkmQ3lcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F981606A334;
	Thu,  3 Dec 2026 11:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkmQ3lcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CAF41F00896;
	Thu,  3 Dec 2026 11:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296455;
	bh=xN7yZweE0e1oA/EKYOBMF+EkxoFYJWMXLAw3Vuf9NYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AkmQ3lcEh8pxQJxT/+V7U2QWQDeTIfelkIk3wyDl3mByZYmt1XMHbbGwcgcLIQY9Y
	 7/fvxawHyBaYc+513xBbOtRk+CCGEjifBLCPf/gsrDQr6QKvXsrn9y2ocxeg3r9sou
	 kxOfr6IMoKF3YLFEDs4Gv3Vg9M5TnykAKasEXk8iFL7G8lMXtq9pKK9vLZWinMiPm/
	 /n9kzS5mlrlwGD91oWFrWliv9I+eI57RfhZhAFxiu0U8CrOGk+3+eYXZ5FS6dl6VOy
	 7FNYihzTv6u5bpJ53paS62nlH1psbxMy/g1wNtPjmZkUZaGsk5sEVKeAgwz0UTPoB+
	 bvR6lEwKm/c1w==
Date: Thu, 3 Dec 2026 12:14:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yuti Amonkar <yamonkar@cadence.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Nishanth Menon <nm@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>, 
	Vinod Koul <vkoul@kernel.org>, Chintan Vankar <c-vankar@ti.com>, 
	Abhash Kumar Jha <a-kumar2@ti.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Swapnil Jakhade <sjakhade@cadence.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 3/4] dt-bindings: phy: cadence-torrent: add phy-mode
 constants
Message-ID: <20261203-chirpy-amigurumi-anteater-c5fc45@quoll>
References: <20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com>
 <20261120-phy-cadence-torrent-ng-v1-3-da2db7125cd7@bootlin.com>
 <20261121-wine-nautilus-of-courage-94af4f@quoll>
 <8vihTUc0Sjqm4gFwtZkB5w@bootlin.com>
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
In-Reply-To: <8vihTUc0Sjqm4gFwtZkB5w@bootlin.com>

On Tue, Nov 24, 2026 at 05:41:19PM +0100, Benjamin Robin wrote:
> > > 
> > > These constants are used by the new Cadence Torrent PHY driver and
> > > are referenced by the `cdns,phy-mode` property of the Cadence Torrent
> > > PHY binding to select the PHY mode.
> > 
> > That's obvious, explain why you are duplicating phy type instead.
> 
> You are right, the commit message needs improvement.
> 
> Any guidance on how you would like these options represented in the
> binding would be much appreciated as I am not entirely sure about the
> best approach myself.

This looks like duplicating phy-tpe. It is does not, needs reasoning why
it does not. If it does, it needs to stop duplicating or explain why
upstream would like to have this duplication.

Best regards,
Krzysztof

