Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015985;
	b=efGfMovWLo0J+Vu0e+klY3UIhEesEZeTjotvG81Pb3WpRq/De6WL1xw6Io9DQPr3h7+O
	 IqP0kQ2QAVB9ZkZUUqbcfaAtKdDDkA+5NuEqOR23+1kDaZzBGuEGUzw2GBV29xJAvhHAL
	 qyLCQ5xLOoT/SYj4R7M96rIZwmorqfRcBUl0OlQghfU+pC5QW17xtTqabuY9mPxp/jZmt
	 OzgWQnZdM/iABO1BZ6iNKYG+KoVaampA8Up8W/QNjPdvZz/ZbVctgXVCosnm5KRqnb0Px
	 quG/nftrGDuI6/JBlfZ2RTakzEjwggyUOZ8GvaSNS2bR9ddvxmb6eFShh3Ui9WGf1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
	b=NVY5Ha0lqI9dNIsIBKgh+xYklOj/lIZi/1QogfwVNxpCNGuBfo7qGB5Z+njMobhbVR0W
	 YoZDdFQ1X6F1U3axsvPm61itRnDdoxpVZqWbhBNTbOA8oblKHQBT5a439vFKkPMPGNiBw
	 LDBgtKtnXjvM1mOl6Sa+PHD3EG1BIfnoFNW7wppLgNKMNRnOF8ASJyVJzUn5wf4+5suP7
	 Y2Q1gp0uDtRr22sV+w0RTRIxqg0uyndzH+6NJD+yFDnrPdoOZD2MdKR2WVFbHT18Vfm9P
	 6aXjuJslhSnpv+P9ZYbUPk8VbN3AYVxgkvuciYeNYwSurKeGlMpr+E0vlNbPhykJIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eEXoyjdL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0EA606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eEXoyjdL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1031677f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797015983; x=1797620783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=eEXoyjdL7IqbWb3LBDuPTc/t/Fl7E9RYxMUhJfQBn2JiD1hHzASSEWeAUnopt/kErT
         ie519CixXoj+vWlIoQOrQKEEf2fvz8bWTKZP1R27hgMwfJuDouGECslz9YCyg2+m6A1W
         ZEXUwqrY/dKTCTbmPSohn5yQhgvkObWm7JEy9AvvbJxcBZYZsme+CM7GNwj/2nZ0yEey
         Rrnll+fnpFaEQoP/Qf/KMrjF85YT5z694CS+9YdltKU1j1RvWBmYLdWhNE/9RfiC39QQ
         IhAkvb5DmEJTIPtIdWz7Q7CpwQluVL3Srmdkcc2X5atACndk34Eyi4AEeZ6NvCSy3SaJ
         kaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015983; x=1797620783;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=LvucknJ9qDWVax+fKS0wx0SOCfOImGQIyvt+xVzU30Za7keGs6TVdL5ThQSejZiHbR
         12UaCMiF4RVXXgwtoHWccP8acfV1zgrTEnx2Oc2Z76A1VadWyQhy5LHzSWQxZUBoc/zw
         f6Ye/nlmQvDwIqx+VFL42i/wQMgoQ2o5kyRNywwbEtA/ANi+5gR259szXPdxJraW6Y9J
         HvzhIT5I0w+B+LN4uKp5DnhQ1IUC+rnq1iGATyFxfTPpXPU6bU9sQ9utjhZ+sioALtEQ
         sRwEX4WVgoXQAurD1/fSNn3X6uHE7H5mM+p0xdRdp6et4RTizKWyJVfiR0IDklh3rWHA
         RHFg==
X-Forwarded-Encrypted: i=1; AL+hErHclhEmXXLJUjBWUozSMjFL1pGfgAL5OieN/qE66bePZmYT8ftD07w1g9uVhkqe0slc84vXTDc3y83mabE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgnFVrAiRzn+MWjd7qfWgdpauElsyRvdAdviTkizWd6a6JYiRj
	6HeQoGieUN4cTLrcHJwrcIak0LhqjXUnKRGqWF+mGPbUt9z7Q7k5Iz8=
X-Gm-Gg: AZFdTZcVE6xFKWIxxBsGdYy74kzAvYddnPHO9EbZin0MfsGP/+UJPxxYulhh6YTqu2s
	LZP8Tb9hmzAU6JeULWSAjh4Q2pJ7MHlELJDnRzneTp8E7L1uiRacgHA8B8zs0P7VFqRN1uVoMra
	2Gi7hRuzcxwVQiF/QbUAsDHXe1g9V694C3WMITIgojappCe58xEs2xCd1dgDwcOlESujAySd29N
	RbaJ4Zg/8/7eWtk0ApX/1e/Juqx92hQ2aGVXdaZrR2zZpEHAzUoPz+Ex/6t1kuvFG8MRHw88H7Q
	EAQPuJe7p5RQ8eTK081ggQmPZwmaQZeFzaOmD5RoWq3wgkxRI2oMwCv9+IeBzGpoy4aXHIH/ASD
	VH99AVkX/HXEZmyhjT5u3uR+SKJ4PckfxMXFwfb/MzvescnNV1SPN7bVSWsbYtdNPwDMB57Kdnw
	9iRBW+j/nz6hxohYZmSTtbTuGB/S1WshKi2s+DQJVasUG8gtUzB4g2xrV6MekxEyLh60YbLmd2x
	Rohc23EPUKdZiK4mRP5D3zwyyEqxZ+Y7k7A86duYrVgqwO14SD73lhjAJ6pjRzRDO7zFnHkFCtD
	a2R2oeeOCoVz9ja4giJjv3hB6hyXTsI48bYnL322iaT/+8cOR8CS91CFecVv9pIFJNiyZ+xJaqB
	ZdDqe
X-Received: by 2002:a05:6000:45ca:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4e33ddecfbfmr4925665f8f.14.1797015982909;
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9596sm7152710f8f.7.2026.12.11.11.06.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Message-ID: <6e8c0bb4-4ef5-41c0-9454-6d96a559081d@googlemail.com>
Date: Fri, 11 Dec 2026 20:06:22 +0100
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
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
