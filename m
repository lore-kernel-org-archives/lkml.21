Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444983;
	b=sVhobXyqGB4iRB9tDIg9hFXyBmSIOJ38aV2PPqgtQhYRMzz5GMxLDf/0HH3kd6TeKahQ
	 iEdtqBomF1jBaAU/msRc3E82dxfNMQN8Qn+N9+v8rji1GHzzZ3kqsjgTNAwqfdwTSLYkA
	 VOfuuNaVZTYG5bB/XUObgiqHDX7BMYdyC2/eUOPQ2S+O2Kiyne2XIz965Smolw8iQzSeq
	 mWx//HsOAy5324wO9dO9cCDP9t3wr76ughLfVA+NPOk7jnmOGd/d/DLfgBeQj8NuZOPPm
	 gED2/xocm1LFfPri68+1Jhy58LZHKI+spmBLcl59FMGzn3FE1pvNfcnlv/XpCHtYTtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444983;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GBJS+K/4vdbTiGtJX1V9oAaZ7g9nM5+LMGhVfTOSTx0=;
	b=YBUDQWCLcoTFe8MncFd8x/mxCmNRAnDsmin8r46y+KQ1JlyEwKJtM/FxPZulmARWFndD
	 Zp8fKH+n3/Dc2dqqX/RF3lU7jxw94LTPOnJcu27tt+mNdMoC4FkKCxC7TyRtgAyEKlJCt
	 tGpc+Nq1HFsje1xGYaXzcBHzF2Wy9nSKlHgoLp0HlPa0p9dOyoBpLpJEC1DNMBvmKX6A2
	 Bo6ZPedvmCJSBJnx0VwNiWMZAC7FRP2Y2j/y5yfcy9egmTfkAfhPPvwMOQCU3YkvE+CGn
	 +V1qoh5AfH7ULTPnk+3xSUl9/uHHXS5LfbLF6hEg5jpKzkSQ1JaUiC2vrPVuPI7VZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SDJLxtQp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1304606A31F;
	Mon, 28 Dec 2026 08:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1304606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SDJLxtQp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS82wq262277119, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798444978; bh=GBJS+K/4vdbTiGtJX1V9oAaZ7g9nM5+LMGhVfTOSTx0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SDJLxtQp5NpsgSAl79/JsUxOaWjsm+D8dWzXVNDK+fxtfCkdRqMU+OTfYguFIrA04
	 OENiSrIjdttE3HDETthTl5xrEEtGyxUxRwSfYF6zUih/7CTKZP83KI86CVVhSY3qcI
	 r1UKWOz3xrYQ4CyGaspguQSDiYO8SrimPvPqGftQMWhm7b3VoZNf0Jp9hxno2JcJPL
	 50YH88q6GuvrPmcB4aqDmsJI+g+648K+28k4pqXEDxI6xn4eokL4FmBgS24/AKQJ09
	 qN7snClv2ZKv3hucHb9CPJAjpOK8j/xRPytfe4oHRJKaMLE3LCsnBldRpdxCo6YAOT
	 snCk+Qdcemxww==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS82wq262277119
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 16:02:58 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:02:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:02:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 16:02:58 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency
 offset as a signed value
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency
 offset as a signed value
Thread-Index: AQHdlkUn6Piq9m5XUkCHaFcLD31SGrdyFegQ
Date: Mon, 28 Dec 2026 08:02:58 +0000
Message-ID: <990407bed2fb4c2096dc7e659c8ecdc5@realtek.com>
References: <20261227205916.6023-1-i.t.akhmetshin@gmail.com>
In-Reply-To: <20261227205916.6023-1-i.t.akhmetshin@gmail.com>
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

Igor Akhmetshin <i.t.akhmetshin@gmail.com> wrote:
> The PHY status reports the carrier frequency offset of each path as a
> signed byte, but path_cfotail[] is declared as u8 and is widened to an in=
t
> without a cast to s8. A small negative offset therefore turns into a larg=
e
> positive one: -3 (about -7 kHz) is read as 253 (about +617 kHz).
>=20
> rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and mov=
es
> the crystal trim to its maximum, away from the frequency of the AP.
>=20
> Cast the value to s8.
>=20
> Found by reading the code. Tested on a router with an RTL8192EE
> (big-endian MIPS, Linux 6.18) as a station, together with other rtlwifi
> fixes: the connection is stable.
>=20
> Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the=
 regular tree")
> Assisted-by: Claude:claude-opus-5-6

No need this tag.

> Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
> b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
> index 658591b..9652da6 100644
> --- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
> +++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
> @@ -191,7 +191,7 @@ static void _rtl92ee_query_rxphystatus(struct ieee802=
11_hw *hw,
>                 if (bpacket_match_bssid) {
>                         for (i =3D RF90_PATH_A; i <=3D RF90_PATH_B; i++)
>                                 rtl_priv(hw)->dm.cfo_tail[i] =3D
> -                                       (int)p_phystrpt->path_cfotail[i];
> +                                       (s8)p_phystrpt->path_cfotail[i];

By grep results:

drivers/net/wireless/realtek/rtlwifi$ git grep path_cfotail
rtl8188ee/trx.h:        u8      path_cfotail[2];
rtl8192ee/trx.c:                                        (int)p_phystrpt->pa=
th_cfotail[i];
rtl8192ee/trx.h:        u8 path_cfotail[2];
rtl8723be/trx.c:                                        (int)p_phystrpt->pa=
th_cfotail[i];
rtl8723be/trx.h:        s8 path_cfotail[2];

I'd prefer to change type of all 'path_cfotail' to 's8'.

>=20
>                         if (rtl_priv(hw)->dm.packet_count =3D=3D 0xffffff=
ff)
>                                 rtl_priv(hw)->dm.packet_count =3D 0;

pw-bot: cr

