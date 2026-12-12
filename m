Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081817;
	b=gj/jyg8pFpjyrBp04wIztUKiIJtbfhkkvcdS5aRABNl9Y+wIQCdFYGYde3mho98P/hKF
	 MTo//zENpmeoO3UOb3HmAAnUCaMsb6HZz2MsQ7GLWjFw3gPK5kl5SlxhjE07f1tRqPz7m
	 BKjXOctiDgXVFuNO8EjjInkiOrqPNNt6+Me/4rx8ucSV35W4Pfmd/M2xOjdl8u8zZynjT
	 SiL1NmLg1ey1h5fPjwcX8atuQdWViq3sunj3aMmqFqdjJrDRKl/WG92cEd5jmotX36VRF
	 Qamj/JC6ziS4XlUG1jswtuO1JcKKD4F6G99yeA7DNV3P7K/8//kheunUFMwpV+0/F4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
	b=3f1nWc74U6RMXnspR6OimzaWhu4eQ2y+JRs1DF2E2ER6yVcvEZBfjh3CMBqz6Gsa6pzJ
	 Dx49gvQICMasOGxHYD0UhvYRVUmfv3++5mtcc9QadjMu0276wxMXhUnjNBLdv7WRMQB5f
	 lstIby/rgUz8NPnB7V7T8OdxoNqizJpSxJVNJT3G4nH05LIhP6uEgL95WLnQcB/Rxyfqt
	 +loySax1/iUHURNom21eS5euFtyLEJfJo4ynu/h6zhn42d3RKAAO6qRZZN5haYqZR4FUP
	 NEcuXMsDh2UgxspoV6zN1gW4f2z8PupykTIuMHrVek/cBH7E1mR28UKAyea64Yq5fBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD9B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so812042a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081816; x=1797686616; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=sl5EEOhcuW1w42v418oE6oXAH76mcuGOeS0eO2YejxW+s2Go4wUVMlb0H8G8S2rjhI
         3eSYf4UjtIXIto3OPiupkkB6UaS4ON+iomDDA5zokngOmfPG3Qwm3CCWLKL7iE7i1qqX
         ECML0aVPvoKC3zQh8kjfm2U+hKJAGt2tNAjGTSV/wVvY9RkGVCurCArphdVK1BkSp21x
         lgNRdAJjPA6B18z45JY6cdMfDEaf13nkSs03Mb/UuayC3XrEpWlQ+igyqxnssfM9jTjR
         CagJ5ud4mrDiiidHvdIunVVcyvSFHhvMzrESotlMKoTlPCgmxaEvt6TY2riZ3DCaOYpU
         vr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081816; x=1797686616;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=BXINIUcW+CCBb9NSiGeMO8h+qeai0gl8e2aotvcKYnNvtUl5FhZgRdgteAwO3Jwcgr
         BuqYE1oD0R22qN1MNtKL+SqZc7yS7hE62A59MsYXoUSTz2Yl8hBXQYffk+gTA3LBMk67
         sNc0qpf+nfmyBSMNzK7v7yNePqetW/CNQfmWcuur3MKcEnuYkcduZb29X7ZZRH7qJXjy
         oblHEYXpfC1cnqWYymlgfkv9lrefVdfUTya/Uzs5shLaliP26ssy/9fKsz3RhtGrxReZ
         lFRsbCoQe2vMKiqmS42Tcuhs/15n81a4bifZeY/e3WATK+9r1o0DSdXtuHRcG7A0y6AV
         wi5Q==
X-Forwarded-Encrypted: i=1; AL+hErH1Sx7KKzGOklM9vFSMLWC35ho7wlNtDW0GzAhf9EThhiwn3Mihvg7VTurxMNJ6ngTE5XryjInKDxrX4ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTgcCyOMjtwq1aauaWcR8fuLxgirsx4sdoVBce0u8Q/Mpspkxn
	A0tLtFszttB8TJ2QOkywqhRL6DPC7kqtLTQom7pVbDZEl4bc7aCsftIg
X-Gm-Gg: AZFdTZfg42Ja2hWV/GPDxTpmCAxzGBdbqbLivuyo0leukOvNqUiN+8ZNFKsSMQuU8EJ
	0yJO6LkNcQz9OIJfWP4DaykFKP7OWRIOJw1DXwp/jkNuDHDiZx9lBBX5Cd+Ko45Q+ScHb2I/j3k
	j7HYC9N6bkMRXb1GyU8/MBxYmPSngHkK3LAQnZ3Pf1rgPXADU3b+VKJDae/MfpVwiXBBrB0oWXD
	w6os1j7indoqOJB4aaYWtQuJEQt96CffmekMF36CcHAkO5UreksGNrrrVXkJB30SCyF9JyGZ1Zr
	poxd2KmDL5nFBb1uCzTgZ6eySyQ03Ox2Wl/JjHlY+4mCfPXP3dLn5cQviNq3AoewPfsL9aOhPiR
	DZbkY0w4fjcRIkq+7iKkypJKyZnbOCBwmY6CzyzhSbMt3soNGGnn+jPn9gWJ91fjK9NguisOmAx
	mfogD+0tZuBeiLWOqa/0QuZLkg9n0oAST5CKQL4EObyx3s+k9slvz0lWh0F1Z4UB8mMFE1pCXRk
	QdEtwbxBMMXjgwlmOH2tpNMt+KQ6Rbr/rFGB/ZdvWO9KFXidcn2kQ4rSjWNbtc57xf1aYL+61aa
	/cEw3PziGhmICrNXPEOFAUTiwaMSRNTx/OXT1a/ABzhnXkDW1oJO07HFDjJop0PYCSy3D5kAGjW
	2HqggWJkC/o6uaFHf4iFFwM2kc3W9TWBFt04=
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b8e0696f46mr1375222a91.26.1797081816148;
        Sat, 12 Dec 2026 05:23:36 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector
 numbers from refresh
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-2-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-2-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:20 +0800
Message-Id: <179708174099.96393.9216386841992281434.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:21 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab95c2..8b322ec4a6b4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -326,18 +329,18 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  
>  static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  {
> -	int idx;
> +	int num;
>  

Please use port_num. Then

Reviewed-by: Pengyu Luo <mitltlatltl@gmail.com>

-- 
Best wishes,
Pengyu

