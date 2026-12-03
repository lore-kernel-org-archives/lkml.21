Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288280;
	b=xnsVFNv4kjzWd/JA4ggOgmUhgTqw6JWpvDUPTWRR7PZDsoWDnvbfpSf5FSSXKUVtoRhe
	 4xIH4lTTJ/qUMAVuWewcaF5+6M2382qibWAXhZezyfJbMqxXN2PPCalyJ329vTqXAnltU
	 qdefnX2haJphBjRqhGhNCBMiU9wY7ss+F53gX4Cq4rnxNM4cDZo7QjxP8xPfsyygkvSSb
	 7hoqVmBXbxYC5FF2bNYphBK8Gc7vtCOvZnpRfmQLSNMc/+3YX2+BwMSKk0IkCFYYwtznE
	 nsokAxk1Pp8Pdnzdi+65fiSOmDhy4dFtEP0NsUBkXGJTlwh9Skt45jMHvDrDPr0QYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288280;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3a49wv4GO16DYQJFDB0TCI7LDUhN+oN/Y30lzZYK3/A=;
	b=sSpD5KXJP9OW440Kw3IWHt9tP0G8EsHdCfoaWJKc8f8Yj8XCBIc8RZJt3A8hluxhoSVe
	 oh1XNJTfLILE1QGvVyW68/UEgZLdKlgYleyhGlMK4ikiBm732DV516V1v5YrTEnIMjOf5
	 0Ym5mJgP3FdTa/6L9Uug/BheT0IwXe+f3uuYOPFC2fe0MWnPoG0ZdfAUhdzO7P+bPFIco
	 V0s4+vyzO4Z//svUdUBzlYILg2cXLYAsU5o+l/ztJyq3bRvzvAU55xu5m/P3k1aPf97A2
	 52Qn2P8CUqG+z2GVdbUOw2zTdnDJrOq6x6chstjQiNnqgCr005IirxrfikfQjnmFa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MZOgTdLt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC14606A322;
	Thu,  3 Dec 2026 08:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MZOgTdLt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B38u5yB51777053, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796288165; bh=3a49wv4GO16DYQJFDB0TCI7LDUhN+oN/Y30lzZYK3/A=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=MZOgTdLtxwr3Yom5EFCczbcJM0K4jG7Yx9B6COBSpJuJOh2Jt6FkBPSYk+/ztZtnO
	 MisaDbRLPskJJEgdTaD09Jy90VepWb603dcHXwVX7KhoFbCs0QOJH8+w+bJgmtcfYL
	 QXfYTce/5MH3mPjRsUGYfGGj3X5vNfNmmRbv1LrhPjaxSSHiPLMXcH5/lNeCfLiqVs
	 zJXr+fZi2+U5QrcHVlqnELHzf2svo2ofvrfH3EhoEZRInGEPKgTvWJUdQvX4GeazJ+
	 yoCUw1YErbDVHcch4s56o/LJNl+0o2TyJa7VyWyITaNnPhiDzrq+zOIf7m9g5Px1o9
	 Dg4CrpglEfW0Q==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B38u5yB51777053
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 16:56:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 16:56:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 16:56:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Martin <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw88: restore channel when leaving
 idle in monitor mode
Thread-Topic: [PATCH rtw-next v2] wifi: rtw88: restore channel when leaving
 idle in monitor mode
Thread-Index: AQHdgwLuQPSLfFe+fkq01phYFD65g7dLAfjA
Date: Thu, 3 Dec 2026 08:56:05 +0000
Message-ID: <60d55dcb7aeb4767ae3106478f51d84e@realtek.com>
References: <20261203084644.39269-1-martin@rfdeck.de>
In-Reply-To: <20261203084644.39269-1-martin@rfdeck.de>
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

Martin <martin@rfdeck.de> wrote:
> After a monitor interface is set up a second time on the same channel
> (down, monitor, up, same frequency), the chip no longer works on that
> channel. On 5 GHz the RTL8814AU neither receives nor transmits, and
> the RTL8812AU does not transmit. Setting up the interface on a
> different channel works.
>=20
> Tested with RTL8814AU and RTL8812AU (USB).
>=20
> Closes:
> https://lore.kernel.org/linux-wireless/20261201205032.Horde.Z7ChCCtVnG0Km=
e7KFHo6v7B@mail.your-serv
> er.de/
> Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
> Signed-off-by: Martin <martin@rfdeck.de>

Please use your full name. I can edit it during committing if you can share=
.

Acked-by: Ping-Ke Shih <pkshih@realtek.com>



