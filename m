Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962779;
	b=w+hEgkrRpXFLryyxsib7UOiVtS1g/mZTP+joIQI2hNh85kOoSzoAVx8dqAPBf5+7EV2j
	 E8cRbdA3uA3d+PtnxEyte+iVgYpcDxbLLzklg+ZYJZDnGdlWi6fbM4u9D7JqibnlQqiQN
	 iGDh08JJiLavG9zIIJQE5LLVa1/cDagcaaSiDaJm3eFhMYXhbDfrQ1noH0M9f8bhv+GF3
	 4Zz1D4VKE7tdXK3ylj1zDtajsuGP5Udz4SMkOvmu3EaLBRIxanMT2vZ0jn6UT/dmlS1NU
	 QTrjd+ite7YBzvA8QO8M1g4oc4GxWA8QeJQMZO5JpUIVwO1OGb07onqhgSQEOrbThFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
	b=XzSEme4qIXbEH8Ae3dDDa7AY57YqYbprG4BDQlLmmMw6lubz38XDgMw6zraEcL9wHRAa
	 Mx+7qfUo5xcpciXQzO292MrYywIU3ci48evUVN93ID/5lPC8LDcGdDHoX9Jen8jzSk4c8
	 HGntcD80gqXVNYBvh9duz3aIEPoifiwHF4nIh1zYv6mKp0DVsJspTUqo3GxTO/Aiuxvgk
	 Yl03bHr+VggBsuae3ycgk+pB5yIwxx083r8zhe2KOxui7TVck9EwepLLmOvLnW/P0pr3q
	 /aFJbZ9gDB6yJNWCnNOd4lu730lYj3sFPhB4HnsLa6dd+8xmzwys+G3PgB+IGBXggjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tL7FraHM;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D22606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D22606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tL7FraHM
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso241880f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796962777; x=1797567577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=tL7FraHMr8/7mUZlKE7vVoa5+w7O2aKv8gGyeCVWuhTPmGBHKOFbV4d2geVig9/lYs
         gnv0qHqhjpc6lG/i/xWcdIT8OVPZxcMoS0XyiwmtJ1f/KWIQIMFySjKpgbuvmtuzKbJA
         cnEt/cLCR2wydhsPE+5uNkk9qIboMKLJtFan+aQLTK+uphvTzEpo4Up9cVRT1qjhQ5cm
         1WgqbyybEecD/87XmuYT+TXfq4SxtgvEE/OUtkVghmbqyXhUsHThr1/WiIHgTu9Cl1dD
         /JwOtYvJujTEwqhfZ7U8GOBb3G25AnANl04r6CeJ2QojTGijDxsmv6haU9NPWHmJsS4y
         BpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962777; x=1797567577;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=KCAN5AL0NCxbMlVU5gomFiH23xOusl121oVyNianGLI1qu5cjuo4IYWDKGrRR+Gj5j
         n5rJzzl50Cr6h92zaLUHtFZ6+T5o2a8t2DOsTNeN4a9FY2eZwLDH5yU0KQhKECAx8bVh
         PpJvBqJdiPEpHf1qeukEso5EETyGc0rJucdh9IHblEeHY7nSp1DgKIxKQJSS6OLF/gbs
         2oUP+9Oc9eCGXWhafaDljrMGHyRcSkAtVSU9KbPKEYWnltyGpIdFjAnV4Kz/LF8vRLUq
         rBw/eoK2vrbNFbQ45vJqGeuRqBEsr+S88O/333zdVtWVwMu01qphCmX1rKLH1CIzCdPR
         /fHw==
X-Forwarded-Encrypted: i=1; AL+hErEQf5J53ThZz/xrV4bHsEIs4uMS0HgZxTpk0EfUf6yGkYV8XyG3rTaOwijS1H2D3s4vBrINkp5FV7PXtAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjURhNeIPRzLdnFlnQi5DTGuIhu5DfUtPpi2myN25qmrOaQrmH
	FF2Nwfar5FGxV5xTRyuQgN/33Z+ZyndFp8EQydB5OxpHeEljhSiyonQqCJBJ4CE=
X-Gm-Gg: AZFdTZe1Oq20hgDzx6cNx0tvhY+1X3F+/S1GZ8kpY6UCODufegoVRhJHFygbIz880cJ
	7zLwjoj5BFxXPsJYf39/ggdT/ZKF2llz3Aemv/681fcOiMuXLsDxRCT32yfOaz/QElSJWxTN45S
	ggFRAZ/GB15EtF4fRSClfYdjzugGuRQlW/W+FrIQKM7mhEb3UDKvu/X9relEbR14V4prbgOCSxt
	QPvr/xi/99qz+WzfHFaLOveegWXejKzM7VguWvuRtey3xMATIl+wwnJrsUKakjiSD2+bId0NJ2+
	q/TLyf9NImMmbBL1l0HD/lTp2b+MTRhcv//A3XkbwcteA5eUjmdn6ahUAJgducCykaCiN7EROQO
	S028aQj7WRsfAxIvBzxi5y2FYHby0Z0c9lr6+y4FJcbpK6PibegxldJJTZtPKki5+HrwxPuIOth
	T1Crk03+49A5+MewXb5k8jOYX6islkclNljJ1Y0OWCkMMTpgaCJOSJ7hk235XYSrUA93cyAArF4
	Cb5GFJ1Kxt6UgZEEfeikQj3rahybPLD7X+8l87/eq0EZvFjqmSVpMSP2L+WTTIs/d21Z+eoCuKL
	fxsNKBpObFLVedNJz15my6kiV5sK0XmQ4iH7gFdFE5nOgpRblkdV/cWn80krOVcLIjLmqaOQOeR
	I1gnaYStT+61wS/PbHKg7SHK9Gw==
X-Received: by 2002:a05:6000:4810:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4e33a13d47emr2001968f8f.4.1796962776967;
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm2813512f8f.55.2026.12.10.20.19.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Message-ID: <3303abaa-34f0-4045-a835-1f5cb99e7c2d@googlemail.com>
Date: Fri, 11 Dec 2026 05:19:36 +0100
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134032.263532301@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:31 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The same as in 6.6.165-rc1 applies for 6.12.122-rc1, too: 
I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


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
