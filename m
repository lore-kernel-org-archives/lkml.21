Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384304;
	b=XhnBwXqU6cE5OTi9uF+/fv1PvdA13h+ykLu22u8TTE+P9ac45EqfyphXk49onwIva/IU
	 zf/zhjMa20tJ+3C40XyGh6nomgusqkWMaMl/OV6fWIY/HjZLy4yTsGecDaW0ZWhr3R+Ew
	 iv+fCFhWjnTgHGwa/sh0rz0kV5Ji0HrVvk70EA/jRoOFnxLD8nUXZ0dngM13/FmCf3Ckc
	 FlL6fDFlBgE0nGXPSc5FFMwBaQEToR93lRu7g5A6VTE3BcmYVUectsI/FgGBDCFTR8Z70
	 c1E8yW2QJgjkgM2YRJs9z2Lxo4yTxn/h2lCuFS2TKrbXsvYwd5qR0z9Q7FvyZC/3+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384304;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=a/bepuZTe7s1HUAMyIgOqjm2XUI8jV1LZIGdLcZIDEQ=;
	b=J4ZaCZNDaCMi9928HzvDW2lljjM94mnderVUovMRIreHu0PB4zGd7flJvRevTUN60ya6
	 GYou4jZRWOlRLyAXMN6sJD1sNh7nXmqs53KERd8gNcIdYg3+TryKvMj2FDCAi2t/D2Gg/
	 l1aAOu25isD6Ed6jNMVX7lzOD6W4zhKxAoAjz0apwz30xQHUwrZXAHnc8UTEHMTThguwG
	 VHa0xs3MOAYpgzaFujMBCTH+4veFWMNfwa+tCPH8vrTOvidpgPwEpEA4aGUueniSMSom3
	 8pzBOJyYS1dtDuJjTIE0XYOxnfcvnAKc4T4rvmkWHN76rdmpCxZFkyoZq2ngp8v65BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=C7SdrAbk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0289F606A31D;
	Wed, 16 Dec 2026 01:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0289F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=C7SdrAbk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG1OelT6354866, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797384280; bh=a/bepuZTe7s1HUAMyIgOqjm2XUI8jV1LZIGdLcZIDEQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=C7SdrAbkmD7rPjBcWxVEQ55wkk77dKtRUbydu7nR1BOJPxSjrLLumOT7rILDZnoKp
	 LqvadMGXrW4Au2gry1XBOUOoLrHjCjUKcGQe3ngoMBWKxuNCeuMNNc+NUMPTio6Kb9
	 z6kCWQtSFMBNw2VkEGiOWPyr9qGpCBH6ZsqjHtq5msrnNkewWmMdybv+yVwqT+pceK
	 23BsKQAlPKEDx0FyDeJtVqxim4FqCM0nov/2LD/tu763e/FZ0mTbg6DJKspZ6MQhXS
	 5dYOaZsu0NvJQa64cSwaO+jP/ZTNV7hq7LD8HRvI5LIhJYqdB0lMCqXgyMUG+8qqYE
	 CSZZ29uKkNhSw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG1OelT6354866
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 09:24:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:24:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:24:38 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Andreas Kemnade <andreas@kemnade.info>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "hns@goldelico.com" <hns@goldelico.com>
Subject: RE: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Thread-Topic: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Thread-Index: AQHdi+T62bq0cfl0Hke6FkUSBkjeVLdcTeOAgAA4+wCAABRbgIAAp+kAgAGc5PA=
Date: Wed, 16 Dec 2026 01:24:37 +0000
Message-ID: <ce3f126c631347ac8d9e2e29c4b5fea5@realtek.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
	<86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
	<20261214223048.73385bef@kemnade.info>
	<8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
 <20261215094438.5e24f6f9@kemnade.info>
In-Reply-To: <20261215094438.5e24f6f9@kemnade.info>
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
> On Tue, 15 Dec 2026 00:43:39 +0200
> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>=20
> > On 14/12/2026 23:30, Andreas Kemnade wrote:
> > > On Mon, 14 Dec 2026 20:06:51 +0200
> > > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> > >
> > >> On 14/12/2026 18:04, Andreas Kemnade wrote:
> > >>> Most of the code can be reused to support SDIO cards with the same
> > >>> chip but having s in the end to indicate SDIO instead of u for USB.
> > >>> There are several SDIO chips which are only supported by out-of-tre=
e
> > >>> drivers. This driver seems to be the most promising place to add th=
em.
> > >>>
> > >>> As an information source was
> > >>> https://github.com/jwrdegoede/rtl8189ES_linux.git
> > >>> used. Testing was done with the Kobo Clara HD. containing
> > >>> a 8189F. In the the above-mentioned driver it is treated as equal
> > >>> to the 8188F. Tested was association with a WPA3 accesspoint and an
> > >>> unencrypted access point, iperf in both directions, system upgrade,
> > >>> pings with differnt payloads.
> > >>>
> > >>> A RTL8188EU stick was used for regression testing, Performance
> > >>> was comparable.
> > >>>
> > >>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
> > >>> rtlwifi/rtl8188fufw.bin was used. No hint about using different fir=
mware
> > >>> on USB vs SDIO variants was found in the above-mentioned source.
> > >>>
> > >>> Development process:
> > >>> Initial implementation was done using ChatGPT under the author's
> > >>> supervision, pointing it to the above-mentioned driver, the commits
> > >>> reviewed, After that some manual bugfixing and rework was done. Fin=
al
> > >>> commit messages were written without such assistance.
> > >>>
> > >>> This is RFC, before any further cleanup I would like to know whethe=
r I
> > >>> am on the right track and SDIO is generally accepted in this driver=
.
> > >>
> > >> rtw88 is a better driver and RTL8188F is pretty similar to other chi=
ps
> > >> it already supports (RTL8703B, RTL8723B).
> > >>
> > > I had my head into 8188f.c, so I am practically producing derived wor=
k
> > > of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
> > > requiring that for new files there?
> >
> > I don't remember, but all the files contributed by community members
> > have the same dual license as the other files.
> >
> The point is, BSD allows binary-only redistribution, so if I take GPL
> code from the rtl8xxxu driver and put it under Dual BSD/GPL and then
> someone to reuse it under BSD-only License and then only binaries get
> redistributed.
> So then we have the a GPL violation.
> The only clean way out would be to have permission from all major
> copyright holders in that rtl8xxxu driver.
> Even the above-mentioned driver which is a deriviate of the vendor
> driver, is GPL v2.

I think we can mark new files to rtw88 as BSD/GPL dual license. This is
the policy Realtek wants.=20

Ping-Ke


