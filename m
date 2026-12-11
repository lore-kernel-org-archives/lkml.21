Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993999;
	b=qCLTGiJbN9UdZsompzmKtDBrhV6+uO0sI0aM+7dt4PvHOeshazYuzwHAaPuSFPI6LNAX
	 dkSPVAGEX9HzdpG1OIFLCYPdcwoo/r7DxJc3VZ8YSsFASZPMFfUUNgwMqSlKRBDMD9VZ1
	 6gn7zq3xsLtks0Va5Sc8QSKdhbTS3XlOWhi7qEo5gqpglwLJA7P9yUkEQQkNxfA4rCnLb
	 XwYoDWkS0i324BYqcbXUnc8M3PerP9Zdx2LU5HinExIQNyf/nE/+H8cuqtCIVttnycOOk
	 BLTKV2F01Ej/zwBOxeuIFIrP0JGU8oRQHamzT2PLcpbOxiPJ73HgaS+/Bcbz0rosyNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993999;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=KftN253LCgd0B4OQMBtG9M5Af4cBMXciUcge5WvtdWw=;
	b=H6W69stDIDebGmyBqi5lam0mVD0roAKShvtR5rNLHz2XHadzLtdxohz+49RVH18uR8fE
	 UFSNj5+SDGZXsxAuymsuI4YQRPDUmv9MPXpIYyslymrHYxVEbFL056jG/kk/uPJSzCQHg
	 YT1fBQ/P3WV+jfnKttz67N26TkUqcv6hr6mGjhkEvSDla+827cusJwMyzctPuks+JXpQL
	 GY/H68rILHBEAcVmCnjWVXlwW8DYvvmcbtzt0QoyleviNFfzT2KAgEcLwbWmVJih/qF8V
	 pn2HzUzhgiaqaSNi3a1FDMluyjbtlw4WiaBk56wgZx3wqAzHIBy8lLiIR0Pl5T6dc8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Lo/XTiqn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBE5606A31A;
	Fri, 11 Dec 2026 12:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Lo/XTiqn
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 71A22200060;
	Fri, 11 Dec 2026 13:59:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KftN253LCgd0B4OQMBtG9M5Af4cBMXciUcge5WvtdWw=;
	b=Lo/XTiqnaZoFIQz2uviKkhZW9lEOg7jtz9e4GybQ5snPFIRlD7aAWXZLbkVJYpqGq64Shs
	0BfQKbCwvO4+WTfDKA5rc6nY2amuuJc8QT/tTZDezDMsZ0Moddaso5Uw6IFgUVTRba6sgx
	L7reiPlLl+YvBzXORhFOj/K3PoSQyTZNs7NXzuIyriXJ/Re4t97zrWZHIjQMQ8XgdkTXOf
	jnV7aB2FduVJJXaZrxFSwW/un/UNRppe3nrVTH+IcO4zIkm9DflbqP0hAGkJh1hTtPiS+H
	y06VwCsuIdpPD4Kw+peOmwn63tUNfXWH1p0t4JmGOXLLEQHSURyu7aXZc3YrRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KftN253LCgd0B4OQMBtG9M5Af4cBMXciUcge5WvtdWw=;
	b=dA/TqJTO7Hhjw4jkmP3KWH07mHUngOrudgPUq5ka4xYTeT5bJpKlvJUFBhB9Zf8X+r1v5+
	u6tReimHzaoMYGvPcMixBk0ignxGdJvRDpSXoOJKCIU1+DZXbvDiEjAaaD589ftT/dDO6F
	fNcm8hH9E0Uj4qMEHS9ZANu9SBcjHKXxK+q3AsdYYVWJ0vQ1SMPt4bv9mis6dWA7ZvhlVW
	n61zvc2pWCEE1MUCdrdQexqBWc6xeycR0pWSJAzPCBwsppJbv8fYmFqMajPdUdifpy9qyh
	CkxmH39LV2Ho9pi8bQzOa3JQjyCo0H1as3Da2z53SiokwRA/qcM1H97OESnGUQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796993996; a=rsa-sha256;
	cv=none;
	b=Av10bh7xpfclwB0ZusrXbUfazztvEh21DFnI8sH3hYzRv8X15fkBXxIrgdJFMh2aPk/pP9
	HIytJC62QV527lRJeS4LW2AKFP4w6NQaDYkg2w0VRTf7YknK7VSnjyfm8ruGJaECOXi+tI
	X8cimZrW8dv7CffxQjAJD5sGfkMMIGZYVFM2UGkj7XhSqMo8NoaBircWc4t9A/NjkC730e
	q1aINMHTGm2MxgietTwwKnWbSDjybLaAFHknOLP8NliiLaMas5Zag7wG0yKsWYWG08aDSg
	kIRB5m2XKGnG4F8pBgLeLCcUOt6eky6hBso6jO7OMKzTRsMo04y4EJ68rc/Oeg==
Message-ID: <0ca0dc3d7f9710fd9bc26b5e871fbcfe294e3524.camel@pengutronix.de>
Subject: Re: [PATCH 2/2] reset: simple: add Metanoia MT2824 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: =?ISO-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Randolph Sheng-Kai
 =?UTF-8?Q?Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?=
	 <randolph@andestech.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 13:59:56 +0100
In-Reply-To: <20261209-mt2824-reset-v1-2-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
	 <20261209-mt2824-reset-v1-2-7cf101ce9e1b@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mi, 2026-12-09 at 16:28 +0100, Beno=C3=AEt Monin wrote:
> The Metanoia MT2824 reset controller includes a 32-bit register driving
> the individual reset lines of the internal controllers.
>=20
> Add the compatible string and register offset, and build reset-simple
> for ARCH_METANOIA by default.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
