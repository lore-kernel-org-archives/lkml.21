Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757091;
	b=43Fpwd1mvf+MaKN+Aq8bMCoFQJMJ69J7xV8lJcpchwE594hqFqeSD2J4n2W1pduA2Hur
	 PPk37QrXJnPmndDcIh22i+lWj/vdjdAXyWEFuYyTwkSfnAFlISeKLVYtFOhAJjuO98PAP
	 yYIQuSDKlryHwqEceXaj45wWprVoY0klqY6ghkbgMQflc4V5t4FKhopjLsG0wZmZP9g4k
	 9MUtGTxbWkoxRiHllefvomd3exeYP+P8/OVXmeShSTm2/qdMTyhfFoPx0O9CuwFyTNLJH
	 Cf818dOg/h7jaxOvGFkgBbsHIfJWPsWEOzi0Vpbu3B5kyUEV7qwxSV6VNNHFNyI6euA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HtDqxHNl/n/JXDG22zLgPqVsCv6Kglq7gnGBLxDa9wc=;
	b=UUX8vdkV8RJ4ibCCTyYriM5l9jSxqUesnpgvme8TOrf+NLtPl/5D+AdT+WJ7cQipQkLg
	 2QEhXdMDmkgbk+BQPSWlNOQ4JcOXn3iG0M64BmA70Uh4FOHsjQ5PfedycZO0+eOl2OZJD
	 +owlYD7iqG4DccxH1hvh3R7TM544H0V6z5L4pKhmbkYFEp5vdKCgLaDcAv7xfbHaYNTDV
	 br8v2MO5U1g2A8cMjvQ7hS7S/hefXn6ofCZaI1hHQ0NGnCpVIbQQHnwQv8F03OEdEDC0p
	 KUbMwlhfjvpplsKJ+oIpwSMBeCBFtT6gZjlpt+xm0FoOPRQ9COGbQG63CI0U1Q7zVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYBHVBF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFC7606A31D;
	Tue,  8 Dec 2026 19:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYBHVBF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539E61F0092B;
	Tue,  8 Dec 2026 19:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757090;
	bh=HtDqxHNl/n/JXDG22zLgPqVsCv6Kglq7gnGBLxDa9wc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cYBHVBF0PgFew5JKC7N14HBf6sRSWhyBFC+ZTOWDXOYpDsIqzcgiK+ldFgCFE9kQY
	 3t/Iv8JSZtBbXPhpMAxla8P74EpIOOar184e93MU2uhPT11WiH2/npyIoz64BLi0N8
	 ajL6QJ0pVL9jmF6X+ezqt1dm3+iVNms41sy5QXbFPaChDCd5HXAXCOvq1JHqK5ndtf
	 T77eEs7qLOMgzIMvGdaxvYMV0zgDHJ4zaMpI1UpRNCaf5VsLPTqrZAkqo7CYXHzg6+
	 p1E+UQllx16ECH0fMnVrqedEkiu3v1DWFKTOSQ781DIFnDezmkJ/vRFq1LQTHA1OS1
	 /hQH0dlTsCbAg==
Date: Tue, 8 Dec 2026 13:11:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Robert Foss <rfoss@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Simona Vetter <simona@ffwll.ch>, Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Lontium LT9721
 HDMI to eDP bridge
Message-ID: <179675707020.1921315.2633684535413444618.robh@kernel.org>
References: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
 <20261202235516.10007-2-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261202235516.10007-2-gianfranco.mariotti94@gmail.com>


On Thu, 03 Dec 2026 00:55:15 +0100, Gianfranco Mariotti wrote:
> Document the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge
> device tree binding, including power supplies, reset GPIO, OF graph
> input/output endpoints with lane/polarity remapping, and the DP AUX bus.
> 
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  .../display/bridge/lontium,lt9721.yaml        | 169 ++++++++++++++++++
>  MAINTAINERS                                   |   7 +
>  2 files changed, 176 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

