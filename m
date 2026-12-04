Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399718;
	b=qz7JHUb+g0+1fORb8gQgU0k5khp60gelPnq32gtTm7nKYAZ5otZNByj6NJD/mttFEfjr
	 dB7Hc7h+kK+Is+cuJasO7BCw2g+rig5W/EcFCMuJ6WTk0tAU/wBvWqIi1e356VBG+tuvW
	 9wxSHHdPaCEeE7aWzPKSQXdipeIY6NSKX+BwaG/pUMW9fGv6KzXEzmO8AdhhnsUGAmVbe
	 VD2S3LqUXpwRpHbWwGRu9+i2B7gZqLl9cyH9sx1CgDPyCrekKsxckIdIsesQGgcFB7DCq
	 w00Ph/QGSpLK8LFbNBYB5O/8TUFLZFCT7kNbxGos1HiuIP+4wGBiisz1GN8DzAr8sSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
	b=uJBm3Rqru516DHG7JcGVwbblRaENpkzensENiPBcys4o9FdRCb0HbKlvkuBLkXcW/2xJ
	 bJBujSWv7JY4CN6hn8fvyw0lAj0NqXIb41W6scr0T7VDFCdDjVfi7tAiWpy5duBwHXuOM
	 81A2t+3Cm7CK5EfYTbH30+19G1yvBzQdkAANfJp7b85vwalXI6idDuov96IzWw+yAO/28
	 5nTcqllABipOpu4G4ebDe8IcvqjtaVYqywDz3kxHuIMOPrtuLx/orOsLVtHnR/evtcYlo
	 xcIjFQcoS2pLW6oyjgHSZzEP8kOabBVGZSdRYrZmg2K0NDCa4YJ2K6I17Z+4cPEZNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=AYORpfS5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DF0606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=AYORpfS5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso856593f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796399716; x=1797004516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=AYORpfS5qu0Yu4cVTuiVbjhAHfYEc+AAYoLDUPyUKCgwm6DstGa/wWukw3RL4nNO3M
         aKXsHa8Nhi5xNziE4NHPO0ExuTH5qCw8USz2BU+fPJTHdvLgqCYXVKb0q4/QHRVVgq8r
         MtBNrvZATTIIlpy/a+k5EijrXcRixYNaMh6TqdIV1JVSIAFF8YWvygo1G55BPIsFe8X0
         ztO0bHPn3GFS+1ChoqNihjVdkvUngLdx6mTprI5V7RWgMnvhJwQgPGe8WkUQUqwtbmGO
         25HYNQVnzNjI9UxCm0c2xYKzR+rxLBZBR2aEqYSKaQvC5dHcg1AcyG12M9PLy/0Oly82
         MYCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399716; x=1797004516;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=AnQVc73dxnbodKVxSKxxLRlwE6GOhFBXcRwLqTWvJinPSpBZK89ygRvwh0nel2LSGo
         NuBA5JbNyhvK7QlhlIJYI5P6vp/e2lLQFGlO1OeBmrXB69LmrAWWnF4kD0yZ3rPTEFHS
         mk6PdhQ4xYy06XN4UseeD/Xx/PJ64X/mlpd3rvTQ4Gm4ZCSKjybPVP0RgUMI/e5hUQbs
         K6wtfU7wGl0N/dK/3d2fgWowhLBUA0PY4cZcnXDMz6jx+8j7rYfUOkMTqDg01m2sLqpp
         HfJQNJJDvsoDHcOarulWqYvhR95xnyU9yPjOxaEH0TDFxr7s6eMDH+mwdFwOTWQMpj1E
         7FeA==
X-Forwarded-Encrypted: i=1; AL+hErG0Sjl1ze4OpCeS1w1w7ILXstkPbx5bG3t2AnuCH5iNJ/WBt8+9TJawgWc1NXh3dqCH/lpOfp15EAZ4/v0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrdyJxgNzBIJGEXzXE9Y0Yxc0x5JnMca9jNukPO2d4q4qcBThv
	sLIWhqOaDgkpQ+o6plkddg3QSV/AG+ywGlbCKt6hEwvMmVm0H5Mfcmk=
X-Gm-Gg: AZFdTZeHduqpG8LORcPe2yi0xlXAuWE+LCfTyPxyr+5Pd03jdnTciIIKdanfjK1GQdH
	rxAkfWtDM+5jn888dUa9R5Z2f94VizEO6atmLqvwmsD4aIi2StS2zrwYVKPyvLFnmBlGqCTsD88
	Wf3fCvbf22SghHbIijczLAxCejj5Jb4DpJYpWr75Q28v+KPq7YbebyoWfB30wB0zonBkBqrLW7c
	dtPmG0v54edkOvUQms3frE2QjQQuBT1QcovcU1l35XwSiInfzPnUi+SDkBWaKGyOklJAzTmkZI7
	e7WMuty090igTQgvNeelhZW3LTER5FmiOecLV0UOmrTTGbr1b74UBh9BNNdVQyJZDSpQPtv5gVI
	0eATJWuO5GsY9/vogIVbIpRfe52TqYx32qq5HSh85XMWrl8lipplBdfFzLzrMdtyqiBP5JUVLOD
	PwNG50clu0O02qNjVAA85FSHKVhooo7yG81rG0a84/4CFGYJfRZHih7X+GFK9sQar7O+Hkr8TIn
	xP9Nuu5jReiCpqaU36FnNDAoaQppzf7mIHdTZlfA0s6VG7X9qc2xIk5FijO6PE6tm8M+IClSu7W
	KVp/ibn71lvJxmnXjjb1fc5D8z2FrQzrJ9OD6dfIQoWaN+d0bky3zZjJaDVrYhhzcU6tfq1oI1K
	OM/Q=
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr4609057f8f.21.1796399716278;
        Fri, 04 Dec 2026 07:55:16 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm5656253f8f.21.2026.12.04.07.55.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:55:15 -0800 (PST)
Message-ID: <6f9152ae-5146-40e1-9efe-fae68bc9a135@googlemail.com>
Date: Fri, 4 Dec 2026 16:55:15 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:50 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
