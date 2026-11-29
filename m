Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795935639;
	b=4nFCOLmYK9E6YNDZfB+k19ZFA6vkt7aIp41slk6OurdQqmiADugVLJebIuWrOjhwFj32
	 Kr0lKYnC2AxTkqHnmnLVYXYU/cNLjiUdO5xOyM2I6Eiy9vwBEShRqV4+dfAQ3eJL8Q8W+
	 10tuIHWl+avkU7rwQVmFtoMEJCEyYRQzapETsB1TuLUe8buXkKLHpMupMmDyuXjLXqs1c
	 vH36fm4MHeaImFD2EbIbP0ulPyIvcTSuPaqw07rVF8UGdetGwdkCTBftf06EqBO2HA8ur
	 5St6D5oQMNN8D9Vn4Z4WmQTeHuQOiGs2xkPgHDfKPwo+adBR1LLBOQPUvshCF6FFVQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935639;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=OOt9W4GGxXkrt89NJQmcsxVymIQ+eEhMtt5abJe1K/A=;
	b=5Q1ius1PwPlaxz4bVHS/HwzI3feehu8aXVTsmx8GvmcacMoSLU8BEcQdfJbNxFNFH8TH
	 jQzWJL7OirMKqeudFgi3do+FgNpiAKMruGNkWRFIgEg4WMkeHTae6iCv8Txkr+9U1ISiU
	 oaWg8L+ZSreQVr2mCqOwiqQUxmBZaSLsb6KzYv+N3Nkx1rSNHAwNeG5X13tBmhMJLICrh
	 Hvgu/Zw8Zq+DT4iPxahBTPZJWgaWWZ+6HyCjqiqx5rzw+upclsVHUspBY2psc8pUCITf5
	 Zxlxdrq55y4y6DrfPvzvi9J0ToNmeqWaB+FRSSD0lXq/CX20RtGbTBVe7qoKZ+W5pzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B4606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108B4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-03 (Coremail) with SMTP id rQCowADX5ZZzzQtrCDkJAg--.28148S2;
	Sun, 29 Nov 2026 15:00:05 +0800 (CST)
Message-ID: <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>, Sandy Huang
 <hjc@rock-chips.com>, Heiko =?ISO-8859-1?Q?St=FCbner?=	 <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying	 <victor.liu@nxp.com>, Chaoyi
 Chen <chaoyi.chen@rock-chips.com>, 	dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 15:00:03 +0800
In-Reply-To: <20261128162913.2534854-1-romain.tisserand@gmail.com>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
	 <20261127095556.1794628-1-romain.tisserand@gmail.com>
	 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
	 <20261128162913.2534854-1-romain.tisserand@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowADX5ZZzzQtrCDkJAg--.28148S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFy5Ar18ZryUtFWDCrWrGrg_yoWkurb_X3
	W5Z3Wqy348WanrJFs7tF4rZrWfWFWUWF1xZw1rGr18u3s3KFs8XFy8Ja4xZryfArWfCFWS
	9rs0qrs2k3sFqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7
	MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnU
	UI43ZEXa7IUYsSdPUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-11-28=E5=85=AD=E7=9A=84 17:29 +0100=EF=BC=8CRomain TISSERAND=
=E5=86=99=E9=81=93=EF=BC=9A
> Hi Icenowy,
>=20
> > I have to copy the ugly extra lane bandwidth logic from the rockchip
> > glue to make my panel work.
>=20
> Then the callback should help you too: with it, the TH1520 glue can
> return its own lbcc from its lane rate instead of the core guessing it
> from the pixel clock. If you try it on the Lichee Console 4A, a
> Tested-by or a comment on whether the hook fits your glue would be very
> welcome.
>=20
> On the GPD XD panel burst mode is not an option: the ILI9881C on it
> gives a black screen in burst mode, it has to run non-burst with sync
> pulses, which is where the lbcc mismatch shows up.

It's strange...

Let me check ILI9881C datasheet for any possible configuration flags.

>=20
> > BTW is it worth to get a GPD XD for $50-?
>=20
> For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
> DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,

Ah ESP8089...

~A little trauma~

Thanks,
Icenowy

> touch, accelerometer, LEDs and suspend work on a mainline-based kernel
> (6.18 + a few patches); headphones and HDMI are still open. Boot is
> from SD with the vendor RK loader.
>=20
> Thanks,
> Romain

