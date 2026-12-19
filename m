Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676935;
	b=dXb5hsmre+wTI8hi8lUA8wy7DRItYB91bmuE3e2qLRwQnwGQPLPuUUHx3bSZHSzOxqFs
	 pMm3m+VSxzpWYkvTordUzqV+QLZLY6exl7K0k+p87oThXIkhiGbcjvisWrePvEKqOt4hf
	 y5ANyLDnSQgk/KBlVJdI3mY1YA5nwtzSHlLIboBZMv+z1cMSAjP0Diz/zWTRxGuqQE8Cf
	 6WWgsvVn+vY85xxVgq6Ri7+balXHnjwuiG3v9Pj4wpLadKlOLQ6ILq2MvjFl4fSRworCB
	 d+OafXv4OaSHyhD9J0GfUpT6fBOKI1SQ9mdD8HG1H9pwodLF6OTWLqCvAdxz1Psvmvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676935;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLb4Wf4V0KO41E/Gq6Hw6h7xtTlUy2EcDzBYRx26CnE=;
	b=lWdvtFcdodRe9PTNa1HQC/Vy6G/60vKe9N9TkL7olk+Cnk18yAPERfd7IwN+hnCO7U1c
	 OKWcr9jAIuRNEwKej8XIZnHbOfV95WnZWJW5rCwCf1SYJi5g2UvZ6ZwLv21RHJrDL9OLB
	 tegXD2Iis6ZZuVmGJ+WZZhbVIj8FlluG5spTVHbDlr8nTGyFSZu6ByKyI3EkAnvyi9oYz
	 yycSR704TDZeJrL7S/Jxn+DSsVlVT1DL2rWs0knZgORNOPE4+g4mMi800gb/bVzsrd3Y/
	 RkfDY3oQ9qykJkVs4YBwwScDxiXaAmSwmrtSd3fbCweh3+ZrAAt8iv4tRi+zS2rlnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=QAJT1hLf;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3971606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3971606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=QAJT1hLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797676932; x=1797936132;
	bh=gLb4Wf4V0KO41E/Gq6Hw6h7xtTlUy2EcDzBYRx26CnE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QAJT1hLfYrKlQzCQ0RhKq5NgmVxJEqomjUMjxb/jamVjx8e+IS3g5RvR6abyK7+yp
	 MSGkfM61qsZ6Y5JMoCSrikCGog3SO4Z9f3MTHJGU+I3+VFpgzte788A7v65R0OPSVT
	 sehTpcBPs6U8N7f13c27lL24yB4I5+Jp+eYtUNcMXKi1RkivmBleYOLge4/gtk9k/5
	 fvj6ryy5CQwWMXZ9VAAqkDNDp+QT8IC/oNoM/pRHWkQfmiQjAAqxIUtMcW0BR0FgVF
	 0WKX6bkN75cTY8V4BBmx2l7ZJ2UlXaXX5K3HXScq+y4UH5NEVmVgRSjGSPlSd1EPjC
	 5NfS6bkBzgFgA==
Date: Sat, 19 Dec 2026 10:42:01 +0000
To: =?utf-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] platform/asus: Two fixes for ASUS Zenbook S 14 (UX5406SA)
Message-ID: <c4835103-bc29-4b55-be28-d2d34b63181f@ghoul.dev>
In-Reply-To: <20261218154456.1745097-1-lsobala1@gmail.com>
References: <20261218154456.1745097-1-lsobala1@gmail.com>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 6c0669c9243eedd477bdfe13fe070a36d7fb4dae
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/18/26 20:44, =C5=81ukasz Sobala wrote:
> =C5=81ukasz Sobala (2):
>   platform/asus: asus-wmi: Report the GPU fan as automatic after probe
>   platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to
>     KEY_SLEEP
>=20
>  drivers/platform/asus/asus-nb-wmi.c | 1 +
>  drivers/platform/asus/asus-wmi.c    | 1 +
>  2 files changed, 2 insertions(+)

Both patches look good to me. Thank you for your contribution!

Reviewed-by: Ahmed Yaseen <yaseen@ghoul.dev>

Also I believe this should include a stable Cc because currently,
closing lid would cause a hard power-off on this laptop. I'll leave this
for Ilpo to add when applying if he decides it worthwhile.

Best Regards,
Yaseen

