Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442646;
	b=wsUWXbYNazeknnphbbqtCZ89S0KRayqXr4n2/3YU9YeF6TUN5Yy1jF8LZMQtF4Kxl2nv
	 WdxuEdBAM7vIgzlkS7VLKQaGaKqvnSDtUbwmlLBDjh0wrdSICeb3oIFHKD+x66g+g042r
	 E4wysKTlGvWGapyGQWqs+wBdpVfVNgkZ08CAclgmOgdrSq+rmIsllbRrKDUmKSi6B2NoU
	 0VMvm0r84S0hCErD0YBAyhvBNFDfl0T7bnLFKUqaWbCYjD4Og5BKUgMHHRFPcYMiawFT0
	 qbJlIUafzByifMvyYD87P/tvubjdjN+DVCbmQfPLL7N72xS0MahcvfIJMKaVTMLrOZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hurywepDfeAt+Tp1jdzkdAhJVwTSxSvfswpRBByJnJc=;
	b=wnbcz5w0foC/gF+O60Wx7w+Umy9OGn66NZmYXhJ3YfclO3Tw4awS7Z5Kqq/ahL/6TnIQ
	 Bda4j/ACd5uGA+yVLY5OleK3nmX7BVOMsVmz3DtWcrHXGPf/cnnVSRfni14U97b8wpnI9
	 /oHALUS1E3usyE55jt4Thh3GgmXmStix9D2+GTfS2+4dTb0rtTVuLFFyySFPjYmqL/HgS
	 kr0eoEx5sWmPHGSFHnFBk7rR847tiMM5OL6ifYfkjmYb1wR3nsO41YVto0JNank/newIx
	 f7JmbVTiSx0ExRi2Woi7/ulcuPa5N+nKN86VuFpRe1Y3qhggdYySeHj0s5fgyp9SA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1oKLtDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442E7606A31F;
	Mon, 28 Dec 2026 07:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1oKLtDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B0A1F000D9;
	Mon, 28 Dec 2026 07:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442645;
	bh=hurywepDfeAt+Tp1jdzkdAhJVwTSxSvfswpRBByJnJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m1oKLtDujourZzbfjyBo1In7I4wGT1DNUajXTTsVsXBGqkouMrZy9XcejunxqsKyX
	 r/KqgDnumZAAostXeb7Wvxgm5MiVVfqC8MZn/FiEJOXCvic5VVHWRaAO/5O8WXVJE3
	 m0O8xX4jHmihBmsj/Rh4FnU3EemnGhN4t9NweRq+f6Hntgeb5Xeow69L3QpYNUPvuD
	 2nQaW/rxZ4EnJ0crtlEXKTCbC86vtqqRnbdF39a5tP0YLUKOHp00VA0h3UvV0Bu2F3
	 RQGLxy+RoRwmDIXbdNZR1xD5P/VDMX0RkVI514NSmzLAcIoTMfnDYKxCI0spZ1S740
	 Jz1Sfnr4Jzx5g==
Date: Mon, 28 Dec 2026 08:24:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: anapass,ana38407:
 Drop vddio-supply
Message-ID: <20261228-international-airborne-oarfish-a45e87@quoll>
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
 <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>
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
In-Reply-To: <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>

On Fri, Dec 25, 2026 at 01:26:42PM +0100, Nizat Mikayilli wrote:
> The panel node in the vendor device tree of the Galaxy Tab S9 Wi-Fi lists
> only one supply, which the binding describes as vci. The panel also works
> with L12B, the vddio-supply in the example, turned off.

Vendor sources are usually incorrect and incomplete. You need to provide
reasons in terms of hardware.

Best regards,
Krzysztof

