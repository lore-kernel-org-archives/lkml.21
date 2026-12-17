Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512981;
	b=xuMdsZe1uR/w1VUIfnm1GABR1BdtJOPr+UB23oTCaVmkCH7aYQ2G7arC+ZdP0sPxljmS
	 3HH4bBlBLXwkmRH/GkyxT7ODnweY7VNXG1Eav4mne24GneNLE5mm18tdlPNC+n756T9CR
	 n9N8ORkgjgm+yUJ+VPWe+tJEIRlTHN4S2ZxV8oUagcOKTFzYqakYlUJPY1sg/w1Z/B6Dz
	 MeRP4QYeFsVzVmrIjJmDNtSijngZctNJexRKd+81hL5cm3JitTbgZZ9Wpl5p8nBP/fuaL
	 WtjTGbVDzuMDTFAE0Jla24MlJjDlCyzguJepToImEINaGs6dxcBakQkXjOqd4uyNH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
	b=rtHsD0Yf0QasvYjMNspptAR4fKW5V2iXdDW99I6mjsclC7asmVHxv9p+k8C9NbKdms0v
	 u2V1NOFkIekt+Cj9Svl9Oc6xRQEf0OxZctYaUeL75aUtFkQuOwoRyGRLahN5v84jCoYMC
	 5WAH4MG4EtJCtlvboq/gr204meuy6IkI/nyz64iO554JfchGDY5syFuH5bvqTw8/vQr2Q
	 TWH8aow06HkMxzF0BY3XMxOLYy9YqbgLOX0fcn/sHaMvYeHgkLZSoeD8ij/Dl851MdmPd
	 kjTFBPtA7s9W1b8bPekwxtQAFHHTNCnXzK5ouPzBKcrnj95CtwWBx3fzJwfxBF2sb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=rY4of28g;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF78606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF78606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=rY4of28g
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so575470f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797512979; x=1798117779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=rY4of28g/Cva08ip1JaKn0omjAI/tdkl/fsSbrzP4o0XVS0Gxwq69Yhy6a2LWwitir
         dVFXClrbOWXkKLeXa7zzIDVVrv7OmU38cioIrHygPAqilHztZf9XiwqnvXvV/kmNjnSD
         oRuBjOVkWfQ8VnDF6akHKsxaSvmGNNRNyJ09BbBiDBx4jrZnnBv3qZ8y1qCuLUbnrxae
         SnBKLO20rY/lOwwrvUvUGSA0tcwesg2ZLjh8hb10anVBidHv+ZxmVWoS0iI5e6JDlG1E
         ueCFxvpsSaTwAG5ASZFaTJ2xqLQiKjDD8OWNB2aRvKYo65izV7Q7udiauV5sfzTWJc3z
         elsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512979; x=1798117779;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=awfG0NaTGby6jAsMcmhRnrNsFEGoDff+a+4GAgwFjdT/m+ggVsdxPbNzp54clMuXJv
         dOYUAqzMR49/3O4wpK0TQSkHb4Vf2Pta9mGPhhnJ1yEFRM6LY/ZP4NDdCA+CichN9utU
         CWwvDynVe1lcZ9oJAgebb3bQs53/RMVCIuQjpBZ+Ng5sLV2/a6Rh9RNnpWXB85Omelt2
         HOpCRpfMkANENfa8Lv0kscCJoW1IzsWYKZSqOI6TLqnvuJoMpLcOdtf8h+yjjqvg1e7b
         asecMgVR9Sw0VyHFfl8gPavOu2a3dOHXBbvTk+fJbGaEKCjSNNSZEh6/9+Jnpk+OarIK
         WnJA==
X-Forwarded-Encrypted: i=1; AL+hErGyDwaiQeH8QDextOSSCagBshhShMu1Bj5K0cUpDenHfNHf2Iw8K6bDLm9ySVo7/JaipNk4rzI3vZy4ZAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uELe6D7jk/bTfZ+fVMwH1YnuvfFHr2kLnTM5gtiN8bC32OZ6uqy
	ew+cCW6qpdo95rcU9X3S0zFLG/7GeIghTxIC6We/Thght96gqQrVyVQ=
X-Gm-Gg: AZFdTZfOUBpMV6Qmjnba38pLoW1ih4de/oHoRXJ4KFe7InoH+2pEI9riGM2FMl1XP56
	gAUjO2rWasDmFr3eYbZ4jRF8ivqTDyd0+j/FPuLJK1K6JNQIYyVuTs6tXF6Ue+wjQJoBSwvtFSc
	Cxt8sy/2CbBlDFng1aU8KyBuXdbpbrs4dUR4KX0W8TmdQjguWOw4KrdZt23FlK46mMfUFtFWUG3
	kbNrFMfjdxWMX09JW4AMnPFlYZ4CNpf9IAny6/dc5719HXAl4HOgNIIaWuUfFsFiQnA4bJ7hIa9
	uVln2N9pzvalGb/3syeKZxEaypRgjgAkg7eukxb/snPesb8hoHooLaZRqkyCRQyA5Xk96/kvWpB
	lIZqV0pA96/Sp/lSCMNagkPJaommWVh/AS6VqY2J5cUFMTe8AHKxRICC9OYvhyYBu2NdfwBsogW
	KXW5pe5OBQHSX/CM6Y6eI+68UAeQctejsgfpoCLYpbrErWj3SOc5vqGtmC/we3WMTts6MM+Tc8x
	1Gt1LoSW5inJBNoDEzUDdvfOL0cUnepY3Cu1e4CQM0bG1NR5xmnohGQpkZl85bK2i0vNeWq22dm
	roScseKw1BLVGqZVuAop1EJ6CpPSq9izsqhKP3KECZmemdCXyyw4QFc3/vE2q+b/N6bPYBz1Bv6
	C1pzTWNYEnj2AAA3cnBgKa2Jx
X-Received: by 2002:a05:6000:5c1:b0:4ec:6816:7c78 with SMTP id ffacd0b85a97d-4ec68167d53mr2110944f8f.26.1797512979328;
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm6105481f8f.49.2026.12.17.05.09.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Message-ID: <c5f38f06-a2b2-49ba-bbd4-0756b2691031@googlemail.com>
Date: Thu, 17 Dec 2026 14:09:38 +0100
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:35 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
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
