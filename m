Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078761;
	b=FBr8i8QsEd0sOjxWI3jyWKJAf/ix0FjU4u2Q/WUNuWsrqvoGGV/W16RozCnrRxFQzqgU
	 lsWGHoLxqc6nuotI1afoaRRYEkxDcxRvrjW6HdHTj9eZ5ovJ2pZVoVvoGN76gUDfp2ufI
	 j21MCJcrDZYrGUQ7XJp+bqQm5ymDRFrJY5v4Cb2BXRjFARdpsy5rZgxC8To/ufjuN5v+b
	 PYrxtYlocFgXOn7BaIHlhWKMTQAZKKVq7DtbBknz+OKFo5+sqvbvEjrns3hXtscnyUBp2
	 m7HpvPZ4sLLQZBC0niKAROIcj+oHSgMN69TQJURf18qzyqFabvsnEVDsBK/VxxvkvHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078761;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ppBLlQbVV5+TsNh8r8+7Pzjz3gE3bLltfs9ydBiN1fE=;
	b=ZhAcgjHtmA2xalSZbFXjBZWHXTkWoZol8roklJalXv9KMxPUrgbYal3fljqn+VGDNoVt
	 Fn8L4PurXg54VU+A3uxTF/o8HaIUfrV/0p0EctvBCwdGopTENP7is7W2W9oSVkKNfhGPk
	 BJKIiA+u/FtQMEU3HJC0yaXxKfKFzWjgECfHn92eSaKxPubwrfBDSPxT205T+z56+mM7a
	 ddS35Tk0Bb1uj+Jo+WGjyVaYOghTpZy3ar8fUI9Kif8yg9vzuHM4WdVDKVOZSjMKfW4YP
	 +Y4SKgsmzVci/5Mg7XOPgCAIbHYQPJU4YoC/8oDmyDKgPi+V9QAG3KgbJnJIXU7m5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=WEf2VdMw;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2663606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2663606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=WEf2VdMw
DKIM2-Signature:  i=1; m=1; t=1797078758;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:q0VkppSwzgh9iljtWTzQoUO5BJXz
   Gw8Yy2iXzAOngcQ8HMNjozCu73ojgJAo+UYLzniut24fIgykWEphE4EtyuAX7iSDxgsHh361zV9
   2WKhLJMRxtDDNFr70l2OVqzMUC8rGHXue6JZalBtC+C1aNmoirxj+IwOa1RD8EVq3rdyf1yKGgh
   vGpK4JxkpQbbv/rilIbUrASaaXRItJ6CYgoUr9GT7GYTSqYjtEiSNgze07em9ZfhQiZfCt4cGC3
   HlW6Ux1dWC8C2xYLA3qaRa/qQLaHxwQb2llTJCtm6hYqn7Yjcwytq6KN3xLiP88RkXW3mbx+psR
   bJn4r79YRvzILQ==;
Message-Instance:  m=1;
 h=sha256:
   l6noatm+WuqZwL9eC5y/vVAoh3gfywKxeD98wZmRc20=:
   ppBLlQbVV5+TsNh8r8+7Pzjz3gE3bLltfs9ydBiN1fE=,
  sha512:
   JcSGadMdF5MflyPBHgTgwp4K4hL5ZNbTfSk1/qjv1/mG4IFfpNicTh2P6pdnmSrmo20VP5VdNzd1NzlL9KLjjw==:
   zzThFQJ4ayIzwL5x2ji4PMoBW3gBtd4ZvbV/NrJb2JmMFK+HitH1EwBp+TFCX5P00haHL8JG3UoB7yO5RonHrA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797078742; x=1797683542; i=markus.elfring@web.de;
	bh=ppBLlQbVV5+TsNh8r8+7Pzjz3gE3bLltfs9ydBiN1fE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=WEf2VdMwMwyh2M8SR8LCvvvpm9nNd1/7An9WLyBkernkNLs8p/IQWuLyq2yQN9M8
	 SzrKwDuAARqxXo1KZ7mZTit0FxgEx900thc2fGT+6CNQydoKTz/3qtE6xcC69iQtO
	 DKQJDtvsUyA5e121Q/t8OJik7tFtmHgKHsOcvA8BuR4whA3WhHKg/xE01QIT4gFMU
	 VxLzpjOnTrFNetjxLpp7+BenPE3PVoIO0ErIsHGdyDdfH9KtaM+d2SSmAqRS3T0IB
	 ULqqsQoI2OFIeESnPfyGxYGrmk9SNR8mNfFyFv2CZfe/qSC9y2jIa6M1blL8mcjCy
	 L8RnXs4lrcvDNB0N1A==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MBjIG-1xhoKY2F8G-00C8JG; Sat, 12
 Dec 2026 13:32:22 +0100
Message-ID: <7daa3797-de7e-4d81-994c-bfff51881c64@web.de>
Date: Sat, 12 Dec 2026 13:32:20 +0100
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
To: Paul Louvel <paul.louvel@bootlin.com>, linux-edac@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 Borislav Petkov <bp@alien8.de>, Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Magnus Damm
 <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
 Tony Luck <tony.luck@intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Herve Codina <herve.codina@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261211-paul-v7-3-rc1-edac-v10-2-675d2252772a@bootlin.com>
Subject: Re: [PATCH v10 2/3] EDAC/cadence: Add Cadence DDR EDAC driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-2-675d2252772a@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uu6N3804a5A4OMyPFvUEiEYm0w2nQFLp3M2eLC0z6ZILp2SJRml
 HqQr85O4Z7gwa5kz5pqaCnMk6PnY1BMvUs0sSySo+pddJ4iYbMrifZ6e15CESdK09HwhY0s
 ekJFnWneeoitWYQfLoLrMwdybO/EpQ/F+GBW4/8w5RclpxYtsEQ47+kpVKFjp1bM85t7cL5
 3humkKjYxFofXqH0Nnf0g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:JoXjt5lwO10=;eYPvCMkmpHSG1BKZnG/FpZZDmqp
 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
 kUTqwQTh36/phEKCRJnAFOEbg6Bg4AVPf

=E2=80=A6
> +++ b/drivers/edac/cadence_edac.c
> @@ -0,0 +1,380 @@
=E2=80=A6
> +module_platform_driver(mc_edac_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Renesas Electronics Europe Ltd.");

Would any other categorisation be more appropriate for such information?
Will any refinements become more helpful accordingly?


> +MODULE_AUTHOR("Paul Louvel <paul.louvel@bootlin.com>");
> +MODULE_DESCRIPTION("EDAC driver for Cadence DDR controller");


Regards,
Markus
