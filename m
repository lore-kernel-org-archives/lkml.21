Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575455;
	b=mT8/KEzSKtYaFyLSO1Y2Fyug+ATp0D5uHqqkSvfqUv85QcYzdeQyH3J3OcqZJDVT2Po9
	 LthE+RP9DTVkyuSheWcKuB2oIlvrIIDawF6Q8WXzOXYMEMv2EhLukDSo23xDZN/gsiNU4
	 Yhoq/J+Tqg3X0QJvG86/6gwPEiU9CY2eExfmPakZVRyzrJIv85WfqRa+O3pFShDDfQ9AX
	 +VLVhoZUTHBhyuKY4ArkpZjRPYFVTLB3LiZqfPxJmuwC9z5VoJtBAa2vQ4PoGZVx+9+V/
	 Rz2Hnh+qOjRigEa27/92MPdlDLdZXBfl6Q7Xurm2tgewOeeep/VG9rTy3drOgzHfS7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=m6ZB31dSY3DoYIbufHnUEYFcvkVdO7gcyu6wMxhP1lc=;
	b=1RGIh53dN2CzdNvK50iY3CaGvFFS/yHJldBtD4j0YQrs3uh/DDBmDfdndADgC8HUSM/j
	 He8pPP7J/UHBu2xtpYPKOMMsFviAaLBUg3beE12TUsyUX51DlI20vWeWufEQqSUsdDBOx
	 UMmsWlx4rwqaSP6/M8xayyoIA2CG5L9DmZL7Otz1mwjWSTJ1Zy80tJvXQtyQaO28MxR4v
	 dShb1sLu1+LSD5DcU7r2CipcgNTU93NNxifcGtBCfhBANt4zcucqF1cbWoApfRI2oZin0
	 9fO7GNhOWcC1KhDTD2qRtv21ctNJtjGyc7jztiDq6DtiSbxFZnzELi+YNcwy8Gzt+5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SnMYhVdW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D837B606A31F;
	Sun,  6 Dec 2026 16:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D837B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SnMYhVdW
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 30CB02001FC;
	Sun, 06 Dec 2026 17:44:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575453;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m6ZB31dSY3DoYIbufHnUEYFcvkVdO7gcyu6wMxhP1lc=;
	b=SnMYhVdWnX7yaOnCPt9r1UV1v/gjQSiImN/VddVenXH7e1Wy2jOUelbUXP375d4NEsYSHn
	ByR772FQH9oTPbM1/pt23VtRdk3gF88wX/Tp7i/PUuuAGoSWMrAOr9xSvtiZVJFPvnttBP
	QkfNoxmV2w268zNKLnb1oDyyCCWY4iLIs2TONBOR6UHFELBW+uunVnef1guSi297xjlnNc
	0EpjvnSc9wjzp0b67rU9uq/IFColBmL3sdOiqAlwWzR//3CyI+godenr6GFHTBNcBlXwHr
	NRUuNWzHPMzQBEacuVRuu+fzJvtFfQja6wY1gIk2xFVoYyySW3RCOpShZDTseg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575453;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m6ZB31dSY3DoYIbufHnUEYFcvkVdO7gcyu6wMxhP1lc=;
	b=BKCrEyx0rglT9lObW4OfoV+pgobQO2RleFKG77eU6Bqlq4Q0yFBZkkjTYvXwI7CNwuHqxs
	8dk4AdobcPzwiCdOZEhBbjL7FSkfqUZURC1w1X53Pg1GzXv+oBQSuDIMu+cDHRDPaDYhdv
	2uQuDTIfn+CuHwZop/mtws0SOGwi+1h3a2SakEitQjINJnDIhUmKjT2+llmq6gnOlNRK6e
	RWf/U9kMk9qNFuL9dsy7uVwVfp9MJyL9qmxmaLfi0ApRxQOkMnMeSf8iog0LSsTU7MRkaQ
	EzT4bFFXySDKhNe03xK/gnA5yUG7yMc6eNK0t1jKRmsryRHDbbzgXXm6weFNRA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575453; a=rsa-sha256;
	cv=none;
	b=QVa+C8mg8bQX8smtCgZxTzGRJdQh56E4xEnc6r+XhtwmbKVvV0kWuakFtFaaWc3R4KBuPf
	ym3Ntuzt+hSYKTD2AuIMAhDgfSIRhP6EFxaRaNK4WAGj/iDF8iRR7lxGySE+9/5QljEhtC
	IuHBB/X6uNBwacB4yYgfZ6Q1GrY+qKKlP/lEpNq+/C9J9b0fSh7G3WHhqAQA61pcA9sb7E
	mHmQmfkd151JN9MRruqLu3eaT96i5wz5PJVLZtJghqrtlvmCPMfRQav17ETJhEzBqyyI5Y
	xYVo4P5RgOL5bOSR5QfyLN9QkCzuC7QtxVJ45zs8yCNLqNpCUcYGBi66UzZRWQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 1DE3A1BF919; Sun, 06 Dec 2026 17:44:13 +0100 (CET)
Date: Sun, 6 Dec 2026 17:44:13 +0100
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
Subject: Re: [PATCH net-next 4/8] net: pse-pd: tps23881: Use new mW/uA
 conversion helpers
Message-ID: <axWQ3d7mwRzsg4M7@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-4-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-4-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:11PM +0100, Kory Maincent (AddSecure) wrote:
> Now that we have helpers for the mW/uA conversion, use them in the
> tps23881 driver to avoid duplicating the code.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
