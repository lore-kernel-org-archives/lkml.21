Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696630;
	b=oeMS0AfMFa/JomAvELxYwYIQwtXqv3j6XltUPxb+6EzJEWtMbzb0E6zbpIPQegT/OhTv
	 oRv9WyvM4Dtia7Q8syA6wZJYCqqrXxY5mN5NpoxLsFkcULCJ8xUZ+Qxdlg62hT4AmZuEP
	 ajd9eIDhjUbsboT+aUBBTWNLFUI6Yow/FB/Am8BE4a+hMFHENfmmwchKTIrKFCnDFPJ4P
	 yrK52Sq9lr9CG2Sc4DZ+CcxDAX+c0TC6hnhSNJKOqLsblzXtYBbSqlzYIB/VsTY/ujc0G
	 ycqf0S16vVnK6AeJItFEeuHt8TCPPJf/ptwWvd8T1bOP7ibp6Tl075rRIzdmT3oghTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
	b=JUAqdHM53Nku2GztHpGzOgxc+ZIiHoHiqnsMSEYQWXWmNZJCANvrtaFg7FDo6X3jkCco
	 Fehz/DvddCrjHKdOkyq+3OEqb1OMDL2ey73F1Zrh3o5k+Zg6nur/RQK/Np3n2ESYb1Vuv
	 dAOr241B9wYT219vsX58bVzs+hqGJBcHpXMNdi/VgYzi6d/NtR2NskrcZMDgQ8qq1VMra
	 iBht4IRFnZidEp03aPjXR7tWn9RdRzYSGDDMy6ceL2ysx7+v0vw0HNSl1kXS7wu/bCY9N
	 kxr5S4fPYhOyFOfgK9kFVlMzyr7jpiC/6mORnncG93F1X4oPQ55rmF1THJKKS/LYbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKGWZhCb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A12606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKGWZhCb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso14233944eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696628; x=1799301428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
        b=MKGWZhCbR8ZabnFxn4x9by27QUZBqU6QVK8UqXN0XYZTM3298bFpftVDFXXqUyjj6d
         r2Q5fASAdCHiVqKV9KVSsdw7nmRDaNv7yjx+VVLqX1HrNGydaeorvuXVqlKyQuiRvKNL
         nqXXnn2Z1zQaDACUqcVbZut1M9+VJP7EhiE+tZdkingj6t01SjJ0rlTWWaD9VA3LCH84
         ycPP1YkwnM48X6VGzXWh8auVDKv7KDOuY0TjtotoUxJB952mrUU0/+l2a7c/59cHzN8M
         LeVCaqctjVosSg2LL/0xy2f96ILIpIe520qmj8Wu6WiWo2nynRn1CaY4EZysUzEfxgmV
         lM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696629; x=1799301429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
        b=Yd9+wnStYZ1FWR/9tGo8wx3u75fl3JUN1cKEwioIl81JYSmqMRuNxEQFdo9fOiUYfN
         jyH0St9aesgGMeMmEQfQgNkmtYJ9hVfAZ+1kqTOd8Oann89R2V8MGbY0EOQxIraX5dZZ
         he5gOu0BB78y/13dRViESRZ0kFVIbHPNXzgndMW35V3s7Km5F9aPjeiZFFN0GysjVrP4
         xNtizxLhPm+G9qqncKSvakKo68fvf8ln6sqyoG7P7dQAsBpWbyqcCa7EJ3rslrLrUBnP
         TYvlwwaAe4PkVTe34zwA/5FqZ22khRBgApZnN9KcaJbeRh6CUoKDthfs0e8jBNyn74tJ
         zFNg==
X-Forwarded-Encrypted: i=1; AL+hErHPMx9xhefVFedf8Yg7KmxZqdFK942YZSVFe5cs/4800KT13VNXEwQ91Xw9klmjYl6kTPvO8myZDhcvEFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELGgAMfKo2bTVPGlkvqv5NoYk1iS27bt3A/IK8HWOKfMej0Xw2
	ozNZb/hfNLPhC4tpyi3N6ryuu89VF21/13ThPfNMsx20bP8DBLni1XwsSd0SBzYpPZw=
X-Gm-Gg: AZFdTZeEQp9GBrhtIe9ohfMHYpZ4arfvp09zaHzTmd4lie2E4oF0DDGFuU33i+5dmL2
	d5xGKjRH5Ppo9/RKsx68zaY+pQChMcij+mNrnphf3a5uVZnDG7JnQxPSM/N1Cj6Jmj4j/jXFLm+
	HqExXZhSO83mzIdrHa6TokTp5at84G4Rfn0IqwPH8va6AyWTtZYZ6H+2pGgKIFWDhN2tOi5w3U9
	AmkAQvYQFostuPyXVnSEt6KPWw9TIaykXLEOQrgPfg2iimIEFYkMbvEQGpg5/Hvvnp/XWjU0MX1
	TYQ2Ew/FoFI+MmAQS3aOcy86MyGeI3Zyos2Avs/3N03rZHHydTfdHzM9ruPhgxLsZHpHVI8gQfp
	s0zAJLvlFCV9LCN/AdybmJMjA3KYJTzrVSfoxncHVvhZi1S4ljBdlf/7Hn5OSu3IZzasvCG6cCu
	pwoojrvURuawmXtgJuv0N2JXxrzX9aIAns6YACdUJy6kw+GLd3EIvxykEjeqCoKek9vBzlPvOBd
	pSSCBteEGyKK1QVziVriZP3yyfwG9z0aJ383iSv5WKjtmKs7zcDwsEuoBYstp+4W9r6BL9lkaCO
	k0aj5oyF+NpKJOOBy2yDQievaI4ceavKTcq3nlJPID3QNWKR/UaC4As5uy1E0tZevs+KMJkoYqL
	VBypcIGpAdyykoBpJISiiuedxRgrf
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr44700467eec.11.1798696628531;
        Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:4170:27d3:67b4:3067? ([2600:8800:1aa1:b100:4170:27d3:67b4:3067])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm89406646eec.0.2026.12.30.21.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Message-ID: <44e09d15-935e-484d-a18b-75be549b0012@gmail.com>
Date: Wed, 30 Dec 2026 22:57:07 -0700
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
Subject: Re: [PATCH v4] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/2026 9:39 AM, Aditya Tipre wrote: 
> Writeback alone can trigger the same bug. DRM signals a job's fence
> before scheduling cleanup. Even if userspace waits for that fence,
> the next job can enable composition before the first job's cleanup
> disables it. Userspace can then time out waiting for the second fence.
Hi Aditya,

I tested v4 on drm-misc-next faad4f9ccddb with the same IGT runs as for
v3, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v4 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v4 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
