Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863014;
	b=TCgblC9qrjuaXtKXMuvu8nE3P/xLXVi6xzv4WqvkM0H8er5t+ROoRS4PPWK6SaW1BWZf
	 t+ix5a63ilb/mtwnETkYVayZMyNDUf862EfSf13RYumLhwEHrqF2clZvT/mURr5VLt08T
	 tiJTWToL8xDMeOYclqltpu4fEyCfQdqi0uJFpoSoXaEIholT8rsyb4U6AOwttdLMxvDKT
	 6rZM6z/JzsBTXakdwJbKbDFWYFHT0ykKZniWT27s6W3teWFDbnCTdFjN9JU9UEhAApqvz
	 Y/wRjdABNRaYUBW76Ws2z49dIboEhy71YwetcPGS/gniyzwH3dzMD1oH8TxbPTXpejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863014;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=ua4WjwJl3PghXt3HwbFDIMGbbjMtWnKqcKa7O4Jv+ag=;
	b=HFV5djVujgDRLf9vtsODAFM26iCqWpNJfJm3H/3cYSE2qPSKKOr1aoheSmz/AFsA0jGa
	 Sn7kSoS5TMuy3+0AIK3jYHBbMjS6nGnpcRdSB0/XKa4RiNeun5qeMiC/O+iRKqRd1H+xt
	 3JVNlk+aBzy555Ca7mIHc5E0wFKqg7nDWy4IN4aCT2Cyz5t15duuqpf2pOuEfp8v2xHKG
	 sTvmXt2cq9vfmI4yzDEpXsZok1vVofEZ7tv6oLNkWSGVeR3Hah82bWLb68S60b8rUaaRa
	 BQ2C7LziwWZ1vaE6Yv1HQo1klbyEfMjSoqV158bnke9gGQhD/8KaKzgsXmHt/PjDnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E0D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E0D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.63])
	by APP-03 (Coremail) with SMTP id rQCowABHmGNZNilrzyCVAA--.16919S2;
	Mon, 21 Dec 2026 22:23:21 +0800 (CST)
Message-ID: <5f528d7ca4d738de38980eab5d848ea6797d9278.camel@iscas.ac.cn>
Subject: Re: [PATCH 1/3] drm/panel: feixin-k101-im2ba02: Return init error
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Michail Tatas <michail.tatas@gmail.com>, Neil Armstrong
	 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>
Cc: Douglas Anderson <dianders@chromium.org>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 22:23:20 +0800
In-Reply-To: <20261221140439.916486-2-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
	 <20261221140439.916486-2-michail.tatas@gmail.com>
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
X-CM-TRANSID:rQCowABHmGNZNilrzyCVAA--.16919S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ur17uF13trWDZrW8tryUtrb_yoW8Jw1xpr
	WxGryjyFy5Za4IkF4qkFnrJr1xuws7tFyxKFykG34DZFsxAFsF934UGr9xXFyxGrykJ3W2
	qanrtF13ua4IvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07jeoGQUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-21=E4=B8=80=E7=9A=84 16:04 +0200=EF=BC=8CMichail Tatas=E5=
=86=99=E9=81=93=EF=BC=9A
> If sending the init sequence fails, prepare powers the panel off but
> returns the result of regulator_bulk_disable(), which is normally 0, so
> the failure is reported as success. Return the DSI error instead.
>=20
> Fixes: fac47b1ebeda ("drm/panel: Add Feixin K101 IM2BA02 panel")
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>

LGTM.

Reviewed-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>

> ---
>  drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/=
gpu/drm/panel/panel-feixin-k101-im2ba02.c
> index c58d8fe0c384..ff92cecf65ed 100644
> --- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> +++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
> @@ -336,8 +336,9 @@ static int k101_im2ba02_prepare(struct drm_panel *pan=
el)
>  powerdown:
>  	gpiod_set_value(ctx->reset, 0);
>  	msleep(50);
> +	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> =20
> -	return regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies)=
;
> +	return ret;
>  }
> =20
>  static int k101_im2ba02_enable(struct drm_panel *panel)

