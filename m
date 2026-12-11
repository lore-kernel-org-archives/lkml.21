Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009341;
	b=nFCWMsIIDt1jE6v1e1eTRLo3Mlv4dKk2KZJZI8dAFzTd4GEX3dKox4YZvn44Ugm/geSv
	 Oq88xnAFIZbgqVrbACQdOtThL85tuHL3b6mSOj3p2U43mw7P+kgZtci2n2j0R3ZWg/avZ
	 FpLHkYHfeMaPh8BBrjDux9bBV7SW2JDQW83gnXucJoa0nG6nok83+fRpL9+11uxd8+crb
	 jP1WXZHD8/wc7+uitQC3++jfRyqgwWDCNnWvo6TmNrN1d6O3eom3fj0xxIbUF9Sx3/kqB
	 al9WX34OrUrrc+tG2zYO1TGIV+kqry6+RYEpG54QNWGFk0laf7LB/Kiznks3IiUdn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009341;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=iP3MY1jKxJHJhSR9zEAlHvp/DvaV8WiqTx1ydFJeITo=;
	b=k4J+UI3JOjza6cAqAgG+HEd5vH0YkOwuCqxoqt4Y8RIhGWaNz+6YZRxAAEaohDyWQTxo
	 I0XYdCU2PLuRXheX0HDM3QKOfpi/ThoVF75Cyh5YaQHnBnndMkRcRWIXBNO6OkZAbOgXb
	 83/Ma53RAKmUcB+NVX/Q8U/p5FhFx+Bu9iZpk6x/qb3z5z2Ihh16euc7r/6WSGippc3C4
	 OdGgCrPXZQzv+n2IWQuplfS/a4KMRQ53S9cACzDoVxnNkaQnY8aNzcsDSRKT6Zc6ip8QR
	 fUE0dky7W0mJkWuySYD3Vf2EmesYr3X5ZWn7udEBgNXvdqWK5tvutMJjZD90sHDVN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=moWR9U53;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B79606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=moWR9U53
DKIM2-Signature:  i=1; m=1; t=1797009338;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:hFTuo/ESiqnf3E3kjykO8S5E9bJN
   C7iAdB+Sk3KomUMEDM6wE8wDWfuMAZBbXyXzavHTSL9raT0WaryE6lSery7p+/eqDQ6trsqVXNg
   9fCrLSC7atY6AoFxWYNoIxHBMxazLaZn1NSwadyWBMXCm2GHY7hADD07B0hScwdJzyJ+ny/v8mu
   Wq3mm4lhfiHLV4kkYugKNtF83ZqcRql2eDobObrTJWToCA825X5ELYuxUnLxhthNs1wsWzc00tg
   E8l8QQOCD0pnveNeqfsUeO60yG4ogXw2folIFOv+MiqKEEvXvI4om+9LJGn9/mkpMhLIpyKBLPZ
   9Wzkn5AaQCb5ow==;
Message-Instance:  m=1;
 h=sha256:
   MzSPN7JGAgzkPYOEJrazOLxVm7Sb95ETnQkRCIOHLsQ=:
   iP3MY1jKxJHJhSR9zEAlHvp/DvaV8WiqTx1ydFJeITo=,
  sha512:
   /Jb75Fkrz9sQ6JU/UMZ28g5vwGg86E7F3S5Z6Cdpjac503jXqdGeYMxFNftFvWJYlvF0z6ycL98sFSPmhClO4A==:
   KPxt8vnoauMSnLZy5NWt6HCMLPwYzUO40IRn1jYilCVzaIMPLfa13CdHAzibTD6Gv/llUcvqktnPV37z5QjTew==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797009335; x=1797614135; i=markus.elfring@web.de;
	bh=iP3MY1jKxJHJhSR9zEAlHvp/DvaV8WiqTx1ydFJeITo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=moWR9U53Ow47UifUgrDslI0SG0rhlzHZYo+/WgTAn1OAc6sJdBqYGv9QGPhbnnQ/
	 OZnBjXHr3j61LHR+Xg8h8szqWHyHwqnurFRXmWRnt2SCQCkiRJuMv+WtMFQZ3dO+R
	 o7GGw/v3/RFVk0CijPU1ZX6ERmZ29YWUg/hT9Ptt4r3G/7v40pQMP4qeZAtsIknSt
	 8y22pe7Ocf9y61XGRBgslHzPWWCUTMFhB6E1/QZ/QI/wfZ1x21sUs4Rvv3cvuCZ7B
	 HHLuMKnZkEP+qro++15WPIytqS/O9yPIxP+VbxyEjGvzfZgxQMXkzLvnnSpVOliLF
	 mpMZqCL9+TClXdFjQQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mf3qK-1y5MI101Iw-00gUf6; Fri, 11
 Dec 2026 18:15:35 +0100
Message-ID: <b9db5a1c-1b9e-40f5-bbde-b33f1849974e@web.de>
Date: Fri, 11 Dec 2026 18:15:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
To: Fil Dunsky <filipp.dunsky@gmail.com>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Richard Weinberger <richard@nod.at>,
 Rob Herring <robh@kernel.org>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
 <20261209-b4-cs7542-nand-v14-3-4f422ea36109@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261209-b4-cs7542-nand-v14-3-4f422ea36109@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kxktZe9uh/PloecqhviiA8YQh4K3w4aQDKfMH0y/f9P/gDMTnwC
 rnnbNLrMv17bbpTQU+EIvTuoDcnMmvywVhN6EY7J0KsWGBbp8hG3Yfw32tVpTNjEJdNiQFq
 OyIbDvCTzCnInEOFY0+HJUYPB2EH+jPNdCbpIVyHTZLbTZmV9vYnPnZ3K4vvPUTU0XcWPSv
 XkWgQJALXCQ+MJAXqDuGQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:50nzBYEnjeI=;p0tc1QEucnvE8fZUtOflgzY2+pj
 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

=E2=80=A6
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,903 @@
=E2=80=A6
> +module_platform_driver(cs752x_nand_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("NAND flash driver for Cortina CS7542");
> +MODULE_ALIAS("platform:cs752x_nand");
How do you think about to add any calls of the macro =E2=80=9CMODULE_AUTHO=
R=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/module.h#L2=
33-L236

Regards,
Markus
