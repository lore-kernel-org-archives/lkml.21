Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163514;
	b=HCzPcajl8jzw/n1TUyP/A7SkGFjTTMCnkP9Jc30+9U3eWbg8AI2HyptcFKs4Zwgr4R4d
	 y0CKJxU0fdxnV6WMS0ma4NxdKzE/+19DpE8MAt2k7PRrG0rJVW44pSyCshfX8MR5shsSQ
	 hyYsC01AS89JLRxD9eD0POapYckf8akCuqt5n3AwXT38cmI4XUQyt3xq7CKuNRHZa6Cqt
	 MUby8Hbk2+XJRuV6A92fQXTBRbZMwF+QsvUxuJNBtemiUpLXyZJw8lkCBAMonBIukfxmj
	 0pSfFTUOx5KoMNsiMjevIBloN/OoRMNbYlEFGrlcoqPqSugSBVfjO/6zEN9XE+sUTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
	b=XzOF0pmifE/7nxnOuvqKfoFOy/KsjH+emQC0xIutQU3uZjDSN3QBpIl1l1CREYnK12AG
	 3Q2HG3kmITbLUSsJdSg4I1prnyhMheE+M9d2Qn0xOotrHccQ91HqQnAarawizDx/KK3hy
	 OosUdl4xDkGLc7fvcg45ZHJG7iOETlLN5bwrvuRyDuv/McVBI4ycK6zrdtZU3vUUsSTcD
	 RzEwvvBtR1AN4YSczI7s7IbmbVo0aXJSXcN7dMb+u6LI2N4j0ZJ8We8/yaQfSqVXLuycv
	 8Mrwx3wvzg2Ug5BxOASEAazHFZHQcsemcMZ3ycc/aD/9R20m6xDo2fYkeWt0RErJV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=CqJovvZa;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCC5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=CqJovvZa
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55435ba668so378937466b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797163511; x=1797768311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
        b=CqJovvZaNFkAtBLWVgm4Bz/3Hkr3q3VhFZTVgIQplw45u6GJf2a7Eso79bSqKzESJs
         ryVKsJXgXIQvZumx+DAWFcF1CeU+J9dlp0vn5FOSc+vgYQ2yDXKmTzwnAi61AqXHDXYZ
         IoL2/uPmNjD44QV7+bSwYBww4bJGNSnzbqe0twGG3hrrqhdwr3EQae/DgeZzveyC73HA
         jmTP5G9kGVTUc6OBC4yRpfUf9xw2P20ukevxN5r2yfRd+kBXbzsvDNZcyDAASCput+eD
         iN2M6BicJUW8Z6U1Z77VbNc33MQMw1jriXQ2CPur+vZrDpuM3n/gjQAcgYE5+oDcldeO
         9dEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163511; x=1797768311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
        b=klNnvFqSfyzIhl3Gp13ejk96HAxLJl1srvI5pV1/+nm/N0PinjPuL4UX+H5tj0d6I8
         iJI3mF5s/oiNhFKsX5DW1Y/Nht/cqDW/o+pc9oGAgXyQ62dfJIUBUgGRDF5TFzu5gpqZ
         BMYW708zMx8gPJ3u9lr/M3XgwpRvYpSx0hj3ksv1Zo5h3OZZFZukS5cVb8TjDIG1oT/K
         5djOOOF29yQbu97jYLKzy1Gvz6sReGrB2924cgEHruSHVRQ49wbDItWoC3taes8zwohq
         hV07cRhaixMYumW/enIZALrJvhKHzBTJN7LLWfNAS0VVm+4nNBSlQlAzlkkLunlXZpgA
         GmAw==
X-Forwarded-Encrypted: i=1; AL+hErExnObwkn11EjRGDD2kDen+1thMEMm002HAljeBQFbREHtKCNA4Yqx3dO1ugh81BeRY+lhHvlmnEK8MOWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQN5V25Xvv3X+p9NfJsfEBPxYXx+lHFHQKXiqFtmK50kHBstW8
	3FUzJ75TjuSIudSI8bm8vTs1ihHd2O7eN4Z0SGQrHuCtrqcTO0gPdIlqgjrZ1s3z7A==
X-Gm-Gg: AZFdTZe+6l6lvOsGuaZU04S2QYtDdl5xeGgt7eTsok4CzNkifjkJRkYLqtFC3S3RtZd
	4lp9KL4rkKHH76y+96/fjldXpE6yLu+V0Kw6CiAaPczbvGW83cq0dX9TMD4E8FG82YZgAdauTGz
	6Oyv93QYAtOtUM1ilTrH6vHrLcCsWPX0b9pa5hzEJxXt2N9a7OrBL6mE01GWpoqLmT6SOS/XcJZ
	HsNltTcJQ4oWXllCtUh8J8JyyPDc9HEJ3pmaq0i6Vygkwxc32JUsgqFrQuL6EUJI0xQEG3ndpYr
	Py97feElwn5ssgScNaowlQBNVRz+h31eT7BxNeGCPuspXuDQF7JeTp4czvEbtIWaLOG1BuAGXjA
	R0hdcVqjlOpYmr+oR6oEvT8G8BjIqulvL9Vzo2jD33gDjqXcojAs+xTbFGonpas1dktkH1qSG0B
	Mi+hoW9jaWPPNYbq3+JkU1w3FVkL6v7wauP3KgIKAdgnoaIZPzkAFP35pPIXGLuOY7bJY/arz8B
	1DhAgbawmkjn9KG+61j73v4iXD/a/aBZ6W9SahTXcalDFmMWOoZxu1LgMD7KUobgEdALJvByaux
	IleNdZ+635BdVAlrInmedV1HL15HPxhx0IbU6BV+mCZntQbDLj1d03VxHSwNoZzlNWdNCAIgXU8
	20ztDVitKM5k8JAg1CsX5kMshV0wfx5fBk8y4sQXfIF64rounjPCJe8lmHYIy6i3cE3emOtEv7Y
	qBhA==
X-Received: by 2002:a17:907:d0a:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c55edd8a1b8mr228248466b.25.1797163511169;
        Sun, 13 Dec 2026 04:05:11 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:30a4:f750:3818:f3c5? (2a02-a466-4d7a-0-30a4-f750-3818-f3c5.fixed6.kpn.net. [2a02:a466:4d7a:0:30a4:f750:3818:f3c5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168150asm58700866b.11.2026.12.13.04.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 04:05:10 -0800 (PST)
Message-ID: <9905e3f5-0600-4b08-90c3-cb01ea43bb9c@pardini.net>
Date: Sun, 13 Dec 2026 13:05:09 +0100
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
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16,1
To: Andre Eikmeyer <dev@deq.rocks>, amd-gfx@lists.freedesktop.org,
 Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261024162109.307247-1-dev@deq.rocks>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/10/2026 18:21, Andre Eikmeyer wrote:
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level.

Tested on a MacBookPro16,1 with the Radeon Pro 5500M (1002:7340 rev
0x40, 106b:020f, VBIOS 113-D32206U1-020). That's the other board ID;
the tests so far were on the 5300M. Fedora 45, kernel 7.3.8-300.fc45,
with this patch applied to amdgpu.

The patch corrects the levels at boot and again after S3 resume:

  amdgpu 0000:03:00.0: UCLK level 2: 736 MHz -> 598 MHz, as trained by the VBIOS
  amdgpu 0000:03:00.0: UCLK level 3: 750 MHz -> 736 MHz, as trained by the VBIOS

With it, the desktop is stable. After years of trying, this is the
first time Linux has run properly on this machine. Thanks!

Tested-by: Ricardo Pardini <ricardo@pardini.net> # MacBookPro16,1, Pro 5500M (106b:020f)

Thanks again,
Ricardo
