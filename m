Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902832;
	b=vyyPUx/X7z9kCdFmLsP/PDJ5v3oZgVtxrRuGYOacTe4oWb7lFPCpTnaIODWGcO6ddblp
	 TKgCP5J+aoYh6ta4Zsy+D5lGP4ksN6v+cAFYmSN/5pYQetnrp/SGngAXTKwOQmeiKH9Km
	 36rrXVna4+Rk2ReiSKr9R+0UauPT4dI/SvMxX0aIOfZvnvrwT7swt5MGVSJ9RuaBrXoTx
	 Pk9f67b7vGie9/UQjXwZBTqaJOAYnbaM9KDq4YvXelk+KDOtKH13oBwSaHngGPdzX3RtC
	 /aVAL32Rmzewghcy3C7ntnvpzUY+ddKLqWCk6WCENvI0dalc8pVZOZX4c6d6QrHLs3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902832;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UuoFI3YdKLAzdBZMSNNBjkCwpodTSSnm5sr/66g5b2U=;
	b=TeSnVoHr6pWJErj1do3oAnZ6gYIMBwqbNinmj5W0uA3VnhZSM2dgu1alVKtNoLPjJKod
	 Lj0TxQpjI5TSqL9Y+serU0N9oUv3V8ozwp1MF77ohxG3Ck2Uxt55HSBlU/klagkNtbeB3
	 FknTTZ+/JeA0GNbmtz3Yu7YuOVTkxRxlJhJ3h0y8JgQQycpWGA0138D+2cK5bhGbhlLmJ
	 MjMU0g6NAFOHCKbd7v+wwSySt/m0DA/yDjuSSsQNqTQDqKTErAPo/puX5S9sXAFo1nEY2
	 IWW0TpzoiQoMUdL9BnIz9j3iDuKA8142vLsQYX/U+hywRZphx8fi2OjqDqAYLXduCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oPIjRmgU;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE52606A31A;
	Tue, 22 Dec 2026 01:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oPIjRmgU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM1Qm7xA1283073, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797902809; bh=UuoFI3YdKLAzdBZMSNNBjkCwpodTSSnm5sr/66g5b2U=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=oPIjRmgU3A5yzRFVeHlUao1++Wah/ESupDHLB9xW4Ef9xIQOMlRjfJOazZqRLAOie
	 wXf2+MCjyoIH8hSv6C4S0L5DP+nbjdBnFE+0R377RtUdSkLZhnew2df7n19DuwBbDU
	 O1C87E4gvql6HvudnKJOXNJ6rR7qGqw2c5Qeda5RibkViix1HilB+xsy6TRJMlj8m0
	 G4MnJBmQ4b1ajMk0zqNgpz+SPXVIhr7Ume80Ue1sOR1NOGHfZcgvi1LtSD3pU8ciS8
	 m0O9ujybx2zslIdkaHwcm56JTWg2y1HYO89IpXn/ylFNG0XStgChM4HBwr5XK3dhwk
	 oinslsJt0gZ1w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM1Qm7xA1283073
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 09:26:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:26:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 09:26:48 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Andreas Kemnade <andreas@kemnade.info>
CC: Bitterblue Smith <rtl8821cerfe2@gmail.com>, Jes Sorensen
	<Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "hns@goldelico.com" <hns@goldelico.com>
Subject: RE: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Thread-Topic: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Thread-Index: AQHdi+T62bq0cfl0Hke6FkUSBkjeVLdcTeOAgAA4+wCAABRbgIAAp+kAgAGc5PCAB/PWAIABekDg
Date: Tue, 22 Dec 2026 01:26:48 +0000
Message-ID: <4ec9b2efcf824ed5bc4c86813ba0f462@realtek.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
	<86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
	<20261214223048.73385bef@kemnade.info>
	<8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
	<20261215094438.5e24f6f9@kemnade.info>
	<ce3f126c631347ac8d9e2e29c4b5fea5@realtek.com>
 <20261221114858.615b981b@kemnade.info>
In-Reply-To: <20261221114858.615b981b@kemnade.info>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Andreas Kemnade <andreas@kemnade.info> wrote:
> On Wed, 16 Dec 2026 01:24:37 +0000
> Ping-Ke Shih <pkshih@realtek.com> wrote:
>=20
> > Andreas Kemnade <andreas@kemnade.info> wrote:
> > > On Tue, 15 Dec 2026 00:43:39 +0200
> > > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> > >
> > > > On 14/12/2026 23:30, Andreas Kemnade wrote:
> > > > > On Mon, 14 Dec 2026 20:06:51 +0200
> > > > > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> > > > >
> > > > >> On 14/12/2026 18:04, Andreas Kemnade wrote:
> > > > >>> Most of the code can be reused to support SDIO cards with the s=
ame
> > > > >>> chip but having s in the end to indicate SDIO instead of u for =
USB.
> > > > >>> There are several SDIO chips which are only supported by out-of=
-tree
> > > > >>> drivers. This driver seems to be the most promising place to ad=
d them.
> > > > >>>
> > > > >>> As an information source was
> > > > >>> https://github.com/jwrdegoede/rtl8189ES_linux.git
> > > > >>> used. Testing was done with the Kobo Clara HD. containing
> > > > >>> a 8189F. In the the above-mentioned driver it is treated as equ=
al
> > > > >>> to the 8188F. Tested was association with a WPA3 accesspoint an=
d an
> > > > >>> unencrypted access point, iperf in both directions, system upgr=
ade,
> > > > >>> pings with differnt payloads.
> > > > >>>
> > > > >>> A RTL8188EU stick was used for regression testing, Performance
> > > > >>> was comparable.
> > > > >>>
> > > > >>> Regarding firmware: On the Kobo Clara HD the linux-firmware fil=
e
> > > > >>> rtlwifi/rtl8188fufw.bin was used. No hint about using different=
 firmware
> > > > >>> on USB vs SDIO variants was found in the above-mentioned source=
.
> > > > >>>
> > > > >>> Development process:
> > > > >>> Initial implementation was done using ChatGPT under the author'=
s
> > > > >>> supervision, pointing it to the above-mentioned driver, the com=
mits
> > > > >>> reviewed, After that some manual bugfixing and rework was done.=
 Final
> > > > >>> commit messages were written without such assistance.
> > > > >>>
> > > > >>> This is RFC, before any further cleanup I would like to know wh=
ether I
> > > > >>> am on the right track and SDIO is generally accepted in this dr=
iver.
> > > > >>
> > > > >> rtw88 is a better driver and RTL8188F is pretty similar to other=
 chips
> > > > >> it already supports (RTL8703B, RTL8723B).
> > > > >>
> > > > > I had my head into 8188f.c, so I am practically producing derived=
 work
> > > > > of it. rtw88 files have BSD/GPL dual licensing. Is there any poli=
cy
> > > > > requiring that for new files there?
> > > >
> > > > I don't remember, but all the files contributed by community member=
s
> > > > have the same dual license as the other files.
> > > >
> > > The point is, BSD allows binary-only redistribution, so if I take GPL
> > > code from the rtl8xxxu driver and put it under Dual BSD/GPL and then
> > > someone to reuse it under BSD-only License and then only binaries get
> > > redistributed.
> > > So then we have the a GPL violation.
> > > The only clean way out would be to have permission from all major
> > > copyright holders in that rtl8xxxu driver.
> > > Even the above-mentioned driver which is a deriviate of the vendor
> > > driver, is GPL v2.
> >
> > I think we can mark new files to rtw88 as BSD/GPL dual license. This is
> > the policy Realtek wants.
> >
> You do not address my legal concerns.
>=20
> I for myself do not object against BSD/GPL dual license. But I cannot say
> so regarding the rights of others involved. In my understanding everyone
> whose code ends into the final patch must agree or have compatible licens=
es.

I'm not a lawyer to clarify your concern.=20

>=20
> In this case it might be just code from Realtek involved, so it might be
> a simple issue.

This is my point that rtl8xxxu also comes from Realtek, so I think applying
to BSD/GPL policy is fine.=20


