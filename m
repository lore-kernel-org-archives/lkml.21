Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991900;
	b=dKelXw0m7/yyHMToCEdFTETWhTaix+iI6ax/XuwLS+Zl5N5VA0Wg65DfA6bIWKTPZa9H
	 bkWPRo19DdGvPHI19L+y1hi3TGW4zyfrXJMjsXaMkcCT0UuyxIej1fOjdlHI1zyuCyjh2
	 Cw1WdV7NcFaXQ5d8/Wu23Ue9DQ2QFn9xdhV74G52o76gaiNCGk0S0wg9PM1IeJLrLl77+
	 /PA/GDGyWe4CUYMyO028Fr8Hvm0yL3AR0zPr3ImZQUy23j6MbenwP9uKOhWQ8DmLXERLD
	 hqdUmSmqH7V6Ysg+KDaPM/O2Zz+7h5fNsMGNqJChS0EiTzGqNCHwIb0gM2SqUDG+Ftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
	b=Ts9JCsgR0D07WGW02GXfCrr0FqoqqLt/UmQ2VBHEPJzcDIfEzOAJz/kBdy8XQMvlzoi3
	 scCWJwFJrOCjZGt0cw9Zbd0NMSLw5Sfy5fJJTUP7/FmzKROzmYZqxnDqG65QumwOd5VG6
	 SvI6fr14pdHqEV9CT4rfy7enwQgvC3Ok7fdig0TbgyU7oNqg0QzpgkgwdzS9A/9jvuakG
	 2z/K8EiXUcUwC7D65abCNARieXouVGTOLzHDO3ejmDf6D47CuS73MDSaUuynW+dD/CDsf
	 0exKBCZgPSJNi7QLt4RvubNJ+irLVNQqUFbdTCGyKurrft2iSPFASEKrtGDGJpR5z5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05149606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05149606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so4606225ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991899; x=1797596699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=FsHGHBI08yxwMfQVRtU0tWTPs3aukQNfRu89F+pBuiPbPRcJsixqXaBZCuvyrvmf2Q
         46uArxexjX3GO/fjQdR/HyCqBO31Mggn52P3hGkoDr4PlPoelAdZePYWDdRWMhgrWLe8
         jeW5JnfsTZ981N78tFt3V2vIdhE/x6r9uABui+TrhZKF3/brrWcA9jACmnDdXNK8c3W0
         tMsLe3FZ4iTzvMdWbNQiY2DtVvoA78pz8QKL31K5BYaPWuX5G/NEuHkEicHoEAccYhnD
         ZOsSd2VCIS6u95SfHX3STSiyxu7Udz+GGVGLMMClfEHb9QsSdaHfa1oB9w/sFQrK5yXH
         dexg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991899; x=1797596699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=c0RpQ5k05YvczJRt1dC/NyRa/hUGpcsNyg/DrN3R0+HvTVnr1pl6pAq40Ke7zsOE0m
         zQE/n/j1LDr65kxw0e/h0VcUpepbWCx09kmjFY9YJ4AZZ7vbQydQlMchho3riovhU0j/
         kW7UWHMyucVw02rA+RodwTa7Bzr0LXiqz5DrOUYR2cZdfV83UxCmBjN93z6dKUxc+rOj
         TIvEHqRKdXM9xyVrtiA0BWDW5voBfoK56OULwLLEMY/72FpDThNsGPORqsYKJOMQ0EBH
         azcmkaQ9YktQBZFL6ZiEDgPsMgvZq9HE+DN3bouqjUz22aNh+HszhVlX8eb+gTmO6wac
         hz5g==
X-Forwarded-Encrypted: i=1; AL+hErE93jqOAnxrOd6mij44lEr4/djO3R+ww3mPf874+7MSz1ng0EUshUhSqPZk2FYbU0g85PdxaKciCa4rJHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/U9FiB73NyWWa98EFiT6dyV8QM9Nk387Z8L6rv8ZFWpoBZF2U
	TavvNpBSfNyjQThH318bTpBNsJ1HvQF5s2wFHcnGztdkmB9RkuXhsH0=
X-Gm-Gg: AZFdTZcov0soSn8le5P4XUsjS2ZBfM1yklLFg2519hF4WXtmRvi8YMCfeF8v0HBLtha
	cauCbH+behw/TushxVStsDsr5LGkHKkm/1nm3dDoyBJHdILahzj6PC4+XJTA1Y7Fi4aG+Qk7Bom
	KfOJDWCGlEm1yECERhyLe/fNAmYcL94tM6/EoZDSevL8Wx2rrKzNPzSCvCwtyi5M9Y+CRzGM00L
	PBzl+nikEvSodqbDnmcQvbObm/kVQ0SxmEyX0YLBsHA7Dq1hjPiNOSIR903GlMrNVorI3Kup+Nl
	CsxccABTewYPQEoJ2sNhGFcesO3WRUXhXActKfjjufIpSHmlqlYYngA/uu9lgZKZjLE01W1OJKo
	lXZ+54Cxh3Bt47ms1ZLfjrg1+EZAfKsfhWd03iK1g6zQTIAGdyCs82GgGQgo0C34xHOoM6ZJofE
	YBRsq1s9OYt8AdBhAyYkhKVpQo9XyOcmHGpZhjApaq60etLyvFSJGDnu9JFYxaeEK4YIfargZAF
	gkbM2ickLTEeeZWw/073mx622UerrTboPRCOCPMy8hGUyITVMqIa3QOhYt/6Ln4COQPgEoIW/nA
	kz4oU7m97w6d98JQAM0kX/Roy7TA/gbJ3dM+/sCXnk4iKYtZZnqXGJhGIeZCrGD0zZIkX6Cn7g=
	=
X-Received: by 2002:a17:902:cf4a:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f47b59a51dmr26214375ad.8.1796991899164;
        Fri, 11 Dec 2026 04:24:59 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm16951095ad.52.2026.12.11.04.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:24:55 -0800 (PST)
Message-ID: <5ffd38f2-b249-4597-a3fa-74c3c4c33639@gmail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0530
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
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis
 MLX90393
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: andy@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dlechner@baylibre.com, jic23@kernel.org, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, u.kleine-koenig@baylibre.com
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
 <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09-12-2026 08:39 pm, Ashutosh Yadav wrote:
> Hi Nikhil,
>
> I am interested in working on support for the MLX90393. Could you please
> share the current status of this series? Is a newer revision planned, or
> has it already been queued for merging?

Hi Ashutosh,

Thanks for your interest in the driver.

I was away for a while, but I'm resuming work on the series now. The core
and I2C support are nearly complete. What remains is addressing the
review comments on the last revision, and I plan to post the next one
soon.

>
> If you are no longer working on it, I would be happy to continue the
> series and address the remaining review comments. After the core and I2C
> support are settled, I am also interested in adding SPI support as a
> separate follow-up series.
>
> Thanks,
> Ashutosh Yadav

SPI support is also almost done on my side, and I'll be sending those
patches soon as well, so please don't start on that.

There are other features still pending that you'd be welcome to take on
once the core driver is merged, for example:

- Buffer and trigger support
- Interrupt support
- Event support
- Power management
- Calibration support

Let me know which of these interests you, so we don't duplicate work.

Thanks again for offering to help.

Best regards,
Nikhil


