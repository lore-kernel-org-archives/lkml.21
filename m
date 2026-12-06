Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575380;
	b=ITsMkFFrtbrQreGR1wNRDsqiDS5olAahFMuaD7wQETViittSqHfrrnV1p7NhYQYZAWrw
	 uORLZjVniHND9Cf59bmy0gNr46XZcW3SHXNzmm22VDH9wMRuLEQPOLqhwNc2/xGTPqGn4
	 VnkU7CEuv9Yzq1dVCNqQ4g4FDGyicid+lmBvxp5nvOvEGEKs0/fiP/qW+WiWpXkCMaiuE
	 7FtkRN4bF317S+WTGL/sye1P8Fc57hZP1dLXjo0wd6hG9MBJSzWzSkZZVeWXSaHpWAUtU
	 4JjvKPB+aa4J9WvYU4X+mRf1UQHfettm1EImef448mPW0lRyCWJKVzQNABaFdDUHcfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vBb8IWMULVLlpvnFIfaiwLEMN2hgQf8OBnlLsViuMnU=;
	b=Yuql5ZaIMKKrqlva3CTM6YVPgxG+lQNwM7rwpHRXfJC9D30mc1qRjkufkekPUkwidCdl
	 lE3fiX1rif2tjQnzo703aH1MjNyYpVnCvIRjDHHpQpl7WQKi2u3NCyFKe31JNhmri7xLm
	 8j+SuRl2VTXq67uPrPcczwDvKRKRk5VI7e1cK7JezsMZliCIBLc+xvAff7K4F8FTGQe/h
	 OTQ+zvA2L+e0zkfrIhjnb12z5Y32rsTThZPE/VrZWXgG2TiEvB25H8g9z8lDhi0+LQXAg
	 hoMLyt3usNL6i/2pomVc/Vxj26qmmlOnvFBV4cQ+kb1yna2uUB26gypta5fN6j6ShNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fPtgBJEb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2117F606A31F;
	Sun,  6 Dec 2026 16:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2117F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fPtgBJEb
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5F3152001FC;
	Sun, 06 Dec 2026 17:42:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vBb8IWMULVLlpvnFIfaiwLEMN2hgQf8OBnlLsViuMnU=;
	b=fPtgBJEbmf3Jqwfjh7RfQhFRkZPqBd5mhuYq1eCFrGiOt3Tw0LtJz+hjfNy9Hl0FwGInlu
	0MQpBSy7FeBFLFo3I+REL5MAGgxw/1IfbSveWAX9AyX28qEA7KrYgZM37UvW2BZDxZyxsu
	UyF8W49vCTEDofc2tZ/vQ4m55njOnwFyumGaEQ5zaHjtgJbjKpF6C8N7JBGHfNoZ5oOWmp
	VmbgaLXIT5wdQWynClYAMoqZ7jKqhJ0UUXbOU7SaxfPC57F6ePZlDpJn3zuR/8vazipLGy
	BBdjKJ+zxe+ZNOJ2m0lO4CbJVQEBqdwG7orkjZTN0LczCeJec9BsD/v4jnEcdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vBb8IWMULVLlpvnFIfaiwLEMN2hgQf8OBnlLsViuMnU=;
	b=J+9kUhCB65QKVdnMUhHSFXYNDo+kBgi86fpx+ofhOyMyPC7KNhPVvL4zmrmxjt37fYFe9H
	wbTPPnOMd3xIhvDEA8W+ffwFPgf/DIaVbQDlnlUAZDn4fvmvk85FhR10fDb+17JK5rA6C/
	vYJR1nnbFO5S+GQdfh92HVATcrIFOMx2ttBI+LdXD0f/DshFChaAlQVCVxT0hthqYb24i5
	mIfpXHL5WWNmsQMkW4WaaIQQMaPH9nHC9drcAQA+mIjl6A6Sj8Fgt2l/lvpp0yjytJIz8O
	0P1qeBh2v6ppGyzZj1pRv+pQKX4++DaNnacJX9Xs2DmHkhAn/oj//GiUR5oJqA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575376; a=rsa-sha256;
	cv=none;
	b=XsyX5F46bECv4/q7KlFBtubiA1tyjfE6+DNhA9mEIUEBH1EKSehIShT4zsJz9O8JO9qL9w
	vTTJonYuskWlnWzW958TbUtKAupdiUN6qZH2stLFQYU1dlr02MG4vJWGjCRYu1JmusElfg
	/a6CAK6aKYlJn4KIdYC2EoYTjMmCjvxaITOMzCc45V2Wi1EVU0QR2m3yjXiFvEqvahjBx7
	W+gAsrpQ7xuMpJ6e46QGWdqWJLkNhks8u6dus2I2yMXLabLHQUfF+YHLMfKGZOT56wsGdg
	pbeuzbKOnPqXEALKyYhOKEvht9hCr9jsDbXffwco5OOrCibQ6DnLoGUjvbaaIA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 42D0B1BF919; Sun, 06 Dec 2026 17:42:56 +0100 (CET)
Date: Sun, 6 Dec 2026 17:42:56 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
	maxime.chevallier@bootlin.com,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 2/8] net: pse-pd: Add helpers to convert between
 mW and uA
Message-ID: <axWQkMaIGlk5Fslx@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-2-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-2-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:09PM +0100, Kory Maincent (AddSecure) wrote:
> The conversion between power in mW and current in uA for a given
> voltage in uV is done several times in the PSE core and drivers.
>
> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
> conversion code.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

Two nits if you respin,

-static inline int pse_to_mW(int uA, int uV)
+static inline int pse_uA_to_mW(int uA, int uV)

-static inline int pse_to_uA(int mW, int uV)
+static inline int pse_mW_to_uA(int mW, int uV)

