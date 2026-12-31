Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711625;
	b=Xn9SW0mXZ7QcOa2NJa+yh1q2MMjl0J5qSSW+CjbiFtRn+zrV43mf3qPDDARcpwXMJfdm
	 4kuVGyi0p0bCTEt/6lcoNUxM9QXDfQmW3xs1LZ1cd0KhaQgrP28HAr8EjdCQztffeizM+
	 IKYVSfmoZ8j1v4O0V6jcaCECr5FjrpmkDuagYU6eitUKZRwlbFT4X1scl5LJfqEYNoCsF
	 Gqbr3T4w+oO6HiAZ1oozPEtu5jMzTyiUtB6xL8IFbTXubotqQ+VW3XLXarG8bolvCRYVI
	 jJLVG7CP8VVIliKrq6C0Jt8ExTPTK7HmipG82uDmxNCEZsTNdyYtw1Xj1YwnPareT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711625;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=P0F+xiFwfxUOw5nuy8T8Hk/TO7TGzba3o/+ae4hoZvQ=;
	b=0zXriiox3cpCQ85AMt4cWs3Q+CSYaeLhlYDtQiGMsIW4j9ZIrPByRe5ebH/r0xDTTIAK
	 ajbW9yiw8sxTds6k830ETKyhayBgDM7MHsY4T2yoWmL4QHhg8s77KceO8kvxauHzfZvrT
	 gnT4hTBTOIa//kQCbhRo24S4OpIOvSgh0svyKgX50vaSrOkx/kISN3G+txJR7RLoHKEix
	 upXvZyp/hdcirp1WPPdtFtrqFPoE0yJth/xGh0rzi/1KZzj+oM+IuUck/6GLJOP8lxWaO
	 nT5ufli/oOQAI/hdLSWkLhK4utVY//m+OqiK445yYKpzDHooNi7vkYYEO5i0WgyOmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="aQLg/tlT";
	arc=none smtp.remote-ip=62.149.158.117
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECBC606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECBC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aQLg/tlT
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id jD3exn1vcW4WdjD3exETgC; Thu, 31 Dec 2026 11:06:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798711615; bh=gfEAPoPu0qqskvJ519BnyKda0Xu6TlZ6BNFvY99MlR8=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=aQLg/tlT9bSVbUKv4M+O1RrU1uDu0QM+aBK4E3q1Sw3JUKJ7sdekqc1aX5z6YhwP5
	 EKHsgWl1T3tr2grdiAjUGTTFPxC8iSZLeyLhFZLsX8CPqRml6TTnxC71aokGBgIp+c
	 nNxv+c8ipJlptZbHPJw6cJlUebZqaSwAt/PIDzYlrJwETUAdhFdkAoFG5jMAOLn/EN
	 Rz49u6U0Bxhx4dQYax3uxQiZug7VEOKPQsbxck5IOKrSuKnBSt2kvwTAw7DIf/jPfA
	 nTPmsKALYEyudNEqAAxMCBqDMecHiHm3DMhjIKOGOaf6KgqM2HB07/JqwdFW3t2CqN
	 gD1tC5MEi3b6w==
Message-ID: <98f466c7-662e-4331-807d-ffbc5683da30@enneenne.com>
Date: Thu, 31 Dec 2026 11:06:54 +0100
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
Subject: Re: [PATCH v2 3/7] pps: generators: fix poll support
Content-Language: en-US
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfAJI/jNHWd5ePF5ytMZR6Kjks/wkEXrznIB1jMWafVCwVUaP95NcpTtgjT+fRGnf4gor+vFPiLzlZ5mDQPw15NwQQW1bfZVxxXmw37/LSHab3aAzt3g4
 Q259jlDorrUQi6l64QTH/jpFxFi1WUDGykkSJlnoMa0wdAZWtEXzAuA3MiingjNDvgJVOj0t86PncxhMsRlMb0ZVgzHDb8hVcgaMMGmqV/j0LUrKpH3gAWil
 rJhAiZxjtm44FvOKHNl/S1AbBFlhgb6bVtfyPC9rimFXXC3MdVfJpSoM+7x0+GFbjRfzeAGb2Bbx3F4Ytp+kbkIiepMJpw9hJgyMSdISNr/TioREGmwxMNwD
 R5PgtOFBCjdizxE5AAw3GKW+iQY5Jwwsv95YTdyeLiDMsJBeuzc5aIKOzYfN39W8/5opWsgr4UKHyDwAgnTUVBE5qjGrhuFz3IHw7aS3M2JDafZQ89MN6U+0
 ci6XOy3oXFzSYVKJRKsQLQsalsfYiGyC9m6XDKnbq1Qc32SOFTN8D3pTEUQumEZ+AVCc0MlIg1nXwDjxcsQCSifJ65dJ1fOJSwsp+g==

On 31/12/2026 16:36, KhaiWenTan wrote:
> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Cc: stable@vger.kernel.org

Can you drop the Cc: stable here? This patch changes what
PPS_GEN_FETCHEVENT waits for, so I'd keep it out of stable.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
