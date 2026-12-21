Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858614;
	b=ESkRQucnh/XA4y2bm4bRN71ybPB4C3F1DMDpy2SVlzcvHNyV23el/CGVBIJ+BYNNSPnY
	 pqN3FSn0oR+fxsoeF553HJ4lUvrbueNR0Ek4QghmE/Ang0UbuGBs3BFgU2zvKVRmuRXpR
	 8I8n5NAZxe/29E3o/8iLr5n0GX2+YhfJ1zWQJ+dAxYoos3tNgcUmLiBSx9QcdeYz7oDnQ
	 HfUkwTnp3fUudggbpJaTZTimBmMszeho3TlwiPGtFpx8e7VUyoQHwITrwSxghJyq3Gv3e
	 r4UOERPb5R9lUKs8i6lq3nJ6+k++H6F5GvV7bMZ/mKIfWk4oIw6Af3Dk/w3CI+3iUxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
	b=1KtQCRYLD0PMjCg90bqjMctitUVE9eYInRVs2lIel94FSjS9143Y8lamyNCXeGm6SG5Z
	 o/eCqdlLG5Bgjpr3EppS2Qp2DAFJuJPn84pKNaFDWucgm97VekoA9M5JKMmFC6nrL3YYV
	 XZSfdItXxqr1OLy2miiroxjV74efXxr4j7JglizgtauWcz4mplkQLs8neQQIOskoIKmuX
	 jo1RDjjhnzvMDeBIv8XJHPDvwxABcx7JbbHXye1NtnBRgxkpTUw1CliSFOXZasbz+6+qF
	 7HnH4ZofD16nbC5upqGarFIO+ABHr5cbmMnUNMq7ABb+0zrAA1Axo2KQb0aWT2+DwWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1CF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b035644debso41131731fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797858612; cv=none;
        d=google.com; s=arc-20260327;
        b=mNbLkOcdhbVsnaWSjb/k8QlqWB9wXvYAxANOWrjy7XZWUsRVIV7cmwZXb/F5y9dheD
         ONvM3fu3cgVpobnIs2pWZyZdsrmOPQkqJ3fdNpW0/kmFeEXv+BitWXu3U+U977F3gasV
         FT3WVn8nFyBgGNicUnDipiDDytSmnhzcfHG1g6Mt2WCwu1F3e4ltFfEXTjG2yG0bptVr
         tr1wF1e0soWP22iaSclgkFAqM/1Si/EIQxUfU15hE6H7RMINjSpK4Gwndl1vO0dPoMHD
         +GE1L7Vc+chWZDwElD829iUIgPR64Q58/LtDHQ/KrXDb7cCFO3dBjkUEsZNRu8f2TUvf
         +X9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        fh=v/bhNUlLhJsKuYhvF0P/K1sOy3A3iRYEVDVljYKBRhc=;
        b=ppMN0WWTxThoCCw1+Lni0qOLvZvhxa0AUKvW1ntn/BveZWpQuq5iqryopBcbUKcne8
         flMDJjFbBWe3J0zjd5pDyCTCBUJ0/bt4CGthOI89zUAb96wQrr6JbCOXw+9wihyxg87L
         rBIMfoTbX8hq0/DwqTHvViwpc2Bo4hzm/KZq6Y0YlIHkOmyEuF7Dh3twK+7lEtHL/dtB
         pvCKHhwHGyOY1sDXfHWCHuYvALvcLIrHbek1VmcWvnuCnLAbRMFvlFyLx08oDgUEyT6h
         C5Z+2GbgZ8jmHfeq6vVdxnSDYbtVw7M5UVVK7q4DfplnlLJCEFU2c7xIlXoCdD2ibSD+
         35Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858612; x=1798463412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=FA061+Vc3LXxHbQjIa1LpSm8kmsD9J8LTdtfNvEwt/tBexKIqIDwYR+2Iy0YYAY0kQ
         tdFSaVuw4qpUVSDyFnYBpNOAMioHDhwIMQhC30UMjOm67roqp1kmbv3bBgqTHkI0Lh6h
         QePqJ/lYNhOwjUtS3bMFXxNFywe6CoIBZNT7DlLzFRgUxQRarPdB7mDx8BJ453+Ytza2
         SG1s7W0fVUs3pICTUiE3GBCjGzZSHhtrGDFYUQ5SxqzRHDdheZ3k+5Whc2wggZQfBdrE
         Znxsg0NyKmN9iLQ/3KCzzRhJyFtf/t7YOQR/umerIgM+Xiy7Wg4uXSwfSLZzrqcXLBtK
         JaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858612; x=1798463412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=EavGRXUgbwd4if5hkpebzcWjFyUmzUajJ11AV+1V1+72ZvXiZT7UhInX9PRXOeQlif
         V8ccrg8jftWe7bkLjdPGlU7ldJesvXFxQc6G2AznDoi5BGEjXyeNMMJcruRFIe010dWj
         4k6ejYkTVZvhkFnh1oyuIyIGLDnzHEbH2oYa/+rrUDVXgtR0hDPHqJhbHDAhMe/TJTbu
         XdOgQ3Azp11IR5HbKB8VxoRkJcUF4l+VczXx3Y4nVhYRA4u4XInwSVaPq8kTMt3koz8L
         mgCIsSlAZMpVNDIXogC6C/Fvb6obnvKLwHs5YDAgySIhx1rLs6RKtOCyKD/6+72B6/EN
         X5Aw==
X-Forwarded-Encrypted: i=1; AL+hErFbXGb2cSPrdE599sxAvQViuKgPkNJWQd2dyEApWqPqQ8i1VLh5IFTJqBnP5CNNaaUUTWA84TkzbE42LiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgubv4+sRkmWs2slLk5RO4quisKT5agezPrWeJQCV9JhsUBNSJ
	yL6yg998uyF8zNQSUa9e6IAp+P25CTD9vfgFCuNCM/DXJZovaNGCSgR9/1qcFmqI53GA3NzFoDJ
	jgnVuvnZmoDQuz/XUwCOyoFIH7CN3MEQ=
X-Gm-Gg: AZFdTZfDbQl2f6cP1ewQkgJ549aAfV0RThNI1EuDW3jYXloETexYizDDP9rsO8Ft3Cy
	s/WX9i+ygRXPpgFUQgD7qJgkd+VztKYrbmU84cPyRLWSFZqQQb5XEu01wKZBuWCwUBJhgrFOqO6
	WU7Iuf52mNYfeQLQXW/xBdIQrvmNlQ7oVkcN1Nu0UiXPMaMxwR0bffLc9ZWCsAhJaNOcY2rpccV
	cF45BNRAQsDBjhR63O7zHZf4I3jceUGJTAM2hFci5nH8DGRcaJrREFrcsbrVGLCimK4WkcLqwzU
	5wdEd6P/7WwNJ2UHCER4/Nm8Y3rnUNDMpraMaBSOTBapjz53gwNJIM3tprt2J7/aSTG721MeSCk
	zjVDQ4aAeH7IKNWLF9k4hV+3fsgTpsBY63Mi9XFKXNH8jDtkFVXxg1ZnYa9sHKE2gyJ1bCdFmAD
	yIcjzCQhN3hNPPjajP
X-Received: by 2002:a05:6512:1092:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c580a3b490mr1467797e87.24.1797858611640; Mon, 21 Dec 2026
 05:10:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com> <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
In-Reply-To: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:09:34 +0800
X-Gm-Features: Aa3M54ppuikHO6ofLafagLzQLx9SbJ_25ckVsZYNXOu2-q3VXj4np9rwJuxi9r4
Message-ID: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

> When the CAN controller is not in loopback mode and connected to a bus,
> you should get first an error warning and then a error passive IRQ. What
> show the error counters when you start sending CAN frames?

Both error counters stayed at zero, and INT1 never triggered in my
previous test. However, I noticed that I hadn't configured pinctrl
to mux the CAN pins to the controller, so I muxed GPIO45 to
CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

Without an external CAN bus, I was able to trigger bit errors.
The TX error counter increased and INT1 fired.

> Maybe the busoff and error interrupts are wired to INT1.

You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
Each triggered INT1, while INT0 remained quiet.

I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
I saw the TEC reach 96 and then 128, followed by bus-off. The
driver correctly reported all three state transitions. I also
reproduced them at 500 kbit/s.

I'm planning to add support for this two-IRQ layout in v3. Would
a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
or would you prefer a different approach?

Thanks,
Peng Shun
