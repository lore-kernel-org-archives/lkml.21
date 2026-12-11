Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949364;
	b=Ei591pCWzd1WBldoXGDBiYTEk8mCt22+tQQdVC2cr4GyiLFJ/sihaMm7j14QLO1cNJZQ
	 Nfd4G039X0vfek2dl/7Tln9J1yo8mrkcFnMvSASfh1sFa7gmWxSGea4xrOLoaiqDsfgUa
	 4RAwKlxdj2LlHKCWIJFpW3MqTjMjVG9zqrNwFJRiZRXcNbf/R0QhyvJOLkFleKSGyOtE0
	 Dg9GAO/N430soiAC960U53MvYGrCWy0zQ0B9aZ/qzeFjDXGdVw1i9F57CSCnYdqfBSFnK
	 d4NQqF4GlEzE9GXv0egqzp4p6VKTL2Ag1O25oLCgU3jTZ7sazT2I8xcI+/5z79g4j7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
	b=GEJpe4xGXIwGd1hb1r15xGfO9N+bGUAxrcZV9V5s1naZOAunlcnhfDXrU8NAD1o+BeiP
	 E5GRAf/xR9m2ox2s9ZC/6relw67rLj7rdEg/j6Vt4rttNpgNuXOcJVHlblxCH692JmGmp
	 /poykDsX2mhbOdThaPiFfH3d6FczD872tUEeAY0a9EN9Y2ya0yKA1I6mliV45+XgqOT+l
	 8qiLdmYqrQ0aq5rmmTheMjA36munmmxhVxQPO/mcEcWzf8BOyH23V1Iflqw7QU9SPd8+o
	 VYGgSiMRnfmJIHUYzvaKa/BbFJ/MvbYlwpn4vnq6DWv/UEsFJaa3wMRotWAAm52l1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6B6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03f3631b2so580955ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949363; x=1797554163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=L5O1DZNfnOZM6MMlGDX1dlQ0CwDN22lmfy2XFOibIGpF0DophneIBjiqyzYGdro5TZ
         UtTPyyufZqkDOO7uQ+7KSMOTh7wJUMmevXL7r1bKWv9eCStoEiPfW4M6bl6VNk7Hjmqf
         1AGzJhqGe6bcUkCSDwIREgU8ZnNWuikZm3KPYpwPtVjOHaoGNy5ggegxilsMSTo9HB8x
         AXIZvKISEz3vuBpYaeEE67ZFni491VKzaHJV7O5s861v9bMU03TYc7Akj0tVEYWb0XJr
         L9NxL9QjLvRZ6X+s7a4IHshuby598povsaABWBcpBskbY6gPlk//wZsyadEy+85pDL5M
         Z2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949363; x=1797554163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=b12rXdKfMcxT5iCKww2okC4yYN8xxdXX3m+u1D06+JJSjH2CCflN7vwEJ+2/1Ea8Fm
         sozD2jOvedtizQGN8Y9gVcqm5bACMRBEROTcKD8IrVIgZWnuzI+4TreH2Ydry69SG4YK
         TnoE2uvAAA3M4gQNBlTOv/Cs0/BbrF6WXjfRGW8+XRlaiYZ6L5Rb2mTCl22j7U5aeSyZ
         ai0i6E7VTD9ZtPMFQt4jkDJ51AceOhgS1tKM0IPX4wNjGD66Ywa0D3cJwDk2jYzEuqhM
         8FaTlch6o4hPDdM4jL/1K8QqVW7CPHfleGG0x+n8dERlSWcTe4DyB9QXxD1VVcfrinNg
         J1rg==
X-Forwarded-Encrypted: i=1; AL+hErH8PkbmIUNa4Twq2f/TqcA6Ka6uyfgMdU7hP5KVXaIiQwzgVvnROwBvMDFhMfKrNKXkMp82JeIPS/69DaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUROaJkAycecXK2ULbxE0mBKFwjbOzbIIhyd/vwJw/hAriJ6kb
	ig6NQX4PzmNSXc7aJA9BpUgD00qlEW8cxOUpvKt8niCaHwMp3gXTHTC9
X-Gm-Gg: AZFdTZfMH6+urN/2ZaKyy9g69dsrZwKocHTrDm/uhEoRs6thFkE9/XVFcqBNzyg92fs
	5Jxeb1NWS4Q/JndctxtBvbHqr+e4DZ4nuVJhws/Nr+lTBTSjzcRk+oLiUfeZjFQGbiTRG1NJT0Y
	a8Eqqt6KM5A3E75Wc5O6SCJWoA4OGWlL5qVWs0O7G4vYcnV8X2vM3ujZZOkeSf41A9YE6OhQvu8
	qgJxiOeRhVPK7YzfRDKLFW7bHAiJNwbGmiLlcZtyFC95Fgegyd7ufbLG46KjC1uHvtnBu5A3Kom
	oIlvqWO2HJGBS5F3I0r4TB4RMDtb0SF1UpIVl92V0k5dH869TQc9MslTXs5ly2bde82k0dYV+mZ
	vparKIakTiv/rNNg1TBr34MkqKEWurZCTcf+gg//6aFzdGQoluimKePc+NR8QusawJYcYAdpVmC
	avXdbpKTO2//sPdrplIEVIXQIQo61K9O1S6HLEyINJqdC5U/Qw9EEk4RFzd0QVApKubaMOwWOYd
	EY31ZfCVmRMXe7cbHPW45CN0dPEJUB7xGstMqscPpJKTTuvCkI5cZH1lTtD5Zh0RzNTGORP7Yq4
	W1MGUIJC1dRg1OsdBmaVA25/BmgR/3zKbVXL4akCeIVvO6NhoubbclscHfOcGX3uw0JgZQtiW5o
	HhAOp
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr9454785ad.44.1796949363221;
        Thu, 10 Dec 2026 16:36:03 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm3495665ad.33.2026.12.10.16.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:02 -0800 (PST)
Message-ID: <a61cd138-8f71-481d-afe8-fe17357e7342@gmail.com>
Date: Fri, 11 Dec 2026 08:35:58 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:20 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +/* PDMA registers */
>> +#define PDMA_DSCT_CTL		0x000
>> +#define PDMA_DSCT_SA		0x004
>> +#define PDMA_DSCT_DA		0x008
>> +#define PDMA_DSCT_NEXT		0x00c
> …
> 
> Would any enumerations become helpful for such constant values?
> 
> Regards,
> Markus

Thanks, I will use an enumeration for the per-channel descriptor 
registers (PDMA_DSCT_*) in the next version.

Regards,
Shan-Chun
