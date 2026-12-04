Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389642;
	b=jMVoI040fySa6ZklWmQEwuYfu8NxMkHvD4Ov/BaITQK5vUFuPzSnxvPOUt8e3mBCfIAg
	 wN1RCoKGEyKpSMDtOkteys9IKwPesjG0gkjhGW2qX4G5gEMerURiSY9+gidrQQ5ZEgtB+
	 VUqTzrRbmeAnRS/96MvqjW3AhcRQdiTW8tSOXbYn2BP/WtkFR2lZmV73TkityQVkoBixD
	 HJzrEm0tK1bDbuFYsSiJtMHzIE8zfwEN7YmO4BAPLaa0ivAJBDhVTEP56dHxuf9czZF1y
	 3Gc28wDKrP6aM6ZXnCLj2/+US6djcgAVwsDMGhEYK4gy8dcmig7O9QM2umkZw8+mJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389642;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
	b=gKITzP41vDeOV8rVJa/Oottqrj7vKLsOeD6/YWECEyYYBH90ruojRi1PTu0Hnw/rG/QQ
	 OxSKK95E4ct9C5PJRLDT48FOVSiQRASWvwo9eH4mDkP5oDaKPQSJH0xN2KbVGDYmJ3IcZ
	 n5I9yiCc5KmwFxpP+QW4g8WKCx4Pdttco6quTFn6MaiQG17HYjbVj0L+CyUXuGNqideDz
	 5odCK+Q7AFaC8kvKaBFPVP+dBcsexZ1JCpL6KgmpltSrxEUcx7WXpSswZ9MPbjJqrZEg4
	 TJaUEVzn97yCwbs4e6ZRNxnlunes02WpeqxaCUag4awu/qZMUk0fRTOjPzxf3g37HAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="W7Qpj/ir";
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4728606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4728606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W7Qpj/ir
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389638; v=1; x=1796994438;
 b=W7Qpj/irJzqNAbeOxNoNGlQbntFIfIyDObqbNLmvRT9rLSkBUldzzE/mESi4jo5rxMsCLRb3
 t2i8eMSwMSacXpLfAfR1wE2enh0rV0v9+vEMUhzUmqutSf4Z4CgVqupUnPs0ZiTXMqWpYFTLgmr
 n6zj5LsrU+dvHITxUdNNa2AQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e368a294fbba4ce;
	Fri, 04 Dec 2026 13:07:18 +0000
X-Mizu-Trace-ID: 0e368a294fbba4ce
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 13:06:47 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <23fe80fd15f3fb0fc37e0acca9d9bc8287001b4f@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in
 AP mode
To: "Mehmet Fide" <mehmet.fide@gmail.com>, "Ping-Ke Shih"
 <pkshih@realtek.com>
Cc: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 mehmet.fide@screeningeagle.com
In-Reply-To: <20261204092347.2233531-3-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
 <20261204092347.2233531-3-mehmet.fide@gmail.com>

December 4, 2026 at 10:23 AM, "Mehmet Fide" <mehmet.fide@gmail.com> wrote=
:
>=20
>=20From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
>=20The firmware repeats the beacon of the first reserved page, so the
> driver has to count a channel switch down itself. Do it in a delayed
> work that downloads the page once per beacon interval, set
> WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
> An AP refuses a switch while a second interface is up.
>=20
>=20Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>=20

Looks=20good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
