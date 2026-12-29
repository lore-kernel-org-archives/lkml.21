Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581128;
	b=1T0zyjIDDntdzf28PDqcNJBjmFXFNOJTw38owztL2c/6ba/OY90l8UssA5d3HPiv9Ki3
	 FaJSL6c4n4oHAkgWr5OJZkGgOWYlwdltyfI2ykFmlq4a7rCG/Md2yyg619wH5nCvz+SXw
	 6kg2TZKJcnig4AlmVvYsqge1MWd5Qi2hWXMXvRcRFWmZXJyQ+tnd9OY2a7Y2wOYkSQaOi
	 K8nAIkl6/wWkhAV7KD/zu/lbEcQ31QjNryEz5n/fs0ch3L8zaLiExMNjTsL0W7oAF9OPk
	 ZuFsD1cvWd1sbeRTFEZhDR/EBtTaLwQdqAs2WRKYYRrNAa3+049XBX698ZmNGqVj1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
	b=c/kC8B7Pw6eXL7K4My1G6o5wBFsCmvRpIDKbP+6X0CMBoLxcApUreVcRxNX5w9Ae17c8
	 oEc1YYgOSHO7dFIo1X7r4AWL9V7k8wUOPDSuiOtd5KbfAK5cMrz05k1iVE9z3sT07Xw7t
	 IMXZ6+J9Xd0hLuuCQkH6m4hFTZaCXAztliqRC5qN10QFzOZpJgzSJS4CNt8ALOn1wSlhS
	 RgIlak18Nvd81yTOTxqW/nNA95+2dyLfrx8JOwZwpG4M0vIfgMp++905Su9jNd3NkQjAW
	 scsKGV8i0Fo+9XRtdvxILuWwc73mcwpBG4hyni5DJOkmPQVzssC7xIGxduXYH15Ie5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D363606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D363606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681e3bfaee2so5713834d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581127; x=1799185927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=JRLaDnoh0eewP0XERxIetlzo+4SQUMpFapM2dF1NfY/03GeYcG1MXWfQLxsaN8F36H
         OttOUfh+Oglbi0aXRsHwoMHN67GYA7uZxE6x+tt0QM9hQV4a/Jv0LG7pDawBC6kQ6mZG
         l8TC4iVCikSDnCIVO/C9LVbXbXuW3ReBFadfHSxonwaL6bOaGdQzscQpUqHabkssGLwI
         Usa/nVwyiMG/dtxJhyqt4VUeew18bmlMiBmRQ/wrKiEB0DFCDlxXAM5vtG0cesdrYlWW
         Zo8hLrJpl5c84/WCcBwJRwafBok2SfAGLMZaBEaghQs5uWC2xKBN36wi9e4/kv4UqQOL
         SdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581127; x=1799185927;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=gqSWCarbSKL2cr2qwUBmED4IZdb22qBC1VXDb+JpBbjCavb4+yTPEtMuwS0sPSsBMo
         jXgn0mEklLy0wlhW6qDhg4U2QxeFXnBfaaGpicZratMBV2oF0O72Fjzr/FlTAo6inIZe
         8qPaw0wKSCVP8wmRa8nMQIxpc3khnlOpzOebSBFgYmqvMopV/iegjgz2Z+jxfCgwuaKM
         2XVlkIW9buBd0Qgr6s0BwyNRYJfezRUeynLdTdO83D42LMkH5SRXAdj+is+oDNHQUc39
         oa0ufXjbavLV4AbOhSw0m2fSlpi9sYr+sktJMPO/WPyBZaOFFZRTjMI/yfEIk62vtuOb
         071Q==
X-Forwarded-Encrypted: i=1; AL+hErENxxc/8Rkw5gBLMhAT7za0q8IrdvFomBclkf+2sKDHGZDwscHO0vBHxbkSWVIvxEBf7c4u2+7lkwhhzjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKICJI3Fl/q7L93qAO1IBPePXGY1Em+X9OaxkXmndG1QxcPcaG
	y/RGOym0js97qfH4yuByCKGEbdib30iU4uO/puQrECICLyQ4Kc0HxWXI
X-Gm-Gg: AZFdTZfHmh1dE5FgVn9ApJeOC+Bjhw8aawnaqDt5ky+4sBgCJKmnfD0YvdspbhuVMvQ
	D3Vp8K3eih/IOrydWKH4W6R63PjrYH0ETNGADIzJ7tR4LyJ85iBbcIf+jXTp/Q3Jfe8V+sk8sk1
	3VY2AP0hCO9foR1sux+MDHLRNZ+Va7BOHHWaadJHfAOOsTMoEK6xcN2ZVGgnAQEgt7KHAar2XqG
	97FaDEhkKc1B1QLYQaDt/nQNS6r5Hgt7dx3d7fEY6JyAbH/rvKgCBaKXyY5JTMmNtXu+Eb1cyWr
	mPf6uMBJCeVvSi64xr6t3SyEAu5mt1IdwpeE1xYHNISklGBX/qRuZv/fWwwsyy8Fn6nIRonc9Gd
	mR6qVs6+1Yvc2cNi/JPgTQDfB6jccZ84Rz6wDsiKGPq0xvS3o26HrvPF97mIRfPv1TYPHULY6Js
	vuhMNxAJCOAhOulTp7B9P6IKOh5KNHIfxdqzoa5m0a8x0w5A2ndbkcgDWZI01/omSSV3U8L+4T8
	Paem38IdvLI3ibUS+Js4f57UUFQYFbNEB6XKw1P1DqtvLUe4rqSRGuFf42ZBJCQgAeGsyuE6yh1
	Qzcd3JcPl9rytEZHku21POu/c0XZl0yI9hDLLqSZ0pbIlUAf11DzwmV8OMRaW2Dzi5BJhmKaNod
	TP6WqgETVZLci0SlhWIIbz6P3KaUBS0wJV8kf+aDemXoqXgOEeTdzbJqWDF2ufiS9
X-Received: by 2002:a05:690e:1919:b0:682:62bd:78ac with SMTP id 956f58d0204a3-68262bd79damr2173215d50.46.1798581127374;
        Tue, 29 Dec 2026 13:52:07 -0800 (PST)
Received: from ?IPV6:2600:1700:4301:34c0:4519:ea06:8959:a8eb? ([2600:1700:4301:34c0:4519:ea06:8959:a8eb])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm14197353d50.9.2026.12.29.13.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:52:06 -0800 (PST)
Message-ID: <a1340efd-5643-4f88-bf59-c2c29cc6417b@gmail.com>
Date: Tue, 29 Dec 2026 16:52:09 -0500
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
To: ericchancf@google.com
Cc: rafael@kernel.org, pavel@kernel.org, len.brown@intel.com,
 gregkh@linuxfoundation.org, treapking@chromium.org,
 jaemyung.lee@samsung.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, jimmie.lin@gmail.com
References: <20261211152825.652122-1-ericchancf@google.com>
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing
 direct_complete
Content-Language: en-US
From: Matt Cabrices <mattcabrices@gmail.com>
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Eric,

I hit the same bug on a Lenovo/Motorola tablet (MediaTek MT6835, arm64)
running a 7.4-based kernel with out-of-tree support for this board.

The two affected devices are camera sensors on I2C with no driver bound.
Their fw_devlink links to the camera receiver are dormant and
SYNC_STATE_ONLY.

Without a fix, power.disable_depth of both sensors went up by one on
every suspend, from 1 to 6 after five cycles. A sensor driver loaded
after that could not power the sensor on.

With your patch, disable_depth was 1 after each of five full
suspend-to-idle cycles (rtcwake -m mem, s2idle, pm_test=none). Both
sensor drivers then loaded and both cameras captured correctly, and
there were no "Unbalanced pm_runtime_enable!" warnings.

Tested-by: Matt Cabrices <mattcabrices@gmail.com>

Thanks,
Matt
