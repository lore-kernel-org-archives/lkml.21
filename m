Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661279;
	b=0WVLJ/CT7GQwxNgVfuIC2CosOD3Zd7L9stpDf6Ij8nWaq7tflUmQFeV3mdGRd02NfqEP
	 zmtytVLgMfWz7TO+MTrUUkcuQcTuLIN7INidAOLgfFEr8x4npqOagDlsBaeOALpSKumu+
	 8IHep32uVLJmZwLg3z2oxOyCJvP47vaf1ahpHfC/Mf91jAxWK3/aJXOhZBpYbCbd1+5JT
	 5jubh/BDq4as8laZXrFwfo+cr5meBmvqNWJXcR53X+LAyhXdvm+3trqjTYGGUyCXf5rBA
	 F5HWSPKjHJCNfJTzAHiemUcerlaeSY4HVgaP+ksWSeZWSu5VtG/XQKaLKM0Ma2Jw8Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
	b=PRk7ZDB0J5DkQmhexsrUuvFycclc9ZbRhlhBzTwodUzabQL0obeAiv6DcKDmW4Q60VEh
	 y0jd4829eP9934N2B+2xCmvtdtyDdO83t1jQyO8Qn6Hjjs3+VCzP1V+c355RQ5XJKOYfe
	 bBA33xZFa9r1t5ODRzn4DL+0sPyqS8rKfrdn043i+dP2ejKWWNGezXOlHTFzvJ9pCBWpe
	 VE2qlPKTn0xAcVMu2cwfiFrGsPONycp1MWFO87p7c2J1GyfRQnbaQAZVbiUKQqGX+/KrF
	 d99FsmQfgnFMNJydc/PwbAQxZicy/eOMBiTXo61vgxQROJ4R/Xn4LpNS16qyu3kl7eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fMKm+/TX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B9A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B9A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMKm+/TX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3962554eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:21:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661278; cv=none;
        d=google.com; s=arc-20260327;
        b=Mpa3OufxSO0eq3dRBXisTZ6SFUexKdNX8R9PVVdrk5OxC7rcyYlKnhnDmgg7c54C7x
         Jy8Be3pSZ8Ipi1XgtEgbSiue1n4cw+k2y4pz+IfiMMcWSznS/mBJPDYFSMnN25lJuISh
         pqpc5KeZYmcjepkYamJxN09LVusGxbdLPObHYzfPLHt85FrXbLhWf4s3hesqMd3QamKd
         hqKjB2IZ4wbYokpH4J7sEtbDGYz3OKpwXbiosl2OG/MgBKndG1alqGRUDs2GbWJGF2G0
         vbkhCJ/fRYcgZ95DPRkWhyNvwVZGkB8uT5Kvtfdd8U+wyo53WAoiqmZpRpU00ds2t07t
         Qmfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        fh=s49AcQpBAikN4pVv5EFADMBs8427BSiRNxe7J1rv7Ok=;
        b=mgkj6nukRbhEH7o5VgO7kcDb567+n4MSewcIDs0/T6MMj6bdRKykEMBMzzt9pMErkG
         pGKW0a9eqHBPik/SbITx+KTt1koBCvKUxbqvmprr1vDXFDvDCmjz6dByGDI3wzh72qNf
         UPMkUqIOHe4nSRsJJl4LVdj3ZOqGXN+W1sNVf4l1JXcrDopHcQkljc4GdlGHjYPHqRqp
         E5XYRJ1SU+vU2Cc0IakB5UoMZrhXprwUGpsxF0EZHcqU5brtWrDA16gm0e5RD+4O7uGM
         +7sakmwcxp7cM3O7XG5s5dyMU0VduRf2wggs0AKb7BRUaSNaOmDvReSXvejqDLTmuCNh
         m7Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661278; x=1798266078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        b=fMKm+/TXlieVa4WEN1layDwKHHAIfVa4vTsuRVldPiEkI6H+n/vWXnCUJzWWq1D6Lx
         Ufi7b9436Ir3U0Z7s5ZLlmoVrLA3tCJplqhTfkCmPu7tj1kHbxaS3WwSPnhXxBgXwlMD
         2/bYOzj1kDLWgHv0wp7DMRnY4Mr5fVGRM+/Cm1wv/7rfNeq4bYU1VGHu44IkHPNyqKHf
         pGK0HGDR3gLKdnfn+lR4ldDcm0NzpF8BAvGwDzE/bCUUxIX4KxoIDU8fZT0YTkJwGvxt
         6sDK7fNGsFK3xiY9jyK0PtSsAREDv/JxUukeNzdP0VjaPbKojLulY4JNMElMwDca085S
         eBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661278; x=1798266078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        b=cb8t9LiS70Wzhf7/6CRbBxqXawcUgFBbFz8MGuF5g8LMsSFQVILUm7ke4LbeyXWl7C
         5syiJmPEssIyHoFtlFoNbqULwRLzChl7G11mR92jW84CYWhMyVhjrh2MKxP3XlAG6yPp
         y0dLVOvQMW1spV+7Mauzit2WEJpGq4MTpGuwbd/mt0iqlLNAyVaRc1OMZLpepuYmkQKN
         SI50HBeQGMurmroxFZccJ2fLxqFbLeSiBhHE4HAIf3AKkc909bNnMUIOYHQxS7OKGMq+
         VDC0P851LnLgsImNYCsQMJRe0Undx3lKOfG9Dv0epZCNPPzPpjwizssX2268cu9N15MV
         wBNw==
X-Forwarded-Encrypted: i=1; AL+hErFm4LemsdxNGL7Q7r8XQyKutjsCTYooejylYHeDg//gM7bgAIpPIDJNsxoyI4nY3c3oVQic9zoPCXVw5wA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5L2sxlGDWJhLaPqbwKxZqd33CBz3myCXYClso2Ajb+xpL9tbQ
	qSVGN4pJ282OCSULkrd+fWpxAEQwUytC1ja0845EMxeA4msNrzc7dsdu2wrCx9roXQYV/8aV2lE
	a05dvGChEIUYFUDN9/m8/BBfvgnUjto4smQDa3sck9w==
X-Gm-Gg: AZFdTZfJ9C05/MDMWVQX+FUsBtpQyr0Z6WCOkh5YhoCkxq9NLNzw88s6GNa7aAFaMxA
	BQ5pRYY/TN0GZrCVqdpP7VIPJXn/9b59L53GNXxzlgYrr2UzWRV8Exul/szG8xRBLJGJFnX3Z3N
	gtyysq+mqiDZPs4Kk5+6uNCCeeroDy/M2YBTDpUQFFrUv4v/Qn48KL4k/gvRqKdJ4ER/S/dUzsE
	lyoTwXr4QYtcmlj5KX+nsvffQ0z0zDJXv5ppa8RmSt+Gaeog3FZzooxk+WXc/vjjbqdI0t1djo1
	3T4ZZpWnc6+jIQ4R0xTyEyZk7Pzt48EynVkBCDlKPiHfsboUNI0z9fSMxhz+Xcj2W2a8Zjg7xOE
	63SKlut+eOcqoq5KC1nEdRjs4y06+wbYWqDPANjkS2YVVQD0WmxiRFZ7nuqxOEbrm/8zunh05Jg
	==
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id
 5a478bee46e88-38a9cfe8bedmr806326eec.9.1797661277756; Fri, 18 Dec 2026
 22:21:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com> <20261216221443.1983133-2-mrathor@linux.microsoft.com>
In-Reply-To: <20261216221443.1983133-2-mrathor@linux.microsoft.com>
From: Tianyu Lan <ltykernel@gmail.com>
Date: Sat, 19 Dec 2026 14:21:02 +0800
X-Gm-Features: Aa3M54qtbXOgRYvvocoJPg9Q2EEssmntC3xf156gIkLROmbHTTtuRzAe6_mk84g
Message-ID: <CAMvTesC=KFQRRi=Q3_NXacfxHw2rBTSbnrff2zdUqBC1n1o6iA@mail.gmail.com>
Subject: Re: [PATCH V1 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
To: Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	mhkelley58@gmail.com, kameroncarr@linux.microsoft.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:14=E2=80=AFAM Mukesh R <mrathor@linux.microsoft.c=
om> wrote:
>
> Rename HV_STATUS_TIME_OUT to HV_STATUS_TIMEOUT to match the hypervisor
> public header files. There is really no reason for it to be different.
>
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>

Reviewed-by: Tianyu Lan <tiala@microsoft.com>

--
Thanks

Tianyu Lan
