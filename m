Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174946;
	b=ubBBRWOQiMg/iByc27CSrMNRCNzDIcWUKO+b7CZNrIUoqflz8H+DLsRG2CWWIMuiAfEk
	 PGKpzi8zsFiTxC9DFCFUwvL07YeyBqgTwVgJ2w3CxP8/k9bAMf5xGrupL3tNInqchKG3V
	 v8m96AXzXDYLnsKzPVC2YcdP5oerTXcKgg5td2AC4warzeWxMWow3/X9CU5AnYLTc6Lct
	 CpLPfg4T2de3ODtbRaiKj7S94gZI2KapKToRGRQEhakSkGO7BGDPTu0X5h3snvvYwYmVP
	 7k06O5oTX/eyEQoDdP+JNIY7YweyVMYukU+l9XOiBVD8Y/T5K5opyRj2A6yfzq1ZgpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174946;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=x+2jSyOLsG+p4MuFUlGsxxXDHXxdoUAndnXr7XGg5yw=;
	b=XwQ0/TQkvGAZeDW4vYwRMT9cuLyC+L2izjfa/syI69vbhwwCIkOENlFHYBEL73Q5pmOB
	 R6Rguxm1tjcNEagCbubLn5SWcECpCk8HsrVdAQAwL2JGTabHCPdtMxoETFoV0Np9lq73V
	 fgMTnKuELPHl/XX5DsDnAjjBjuJIEfhTmlp79ZvaN/B0HkgQhujBjCL/t9H4DVVazb/hL
	 OwyaiuRSKEcIkKY3mNneEC+8ihuJUha36yRR3qEULjF7aCnyCq+zF4tClToH0zttVnTcZ
	 a7MD/Dlgx/Zp/lTmTXtwlE3gqtpmMT+bgSplAJQf4My5M+E95YKrrQRF2EMo+B45DJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f+0KspDV;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A1F606A31A;
	Wed,  2 Dec 2026 01:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f+0KspDV
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B21Sd4X2530424, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796174919; bh=x+2jSyOLsG+p4MuFUlGsxxXDHXxdoUAndnXr7XGg5yw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=f+0KspDVcLkpOSE4J+fAUTm7pzBJ9kzPEppx7YjQnWxmHU7ZKQ6d8aGU9KAllNaMy
	 U3B246jePJpyrIM9J5qdlmMStTGagSKwNGYH6/OpdgmE3544e9yopSc/bnTq3JHedf
	 FDQSVnid45HrxtuipspwQrwUr4c6mS0anCi0qj4R7BGc/UqNSeCKwBn8VV9coSVaDH
	 3lNqTI95Rmg+gyhbRd/zpy/PsVSjoc+H5EtLzrCQFi294eCqK+O4gz6XBSel+wvqTu
	 cT0cGMHZfr3pxL76DdG2vBhqfvLK+7Xn1NJIQyAeFGIKVq0NUNxvQSN77u0NMWvdsY
	 OmIcYE10l+pXQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B21Sd4X2530424
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 09:28:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:28:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 09:28:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
CC: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Topic: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Index: AQHdgWsy813LdiNpAEaQRiIVa/f6IbdH4AqAgAAVcgCAAP+TkA==
Date: Wed, 2 Dec 2026 01:28:39 +0000
Message-ID: <74ecd13d80ab471c9ed3089560a7b7a2@realtek.com>
References: <179614397914.541347.2058941307456321622@linux.dev>
 <20261201181016.2425910-1-mehmet.fide@gmail.com>
In-Reply-To: <20261201181016.2425910-1-mehmet.fide@gmail.com>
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

Mehmet Fide <mehmet.fide@gmail.com> wrote:
> > I think RTL8812AU still misses its channel specific setup.
>=20
> I have no RTL8812AU to test with, and RTL8821A, RTL8814A and the
> 2.4 GHz only chips get no calibration after a switch either. v17 will
> set WIPHY_FLAG_HAS_CHANNEL_SWITCH only on the chips that calibrate
> after a switch: RTL8822B, RTL8821C and RTL8822C. The others keep the
> current behaviour.
>=20
> Ping-Ke, is that fine with you?

I think you can just call chip_ops::phy_calibration(), no need new
chip_ops::switch_calibration(). Sometime people complete the missing
part of RTL8812AU, things become fine.=20

Do I miss something?

Or an alternative way is to not declare WIPHY_FLAG_HAS_CHANNEL_SWITCH
for RTL8812AU. Both ways are fine to me.=20

Ping-Ke

