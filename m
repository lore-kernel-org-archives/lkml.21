Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511417;
	b=gN5m/UI131bIxlhEuh5HvigQVzz3OXcP9UTCabOnpY3mhgz9P7V9cM1fqt8kkmo+5hMp
	 BK5yyyFkktJfgKXEMYdeYhrmysERVGYjNvB0mZxr+0oD5b7E7q/Qw1nmlXt1kFVJQN1/N
	 5ECru5Kid0qOHwDwLfQW+/M+9aH/GyzFxbbGy0nQ0Q83+xPJ91BsUeyDYNqaYCgpSrAKw
	 ZNx11LlzXYarV5bhytCAqOcIh/YrhPuv3r45qCy1eb+pQbSXk749JQ78IaYtQru919gtR
	 i3AX6ByP9YTAWRyVE4OzG9meLtSWbM6JV4QasSyJWHpr+nRQORZw1KU+ne+I73uJWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
	b=0BTEP1+RmEBxCjfs/jxD/FhRhxO8jso/6cb/phCKn1eI7g3/3Zhle82ZCli0Dr4uny73
	 OSy12h56lALHpDN9TgRGKj5WPxtsXq1zoMCBGMeIRwTCsG+tWUh7ONrUa9fC/gwJdxC7K
	 2U6XNeWgtND9gQH31uC64L/nJjcFc/0AJsaM4f/+/wX3c5BdcvzD0Gz6ZTfgMh4E7D2Ta
	 X5Q+QELH5MqNc3sekq1X0pyPaHp8hevMFYhBAST/fn/EnA4p9YZv5qVayEAj4KyLN22AD
	 QaSuB/UeOLuKz23gcX+mrPbKhW/Cyy0pteE2PmetsZUHz15eKV4ZWgjbnOsRzFnqy9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lywrAHEQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B154606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B154606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lywrAHEQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso333850f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797511416; x=1798116216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=lywrAHEQno/ZvL58udk7zMHHJk8S3QkKNWvD+R+Qg3zuvFlheadgFK+pRSaQIZMj2a
         UW8wZ23HPGIrCRRwuNckRRQNCjHwDyRZppsD1oHY3DFnBByL+b8XoqfZ8o7Qa6XUEdsn
         tSVMwqDSYh0mhoJ5rzzvtb9oOTbRdFPNXk6eISrEb9K+UyCKd8+sbyK+cQHpb5/HfTcS
         vaYJJbhKu+fmuvz5Zv8DN8Wzza44NfoW3TW6r3Z07Dx/I/WruRHLtTqszeIMMrecj3Qs
         WVoS7XhU1Yxr04zBnPrt1QJyY/x2oFuyhBvFebCCjQ5y0l3OI9UQhn1ntoijHJb4SmZd
         yIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511416; x=1798116216;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=F9RlEalb7uDAAPWyKGaj6Cu9Xf3g3P9eSI4C+mxBhnHlw/40c2+oEnraktJkhuMVJn
         DV4HdxgbgOxEdMVadUUjodptO6Mu2WdQqVe5ucZtMigYfvhZ9BMCmVykh7dYkOg2pFIa
         kis9oDTAWARG12fVzAFRoySPJuln57QqeoIAww8W47ICYKtrEWPkJCSlkwv3qZ5jeHxj
         BWiDv3p8MVrwkTAyLVfi36k9BaJaCMUwah3D4ftay/pPKMSoU19DNoD65zd/JbmJCeHC
         B1TVNQQwYHLk5vzHBTF8jfSdzTrIVOFVIf1cxbZTSO+52zClV0Hvv14qCzI5bXr40N4m
         22Rg==
X-Forwarded-Encrypted: i=1; AL+hErEKI36LbsKOX2vAZ/f6A6WZpD1QVJ7H/K6s79j6s6XMBLBDjfnxmeSH+3jUUOpjfh61JsSQlbBlgAl5s5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQ7fmO/BMx75gjLRJhbiV7gpiOz9BEhwm6KrxTLvJBmjewd7s
	Xopi+lF0cCxbmhvxl8KcBJlvbjcHuK63FUTMLIAJmdWMxjS9w++pR/E=
X-Gm-Gg: AZFdTZdNxS5Qx2NVg6UKc8TluXp5MsKxqjBE+xzFET4t9gIjlJvSUxfJDEiz5BSmie/
	IVNbcnOV/zJalLt5i/nyY0XZWu7l58qCxEa53toTvT++THmhk0rysRgtj4QB0i9uKdXeKCJJo2i
	ZJYlPNEtiNHywOqSq8ZnZbC03EJPTBLP8m6qogbQJCpOicS0hp2xhsEiy0+sgrmKHZ5CQJjzJG0
	VeFWpm666znCWU1TKSr5/O7yOOZHt1+/sGDHkKgynolZzGIScdDYwHsXafVQXzHTp80C2K95mcD
	PRXuigiOx5wWN9M1sbBPeu1kyNLFPHpw7GZnNNQ1Isdbga8T8BknPnnFo5WEeDt9Q2Ebt69mgBT
	OUOKKXCQ06Gc5LsnaM+t5V+uxRPen5mUO0lxCKSdrBbQuTm6/zFcEyJ6bc8YX2W4G5oWWaSi/ub
	3K3t897ywryJ7QNUE3CEWL/TqGpGGR9/qPPEuiaLAbh+R5I2YhGR71+AKDVPuZH6/8An2JQoA5y
	ki5xkHJvN5fTe5EbEEclOE5vkZDfBQRHnIfb2d+owpkrXLQZIW62irtFXPv4977LqEM6r518V8/
	museDx77lgcDdn7c+MXbmGc2cgs8LgdW3d2GV2sqHp8/OEqEqBYo19Ui/qTaHf8ylbHoseb2FNJ
	AV1s5XhZZLKEZn3hx9v+T2h1L
X-Received: by 2002:a5d:6dc1:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ec1e8011bdmr2703712f8f.45.1797511415402;
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm11893605f8f.20.2026.12.17.04.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Message-ID: <ed3a5d48-9633-46c5-8ac6-ceeba0baa7b9@googlemail.com>
Date: Thu, 17 Dec 2026 13:43:34 +0100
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:37 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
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
