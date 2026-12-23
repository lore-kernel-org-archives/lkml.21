Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798065563;
	b=KkPpsckOgBlFviGOSbEv5CMfKUqNAUJS8kHT1w8+0GeDfi2OJifvgrChjvgs4PedjzAB
	 oCjIJeD4lqR3wVVnk10sFk+VJZXpsFawCgBlsrkTaj5vIvhr/aNzUU+2EqCNwImaZ80u4
	 +wILyAobGYUxOGUBgfsRaepswrBckA2HrOVqbARcV386L5hAhveN3SbBtsQuozZlTzra7
	 7evVxLvXacCXy0vKVgeKGAfXHUWu/3yUTa8M1jYnt2op6gXH+5Yye2gxOHUOces6Twbg5
	 m4tuWJxdISc1BfPpldE1ZYFwgLKFy6sCX9QdWQqv2PKed5Fm/BRF10J39+TBA1N1vJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065563;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:User-Agent:X-Mailer;
	bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=;
	b=davpJGwGVy7UP873JilWSEUGdl5pI1pmsyTUBrPfD6+GeLnr2N6aiGKgwAeZEwg8SCzF
	 Rn72irbJPfztikRjmJTxkWGo2dGVEljd6Lk5MFfaldQTf0ERbYh0+Mga6sNMIdw8bIG0o
	 gv+w5TIL1o13ewtw03ykDBfDZxyxQ5113xt5L5sqncSc3c31weGTT/Ofa6aDH9Xu4908o
	 6Y2ZQOOWpeNDQkpk5vNBIGYRHtTZbRL7jM6l+/y8OinPqX6bxyI4ynr18y7+Ose3xiQHL
	 QVr8UBJ+QW1Jq+zT/Mp1NCq4dyCoZtChMQzhbY/EcuhIUaQOXAEQ2U4VWGFJmNFk0bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=WtOgEVA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66A4606A31A;
	Wed, 23 Dec 2026 22:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=WtOgEVA5
ARC-Seal: i=1; a=rsa-sha256; t=1798065534; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=aRtQ1zGt22MuNUsKz80aVIRpKpaha4IztL/tPda8QKL3e2iLgPMIyfASHIJOA67fqxU7DMRDqVP8+XrQlaWLeEIDJ/emJiSjicl9UkVxEPt6BuP5JQ7itspQeS57QySFM1OeHVOmizB1Q2S4VQ410doW0bMV/rxsN303loSoeXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798065534; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=; 
	b=jn9AN0n+HYlrrSq3lwMgzTlOBmPD+SJgwawnBoV73ZvGeLv7o1iLWoVW9OFjA12urNzgMFOTe5jrkrTGpQSvSYMitn2D4txJY/JFDM82wURjmgG7hDSOQlbA7ZC90BVE51c3xyqhOJH+GL15zdW7YFJVMvFz5k3VLq1C2891Ezo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=WtOgEVA5mBeSWfYlv8lKwfVHjMjdn2E13+FWhKu5lxbAZ4tNer8wP0vjU3wFt25d9Vf6Xk7MRH66JPW2Ksj9h5hcv/zp4IbfOxM9Ayl3x6fjPAuV7PwDnX3ztjHgArLHgT8rHJfQAKIAcnbbxNSvfAPlOSkISHP82bAB7WXAzXU=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798065532842804.3253082350817; Wed, 23 Dec 2026 23:38:52 +0100 (CET)
Date: Wed, 23 Dec 2026 23:38:52 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Will Martindale" <wmartindale@gmail.com>
Cc: "Florian Fainelli" <florian.fainelli@broadcom.com>,
	"Stefan Wahren" <wahrenst@gmx.net>,
	<bcm-kernel-feedback-list@broadcom.com>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-rpi-kernel@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Message-ID: <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
Subject: Re: [PATCH 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the
 Wi-Fi and Bluetooth addresses
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Hi Will,

I tested both patches together on a D0 board, which your cover letter
says you could not boot.

Board:  Raspberry Pi 5 Model B Rev 1.1 (2 GB, BCM2712 D0),
        bootloader 2026-01-21
Kernel: linux-next next-20261221, bcm2712-d-rpi-5-b.dtb, loaded by the
        Raspberry Pi bootloader without EDK2

Same kernel image for both boots:

  unpatched: Wi-Fi is b8:27:eb:74:f2:6c. The Bluetooth driver reports
             the default address 43:45:c0:00:1f:ac and BlueZ lists no
             controller.

  patched:   the bootloader fills in both properties. Wi-Fi has the
             board's own address (Ethernet + 1). Bluetooth powers on
             with the board's own address (Ethernet + 2).

I checked the addresses and that the Bluetooth controller powers on. I
did not connect to a Wi-Fi network or pair a device.

Tested-by: Luciano Nery <luciano@lucianonery.dev>

Thanks,
Luciano


