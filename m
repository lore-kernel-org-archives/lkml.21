Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756915;
	b=GLTfpNoTZqomUv6Ta6DGHbZB1a44hSupTZnOZDQmBh+b/5eHWobNHC7s0gOxFF829nM5
	 ITIepEksLZswVYAuCsfkq0lArfc9x4H8cFY0uShGYtdSJf+W7Vm59zrEQ/6x7KU7gdjXs
	 lJ5mL3s+xo1555uf1bySUNdG78S917QgDCbLJH5+7UIvjz49LPO/my1DphuTQo0bAnnZ6
	 xDJ5tmyz8+5aZhaXyBacCiioggtKowkDFJgZ1Lap49xI8uVanqonAAQsuufKVojhZ7rjl
	 O8do3KoBn76FjQRuzpy4CDNFysYrswBnbwUS+cd/EjKBdhaeWW81dc6W+Efo4ZuxLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zgnTL28eiiRN9or/2g56Qg+ctk9D4+zbzxKCryl8Sks=;
	b=s0L+OofZ4imZahstAucUnzS5BQYwRRPBnY211eRQ18bTvCsczHHOtVFCTbRmg8xDVK/o
	 MNdFVBLDdndmoyIfFdHiEat1Lb3/l0A/kCnP3KXzZ26m0SSNSvcMWCYbHP/axudv/aGYx
	 wDHbxjM7lCh9GkzXXJE++TzKaih2T+Ax4HPXkHMfg8k0c5trQBqEGRo2lMln415fuMZzO
	 8Z96zQl3MR4eqvA3625CwzmnL7JmjcAy9XbmCyMu7dw7xqRLbOLiwvXC3c9yIF4C++HhP
	 mejDC5yRubQ3qUnyl/uXKI+J1BO2Nxg7wltCrg290JDnw6uADGRfWiea1jO3WcTgEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4benA5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E480B60A260D;
	Tue,  8 Dec 2026 19:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4benA5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405121F00A07;
	Tue,  8 Dec 2026 19:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756914;
	bh=zgnTL28eiiRN9or/2g56Qg+ctk9D4+zbzxKCryl8Sks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f4benA5aXJsMg/mDm56mShb8atN7dlcaThsA9MaGd8aVm765+bozWeMjSjUWd0ZEi
	 oaAhABd4YXBQtTr7eFfICCgAJR3Wm7ehmZdAL40l8y4XdPnn2h8HjUvZJ1hwzbfq72
	 6MKl/FYSR4bd1VWBQ4b+LlORLYwaQMvf4qwS9e1Gw/5DZp+TJRelPm+tmTF8OAGtI8
	 PCoLMMkZOKGz8yV3LWchEAtpB6mYEMlRUzFF+/wSWn4GlBg1kUNGM5YTpsMpy/jo5h
	 cG105IbQyXZH+6yghLGxA+NG6Qu+OALKUw+ViHUtxX0xZaeswQuoXGy0rk+sM7d5LX
	 gtFJjKqN5mydQ==
Date: Tue, 8 Dec 2026 13:08:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Sam Ravnborg <sam@ravnborg.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Thierry Reding <thierry.reding@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] dt-bindings: display: Split out simple dual-link DSI
 panels
Message-ID: <179675691019.1900351.10573760467011832256.robh@kernel.org>
References: <20261202193541.499280-1-robh@kernel.org>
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
In-Reply-To: <20261202193541.499280-1-robh@kernel.org>


On Wed, 02 Dec 2026 13:35:32 -0600, Rob Herring (Arm) wrote:
> The Kingdisplay KD097D04 uses two DSI links on RK3399 Scarlet. Move it
> to a simple dual-link DSI panel binding that supports 2 graph input
> ports.
> 
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  .../display/panel/panel-simple-dsi-dual.yaml  | 72 +++++++++++++++++++
>  .../display/panel/panel-simple-dsi.yaml       |  2 -
>  2 files changed, 72 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
> 

Applied, thanks!

