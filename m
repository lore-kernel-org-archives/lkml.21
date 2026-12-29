Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.21.61.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566626;
	b=Uwaf8kyPAPrSlGyPEt28oAats18w6NQow8XH25lZVK2AbXYWUdNWvUJuDKpedcHzOeUz
	 GFPsYXCdYtnnG1e5u8c+wPU5kEZyu8fI5AhJv77PCNdTLPBNQsXmZYonHc7Y95ogEfpet
	 eQxfiBDOofjHFKyoLXAS6Fz+PpIEWR34Su2haGlxjy7KCB1lsOKmbKqY08GbeUx+AjZCr
	 JL0zuooI42XMJHNajG0tpnYGhaap7Ty79bZlCkfo4KCkCiHMLNqdJvnHloWERKGb47Zr6
	 7KA7kolAdQoHkIku/V2hwXckbBBjgny/mwYaeIBnkKzjF44kElc6CI4jygwiICaBnPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566626;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ywZPLaLFeU7LikgaZ6FsE8Q0zoxv0nIw/bBsuz1z2eQ=;
	b=1+xXw3FVPOPoSlyDuU37UF1wC2H/aAxr7jFJzkvHYIvuswFTIwun6nkxgX5bEzYBzf8m
	 Wl+i6hXZqeG4hfsEgkkA9vpHQz/0c9nfgRg34tZ3vqBvaE3jIXe/Ha1faxLowI9X2k/Tb
	 Djo1EVWYSUZuSQXrSSzG6euVmRI8UKnw5kIlVa5dbGKQNs+hToZUlUwj2YU+kOyicBZ+H
	 NCyNss9W61jtq/Jh3mAAWPhePULlcrXGEW18uc9BCB9WylHh2c0bvaIP6eJS0ERaHlPBj
	 j2XgXpVSvzyIPm4xPLKQu1X+jKA9gwA+5DzCsYtzFktcGbm33ZzA9Cz2dwwFBD/TEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=pass header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=Vj1kjyB+;
	arc=none smtp.remote-ip=65.21.61.41
Received: from courrier.aliel.fr (courrier.aliel.fr [65.21.61.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA10D606A31F;
	Tue, 29 Dec 2026 17:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA10D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=Vj1kjyB+
Message-ID: <4bce4604-f614-4c78-8b36-eaeb04512102@aliel.fr>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aliel.fr;
	s=courrier-s1; t=1798566615;
	bh=tD59vTMrDIOkhdeGPUpwj0EK/fuwm4XxMnnmL9DFztY=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To;
	b=Vj1kjyB+TtKLemO7XR+D8gYgztz/yQtCpF4eFCTovuX7doGiNMQP16/T4Wwhf8qMK
	 +qr8L7j0/NreF2S2vN68sk59fLVzlsP3jya/adzmp6JB6iG2P/XsAFp6QQVRuM8j75
	 9vSsW97tzEetsPwBgTaVviH9pqbOEoXoOrhcue3U=
Date: Tue, 29 Dec 2026 18:50:14 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
 <20261229-jade-curassow-of-development-bb9ae6@quoll>
Content-Language: en-US
In-Reply-To: <20261229-jade-curassow-of-development-bb9ae6@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 09:12, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
>> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
>> found on the GXBB, GXL and G12A SoCs, using the following compatible
>> strings:
>>
>>   - amlogic,meson-gxbb-hdmi-tx-phy
>>   - amlogic,meson-gxl-hdmi-tx-phy
>>   - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Since the binding is no longer specific to the Meson8 family, rename it
>> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.
> 
> Filename must match compatible.
> 

Ok, I will revert to the original name if renaming is discouraged. To
better understand, does the rule for generic names only apply to newly
created files?

According to the bindings guidelines [1] "In case of multiple
compatibles in the binding, use one of the fallbacks or a more generic
name, yet still matching compatible style."


>>
>> Also remove the "clocks" property and drop it from the examples as it is
>> managed by the VPU.
> 
> I don't understand how this is relevant and related. You add new device,
> so old/existing device loses clocks? Really, how?

You're right. Actually the HDMI PHY takes its clock somewhere between
the HDMI PLL dividers OD2 and OD3. As it is not exposed as a standalone
clock in the clock controller bindings yet, I will keep this property
optional in the schema.

[1]
https://docs.kernel.org/devicetree/bindings/writing-bindings.html#typical-cases-and-caveats

-- 
Best regards,
Ronald
