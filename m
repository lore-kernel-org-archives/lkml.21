Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808586;
	b=cMzdgH2RlH441LO8tfnw3mpyn2xPHZhaR5n3l2GDXTs94JJXgAj6fvP+m0mNo63c2hZE
	 KDNv3osy120cTDYdWtK4Wm3Lle4Sa0mF5cJvq4f4KD1e63m/hQknWcrDZbVyNZ+AZVd1S
	 pdQ+SIViXceQRq/UyEUmWR4MSSDVk+vvu6xKd/8g1/PlJnnoqLlJu5XR6loCkgMXyY6Ni
	 NuOJVBg3NIWEDQVr09USJoB9F5YM7kP3kAqphiq8fTCrTGN4e4eT1BInba/mKneOHmGM0
	 XQk8U5JC4dwUOeR5SrQZOmNs9nrSVgwAhDdj8gFtONVb4T7ROU4wNvNXkUvODcnWZ5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808586;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=OT02aLpgeJJd2rwqX1VcoHXb3ZaSe5SeF83+CBShJuFbgTHcz2oH3NSto/hHPIiaRl0H
	 41rw6/ZtWt/eiDELSC3DDMIjgf0S80N5Yw5XsXnj8mwYoo76/jDMWzupJ7SVVuVccD1/R
	 xt4ia4b3lxuK07Ekplh6MMvW885pU5PMF/BEp6NHr1WgxAtCJfHrCZcLrBL3J/pDEs+sy
	 GVCzycDVfsiDxGpy9zr2oTo2gZIUJjH2ZDOBEc5qWenGOEdGwiVRxs3mN/N7dNofcK5Kh
	 xGm+0MgjdmCNGvhSlROD8VYinVBhszksM4s59k/lgpr3sefPHIAsYXUIY0GPCJGjEkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NBFZf1YO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A75606A33E;
	Wed,  9 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A75606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NBFZf1YO
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:f9a:93b4:6dbd:54b1])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 97C7020025B;
	Wed, 09 Dec 2026 10:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=NBFZf1YOdy2xgFRdQSJ+lJ3CFkCYca1/emE90mQwJn57IPGEtfB7ZjMvZXpE2wAmokQAgp
	Ja1p49NPAUatBOl250ZUKy2rrnqL9d+4bBLOXH3EdYiTHaOcr0Bh3coJ/jgj8UvQ8piEWS
	6BboQepCZDaPENsiJkcbVXPpRDl6BnIweU1rhNIQfjzsKoJOdp8WlDzhMjgJrVlGpFq3VQ
	cIg2t3VF3l3Q8lQ9WOw0DC5awTpJjd+w+epmVG2UUEVVpxgs6VmZcv3HRAPPEZmwJR1qwD
	6wsradW9RZLBDbw+4bObBigVqSoq3FFikTki+71XsgkrZl/CWIxWq6uigvG2dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=Q2MVPgRZTKviYs0PlKB/EpiF0hRLdOrPGjBjKpat3J1tsyf7/3c2+RPABRD09IvERT2Syf
	noMNYeL7PXo/vUMIrP/vFq9RWOes6chk+Qc3hqEOZNrJ6MYGLANRJsIROfOL5d5+KV7Ctf
	mcB6Xs1TMzDU4CbLsI992lSAsZRQsDHk/NxFRZ5V8dKYthfGQ4jTG+pDuoBD+VTTPR7qb0
	5P4bXGpirGa9WkF3nVn8UEhAeAuXlAMiBvbmVvpZfhe4oyJFs0gpoJ6qxXTmZnA0qlBTfS
	pXfbPxdFprnnIY9NhhekK/vLfE7MJ2dmJ0YiCCJP56I729NKpOje4NAG2QemXA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796808582; a=rsa-sha256;
	cv=none;
	b=La/zADmcXZWy2fkD0DMUDeEhr3b2u38eP27ryHuECOaPecjkIwyl/SNg7CRFLvL7vbzQiz
	GZ3oLIDTpAZOj23hTf4Z7VVBbFDBXCQnKlJVoyfuVOwEBcgFSBe7ImKTWBmUjU/5wiDtTQ
	obf927NLt0AIC289QlDHKKTBzhquMZPMAQYoxqPhsk6W7lbK0kyD5NKxLAFXvmfzNJyWsw
	eJQFxCOkom/+x6SwzzK4eiPgg2m/qj4/vdj67D0FYrqYWdUhWT7l3bz9e7qGftgkyyTQWu
	q3A+n1SylHca1OZjpxjUX1XwA5BIDtg7AZTKozNeIwCgA4Wul4/yg/l31WEQfQ==
From: Freimut Diener <f.diener@pengutronix.de>
To: Francesco Valla <francesco@valla.it>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha
 Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Shawn Guo
 <shawnguo@kernel.org>, Francesco Valla <francesco@valla.it>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Marco
 Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
In-Reply-To: <179675526494.223001.11882690463236409236.b4-review@b4>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
 <179675526494.223001.11882690463236409236.b4-review@b4>
Date: Wed, 09 Dec 2026 10:29:42 +0100
Message-ID: <877bhipzsp.fsf@theta.mail-host-address-is-not-set>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Francesco Valla <francesco@valla.it> writes:

>> Without the PMIC's I2C level translator enabled, probing the GPIO
>> expander fails with input/output error:
>> 
>>        pca953x 0-0020: failed writing register: -5
>>        pca953x 0-0020: probe with driver pca953x failed with error -5
>>
>
> I assume you are booting using Barebox? I did not see this with U-Boot,
> but there the board setup code manually enables the level shifter.

Yes, indeed, I encountered this when booting from unpatched barebox.

While including this in the respective barebox devicetree makes the
error go away, I did not submit a separate patch to barebox, as this
change will arrive there through the linux devicetree sync once this is
merged.

Best,
Freimut
