Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177064;
	b=T6XqSbPbfGKLOeVhDTmILv8s73S30CC9K5w/5RTXFht0Bohg39cg7I82OO+UnEGvYT5U
	 NMzgQAIb8D/qivaHfFJvckqpTtKbJ4ENeCy0D+X6aM3RavsePCGj6r0/tKa1yH0uTKyNM
	 HK8JU+iwFCKNt/S9df5YB9HKPCGJ/D76MFTxHrXsQRvpixUS0f5iHj42FTs7rH29yysb/
	 6EyzVhv3zd/xAH0saONKEh2iccBfc9K1wD1Rxf+3If+Ml3Jmft7zcth8RPqQzNRiTl7Hh
	 iAPCcJHxyoj8sFozoXovDosCNSACwp7YNdpspMY2LnppYRkqWmy3W1Pe2hQiL+8XHlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177064;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wurjpQ024diW9ZVkXg2t3/fKskQ7IR++7STmwHpwCzg=;
	b=2312gqTdeqOAt9dJSfT6HoYz5nU+yYn346mZYuw2k0tXgUSkRsGY2SIMh2o7UHJIw5vV
	 fU3X2yVSnhbdws+iglj9fDlnwKT8ng708HcjuwiWzoFgIqTYzpxzBwpJAn1fzw4P+KBcE
	 AczFMn8FJRWFvHohzI0KSfz8GpQQSNir8rJKzJjRzQkl8jHgffJfpgDkbVJzLHJCN+5Vo
	 vVefwfFwTElvsQhhQtp4v7lj20WkQqPIrwNnG6fSLMt81MVHX+8TkcUgXDeeMr+D3/wcC
	 yKQpo+IIqQFBBc7nJeGv7JSn5Vb3phjtLGfFUmdNsmQSWskSwBrtERJohgZYmj60ULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="e8v/mTTU";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E75C606A31A;
	Wed,  2 Dec 2026 02:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E75C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=e8v/mTTU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B222U4z8581563, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796176950; bh=wurjpQ024diW9ZVkXg2t3/fKskQ7IR++7STmwHpwCzg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=e8v/mTTUENccdAmA5iR11Ato4hdetErlhvx35h/qbsEvLbX9FwwxdYGQtMrtUoHEa
	 N6cVRLr38Vu2i8nyWNsOtckjMbidGlLAxGmb8cV/To8iTcQhYA70irN5Ek5EZ1XeCt
	 VxnombkemDyrl7nNoJ9iVYla55lAAfV4jR+mDYjH8PTu55rqrvBdV1zdR6UqbE6wEy
	 2Gf4IqDCIN1vPmh1CHdz7aOwp5UgXqSfuozbN/4B7rHlkDTBXLwu7CdY/OpGIylzbX
	 YS5g8RF/mnmGYAIvputZ+mcXTIg/n+s6Tr0vPhn40Dime5zouxCENYE5PYNRm6SH9e
	 6rrGGDMx+8Cow==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B222U4z8581563
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:02:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:02:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:02:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Leonard Lausen <leonard@lausen.nl>
CC: Luka Gejak <luka.gejak@linux.dev>, =?iso-8859-1?Q?David_H=E4rdeman?=
	<david@hardeman.nu>, Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner
	<heiko@sntech.de>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-rockchip@lists.infradead.org"
	<linux-rockchip@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next v5 1/2] wifi: rtw88: 8822c: filter
 hardware-handled control frames on SDIO
Thread-Topic: [PATCH rtw-next v5 1/2] wifi: rtw88: 8822c: filter
 hardware-handled control frames on SDIO
Thread-Index: AQHdfdlw1ILBDQo5406c+H3w22ZgY7dJBU6A
Date: Wed, 2 Dec 2026 02:02:26 +0000
Message-ID: <11cec312a95045d8a5494150fa39258a@realtek.com>
References: <20261126190734.1151883-1-leonard@lausen.nl>
 <20261126190734.1151883-2-leonard@lausen.nl>
In-Reply-To: <20261126190734.1151883-2-leonard@lausen.nl>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-1"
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

Leonard Lausen <leonard@lausen.nl> wrote:
> RTL8822C forwards every control-frame subtype to the host by default.
> ACK, Block Ack, RTS and CTS frames are handled by hardware, but forwardin=
g
> them also adds small SDIO transfers to the data path.
>=20
> Clear these four subtypes from the normal SDIO RX filter, retaining BAR,
> PS-Poll and the remaining subtypes. Cache the current FIF_CONTROL request
> separately from that default, using the full requested flags even when
> changed_flags does not contain FIF_CONTROL.
>=20
> Use a shared writer in filter configuration, every chip initializer and
> both beamforming paths. This keeps the monitor override across IPS wake,
> MAC reinitialization and beamforming, while removing the request restores
> the current normal filter.
>=20
> Limit the reduced default to SDIO, where profiling identified this
> overhead. PCIe and USB receive paths have not been tested with it.
> FriendlyElec's RTL8822CS driver also filters control frames at startup;
> this change retains additional subtypes for mac80211.
>=20
> Link:
> https://github.com/friendlyarm/rtl8822cs/blob/c8b944a34bba2116fcdb060362b=
de40242bb87e5/hal/rtl8822
> c/rtl8822c_halinit.c

I don't think this should be a formal Link.=20

Just [1] + "the http link" followed by a blank line.=20

[...]

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> index 09315d23e2c40..8c4046cf65652 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
> @@ -2096,7 +2096,17 @@ static int rtw8822c_mac_init(struct rtw_dev *rtwde=
v)
>         rtw_write8(rtwdev, REG_WMAC_TRXPTCL_CTL_H  + 2, WLAN_BAR_ACK_TYPE=
);
>         rtw_write16(rtwdev, REG_RXFLTMAP0, WLAN_RX_FILTER0);
>         rtwdev->hal.rxfltmap1 =3D WLAN_RX_FILTER1;
> -       rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
> +       if (rtw_hci_type(rtwdev) =3D=3D RTW_HCI_TYPE_SDIO) {

Recently, I saw many people are interested in monitor mode (plus injection)=
.
Will it be a problem to miss receive somethings?=20

> +               /*
> +                * Do not forward these control frames to mac80211; retai=
n BAR
> +                * and PS-Poll. The common writer preserves FIF_CONTROL r=
equests.
> +                */
> +               rtwdev->hal.rxfltmap1 &=3D ~(BIT_RXFLTMAP1_ACK |
> +                                          BIT_RXFLTMAP1_CTS |
> +                                          BIT_RXFLTMAP1_RTS |
> +                                          BIT_RXFLTMAP1_BACK);
> +       }
> +       rtw_update_rx_filter(rtwdev);
>         rtw_write16(rtwdev, REG_RXFLTMAP2, WLAN_RX_FILTER2);
>         rtw_write32(rtwdev, REG_RCR, WLAN_RCR_CFG);
>         rtw_write8(rtwdev, REG_RX_PKT_LIMIT, WLAN_RXPKT_MAX_SZ_512);


