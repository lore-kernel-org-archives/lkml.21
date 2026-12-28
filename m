Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444112;
	b=KJ8benGO9sBoFIfcPqdxvMJ0jvaEyIx6tt6CdECm+UIXx+974Jifvdd9MNueKNuNwyzd
	 32Sukqqj/bVTO+LEECuUAdxn2i86gOZZj5TEere0zdGvlyqbDdXjLZy8a4swDI1dF5QCb
	 QA1ohhUYIsbhXsV6XIJe/tng/RTScxSoLXvL8nUJRnUwNGMcgv+XU0Qoai7nXUk4p0Jgs
	 YbXgZofZE6HyM9n76ghuYmmU0exXKc0cYj/mHW8rYGOmIeS3/B1ie+ZqYtPojk6lDPZ21
	 6R2fmpSf5vuXslM5ZBpYg6C2eh2pHsb7PnN64hYC7Op11RxO/tTRWZEC5ux1o0Lw+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444112;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=2pfwd77Z39ZW8VGXW5xi4esNEd7K+TJmf7JJgbo4o2Q=;
	b=XlfcnveJA9NKGL95K+mBpGLcr9g1KXZIqrc0kTR6x0UXP4ZFDDQh7+v+LxXafBrlPrFw
	 nnbsZ/ayguZ5m4GWNbOJr/i/jgfl3du4ukatXF2vxA6GK2eF1oK1bTRp2+5BG6ZWq7410
	 cuEIbdaw62E12QZEx7IGovkuINRte/AGhf4X1n5FoHOjGMYGAOOHY7tmUvYVc3HfPr4VA
	 A2yQyW3f+aMrnDZUo+yU13Y4v9R397CD7JqN2aU1Yu2A29wmhRBVE66TE/c3hO02u8Y8D
	 aHRiwgjy+PuxLueMBa93joFjy3w9HwTio3aOko25eeLbKQEoYU+BTyHfm3gi9FtUQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmYXbfcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3DA606A682;
	Mon, 28 Dec 2026 07:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmYXbfcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360B21F000DA;
	Mon, 28 Dec 2026 07:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444112;
	bh=2pfwd77Z39ZW8VGXW5xi4esNEd7K+TJmf7JJgbo4o2Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EmYXbfcze/L8DXjbwfniRaQt9HkIF0mzfsY8fvg4sZG/TbQv0WgX2RpvxJiTg4Kql
	 aQ6vAzqnsEZd7FKEt/VUJbJL1peDeUckwlas5Rs1Dly53mLBXQR5GyDeDNtgknVWcO
	 ZBcBXermreHhHM1xQV5mGN46cPwFE8Ch1wq92J5DyBbV/FDa2UrVKcgCZ9ruOfm9aI
	 ZJKY/Hb53gwMKUW3Axw54HHc40trYyOMFOvAnIbL8GsL7svb9muaLFvQP6pywXHcrG
	 wBei3TnS+bf9hwcqFj14SDVHlvj/hmdHQpuiPTlbIJaSX0u7IWI4bUpOEWUtRP2qzV
	 mVHerM4bQmxVQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] dt-bindings: display: panel: samsung,atna33xc20:
 Document ATNA60KJ02
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rahul Pon <theflyingrahul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227125433.396-4-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
 <20261227125433.396-4-theflyingrahul@gmail.com>
Date: Mon, 28 Dec 2026 08:48:27 +0100
Message-Id: <179844410778.57310.12354936599817586393.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-27 18:24 +0530, Rahul Pon wrote:
> The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
> panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
> panels in this binding, it uses the ATNA33XC20 power sequencing.
> 
> Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
