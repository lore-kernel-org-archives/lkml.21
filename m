Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003120;
	b=WN/llLTTFG/P6RYLbnPx3DIw21NhEDpUdMUlaFxuGxamPS1syjCuqTjtm4f+gjTdZ9oQ
	 iLFJCLbTIUQWjCyf3Fhs5ftxEHfhiFDBRiIShbAMMHHffVvIkvkT+94z5pZ4WcBUfELCl
	 5aoJsgxCDgLtIJ0bVfhFiSNFvp5USwiwKH1BZ0OpXi1SCoYvN5vKoEImdAQzB2geCHnuV
	 gWgpth74DxWlXsmT9JKjJcoUyCO4ROAHakpOfUrucdeyjIBffrXGgXkth+wqfqyRtDedC
	 TvYAuyi8zKwDBOQn6jBnxL0lTmdS8HEbXinQHsRFULK4IrXeD+vLqQem3yt2PfjJ3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003120;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=qXI/C4ihayP2qX4FACKjcJwPU+2Tz+FXbEngUPM2K4s=;
	b=cGeaJkDmy+RfT5I96OmYwBLHxYxJ753SGp9hDzxEDQbTPtaKHmUPfFsb1tehSbGrd36I
	 NtX8fqn13MBfGToM1FGwrTnvA3Xvp3MqHkgWVHxpnivr4YK+T+xktM31GCvRBQUds37JO
	 q8mgFy4X51Y8p4XS9BS+266uv83/c3KX8n4MJkn1FXuY89SKkx0CtFxbB7wbqndh9La5M
	 lPrMKRe7dHW2YK1IEPrAxxZNEF/+0ghpW4rsTe6aee+EIDj2nhVwAp2UV5M6dh8c7furI
	 uDfqNxn71LOxT/9w+98zi1T121qLGX32JvXEsrS72jUxez7m1P8IlDw7lzSOHGSpPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bJu9nAUf;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24501606A31C;
	Mon, 30 Nov 2026 01:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24501606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bJu9nAUf
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU1j5K512962192, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796003105; bh=qXI/C4ihayP2qX4FACKjcJwPU+2Tz+FXbEngUPM2K4s=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=bJu9nAUfmnNt0XrhcFQUUwH9LoiQvUuvRmPoo0vUDA9OvBdxpUu+liny7JM2xYviq
	 hWziFjAjah08iZsFgLDT69/F3AO0o3f0Cjh7pThBZgEFBUrxdx+CqIB3P1hohyy/Bx
	 PVxUhxZbjq9AbBmkPeZ/0FtEjfaMQ6UPOwdURezEhRfoVZqasd3TEIGlAgHyq0GxBO
	 3qjFJrSZxftlOEenBOsk9CFREqxMU9wPQvd9QLzEAYhQnCeY1eVLyG8NAzXvQjKaaG
	 W+ojch2hgd2XP+ig/TWST6/eJ2o764iXObl/XrEvCWCmnKzOU8zehSGHk32vguTjeA
	 t/Ochf+lWmYJA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU1j5K512962192
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 09:45:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:45:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 09:45:04 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v14 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Topic: [PATCH rtw-next v14 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Index: AQHdee+p8j6aIxstNkarBQ/O0oJacrdBdPNggAAEK4CABGsJMA==
Date: Mon, 30 Nov 2026 01:45:04 +0000
Message-ID: <6b1b9d54400b43e2bfb629a10266b3d3@realtek.com>
References: <84030084b4f24c4199a85cf05fae10b0@realtek.com>
 <20261127141401.1872285-1-mehmet.fide@gmail.com>
In-Reply-To: <20261127141401.1872285-1-mehmet.fide@gmail.com>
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
> Hi Ping-Ke,
>=20
> > Have you actually tested WoWLAN with AP mode operating CSA?
> > If not, I prefer not resuming CSA.
>=20
> No. With an AP alone the WoWLAN suspend failed and cfg80211 stopped the
> AP, and with an AP next to a station on USB the resume path never ran.
> v15 drops the restart after resume and only stops the countdown on
> suspend.

For the record, we don't need to add code theoretically. Without testing,
the code introduces patches with Fixes tags.


