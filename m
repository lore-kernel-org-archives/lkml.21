Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053194;
	b=Dus2P8Ik13W3IphcO8vSX+JFjxqU4f+cybJpCeePOdI8KUnwkUYHOuihEJL3vIjClpx0
	 OKqUwqpkQ9J3R3w5ROq/RD7Nb8UlpvLs/dVvAexWZwMw716oLG34SgQ3kZalgXLHnwwYa
	 DKbtOtl5w6q3dqqWdGA/fkAPD5BDzdONG317Dsy07FSr+HruhICs8umF4YlWxxFJZ/VWt
	 FCj+djhV3Sz5ulE9+0ktj69xZ1Cx8s+OiZ0cDiLgKWAEtueXjRJVNb2yyKjBhlXWpUD2P
	 /0uBOo8Btouejj3SI4Y/urHL9Eq7l/RhM7d4sSPokR+XfMkrCBxhug+HWoJQpfCt2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053194;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=ycc+hN+GIlpSPbOUmopSL6B30HupcS72telq31j4bB0=;
	b=ypH1i/5GEia8l8bNjq6rmGYsWrzvFtTHg3cWoDC1z6k+gBOw55bDHB/f/WfsKhHk9MHm
	 MABDA4mBenxohPsRH2WrvYxp483SZQiHrFeXS3Sobqgm1NfS8BYKBwBpJyidqVKqS0VQj
	 OrqJ+9nONPJulnKO7X8TRB9mg2NnfohdhKJ51dJZjpDFmVtncYj83Tp1faaV9BbkTY//T
	 GWOrgHwA2vXNFJs28YHanHjM8sjtlUXgLYKQ96v9dHW0McGRtEBsRvUUxJ4PxP0Ms6NX/
	 XF1EX/USuRc8A/jyw77T3+wSqj7MhZW56u4SmyebdQTIDpeLX68hitToJ05ehcQzZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=PaNlRVC1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hoI1csYN;
	arc=none smtp.remote-ip=54.240.27.12
Received: from a27-12.smtp-out.us-west-2.amazonses.com (a27-12.smtp-out.us-west-2.amazonses.com [54.240.27.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51DB606A31A;
	Wed, 23 Dec 2026 19:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=PaNlRVC1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hoI1csYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798053193;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=Z6Cc6FnXT8nOsHqP3kjsxr2r4muUVVx5Nsrx+vwcfDs=;
	b=PaNlRVC14alz6FThTyVBjzcq20k0C02n7kmL+dOJU9zix4X1/2TTkRe1GcpY67SE
	4igL0EH4izCuyXSGuUW6W5YJtNRBpgzD8IHtEl8eXTlswxgiva0v6XPcZUlq1YaXgEH
	dqzOC6SvIov9/4r4D6ubqYajw73Gz09OwNb5U4bk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798053193;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=Z6Cc6FnXT8nOsHqP3kjsxr2r4muUVVx5Nsrx+vwcfDs=;
	b=hoI1csYNPzxMjxBSpW9LkT76IYpm+/qGPeiO3PZsWEpG4k3TZx9rU3Pu214Ll56l
	dubJ2YA5JtSGueZkvpf8u7zApBUv/AIAZeWoHSCb9nyNtKAJ149UML4+/cD3yKLXgaF
	YBZgLLHcYa4RneM3hwEMm7hDEjVD8Zf3uNruZr0E=
Subject: Re: [PATCH net-next v8 6/7] net: phy: mediatek: add calibration
 logic for AN7581
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Christian_Marangi?= <ansuelsmth@gmail.com>
Cc: =?UTF-8?Q?Andrew_Lunn?= <andrew@lunn.ch>, 
	=?UTF-8?Q?Vladimir_Oltean?= <olteanv@gmail.com>, 
	=?UTF-8?Q?David_S=2E_Miller?= <davem@davemloft.net>, 
	=?UTF-8?Q?Eric_Dumazet?= <edumazet@kernel.org>, 
	=?UTF-8?Q?Jakub_Kicinski?= <kuba@kernel.org>, 
	=?UTF-8?Q?Paolo_Abeni?= <pabeni@redhat.com>, 
	=?UTF-8?Q?Heiner_Kallweit?= <hkallweit1@gmail.com>, 
	=?UTF-8?Q?Russell_King?= <linux@armlinux.org.uk>, 
	=?UTF-8?Q?Daniel_Golle?= <daniel@makrotopia.org>, 
	=?UTF-8?Q?Qingfang_Deng?= <dqfext@gmail.com>, 
	=?UTF-8?Q?SkyLake_Huang?= <SkyLake.Huang@mediatek.com>, 
	=?UTF-8?Q?Matthias_Brugger?= <matthias.bgg@gmail.com>, 
	=?UTF-8?Q?AngeloGioacchino_Del_Regno?= <angelogioacchino.delregno@collabora.com>, 
	=?UTF-8?Q?Joris_Vaisvila?= <joey@tinyisr.com>, 
	=?UTF-8?Q?Ahmed_Naseef?= <naseefkm@gmail.com>, 
	=?UTF-8?Q?linux-kernel=40vger=2Ekernel=2Eorg?= <linux-kernel@vger.kernel.org>, 
	=?UTF-8?Q?netdev=40vger=2Ekernel=2Eorg?= <netdev@vger.kernel.org>, 
	=?UTF-8?Q?linux-arm-kernel=40lists=2Einfradead=2Eorg?= <linux-arm-kernel@lists.infradead.org>, 
	=?UTF-8?Q?linux-mediatek=40lis?= =?UTF-8?Q?ts=2Einfradead=2Eorg?= <linux-mediatek@lists.infradead.org>
Date: Wed, 23 Dec 2026 19:13:12 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261216065812.1788737-7-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com> 
 <20261216065812.1788737-7-ansuelsmth@gmail.com> 
 <20261223191238.41351-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdkxGmCEDNTXBoQT+rM2kZB1qnhQ==
Thread-Topic: [PATCH net-next v8 6/7] net: phy: mediatek: add calibration
 logic for AN7581
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798053191
Message-ID: <010101a2a4526477-34d4fcf8-a1d4-47a1-882a-325fd4752b86-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.12

Hi Christian

Thanks for this series. I maintain an out-of-tree version of the
AN7581 calibration for my Quantum Fiber Q1000K. I'd like to drop it
in favour of your series once it is merged.

I used the eth_ephy.ko kernel module from the vendor's Q1000K
firmware image. I ran it under Unicorn with a model of the PHY
registers. By varying the comparator response and tracing the MDIO
writes during calibration, I could see which code the driver wrote
for each of the 64 Tx offset indices.

Comparing those traces with airoha_tx_offset_cal_sw(), I think
the Tx offset calibration runs in the wrong direction. I saw that
Airoha verified the calibration order. My question is about the Tx
offset step itself.

I haven't run your driver on the board yet. I use it for my
internet connection, so testing means taking it offline.

> +	if (first_calib == 1)
> +		calibration_polarity = -1;
> +	else
> +		calibration_polarity = 1;
> +
> +	while (zcal_ctrl > 0 && zcal_ctrl < 63) {
> +		zcal_ctrl += calibration_polarity;

I noticed three differences from the stock driver.

- The stock driver steps up when the comparator reads 1 and down
  when it reads 0. It does the opposite for Rext, R50 and Tx
  amplitude.

- The 6-bit field is sign-magnitude. The stock driver starts at
  index 31. It writes 31 - index for indices 0 to 31 and the index
  itself for 32 to 63. v8 steps the raw code from 0x20, so one
  step down takes it to 0x1f, full scale on the other side of zero.

- The stock driver also sets ZCALEN for the pair being calibrated.
  v8 only sets MTK_PHY_RG_ZCALEN_A to _D for R50. I don't know
  whether the comparator works with ZCALEN clear.

On the running Q1000K I used the vendor's diagnostic tool to read
the registers on port 0 after calibration. I got 0x172 = 0x0207
and 0x173 = 0x2223. The codes for pairs A to D (0x02, 0x07, 0x22
and 0x23) are all small offsets.

That suggests the stock polarity is correct. For the search to stop
inside the range, the comparator has to read 1 below the trip point
and 0 above it, in index order. I'm inferring this from the final
offsets on one port of one board.

I ran your driver against the same register model, using the stock
comparator polarity and trip points derived from those four codes.
The model ignores ZCALEN. The stock row is a sanity check.

                                              0x172    0x173
  stock driver                                0x0207   0x2223
  v8                                          0x3f3f   0x0000
  v8, direction swapped                       0x1f1f   0x2223
  v8, direction swapped, index walk from 31   0x0207   0x2223

In this model v8 always ends up at 0x3f or 0x00, regardless of the
trip point. As the review bot pointed out, the function then
returns 0 without logging an error.

Could you check what you get on your board with dynamic debug
enabled for airoha-ge-soc.c?

The "cal_val: ..., ret: ..." lines after "Start TX Offset SW cal."
should show whether ret changes before cal_val reaches either end
of the range. cal_val is shifted by 8 for pairs A and C.

If all four pairs hit the same limit, I'd also suspect ZCALEN.
If they hit different limits, I'd suspect the direction.

Should 0x96 be cleared after calibration? Your comment says 0x8000
bypasses hardware Tx offset calibration. v8 clears it at the end
and airoha_rx_offset_cal_sw() writes 0 again with the comment
"Hw bypass, Fw cal". The stock driver leaves it at 0x8000. If
clearing bit 15 hands calibration back to the hardware, the
software result may be ignored.

7/7 calls the same function for AN7583. I don't have one to test.

I'm happy to test v9 on my Q1000K.

Disclaimer: An AI coding assistant helped with the comparison and
with drafting this mail, but I reviewed all the output.

Thanks
John
