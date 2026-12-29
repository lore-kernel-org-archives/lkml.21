Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511995;
	b=vFDX7OXG+nP+1omANho8tIZq8iHrGR1wG4iYmrxSgUszEeXKsR8N8SqJQGbrUpY86MVg
	 oxFNtn4UDfafZz1SO4JoZNFtp6hNtM91/H+86Vb6Ob4X+PJAvpSNVBoupwZD2SzXxojVz
	 KFtfKy8BMjjRd2ym9kKJo01q0Z4BMBROCqdvhVlZQdwhd6+G8KrMsv9pdxPXZddYoO1fn
	 TZNTg4Dt/AonAz+5SikDpPNn5HWBkk0PSfdDjdVr2VUhxym2slXGZ8gdzMZk5Pp+HN0mT
	 CaZO4QqojcQknQlA5bxISlW0/5OvI4WAnEkyTSl+9ylekos2KFsALOV/WBMa0ra/N+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511995;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=BiaBPrjlVR/sibulIQAJPy4T+3/qgGl8gooRHyeUF2Y=;
	b=RTP36AwG5sJT7GkOK5vOnv4jXmChPjxcLWEJ5ZRdvVgb3cPfcDBAhwH2u5N4vNmBAtWx
	 KiDiBZNyAhOvz8GsV1cQDoBNZ8xSU4o1F4a/24Yj6LAHWQjSXgZ486bKYK+j/Hmu07Ikg
	 n1kzh+aetTV6jrTY8X3rMFb317+gcthl3uvMAyNFkdG3tSL09gPGWrMevfyDhnQqskaqP
	 me6a/hfFxtNoUtzhqMO1ZyM3N+3uAHj27cyNnTUcSRkunYCjlJGSESK4xccjgDYXYrvUE
	 UY6351A78SMx9MolFsZwKw8Cc2JLCIs7ND98rD6rj+9iGR6FWWyLHNBf2HD35IR1TEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BF3606A31F;
	Tue, 29 Dec 2026 02:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 18:39:34 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Tue, 29 Dec 2026 02:39:21 +0000
Message-ID: <20261229023921.3722146-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179846259035.103090.4654263661909754400.b4-reply@b4>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com> <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com> <179846259035.103090.4654263661909754400.b4-reply@b4>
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Hello Krzysztof,

Thanks for the review. I have addressed all of the comments in v3:

- dropped the $nodename property from the CVBS DAC binding
- removed the parent syscon compatible snippets from the description
- removed the generic fallback compatible; only SoC-specific compatibles
  are used now (DTS files updated accordingly)
- reduced the binding examples to one
- added the video-dac child node to the amlogic,meson-gx-hhi-sysctrl example

I also ran dt_binding_check and CHECK_DTBS=y on the affected DTBs this time;
sorry for not having done that before sending v2.

Best regards,
Cheng Li
