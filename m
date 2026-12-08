Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756976;
	b=OoXw4n6ItDOAHU4qetoN+Sv8hXfhOTE8eCBishmEhHu31Bm1lQuMiRv3KOM2ZyDVfDmy
	 IlQSWVRvq3PsihJpHSAGb+IijERvS0yC6A71p3awLkB+Zn7F5WKj7uBhNpFb+ky5szYYL
	 5MxwXJwrHVhhXx1N8NSC+YpMWWUms8W9oSjvkmywc5DUkDrF4Z8G8ierYwhjZIclQkNuF
	 1LBapSYoGus+I/nb2b58AGt5iTgSETAwuFGvOx1tOt+VvjBjyJ6jv/t2npdnY758g5A+w
	 /MNcH3xhyKRHCy8Kkk8BzUDeeBLyqKX6nxWAx+vmE5W7IhRB7Pwpfz+CKi8brLfifCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Gm1+JROmsv4e6lFwYmh3hfNzs45cGIZHyEBC6dNwLY=;
	b=s2qO3DwKfi4RfEU5ilSOVoN5lO5lVmDL4imEexb9j700xCbUGZlGAUAtJ0bR25VeXIFh
	 0iiBhncmU2pRNKZlBuOfjpZqkvob3n9WR+Fnir1Twrv+zkz9y+ON9pau/2VOLqRet/Xai
	 ZfDp2ZErBHKnfzkx5AWBFXDa3oFyJcqU4DVZRwuo5FJ/bF3W5j6aJs53KYO+mMNtMrE8G
	 oEuvAqWs5llYBg5QfB8JiHcDTYCltZeiJBEs9420mp/QZ2YXkCTswDCNGpRJBRHz2WYQ8
	 kB0m5H+Jq13x/2vfoXuvgBc/LjcUV6Zvr8A4XRxHdpiOwAQ06G+r8O+fHuAizhloQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSN3RQTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A03D606A33F;
	Tue,  8 Dec 2026 19:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSN3RQTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5AF1F00A10;
	Tue,  8 Dec 2026 19:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756976;
	bh=5Gm1+JROmsv4e6lFwYmh3hfNzs45cGIZHyEBC6dNwLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GSN3RQTkXRSGCFkmdenPXIl6037e1GIkWyIysHLIcOgHQlCZ0A8fn+71Ow6q8eLO0
	 FMMb7ZHtrGXkFZqWbYVVQoF5ujcmUII3FoymF77M8zeVdoshg6EHsjvj7dMXWUU4iE
	 P0XEXViAkLb15K7VDQ0sK2rkSoUkdXsDF91BhrFQNATz3GCm4Y9EMKVHuQTuRNt+Bw
	 qMVyVqgptfiM0Y5xz4511Do4afRCRRg2GRVJ4vgG8E2CAAcRmPVTsKaqJTu5A8gRyB
	 1ffN9XM9BKJVSkiNFnrfuER6K/2OiuzncyDVZELab2DM+xD4wL/LgQcwOKs6rWF3JZ
	 ABeeP4ddLBgwA==
Date: Tue, 8 Dec 2026 13:09:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	devicetree@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
	Conor Dooley <conor+dt@kernel.org>, sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Pierre-Hugues Husson <phh@phh.me>, David Airlie <airlied@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	dri-devel@lists.freedesktop.org, Maxime Ripard <mripard@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: ilitek,ili9881c: Add
 GPD XD panel
Message-ID: <179675697322.1905297.15109540306313883768.robh@kernel.org>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
 <20261202211233.3024959-3-romain.tisserand@gmail.com>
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
In-Reply-To: <20261202211233.3024959-3-romain.tisserand@gmail.com>


On Wed, 02 Dec 2026 22:12:32 +0100, Romain TISSERAND wrote:
> The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
> ILI9881C. The panel module part number is not known; name it after the
> device, as other handheld panels are.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

