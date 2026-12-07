Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608277;
	b=ejOPH+jEpFiXQeCjFsAhTkLjkVnYgognRjabM1MlYtUKXRknvHfqqE0PYy5xpx8/CbNE
	 dI9Fx2bY93F2aI7mFFpAAR1LC9gIG//YKt05Il1I5RXpYoSrJoDZ0bCbmH/LKPRBkOvaa
	 NgZDolA1XEO9YFOYqACFhiG68nfZdf26KBOctKYV6nlVf+eADVHEJYfjbAIHgLTM8+v3E
	 nSRaLJhNkANPnQDQ5A1O6/buvu+lxyg523ZL3RLTZ78mUZirnvGftZTTQzHAZ5A1Kzu0u
	 6INF3JCBkYihD33Z3Pk4jje2nFB9aCwKKD2WqbCx7b2ZXCfkp7P61rVr1ZX++xuyGgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
	b=LpEnSekmuA6Q1y+2GXDzioGADZkLZvbUmeOuovIEArDq1IIIMcneOyBCCCYhqnKjquhK
	 OYA9uiCMXCx+TxgStVIv5bPobuPH+IskkfFnn10ZX9Nsz7Tpoo8QqV00iZfCzKLYuVHKv
	 pip7FbVw8NGBqaup1UIvpWl+oAy1l1Gs5z2nSk31U8XeiBVmvKYGUFLR1rBEPKF/pKlar
	 cUQw/UjKmsc/XNsIQrY3Ci7O8vOJtRLXaxV/XbU+eW5uwOiRA9yZAgtUAcrVx641q0eOs
	 FW2JEXQTHyV34kkjUAw6HHjZtJ8GhEngnoHt4kncdu3ofoj4HISByyfB9VyXfx+PFXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYTrTIea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CFB606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYTrTIea
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so36451467b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608276; cv=none;
        d=google.com; s=arc-20260327;
        b=WVAwzMu7RV1lLYP2J6UP/ziD8M3Clpgnb/7MvUUP0KhCCWVBvag61l7IpWuEcsyEXh
         mBmj6pLC5VnUwvi1VESIDBllIdktybLW32Shfi8CxpbORuC+bgSknWZdPElxVJFowE8+
         yh2ZGO9ktAtiUghRYLMWXqX1cXeJT0Eno8ERcagGw09BVktYYCj3ez9A5eHb0hInJpIk
         fg94E/82xZv4RklMPiSUMBImu7znOAI5jQDuDra00HIQ0rRP4sqPkoGBnMTiFBHqvBTA
         CdLMLbI/u+/qJwOtneb/05VO8Q0ania2rppH14LCCVGlYIFPvxE2wUPq+fyXuCetGszh
         6jNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        fh=sPtK5m2TCK3tsDhDyW/MpOhTLvFmYEv6uHRlXz95XiU=;
        b=NoblWwtTnqV4H0g8Zm28WtUWdDhPNdwx6PG5dsmwuNuU6pFxi5HzrxcIih1p3+ZS/a
         DJYU7vqHyIkc+6f++pQboSDdKkD31G+e6nb6VfVxZukImQV7D5vMGUh61nqThC4YxKsQ
         lysUJlDj0CFpKD4Zye/XfGzgUzUCTvESsH/64hn9q/13TxU/5SV0Vk1eQid3ljle9guT
         wyqq4p0qw4bV1DQ4D5l3xl7FGtwP9KMwnegTBNvKzO9H9hwCXbNu3+4OJkkYysDODuSK
         lQqYCG658TU8P1mqmuOU/8Z75KZzz9OBS7+CJdzNG9cb9ga3EwRXHmUJH2FWhOzMNEuF
         xTUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608276; x=1797213076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=mYTrTIea51BzRS/oq9zVydvF6L/0XqsghMW8n6Qci/u+K9D4gv3gjs3Zf3KZaSE1II
         iS7RzN/T9GO/3xuNgnd00cdKMvz68tkbzE1SjyyDYWKmZCvLo8kAcd9jXDFfTDlmiAzL
         twQZwr0UB+VC9mgfdPQESNO/hqBCuBtWVspm+jkzCn6QVCERXMyKkMLQmKDx/TZ/Z+Tm
         Qbk9EqWthcZsUmmMq0JUhtvwi16vJ2P0Mv8ezWVjJqpBQWUhyMl5EZMiTzgyHMIVPfc+
         Il+nVUv+n237UfwzUv3hRj/Dcgq1tXwk4vcM+NQ2QUQhZjNPoQAaNoTvGL2NGb4J4l7r
         yfDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608276; x=1797213076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=stuc2foNaYbNFXI0k2/UXUPt5MtNAUkfrA6blpYul4eRnkQ+y/n5G9GuarjRKQPdf1
         YoAbmWMvD0ULXhL9NRovTiEzmOIPgMrFIR5mBvz3cnmuOMxPza79OAaobfVBwZVaBvtj
         IQBTsh5IktGcRfSy4XoWmmD5UIe5Vu8t39B1jfSL016ptgVvbV8ArSYlCgLXBbr0stel
         IRB9h/0bipsV3hW3/lUGlhIcex06b1/9h9XZo+cDIdpzqsQ0apNdtvNub2FvLu3wleua
         TrH/IUU8iNxjAhDnKSspCyKKvBrotziqGCz2UTQHkeWxIca03AAssLx3SuZ3Mv1zSiZT
         qGfA==
X-Forwarded-Encrypted: i=1; AL+hErHAiZ7k57R1LzciL6UXtkMDLSdUk5VHN+M9lsNUX9urjv6ODoehh+mHdq3wWc+YleMifB7LU8zNqy37Srk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVDf0tRYByLgSH52zkyjSZhhCKiFp+S/dsR72epCePlZqouuva
	KQSLoEOpkmkJEzrUhzUzqZXVErBG8hu26EUJNa7k/i/Qfzjx1kIiBYfZnIo/uciH0J8zhh9WAxK
	Bc0uHQbUwAKtriIaM4DsFhKAqPhwdDCA=
X-Gm-Gg: AZFdTZd4e0w+InYDXN17hOpYK2WX3mGgQjBtRxqdx7lAwWuTVmaMBKGTULt5AnVlHgV
	vXnDCeQbobA0TupfoJs3ex/U2pfgDVwz2mmvHQi8zyH6W0q/gR+IAll68jCedmrjtjt949SmxBT
	HugalfXk/Kyg9tqdE8EDjmuaoLrk5x7ro/hRYNFKdfJ1fYJZLa2KgFikHJ+8JpjvvnVobWGrfR7
	IFiduRcRZh57y229mVGKcll9V8USxtns4GXpHYsK7S8LqGwoTN6tSie1WM3BWYmpt9lxMvPjOBA
	ex7CE933QCGh9fsnPaZRSGkmfm7yos/V8chFzEZ55Li7ZH2IbMQrnW4M5Gs/BVqRudAuBwIjzJU
	nTLPbojVKUtTS0J5TAtjPcqjY8FBzzQgVHHhQjmjJ3pu/4vCBF9r3tcwmDzy8JLywgKXDaldGGm
	UJ+pBkcL+NHm8Q
X-Received: by 2002:a05:690c:112:b0:8b5:d95:da05 with SMTP id
 00721157ae682-8b5f596eefdmr54566397b3.5.1796608276088; Sun, 06 Dec 2026
 17:51:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <20261207013537.329845-8-ansuelsmth@gmail.com>
In-Reply-To: <20261207013537.329845-8-ansuelsmth@gmail.com>
From: Qingfang Deng <dqfext@gmail.com>
Date: Mon, 7 Dec 2026 09:51:03 +0800
X-Gm-Features: Aa3M54qTdo4VX9G1yxyL8SZ5EmtFXzKfR63isrjyw9G35MQfbjo2MR6SjifJZpY
Message-ID: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration logic
 for AN7583
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 9:36=E2=80=AFAM Christian Marangi <ansuelsmth@gmail.=
com> wrote:
>
> Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> requires dedicated calibration and tuneup to make EEE correctly work.
>
> Airoha AN7583 differ from AN7581 by having a dedicated table for
> calibration and additional EEE logic tuneup.
>
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
>  drivers/net/phy/mediatek/mtk.h           |   1 +
>  2 files changed, 229 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/m=
ediatek/airoha-ge-soc.c
> index 86d675cf80bd..e50eb2957a17 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] =3D {
>          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30, =
 28,  27,  25
>  };
>
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE=
_MAX][CALIB_CONST_TYPE_MAX][4] =3D {

Nit: You can constify all the arrays, if they are not modified at runtime.

Kind regards,
Qingfang
