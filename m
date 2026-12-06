Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523418;
	b=dEJ8fgfscXhcqRrbGdzFznkhhtZXRjvOQS/4g9t6lSen9n4x+Iuk6v1vefDGNfoi+Fao
	 VEHHBjqnzzxDPrhxiVv/jFPkX3zFuhvagDM80qjO8cds95dwY5KIjtDsjynTB5jUdAI2H
	 8yppn67zUb9Aqnq7qtZqcjti9hTk0NM+XR2yb85UbYUDPA69BmZpX9iLf7mLB1F/HPV3H
	 5+RVlAoWqA92xTEot7H0qxC9d9mt9VCMgi6H4YeS2ycgfN8yQYWOOXtWydElLftyCGhaZ
	 ZV2mWs4xDZwpM3umIli8HjIs6U2OMIFGSiCtyXW77uiKiHM4VMJcZ2a3b5ulYvhUWfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523418;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SDr5dtMH5dCI6UYErGjWGxOLw7e3WhtBtkhZALb19Uc=;
	b=hnnpo/PEP1iIH0oTSBW5316eziy8Cd/+hhcJPns2zRxyDDEjrCnrhy87AotiiOpf2fEr
	 SsqyqzE+/n72ee0W7nc8uyQP6WUqAtZPDTkjXjfVC3pJ5gqAuw7GF+K4sekUYzuv2UMs3
	 BBSetUhqJUV0WGvQemAxSZ196u6jYce4I51RkjXYPOnytwnR95MB5nZslSGBnWAVepxgl
	 xdQYADMyrNKk0eB53/n2FCA8xhBsJ2mram455n2O/s4beei+aWzZ409veLHw8zbZrk2uT
	 TRd0xvzAYwbJrDsoj8slLuK0oG/MgxWDEvb7vu3N1gvlmomRqrDXKIuDLqRWwGgfpEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hycvkx4h;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578E6606A31F;
	Sun,  6 Dec 2026 02:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hycvkx4h
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B62GeXP24039851, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796523400; bh=SDr5dtMH5dCI6UYErGjWGxOLw7e3WhtBtkhZALb19Uc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=hycvkx4hECLsmR5FgM2yTB7lcxyy9GQJhlOiuK5bt2e48JSHD7/JjBu2jHfsgM/GB
	 ahH7uujJwgrKhTghZkkIOJQPzZlzTaOBxSl2QG7z2YW1YKpS1hLZ0yDUUxj/Xfx672
	 5TlNhvT27KumD9JUi9/rf7C2U9QUt6b85Zsp0ZUKrBTdYv1WyNqvfsRlpTkPOkKvI2
	 buodK6lcTnu+0FV8lisstlFFTGAVjjVc3i/uDDqx2fLR0YvGDaBGkdb8veGFOxaxey
	 PwDJyK8InU571b7QSGTxzVjofFlMbTzWvPbhjK5l+JfabooQ7u8eYpPiyOzYl+g+Bu
	 jWLwOSEYkJ9TA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B62GeXP24039851
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 10:16:40 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:16:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:16:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 10:16:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Topic: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in
 AP mode
Thread-Index: AQHdg9EwVPE5hvpt7UubJuPc4UpXjbdPR+yw
Date: Sun, 6 Dec 2026 02:16:40 +0000
Message-ID: <fa63723b921f45a9bbb9fb2d22bf19e4@realtek.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
 <20261204092347.2233531-3-mehmet.fide@gmail.com>
In-Reply-To: <20261204092347.2233531-3-mehmet.fide@gmail.com>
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
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> The firmware repeats the beacon of the first reserved page, so the
> driver has to count a channel switch down itself. Do it in a delayed
> work that downloads the page once per beacon interval, set
> WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
> An AP refuses a switch while a second interface is up.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

