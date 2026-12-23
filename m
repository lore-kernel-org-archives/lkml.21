Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032890;
	b=YKeyrSTu5v2s2vfvTdLY7WZDafwET6u3wdEMDHgL3KaHAId4/6l69pNP9+9zKUbTY7JK
	 9UrNvNd9ohFhG9MdU7+D4s6bxVJUF9aiufGfRJ/XSk9mLy4A8vBMXULF821WuXnpCiFwv
	 Wlg3l/GtXJPfyrVw1OPtSi3F59wEGK4FUSmMNPRm4QvTxNbfTb88hIY1b84sJt3y3vT/x
	 VcBdmnvzd7NTTjg8kT6zUx80DoMrzlM9h7VHghr15eouTwhgKBRowq7/x/x211UUi0s7a
	 CZgMV2tgNoa3NnKGzds/uRWSuSiRCvo6z7zYqku9vIw/Fu8DHj+fsw12TNUJkODWGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032890;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Qboq+gaSdGK42DIjQMN5sI73XyhLaGwAcNqoXuEDPXU=;
	b=BXqTInHv1KPnn5mSQnzqckr1bg+x3WIqVqPXpMSFW5Xuir85Dt01lZK3VRz+DqvY5JLk
	 dQoTC+UlpZD8Ov3pTDJeYIg9i/wh70SHPSNcG14O+Voz6pbsJz/kuA1x+0TeJbIhQunes
	 92GMIRTrC0tQb5MfNK7fXdkKIHKahAwG4mSmppjpCXWxc0jOay9PSjfctPPAUdnynpsf2
	 A43hNuPrsRGMXAy99ChYFWIajVPabIMC4lAgPegCd8YhEf3gMXq8t9WOKRCx3H4yvqzM2
	 TsOAtUtXMMCgwMPgd5gtpfQfW1ddGmmXYg1BbfEeFkavl6n5f/wErJKZxi0JtWagrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=CfmA2jQP;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3050606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3050606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=CfmA2jQP
DKIM2-Signature:  i=1; m=1; t=1798032887;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:XLHpMYjrNVxMZprxVKxHN2jqsmoV
   3T+fIW6oAecXdIe2mbv34FG8FYeHnEcx193PXW/wjNOjW7qqf78fpphN9/NpHD3K+qipQSUm9Qs
   Qj35Z/8EAqz55hJYNrdViwXLCvURxK6dYplQ6ctKowtXD+7GpS5lmVLP9yC7KA2AyP1/D5wi79b
   UJclmfORq7D8FbxJOB5/Qj0exYE6hAGSsm2jYvdWFtIn6L4patJZC4RKasvqSkYCPAHyUIHmtZz
   F4W88QRIy8bYvJUTORouvdAOJolt+roK4R0HjRZ9E1HsjbRWxyF4YdimI9oyt97AZJhSp4RvgeL
   Yq6pvvoZ6TQX+w==;
Message-Instance:  m=1;
 h=sha256:
   6aq5IHsQFxCvE7Wa8faA36kmCNbNU3zMWrFP/x9X3Lo=:
   Qboq+gaSdGK42DIjQMN5sI73XyhLaGwAcNqoXuEDPXU=,
  sha512:
   RpaxvCUCMIusYxn+VOtgTRPPaYHETK2h6gX6zypExNBmtNNpMsJ0SnW0HH7+c+yFMKudbr1P523TBq3quuqeZg==:
   Mtcg43623FqkEEMSyz/WQFr3sJ/DmjMzNtC8UdLrEPLg8T7QtOhU0cQ2XXmnn3dvqDfzhYqs49J/e1Nrj/gdew==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798032877; x=1798637677; i=wahrenst@gmx.net;
	bh=Qboq+gaSdGK42DIjQMN5sI73XyhLaGwAcNqoXuEDPXU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=CfmA2jQPHnwqNeEUOH/ndjfBJHC5Z+izNKLeiRFuVhKPGNtJfet9VJME8Ku3Z7OX
	 kmmbMXwywrsYl5hRvCCfsxgbTak3UoiMEnBS4AnxKgF5ehY8nMeHSSdrHPb3MmTAQ
	 U/tiMGcklM+p+AtgGI9RZInyOUFUuxd1iVVImSstN6d2661F42r1yU3qlzJfCUzWJ
	 kbxZipsspU3yQ2twhlUTN37S/iY9gw5n33FdpzwwvkzJVKb8oF8Yqhi0eekSzptFS
	 r6lFZDD0r9L1pZqR5magqvjQ7QZyG37zm8fdtB6Fq1EDyzsK09SN/Fz4+qVoLe4Wj
	 Imgltw58WUGXDgvbhQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MAONX-1xUZ2U188Z-003Jfe; Wed, 23
 Dec 2026 14:34:37 +0100
Message-ID: <2e594048-0648-4bbd-b50d-23142d66657c@gmx.net>
Date: Wed, 23 Dec 2026 14:34:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] w1: w1_therm: release the bus while an externally
 powered sensor converts
To: =?UTF-8?Q?Mariusz_Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org, Josef Bacik <josef@bacik.io>,
 Akira Shimahara <akira215corp@gmail.com>
References: <20261223113848.371527-1-manio@skyboo.net>
 <20261223113848.371527-2-manio@skyboo.net>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261223113848.371527-2-manio@skyboo.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HIYRumWtH0YVnzxV1TjDN0sq5jjcYKirYpFkAtMAYwNqi30onxQ
 jYlXqvBeUPYHmjfhoEL24CjBN7i09vRWuuqK/1jv6SkY9g5q/MYnudNGs3wLUIo6dylAEyC
 3bOHKqjZkLFx0HJblOm/48p7WkpAllFRbie+r4fqcDIvUas6nRj3HUDa/lrzo7V9GWhXKMY
 c/xomdf/xl272Yrq69X9Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uWx/fdYR3rs=;hvH7VqtlDS3cdyyfOrI1KfxvO0H
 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
 wcdYJo

Hi Mariusz,

Am 23.12.26 um 12:38 schrieb Mariusz Bia=C5=82o=C5=84czyk:
> Reading a sensor holds the bus mutex for the whole conversion, 750 ms at
> 12 bits, unless the strong pullup is used. All the other slaves of the b=
us
> have to wait: on a bus with several sensors read in a row, the state of =
a
> switch connected to a DS2413 can be read only about once per sensor.
>
> A sensor in parasite power mode without the strong pullup draws the powe=
r
> for the conversion from the idle bus, so nothing else may use the bus
> meanwhile. That's what commit dca5480ab7b7 ("w1: w1_therm: fix locking
> behavior in convert_t") was about. But it made the lock depend on the
> strong pullup only, and an externally powered sensor doesn't use it
> either.
>
> Such a sensor doesn't need the bus until its scratchpad is read. Release
> the bus while it converts, as it was before that commit. Keep holding it
> if the power mode is not known.
>
> On an emulated DS2482-800 with a DS18B20 and a DS2413 on one channel, th=
e
> longest read of the DS2413 while the DS18B20 was read over and over
> dropped from 843 ms to 52 ms. With a DS18B20 in parasite power mode and
> strong_pullup=3D0 the bus is still held and no conversion is disturbed.
So this particular patch wasn't tested on a real DS2482?
The Raspberry Pi 5 has Mainline support, what prevents you from testing=20
with a recent kernel?
Is it the missing device tree part?
>
> Fixes: dca5480ab7b7 ("w1: w1_therm: fix locking behavior in convert_t")
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Mariusz Bia=C5=82o=C5=84czyk <manio@skyboo.net>
don't get me wrong, but to put it a bit naively, the fix just improve=20
the timing?

Best regards
