Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025748;
	b=AEeLt4Td3wQ28ZcJy6jIGu2DjfW6pqQIh6eTTUnECnZXFyfvx7HvWaeeLvjpu21sCFnO
	 272zDXNTFB/qSqJ2i7BQJrsXgRPytgysIcVN4r9OlPRjn1m8E/R1j5oVISbO/L7PxsOLD
	 AJmZmk4l7IR98LaEzCGw8aWeBJw654PP2tmZSbq1PQIk4fdvFndiW2hOaNRTIVcI1aOjq
	 aqtF1U5HOOL48tKNZEZTHlH1u1vx3r+dn/Tj3cIlFhdqsrChhw2dYSrINoXJai/xJVxHP
	 ZGJYz6/d7LnQoa3ZKlYqI8T24wcuaiMuOewZWlxqen1G7cvWz94wlFI8xaDw2VsFawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
	b=hyCzd3wqzIcSLh196B+VpgAvkm7lsjSELudmPiejK7HRq++c4GQCT0X5U3hR74CuYPHX
	 aBLzIfO97ieI23wxm8Xa53PbjHtWSXLK96rwXeP+pIF9bTBFb28kaID7s9rQ1eLZqTv33
	 ysT+zJhW4SkbS0nST84vuuQoHItrzezRSuuhsiKTSm01GeJhUp1M20oZok+x8FM7cyZ8E
	 S4tFjmwlqaLgNMjb7bK3NU4fCu/SBNVZOkK3g+2wB09GUr26Dp/jGyEmxi44TnLl4H7nG
	 hBoh7bwo8O07/RvYQtwom0OnH3yX5itiNqlrn2BaNhzA3LWWIdAPIpJmMG9s1qjNX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ9uCZLn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFBF606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFBF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ9uCZLn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc20334795so13660965e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797025746; x=1797630546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=CQ9uCZLnm4V6yaKUdgJ4Rv/kLaVAt1fjWWfeO5SseLCFhR7RHh9hX+b0IJdzXCfffJ
         +txjMeju1quiS/WBnMet2M6afdQgAG+VvoJ0VPNON7cpCPbl+IrQpjfBF2StaMJ4fHtW
         cYTav+9Ne5nF8aCIoX1fGbTwky3+PIjJvuJjmj97v4rqIGxGbq6T6fGT5mGiYqvqwkxE
         uC20M9WpJbUNbTw3QuDt1WRFmeG/kduun89Oh8MaKpmk4JtrxW+WcmUgTiKr++pLC7MY
         PO/vM02solDC96KaI6iuIAcvqfNzzq9tljcW1ZJlXGCfXTdKEhnXTLTcV5sTFUZ1lMhU
         0U1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025746; x=1797630546;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=Xi+h5aCJQ9NNKrdn/YNxEjwc1PCz9QNrbHCvtXxKRhkSaZg5eCUV+UTtJmVaQilEn9
         sz/2VLJS6JVr95ur4USgpt98RxZeVjKNuHhZrjQnpuAVtMSONYCZmOGfNyTfYpzibNqa
         rd6Qj6PztVUs7fyGTIvmBJatHg+/oNiQQ0UQQh62GSQHqWzJNlf0LZamuIAtfIs1AJYH
         z90hpQfM1Vtne5pGDuhg88D+1HwrHBoSg5WVAMbcOzpxTOzsYtVZzqG2t57jc7ADtOwn
         Wy1PwXXpEv/5x/GrSIUpK6E7RtFJC58vp+sxD6mUMFq6TTGGV7d2LP3Lu7AONaRFR9/d
         lGCA==
X-Forwarded-Encrypted: i=1; AL+hErF6Hn7fjz5fsiczkQRdwXMsJ5JoBNkt4hCBWEszUQtgHPfYIaEzPKnjbDpbww0n14AUHBCa2j/hWo5/unY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3vdMRcelx0hvgdlOjuZtJFwCI77LyBQ1Mf97zTGZvYsdVLpzK
	f3rHLMZZ7oW/ouErFIaGCStWJzJU4abNUoPruveHT9WK0b0fj1901Oc=
X-Gm-Gg: AZFdTZcAM0KEbVrklWEl4qnRuYtJzyOw+9oeR4Bu9P75KkVE9sJTQEe2jOYiCFSdRGf
	vRCuF2ItiePkFQ0i8srvfLF0Mbs9YMg9v+6swugNMkprhnkuAo3sSUzXvAz2Ur+JxuoMZl5Yy1E
	SzcpRycQlhA0aFBDQTTRodI+gRLPzlmMtKsePLUZHShLK+TjW5ONEBVG299xKsQk/qBWTprBXc4
	PIy2zT1fUc2+XQgE1qrFy9sudEFj+T+8uVq73lkDl/cf7Wdxc2yeo5+woNvQHOf+bVmqpOMU+2B
	dQQN2rNQcXG3wOSAWvx1empTlT3UBcoLVSSFSSNg2IS51adPkfCTC4fxLaw15yj/I+/llyztyiP
	gQyz4qQQgJl/rFdBp8FROVCHErDe2cZJ5UJbITrkiM3kwbp+rPvWOpmUUcSQx8g28FmsHZH4V3y
	MKIMTvWMbNE04hgD+2Pe/JhWy3XMwWsWLakHXpwyBNcApUx9HBHK8hcEIXd4+PffoZX5tvxd8Zv
	Ky/To14HbviBq9txkBof7zNENaFzNBZq/NJmhls3DQ1x6BeFtAAcjYL4mqg7It2mP2QZHjs02ZI
	IByNGd52RPk4W6oT1Dvtj9LbBlhmrClu1wjGxSbX+8bt9P6ipvvPcXEgxhVPXW2kuitHyC8lpwI
	6huOd
X-Received: by 2002:a05:600c:4f46:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc277eef76mr93415295e9.0.1797025746391;
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm75827205e9.6.2026.12.11.13.49.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Message-ID: <328221a9-9257-4327-beb5-3326c0a6929c@googlemail.com>
Date: Fri, 11 Dec 2026 22:49:05 +0100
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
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
