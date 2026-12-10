Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901361;
	b=P966e/yaRE9mCPtxImbd48mJSsrNJmcmixIhGMPa69txdazJmeYUHXf862TOfyEEGwfl
	 FWpPSW6S2jAs/ZxIK+wbtVKOY++Q/XqTQDdB1AnjtGTnLCFnIEQ6y2CxeTG8uDJX+RwHM
	 xRlyWQ3zOW7Mp7hy8Y/aqh6p5Bv097EEbeYYo4dOJg7SGnhI0+82xMR2IgvqVKh4KWD0N
	 +FD1scJSyQwYHyWP3HRKOXkO7OQa5VZZx9ZkYIKLXa/mtq3WeSYtDp3J4aMw/mnJjxpln
	 XFIIkGxdhSMvrRfRB7Y6zERXJcWkdVzGicGexM72tNb/R0tYUxLV483hxLKAH5MDC6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
	b=T4pBnIfH+r3iN+7DzROWHR6B60O1XFh5Kt7Eno4Wb69Ac6YLVAWpQPPu/DzEUegilt5F
	 4TW24KZ8l4g/1CSjrj/4PkeFM3CyEc0hPOxkTfMey2GM1RUwjrEm78DZrOSRRBduRKLNv
	 XwJmAkwtN2GHBYb2Bd0t8l91Qx4J7VsQCADpOzZKgfLFjRk98wiYyTRNKjSzsAMp3UGTR
	 Yn6PYrU832yyunefEDWlU96DFND9LZd7xQrAYCJOh0AWlSdeC2bxviw33v/s69yXcj6vu
	 N+D9KvAbck2SvqDe5L7zEJI0rjlBk7jmWp53g/MlpYizm05TXM7ZFkD3sFOVs3WLOgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B64606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso947782eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=W9pgafwkH2znThGyegGEqa1MV0X9OZEl4o+wAIKMjEJbHfv4Iew8/PYqlZVl2vWsQ+
         S8jQ2htsLMQA0wJECimV/T6t6WdFMHPRRS6Xf7PcwBj9+OruzNE6s6brYdmfAHSqVQRM
         5MP5war7CVFbpED8nJSLiEkiH1seGmCaNKfwvqLh3cHTV6DKqV3P6nNM5kcW3yxQDBX/
         V4hk9ax4cdRTYuzfPWMkhBVDlFRi1/t4QG4qPeVlddrSSa9HCyH5wZ/g5JsZdyOGX+QW
         2n3Fpl5U1nGmx4LKDXKXSCyYUiAttKjkFbxICm+f927zq6vmGchkxDvdv9m9ljm0t0qC
         qinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=k2uj//qfnmWTx1iFlekhOprkrN0bWiGcXONJ/q1pGy42sPR5Avl1OkT5KmFZM3aV8k
         hLyi42+tQyNthBuUtYmu0/YjwW4Fzrj0cvP2rxPfpDiWJlGszA2I78F+4gjxuOg1IUbI
         bVCQ5f/K3muLMKzqBDbna5SrE8UezM/9Ou9MOhjh2t3e/ir1fjxfI8ox/78F3WYed0/E
         wQXM1XYASE9zK0O8Hlke21OLAwEvNAvn4qZC9owjslWs8hIhHqZHLkeWlGfrDHPv4sNi
         gfa+UpYlBmVaik73VFyaO4+fEluA5QoVXkQ/LCq21QyKwiLCxc0kwai8wgl2T/FqJ6UZ
         VkrA==
X-Forwarded-Encrypted: i=1; AL+hErH17OyUsOPU3H0sxwEhw+AK2oV0QfgmLdGbJXKtoGqRFc1/Wv9DBlYBzE9VwySlO5LV7RnemvuI66iJjOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa1xClrLtt3St0KG26FjZQWel/eMj2ISK287sYJ5kDNG+CjNXl
	rvGo1Ug4+Pdb6J9SL7YBXUHjnfX8Z8vEIyZIHJ1O+DD3j1Ju8GWVVoMO
X-Gm-Gg: AZFdTZdVPgG/FepcOrNU4G8xYPSbRzs0bJgYlDN/+2A0OFHKEofyAjNkgvcKQ89tjv4
	m3G8IIaWv3+tltYwM6lJLi+VvWo8GaT+k40bo2XIYVfOyS+UAoyWXARnLkuACEXfOPnIu1xPPS+
	cUWv+p52+rAKnEHmMBJZ82cK/7fiErmRusrjGi49OfgtI3JlMpAFUmtV/FMXwJYmqQwcXm7DYVV
	vBgnx0YlsL2+boA7EvL140o9OiO6YMcuWAKaA5060arbJhDOC92RUCDfGXBxu1ZVAkCro/z6KV1
	H6wtTqZlE6yJiRMlKDSq34FGmtU3DLCMOLjQmgENEg+NoT8W+L/jqHkalDOFlHt66PjcJgxVSw9
	eUOwLsi9x5JjkHII2cGX4C9mUO85JO6yH2Kg2AQedI6etMuSHX0VzlNmFMQueINt8U3cXTOGB7V
	UirarAw1ihgsvyul8EOCfoL4fpZ6r5g9Ls87wQiplqMFtdAEdFK/pirCtZgDFPVhBn7cvqjr51L
	9rkVHoMq1DrHzyH1znBh9UvQbDSMr6rpP9hNb3Ea2/zF87eDh0esZbNodTtK7L5caVjDdL4SQ/r
	lRLRlwlcFaBbPv2Yb5FG+GMX+NSG8f6tFmO4iK8V3q72924PzX4BuZnrzYsZabV6mN5rOSFYjb2
	GVIBDgk4BQJCwqWXxlMhnjoosiTTz0LLTjk21F6C9Y+oQTnf+
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius
