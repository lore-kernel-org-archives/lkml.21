Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345357;
	b=K8Ope1A4aNzV8iGTRiypFsf1hVdQ4lz71XawDdh8Nqo2Rljfgjx9t9ZO8+iooAnT6y0Z
	 IJCU2So9Gi1Wt7yGTgNiYe73ZyuBPKKeJNc1JhNhfkk/8DkdBDVjr6zrLF/ZMKD9Ybcm0
	 gzAzSqwnAlcWPSPUug3YD+EGap7mnbH1+5xWTfzWJG+CcXzkkcyCWurzLk3ejGWVl5UF/
	 3a4vXtJHfbyyFM15JR+O5ROJ9Qk5muIhcQph9+mRxZYDJ5ZrNMLgCNyoqUhJifCi9bzjo
	 QMrkJm0Q1Q+WXC0+QSoHJcb+LatSMl9EuGgnuEmr328f95/36ELvnfV2FGDHWuE8J4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345357;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hv739HDeK3F65ot7f8RkIdyXBS8OUHQThj0anYqeGJc=;
	b=MJhcT8b15eOLCzR3aN4+miAN8HdExDIjxg1nO/0aW4HssuTVOBZwnISKqH+e1qVWwifG
	 F+Fe9s4XLadXNdJxYht9walJT/UwEUW5TOZCBObnSVpuifToY8REK/cbiPEMyOeFC2gEo
	 U0U1darFVeCCwKzX4mIrQcGps6sy3CpG4ITrzcYGftKBqQEI3u4LWlYDDnkKHEZ0adwh9
	 Juez7xaiWs2DBiCuIlfdUw0wNByqY5os2KBVDg7K76EbyuhUNlchYWixWWnsbxOye08uW
	 rl9cPzYRE3ZGk/OEV8rNwWQI3J7zDQyUo3O4jhxkKrdI29lQ2kkMiHuMO0srzEAYvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Tv9aDSPG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DDB606A322;
	Fri,  4 Dec 2026 00:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Tv9aDSPG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B40nBJl92400479, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796345351; bh=hv739HDeK3F65ot7f8RkIdyXBS8OUHQThj0anYqeGJc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Tv9aDSPGEIreJ+UKDwm3LUitfmzGfDzVg27dP4h/mHoYd0EUGwfmKGXcMl/lMAQVW
	 wn97hHe2OZCSLX+zRbQweeXZwGjhPs0p9TFRSlAuKXrGT8EnEL6DmaWNgR07abHa3g
	 FwQXhMcMp6vKHFndaseTHl6VxZI80Py7MXK6vXPHqoHiU1Zj9fs5m2R41CKVJ1BbHw
	 wSJ+tZrqmFtDXmkjNHgej+FV22D0GVIkG3xitZCaqRuc2sI4FE6Rnbnc8PgiHOOaVW
	 q+CzpAb1bgoTL9wUEga43BuEVoNv2agbVXqRmOMIlXvHB5DL44RDLSGshOU2iZjySX
	 tdvUt4f1qnc9Q==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B40nBJl92400479
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 08:49:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 08:49:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 08:49:11 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Julian Braha <julianbraha@gmail.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] rtlwifi: rtlwifi: remove dead halbtc8822bwifionly.c and
 header
Thread-Topic: [PATCH] rtlwifi: rtlwifi: remove dead halbtc8822bwifionly.c and
 header
Thread-Index: AQHdg1Q8sBmRG/E9Xkqyek9wDxChG7dMC0Vw
Date: Fri, 4 Dec 2026 00:49:11 +0000
Message-ID: <5d5f9cebf4164c7ba9cd068e7cb0de59@realtek.com>
References: <20261203182922.2544575-1-julianbraha@gmail.com>
In-Reply-To: <20261203182922.2544575-1-julianbraha@gmail.com>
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

Julian Braha <julian.braha@gmail.com> On Behalf Of Julian Braha wrote:
> halbtc8822bwifionly.c and header halbtc8822bwifionly.h are completely dea=
d
> code. No Makefile builds the C file and no C file includes the header.

I'll only keep this paragraph during committing.=20

>=20
> It seems these two files have never actually been in use, because they
> were originally created by commit 94907e8d135b ("rtlwifi: btcoex: Add
> 8822be btcoex supported files for wifi only") with the intent that the
> r8822be driver in staging/ would use it for antenna control, once the
> driver moved out of staging.
>=20
> However, the staging driver (and staging copies of these files) were late=
r
> removed completely in commit ef4a0c317373 ("staging: rtlwifi: delete the
> staging driver") without these two files being removed with it, leaving
> them as lingering dead code.

The actual reason is that years ago we did plan to add RTL8822BE to rtlwifi=
,
but finally we gave up and proposed new driver rtw88.=20

>=20
> Let's remove them.
>=20
> Signed-off-by: Julian Braha <julianbraha@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


