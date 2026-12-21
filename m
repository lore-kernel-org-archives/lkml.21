Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863442;
	b=UPKox3YoHu/Cu8nRNiMAQBr5XaYRhZIzVduKYF9LtS7dnAtHNdf0vsiSNpmvRm3D9Nad
	 YxyUWh8PJ8Kcg3TcMJXX1QsuPgIk13bkrQ8b1SO2yCDfgdyQIUHYSYDNgGNUjsMOCOWng
	 jYZxLH/1MHatzocBydQ7uDOtnH8AY/XKbebduF9mhUPgNXPNdyg/SbpwxF5POuxapfvWY
	 gVPzI5+U7JVc+vfiYgE49eva3CLISEMFWId2GeSrQwhMx0qZsQdzes5YQRYKDFDzMWxQP
	 IaTwhGXkYghWRYy0IhII5oE/8K064kDQbKGJ5ToTcEa9vKIN3pL36CVJmAlNuUA7hQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863442;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=Vw7HnGzbhO/mCTIeCv2Btq2b6xPFdo4O649ChGVME5c=;
	b=aSSJvFXigIq+oSpwa28p5XNZFSrzZdzX4pB9quETq7AZquJeno/i21pnbZUpuuFP5qVo
	 685t47bTT0jThpJs9cDMuIhT5vKbLhzRA9ljeV9wWpfKzH1XO8JCx6u3uDEhMmPQbIXB2
	 OdwV5VIfIIHKkMVk1c2vRf5bDFn/EtVb0ggVx5C3UDMbmr0zGGeHxwO4enqaFALdBiFOe
	 wLEERNc3AMocA2+YvDMcG6ajtCq+AqbTvcH7luB8D5QSnUbHJEANUNPiBCplrZ1ReuaQl
	 1iydynWi1f7yTlI1FAOqd/KML8bcU/ZkSSySa+coDYa7GmlieWPx2SZLu9yODrDLEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CF7606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.63])
	by APP-03 (Coremail) with SMTP id rQCowADHUFwGOClrBT+VAA--.2491S2;
	Mon, 21 Dec 2026 22:30:30 +0800 (CST)
Message-ID: <402638679fc4936743e6ae3b493f0c8907d8850f.camel@iscas.ac.cn>
Subject: Re: [PATCH 3/3] drm/panel: feixin-k101-im2ba02: Inline init sequence
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Michail Tatas <michail.tatas@gmail.com>, Neil Armstrong
	 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>
Cc: Douglas Anderson <dianders@chromium.org>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 22:30:29 +0800
In-Reply-To: <20261221140439.916486-4-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
	 <20261221140439.916486-4-michail.tatas@gmail.com>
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
X-CM-TRANSID:rQCowADHUFwGOClrBT+VAA--.2491S2
X-Coremail-Antispam: 1UD129KBjvAXoWfKryxKr4UCrWxJw18ur4fuFg_yoW8try7Ko
	WfArWUt3WSk34jqw4ftr97J3y7GFWIvrn0k34vyr43Cr4j9FZ5Gr1Sg34jvr1kG34F9ry8
	ury29F4fZa4j9F1kn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY37k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
	1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
	c7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxUqVcEUUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-21=E4=B8=80=E7=9A=84 16:04 +0200=EF=BC=8CMichail Tatas=E5=
=86=99=E9=81=93=EF=BC=9A
> Replace the init command table with an init function. Use
> mipi_dsi_dcs_set_tear_on_multi() for the tear-on command and drop the
> timed_cmds array. While at it, use lower case hex consistently.
>=20
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> ---
>  .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 483 +++++++++---------
>  1 file changed, 234 insertions(+), 249 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/=
gpu/drm/panel/panel-feixin-k101-im2ba02.c
> index 982e1e391e67..5d56567c0a17 100644
> --- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> +++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> @@ -12,7 +12,7 @@
>  #include <drm/drm_modes.h>
>  #include <drm/drm_panel.h>
> =20
> -#define K101_IM2BA02_INIT_CMD_LEN	2
> +#include <video/mipi_display.h>
> =20
>  static const char * const regulator_names[] =3D {
>  	"dvdd",
> @@ -33,279 +33,270 @@ static inline struct k101_im2ba02 *panel_to_k101_im=
2ba02(struct drm_panel *panel
>  	return container_of(panel, struct k101_im2ba02, panel);
>  }
> =20
> -struct k101_im2ba02_init_cmd {
> -	u8 data[K101_IM2BA02_INIT_CMD_LEN];
> -};
> -
> -static const struct k101_im2ba02_init_cmd k101_im2ba02_init_cmds[] =3D {
> +static void k101_im2ba02_init(struct mipi_dsi_multi_context *ctx)
> +{
>  	/* Switch to page 0 */
> -	{ .data =3D { 0xE0, 0x00 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
> =20
>  	/* Seems to be some password */
> -	{ .data =3D { 0xE1, 0x93} },
> -	{ .data =3D { 0xE2, 0x65 } },
> -	{ .data =3D { 0xE3, 0xF8 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe1, 0x93);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe2, 0x65);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe3, 0xf8);
> =20
>  	/* Lane number, 0x02 - 3 lanes, 0x03 - 4 lanes */
> -	{ .data =3D { 0x80, 0x03 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x03);
> =20
>  	/* Sequence control */
> -	{ .data =3D { 0x70, 0x02 } },
> -	{ .data =3D { 0x71, 0x23 } },
> -	{ .data =3D { 0x72, 0x06 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
> =20
>  	/* Switch to page 1 */
> -	{ .data =3D { 0xE0, 0x01 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
> =20
>  	/* Set VCOM */
> -	{ .data =3D { 0x00, 0x00 } },
> -	{ .data =3D { 0x01, 0x66 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x66);
>  	/* Set VCOM_Reverse */
> -	{ .data =3D { 0x03, 0x00 } },
> -	{ .data =3D { 0x04, 0x25 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x25);
> =20
>  	/* Set Gamma Power, VG[MS][PN] */
> -	{ .data =3D { 0x17, 0x00 } },
> -	{ .data =3D { 0x18, 0x6D } },
> -	{ .data =3D { 0x19, 0x00 } },
> -	{ .data =3D { 0x1A, 0x00 } },
> -	{ .data =3D { 0x1B, 0xBF } }, /* VGMN =3D -4.5V */
> -	{ .data =3D { 0x1C, 0x00 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x6d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0xbf); /* VGMN =3D -4.5V */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x00);
> =20
>  	/* Set Gate Power */
> -	{ .data =3D { 0x1F, 0x3E } }, /* VGH_R =3D 15V */
> -	{ .data =3D { 0x20, 0x28 } }, /* VGL_R =3D -11V */
> -	{ .data =3D { 0x21, 0x28 } }, /* VGL_R2 =3D -11V */
> -	{ .data =3D { 0x22, 0x0E } }, /* PA[6:4] =3D 0, PA[0] =3D 0 */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x3e); /* VGH_R =3D 15V */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x28); /* VGL_R =3D -11V */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x28); /* VGL_R2 =3D -11V */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x0e); /* PA[6:4] =3D 0, PA[0] =
=3D 0 */
> =20
>  	/* Set Panel */
> -	{ .data =3D { 0x37, 0x09 } }, /* SS =3D 1, BGR =3D 1 */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x09); /* SS =3D 1, BGR =3D 1 *=
/
> =20
>  	/* Set RGBCYC */
> -	{ .data =3D { 0x38, 0x04 } }, /* JDT =3D 100 column inversion */
> -	{ .data =3D { 0x39, 0x08 } }, /* RGB_N_EQ1 */
> -	{ .data =3D { 0x3A, 0x12 } }, /* RGB_N_EQ2 */
> -	{ .data =3D { 0x3C, 0x78 } }, /* set EQ3 for TE_H */
> -	{ .data =3D { 0x3D, 0xFF } }, /* set CHGEN_ON */
> -	{ .data =3D { 0x3E, 0xFF } }, /* set CHGEN_OFF */
> -	{ .data =3D { 0x3F, 0x7F } }, /* set CHGEN_OFF2 */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x04); /* JDT =3D 100 column in=
version */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x08); /* RGB_N_EQ1 */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x12); /* RGB_N_EQ2 */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x78); /* set EQ3 for TE_H */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0xff); /* set CHGEN_ON */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0xff); /* set CHGEN_OFF */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x7f); /* set CHGEN_OFF2 */
> =20
>  	/* Set TCON parameter */
> -	{ .data =3D { 0x40, 0x06 } }, /* RSO =3D 800 points */
> -	{ .data =3D { 0x41, 0xA0 } }, /* LN =3D 1280 lines */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x06); /* RSO =3D 800 points */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0xa0); /* LN =3D 1280 lines */
> =20
>  	/* Set power voltage */
> -	{ .data =3D { 0x55, 0x0F } }, /* DCDCM */
> -	{ .data =3D { 0x56, 0x01 } },
> -	{ .data =3D { 0x57, 0x69 } },
> -	{ .data =3D { 0x58, 0x0A } },
> -	{ .data =3D { 0x59, 0x0A } },
> -	{ .data =3D { 0x5A, 0x45 } },
> -	{ .data =3D { 0x5B, 0x15 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x0f); /* DCDCM */
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x69);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x0a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x0a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x15);
> =20
>  	/* Set gamma */
> -	{ .data =3D { 0x5D, 0x7C } },
> -	{ .data =3D { 0x5E, 0x65 } },
> -	{ .data =3D { 0x5F, 0x55 } },
> -	{ .data =3D { 0x60, 0x49 } },
> -	{ .data =3D { 0x61, 0x44 } },
> -	{ .data =3D { 0x62, 0x35 } },
> -	{ .data =3D { 0x63, 0x3A } },
> -	{ .data =3D { 0x64, 0x23 } },
> -	{ .data =3D { 0x65, 0x3D } },
> -	{ .data =3D { 0x66, 0x3C } },
> -	{ .data =3D { 0x67, 0x3D } },
> -	{ .data =3D { 0x68, 0x5D } },
> -	{ .data =3D { 0x69, 0x4D } },
> -	{ .data =3D { 0x6A, 0x56 } },
> -	{ .data =3D { 0x6B, 0x48 } },
> -	{ .data =3D { 0x6C, 0x45 } },
> -	{ .data =3D { 0x6D, 0x38 } },
> -	{ .data =3D { 0x6E, 0x25 } },
> -	{ .data =3D { 0x6F, 0x00 } },
> -	{ .data =3D { 0x70, 0x7C } },
> -	{ .data =3D { 0x71, 0x65 } },
> -	{ .data =3D { 0x72, 0x55 } },
> -	{ .data =3D { 0x73, 0x49 } },
> -	{ .data =3D { 0x74, 0x44 } },
> -	{ .data =3D { 0x75, 0x35 } },
> -	{ .data =3D { 0x76, 0x3A } },
> -	{ .data =3D { 0x77, 0x23 } },
> -	{ .data =3D { 0x78, 0x3D } },
> -	{ .data =3D { 0x79, 0x3C } },
> -	{ .data =3D { 0x7A, 0x3D } },
> -	{ .data =3D { 0x7B, 0x5D } },
> -	{ .data =3D { 0x7C, 0x4D } },
> -	{ .data =3D { 0x7D, 0x56 } },
> -	{ .data =3D { 0x7E, 0x48 } },
> -	{ .data =3D { 0x7F, 0x45 } },
> -	{ .data =3D { 0x80, 0x38 } },
> -	{ .data =3D { 0x81, 0x25 } },
> -	{ .data =3D { 0x82, 0x00 } },
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x7c);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x65);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x55);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x35);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x3a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x3d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x3c);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x3d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x5d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x4d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x56);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x38);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x25);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x7c);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x65);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x55);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x35);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x3a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x3d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x3c);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x3d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x5d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x4d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x56);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7f, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x38);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x81, 0x25);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x82, 0x00);
> =20
>  	/* Switch to page 2, for GIP */
> -	{ .data =3D { 0xE0, 0x02 } },
> -
> -	{ .data =3D { 0x00, 0x1E } },
> -	{ .data =3D { 0x01, 0x1E } },
> -	{ .data =3D { 0x02, 0x41 } },
> -	{ .data =3D { 0x03, 0x41 } },
> -	{ .data =3D { 0x04, 0x43 } },
> -	{ .data =3D { 0x05, 0x43 } },
> -	{ .data =3D { 0x06, 0x1F } },
> -	{ .data =3D { 0x07, 0x1F } },
> -	{ .data =3D { 0x08, 0x1F } },
> -	{ .data =3D { 0x09, 0x1F } },
> -	{ .data =3D { 0x0A, 0x1E } },
> -	{ .data =3D { 0x0B, 0x1E } },
> -	{ .data =3D { 0x0C, 0x1F } },
> -	{ .data =3D { 0x0D, 0x47 } },
> -	{ .data =3D { 0x0E, 0x47 } },
> -	{ .data =3D { 0x0F, 0x45 } },
> -	{ .data =3D { 0x10, 0x45 } },
> -	{ .data =3D { 0x11, 0x4B } },
> -	{ .data =3D { 0x12, 0x4B } },
> -	{ .data =3D { 0x13, 0x49 } },
> -	{ .data =3D { 0x14, 0x49 } },
> -	{ .data =3D { 0x15, 0x1F } },
> -
> -	{ .data =3D { 0x16, 0x1E } },
> -	{ .data =3D { 0x17, 0x1E } },
> -	{ .data =3D { 0x18, 0x40 } },
> -	{ .data =3D { 0x19, 0x40 } },
> -	{ .data =3D { 0x1A, 0x42 } },
> -	{ .data =3D { 0x1B, 0x42 } },
> -	{ .data =3D { 0x1C, 0x1F } },
> -	{ .data =3D { 0x1D, 0x1F } },
> -	{ .data =3D { 0x1E, 0x1F } },
> -	{ .data =3D { 0x1F, 0x1f } },
> -	{ .data =3D { 0x20, 0x1E } },
> -	{ .data =3D { 0x21, 0x1E } },
> -	{ .data =3D { 0x22, 0x1f } },
> -	{ .data =3D { 0x23, 0x46 } },
> -	{ .data =3D { 0x24, 0x46 } },
> -	{ .data =3D { 0x25, 0x44 } },
> -	{ .data =3D { 0x26, 0x44 } },
> -	{ .data =3D { 0x27, 0x4A } },
> -	{ .data =3D { 0x28, 0x4A } },
> -	{ .data =3D { 0x29, 0x48 } },
> -	{ .data =3D { 0x2A, 0x48 } },
> -	{ .data =3D { 0x2B, 0x1f } },
> -
> -	{ .data =3D { 0x2C, 0x1F } },
> -	{ .data =3D { 0x2D, 0x1F } },
> -	{ .data =3D { 0x2E, 0x42 } },
> -	{ .data =3D { 0x2F, 0x42 } },
> -	{ .data =3D { 0x30, 0x40 } },
> -	{ .data =3D { 0x31, 0x40 } },
> -	{ .data =3D { 0x32, 0x1E } },
> -	{ .data =3D { 0x33, 0x1E } },
> -	{ .data =3D { 0x34, 0x1F } },
> -	{ .data =3D { 0x35, 0x1F } },
> -	{ .data =3D { 0x36, 0x1E } },
> -	{ .data =3D { 0x37, 0x1E } },
> -	{ .data =3D { 0x38, 0x1F } },
> -	{ .data =3D { 0x39, 0x48 } },
> -	{ .data =3D { 0x3A, 0x48 } },
> -	{ .data =3D { 0x3B, 0x4A } },
> -	{ .data =3D { 0x3C, 0x4A } },
> -	{ .data =3D { 0x3D, 0x44 } },
> -	{ .data =3D { 0x3E, 0x44 } },
> -	{ .data =3D { 0x3F, 0x46 } },
> -	{ .data =3D { 0x40, 0x46 } },
> -	{ .data =3D { 0x41, 0x1F } },
> -
> -	{ .data =3D { 0x42, 0x1F } },
> -	{ .data =3D { 0x43, 0x1F } },
> -	{ .data =3D { 0x44, 0x43 } },
> -	{ .data =3D { 0x45, 0x43 } },
> -	{ .data =3D { 0x46, 0x41 } },
> -	{ .data =3D { 0x47, 0x41 } },
> -	{ .data =3D { 0x48, 0x1E } },
> -	{ .data =3D { 0x49, 0x1E } },
> -	{ .data =3D { 0x4A, 0x1E } },
> -	{ .data =3D { 0x4B, 0x1F } },
> -	{ .data =3D { 0x4C, 0x1E } },
> -	{ .data =3D { 0x4D, 0x1E } },
> -	{ .data =3D { 0x4E, 0x1F } },
> -	{ .data =3D { 0x4F, 0x49 } },
> -	{ .data =3D { 0x50, 0x49 } },
> -	{ .data =3D { 0x51, 0x4B } },
> -	{ .data =3D { 0x52, 0x4B } },
> -	{ .data =3D { 0x53, 0x45 } },
> -	{ .data =3D { 0x54, 0x45 } },
> -	{ .data =3D { 0x55, 0x47 } },
> -	{ .data =3D { 0x56, 0x47 } },
> -	{ .data =3D { 0x57, 0x1F } },
> -
> -	{ .data =3D { 0x58, 0x10 } },
> -	{ .data =3D { 0x59, 0x00 } },
> -	{ .data =3D { 0x5A, 0x00 } },
> -	{ .data =3D { 0x5B, 0x30 } },
> -	{ .data =3D { 0x5C, 0x02 } },
> -	{ .data =3D { 0x5D, 0x40 } },
> -	{ .data =3D { 0x5E, 0x01 } },
> -	{ .data =3D { 0x5F, 0x02 } },
> -	{ .data =3D { 0x60, 0x30 } },
> -	{ .data =3D { 0x61, 0x01 } },
> -	{ .data =3D { 0x62, 0x02 } },
> -	{ .data =3D { 0x63, 0x6A } },
> -	{ .data =3D { 0x64, 0x6A } },
> -	{ .data =3D { 0x65, 0x05 } },
> -	{ .data =3D { 0x66, 0x12 } },
> -	{ .data =3D { 0x67, 0x74 } },
> -	{ .data =3D { 0x68, 0x04 } },
> -	{ .data =3D { 0x69, 0x6A } },
> -	{ .data =3D { 0x6A, 0x6A } },
> -	{ .data =3D { 0x6B, 0x08 } },
> -
> -	{ .data =3D { 0x6C, 0x00 } },
> -	{ .data =3D { 0x6D, 0x04 } },
> -	{ .data =3D { 0x6E, 0x04 } },
> -	{ .data =3D { 0x6F, 0x88 } },
> -	{ .data =3D { 0x70, 0x00 } },
> -	{ .data =3D { 0x71, 0x00 } },
> -	{ .data =3D { 0x72, 0x06 } },
> -	{ .data =3D { 0x73, 0x7B } },
> -	{ .data =3D { 0x74, 0x00 } },
> -	{ .data =3D { 0x75, 0x07 } },
> -	{ .data =3D { 0x76, 0x00 } },
> -	{ .data =3D { 0x77, 0x5D } },
> -	{ .data =3D { 0x78, 0x17 } },
> -	{ .data =3D { 0x79, 0x1F } },
> -	{ .data =3D { 0x7A, 0x00 } },
> -	{ .data =3D { 0x7B, 0x00 } },
> -	{ .data =3D { 0x7C, 0x00 } },
> -	{ .data =3D { 0x7D, 0x03 } },
> -	{ .data =3D { 0x7E, 0x7B } },
> -
> -	{ .data =3D { 0xE0, 0x04 } },
> -	{ .data =3D { 0x2B, 0x2B } },
> -	{ .data =3D { 0x2E, 0x44 } },
> -
> -	{ .data =3D { 0xE0, 0x01 } },
> -	{ .data =3D { 0x0E, 0x01 } },
> -
> -	{ .data =3D { 0xE0, 0x03 } },
> -	{ .data =3D { 0x98, 0x2F } },
> -
> -	{ .data =3D { 0xE0, 0x00 } },
> -	{ .data =3D { 0xE6, 0x02 } },
> -	{ .data =3D { 0xE7, 0x02 } },
> -
> -	{ .data =3D { 0x11, 0x00 } },
> -};
> -
> -static const struct k101_im2ba02_init_cmd timed_cmds[] =3D {
> -	{ .data =3D { 0x29, 0x00 } },
> -	{ .data =3D { 0x35, 0x00 } },
> -};
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x02);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x02, 0x41);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x41);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x43);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x05, 0x43);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x06, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x07, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x08, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x09, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0a, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0b, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0c, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0d, 0x47);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x47);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0f, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x10, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x11, 0x4b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x12, 0x4b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x13, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x14, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x15, 0x1f);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x16, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x40);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x40);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x42);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0x42);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1d, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1e, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x23, 0x46);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x24, 0x46);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x25, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x26, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x27, 0x4a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x28, 0x4a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x29, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2a, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x1f);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2c, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2d, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x42);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2f, 0x42);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x30, 0x40);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x31, 0x40);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x32, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x33, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x34, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x35, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x36, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x48);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3b, 0x4a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x4a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0x44);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x46);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x46);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0x1f);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x42, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x43, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x44, 0x43);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x45, 0x43);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x46, 0x41);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x47, 0x41);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x48, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x49, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4a, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4b, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4c, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4d, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4e, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x4f, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x50, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x51, 0x4b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x52, 0x4b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x53, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x54, 0x45);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x47);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x47);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x1f);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x30);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5c, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x40);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x30);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x6a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x6a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x05);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x12);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x74);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x6a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x6a);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x08);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x88);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x7b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x5d);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x17);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x7b);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x2b);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x44);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x01);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0x98, 0x2f);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe6, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(ctx, 0xe7, 0x02);
> +
> +	mipi_dsi_dcs_write_seq_multi(ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);

Maybe it's worthful to also convert this to a dedicated function call with
standardized command.

Thanks,
Icenowy

> +}
> =20
>  static int k101_im2ba02_prepare(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
>  	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> -	unsigned int i;
>  	int ret;
> =20
>  	ret =3D regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies)=
;
> @@ -323,12 +314,7 @@ static int k101_im2ba02_prepare(struct drm_panel *pa=
nel)
>  	gpiod_set_value(ctx->reset, 1);
>  	msleep(200);
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
> -		const struct k101_im2ba02_init_cmd *cmd =3D &k101_im2ba02_init_cmds[i]=
;
> -
> -		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT=
_CMD_LEN);
> -	}
> -
> +	k101_im2ba02_init(&dsi_ctx);
>  	if (dsi_ctx.accum_err)
>  		goto powerdown;
> =20
> @@ -345,13 +331,12 @@ static int k101_im2ba02_prepare(struct drm_panel *p=
anel)
>  static int k101_im2ba02_enable(struct drm_panel *panel)
>  {
>  	struct k101_im2ba02 *ctx =3D panel_to_k101_im2ba02(panel);
> -	const struct k101_im2ba02_init_cmd *cmd =3D &timed_cmds[1];
>  	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> =20
>  	mipi_dsi_msleep(&dsi_ctx, 150);
>  	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
>  	mipi_dsi_msleep(&dsi_ctx, 50);
> -	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_=
CMD_LEN);
> +	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK)=
;
> =20
>  	return dsi_ctx.accum_err;
>  }

