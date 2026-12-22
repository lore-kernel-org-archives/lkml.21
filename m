Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921896;
	b=OElNus4oqm3o9yf1SVH7pc7TDa60EKy2Z7AHYi5GhvVTpDciMHak/GOmkI2P0PfVESk4
	 z6MGNbnT1+52DyJ+qGeK68G/yU7jEAVVXadZ82rxEKH0qSgKIygePHt1sAlOxcicVKcZ9
	 SKuY09pnE4nWMheyqHr4t3mpnVRgdFJqs6crGTYY8JUQJtgFYtiz7HmlUgnu6DbqF7fsK
	 TOhQG6M+xcbAb3GWMxcA/fHVD7OoCquRpCW0gsgYMFvL8nCFZwkB864JQs+9l5fOmZOLk
	 OoLkHWgSWswK/g9ufpSq4AaTbtpIJbJxpPsWhC23j8HR+7lARvyjnAjLZDODShy1epw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921896;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=/iApS6Eti3sslk6Q2fagleXYoANJgs1RSemfwILF0zk=;
	b=fie458YPNsffXPEOjVA/j1bVq/5J5jpMV/4qOt2MrSP8VvK5dPM+6DFEsNAhA0zqsYZB
	 p9mzj1gXU6lhU6DcZMYxGhjn6WZ9iYJ+24VjuyvvMHqMCFCQlIzP620nxs/HNs1eVROpS
	 NvY9HeQqHaU9+V0divbk64XAuU0h/opWJE8vH3hr7zodAdx8COzq6nYMLV/MqOTWreeAm
	 vmjDd5P6vwWjKA9A50h3cZ1JDBITZvJeLathE477+ajdIgJiPPq6kVqjhwdexM3C34JVe
	 zjq03OsdHy9lZe+y/LYIuN0Ctjog4U7tuZkQtlSwklBx4PP6cYVrF576vlxtgdnVOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DD6606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DD6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.63])
	by APP-03 (Coremail) with SMTP id rQCowADncFxbHCpr2b2iAA--.9813S2;
	Tue, 22 Dec 2026 14:44:43 +0800 (CST)
Message-ID: <0caafd63511ec63af855d701a988a3dce6836ecf.camel@iscas.ac.cn>
Subject: Re: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Michail Tatas <michail.tatas@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang	
 <jesszhan0024@gmail.com>, Douglas Anderson <dianders@chromium.org>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 14:44:43 +0800
In-Reply-To: <aynCqixMmSfBTFm7@michalis-linux>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
	 <20261221140439.916486-3-michail.tatas@gmail.com>
	 <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>
	 <aynCqixMmSfBTFm7@michalis-linux>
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
X-CM-TRANSID:rQCowADncFxbHCpr2b2iAA--.9813S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYq7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j
	6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvE
	ncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I
	8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIE
	c7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_Jw0_GF
	yl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU7GYLDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-22=E4=BA=8C=E7=9A=84 02:22 +0200=EF=BC=8CMichail Tatas=E5=
=86=99=E9=81=93=EF=BC=9A
> > > +	mipi_dsi_msleep(&dsi_ctx, 50);
> > > +	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_I=
NIT_CMD_LEN);
> >=20
> > Maybe this could be also converted to mipi_dsi_dcs_set_tear_on_multi .
> >=20
> > Thanks,
> > Icenowy
>=20
> Hi Icenowy,
>=20
> This is changed to mipi_dsi_dcs_set_tear_on_multi() in patch 3 of the
> series. I put it there because it is tied to dropping timed_cmds. If
> you prefer it in this patch, I can move it and send a v2.

Ah I didn't catch this.

Thanks,
Icenowy

>=20
> Best regards,
> Michail=20

