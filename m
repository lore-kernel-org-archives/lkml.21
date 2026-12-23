Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033481;
	b=InnPkTzs5q6/guOpuSVxLumCdSylcUMnit63VfMsUGH86DX6Vfc0joBGDuqLCK58VZNf
	 aypHhm+fzBpnEUnRh424u5Sg58oeSlyRb4dfjO95Z0hVv8qSYIktAQg0KLG02edi1Qp3y
	 6GsdRvQKLG6t2vm9QzNAUHwZa+m/o0sEdmvYmUbFD7qtgEeDhDEvcDbZHkDwLwp9ZzosC
	 gMp7JxijU76/udGAUabu5+CuyeaS5Ibe0Q8Ybqu3Kpwr1IoiXptz1uPjc5Jm/naMqJXoB
	 0mgGMa847TMhnJ3vdERoaPnta8B6rYkKvMqFJpLxsi8V/zNbH3oL61JHJv5c47Q3rlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033481;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ynZANRAnTXNpDxeWqSDGlxQA9IjBisM6rvlvRjrd8ys=;
	b=EzUlXs9QyvXUbyYVEYZkjvPU4MbkVrN4IoJNeDMvTx+KHkXjE3lsg15XV9/jd7RHc1yE
	 NKwPWn3LS7uZGfvoJwYt5niyltTr4Dhfa0B95UaU1OulNS5eVBWbCCEbLD28Ec1qaFuRD
	 hP8nlWE/LrFdvxewrwqyo7UjK9B3p7Mr1yRTl5a4Y7KV0qe+2iIO5dSVq1OU7r8j1CGzh
	 qP6w+f+gfexJTPln0kTuiu1P7NGFx/07jXdY732RnQlBSQOAi/j9faGB/gSJqeXo3uY3S
	 y4GxcpGTl5aKdBPRP/I4hdk0Yccpx+SCbD7s/Ny8077khXNrVBz2Qrl9CMFe7Me1TdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=ERuxrSKa;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B549606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B549606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=ERuxrSKa
DKIM2-Signature:  i=1; m=1; t=1798033478;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:TXuQSzsJh+B4NeYsJorR6iSsMi+d
   fw5IaopoAsTJ54qEY44dS1FL2gWACHPknZ8EmyCdAGS9ktph0wzv8fG4fplmNkdsURC0ruBGJ49
   SWwFTxNo0cTtoKbyV7lWIcQ+E79YzTL50il99S9k3+FyB5KnoSj0FNqPUyA/sgvI3GkA8FyYL3n
   0a1WECMiEntjo23Y5ZP8j4i73LC3/dulC68Kryh/2XibQgYrXNt/tzEyKQwLHTJk3IWRBp69jJR
   vyzwAPViZ59aftZoAXoEODmpeT3cSr36Qhs0avdoqzfT5ppjK0s8LF37ZhrXeMf5vIA/5Lzwo8I
   vwNYFvI1O+9gQQ==;
Message-Instance:  m=1;
 h=sha256:
   SrCYKQvvTNEtRHMc2goHOTOgCUPYvqQ82d2szZEEUKc=:
   ynZANRAnTXNpDxeWqSDGlxQA9IjBisM6rvlvRjrd8ys=,
  sha512:
   dKnP0u2GUOmT2dpe1Ej2Mp78JWo10LJuCQnQUKAzyc3N80ooZLNc3HmW9mpyLIHHAEhD3cF48yYa+YTNkumyDA==:
   ZIT0mlf+Bu4gMCK/efuKl2aQZdxqHauvp9DOB+7Aya2iN4zSP0F3/xYkYbsrG07QYYYb4QMUOBvBQVqp3RXuww==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798033470; x=1798638270; i=wahrenst@gmx.net;
	bh=ynZANRAnTXNpDxeWqSDGlxQA9IjBisM6rvlvRjrd8ys=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ERuxrSKaknzPQPEBRAckGVCZ4MW2E0Ln9GehAEcSSlThAHahRwPW1cuuM/eLpZdw
	 uA9Y+Kxo96XlTa7jHMKkVo/L7HUURequmC/GcVqypkVzN8/IbiS9wZkULrbrJ5Biz
	 vPQbpqZSV7l9P2eanOwTc6NrSYhHqRpHHfN10dSb7EIcP75h8YXQtZSeBLZRuP1AX
	 6L8D1vp9Iy0oqmJKyN+HLOk5JS/Yh5afbqbfYjfbMfNWqMwz2AMMZCdGF94B01E0T
	 obkqmBgP5hP216PLd9bhIe/dsUCJphOgJSrKX1IGCjarO7fqwuVxki9XZft9BJfZg
	 Ro712ujI1KKx+mEoTw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MMGNC-1xyS1T44Hu-00Qo4x; Wed, 23
 Dec 2026 14:44:30 +0100
Message-ID: <cb77d912-9804-4f7d-83b0-ec8f2363c6a3@gmx.net>
Date: Wed, 23 Dec 2026 14:44:29 +0100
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
Subject: Re: [PATCH 2/3] w1: w1_therm: create therm_bulk_read on every bus
 master with sensors
To: =?UTF-8?Q?Mariusz_Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org, Josef Bacik <josef@bacik.io>,
 Akira Shimahara <akira215corp@gmail.com>
References: <20261223113848.371527-1-manio@skyboo.net>
 <20261223113848.371527-3-manio@skyboo.net>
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
In-Reply-To: <20261223113848.371527-3-manio@skyboo.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:KDNPSdO4uNXsuUaKQCrYvSj8RHIvNVpYG/jRNvy0558N+0ZYwuF
 Ig7HHgiA1qWs2hEt0xUcGQE41AHl+PdvXiu/SMBXgWvyhZlXcLsy8HmFS+A0qZqsdh9yFtS
 2azQpr8G/3whKNqfNXNjrxBThw+1FG1PYH5GZfEfg49anHBbJIiSP8kbKoUugB9dQT38T+N
 HijyFGNuTbIY6GzX2JMqg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:a3atnijR3Wk=;5yvM+uHitpypOBAvgHa2XRRxXSi
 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
 sG0=

Hi Mariusz,

Am 23.12.26 um 12:38 schrieb Mariusz Bia=C5=82o=C5=84czyk:
> The number of sensors supporting bulk read is counted for the whole
> module, so therm_bulk_read is created only on the master of the first
> sensor found in the system. The sensors on the other buses cannot be
> converted in bulk. When the last sensor goes away, the file is removed
> from the master of that sensor, which need not be the one which has it.
> Then the file stays there, and opening it after the module has been
> unloaded crashes the kernel.
this patch contains a lot changes and looks more like a improvement,=20
which also avoid the crash.
Could you please reproduce it on a more recent vanilla kernel and=20
provide a stacktrace of the crash?

The most preferred solution at the end would be a patch, which modifies=20
only a few lines.

Best regards
