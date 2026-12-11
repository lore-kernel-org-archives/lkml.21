Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003768;
	b=BoymwPBEsI+baPyxiq4s403LPyrBaZNAKlkLrytctUpwjT0vj2QRsKw1wBaXq7cEtbTl
	 Q7hBAJmw1ugP1e7q2Kb2YFSD/40/n6abmwKgToVstGktpGlGLdtBEbO2T+btTr4A7d70B
	 ffl5q2KcnmvoL3s9KUlu6GeqmowYUR8A8XLI7Og2NDEsgXc7oX/d11Z98Mi+DuuAX/S+X
	 JjLMUBmbAt3QWDsW6ZPaZ2p4rOxo7Ja7aoufFttOH3vlQfx38+GiCuSfoEHJ9ntVNvjfs
	 +X6sx3PD99EL1MWNp9u3txsWUJcAKhIhXtIep0juA2PUQr1Jz/oVG4BPnMZxfrHL5qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
	b=dEMcEkvPq7pFsUCHhd3Tsl5Ozux9nw5adQ7bkyxFP7qOoOezljfYuE8agR7Nv/Gq27Fa
	 3Hpot4aAip/pLsRDUC+bXEJb2blgYrN4G8f8PYuB+6a9jmgdOnKo/h+PA4AEAglF6G4GI
	 WI4blTwOn2WmK6LEf7HKXPlPEfTEM8/jczp35sgMXmGYCUqY/KpM/iTBjU/ML8fV6JoWF
	 w8sKr6npoN6VILYD3s4V1DiNCCUFQoFNGwvQWBs/Pno3gIt5onQ8zOzUiXD8vOdzh0PY8
	 xnAWVuPQQitY9S9+Mu4qG+XIwI601iUEHnn0y6BQS392L3vpNXlnservWz1cq5KlcIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bETHunTy;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E629606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E629606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bETHunTy
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad1db7e31so570798eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797003767; x=1797608567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
        b=bETHunTymFNSopMbi6ngoEnhwpuuJL4As2AGVM1hUyAg9yK3uU7R4v32HXIVoChDcC
         PD04X395wmj0Mhsb0BhMqIc0zi+CcqB9L1HkrUENVnbAshEquMbTAzqXoNxe4qxUGJhl
         EYiVwwODGSLA0VXUooJIYwY37oTQcRo6RBNcJvpXqtCQV9FiIIA9uOjmAR7TE2zyzW0i
         6MWaOdw4NiLeV1r7I0M9aN1jbvpJhLhBfJvpVuNZzEngGipzLNaMGOCBFx/L2//IYjZB
         vJsnwj2StTWKtcRjrkuSO469nyAqjDnIBGFLDzFZwQ+0B4pG71h5bVw3R/f3YZqfUXss
         sU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003767; x=1797608567;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
        b=t5X0aBrzeNTv+UA1Ts26DQVTHUOfznpohpEoePUCXAP9P1OclNY8bcU+Cj3uJuHns2
         tAWh11PQWW9fflGk65qTu9skqy3VG2RSDM/5NhSiLIlC2EBf0JqGbT6yH3GX7o2A66G6
         Hd4WBS54Z1Ec8Qn8JxQSBLJd/sWvIObalZMOgL7TMn1NcUfXWkW+CP6hRoFr+RjfRZ3D
         YQQOgotcg+QWDzJp/A1Z2fyMLxMz4DhaN/A8Qz78G1smEo0uuhI30iTCU4R7YXzS3GTL
         ZsnMgSu6TY1b6sAqAyNvia+O3yt0soR8Pyksykkyu1YuYI3ZTMqhSzQWDEKE5U4fmJig
         s9bQ==
X-Forwarded-Encrypted: i=1; AL+hErGTpWPML1wWzF4jfRwCuDu6LseSN9IGZbSpslVfqOrN2gfDEEL3qKIqJNzT65lr8iFQX9qDf7xupmeOldE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x06pElEd9SvPQUNMleuNJtELudlZJ071hokYNo5p614rwlsAr
	jVHffm8QNulnKVdTWsWppt09Y8Pvb5oaFp2rpQEeF0CCEd7sjbYjkClisXFGlT+8TBdRdU+IsmU
	3XZdYNVA=
X-Gm-Gg: AZFdTZecbab/GfMKch3tDI9bs6DsPqOX3CU9BbZLcxnmUzqLKnxviHWDflnhSFC5qzt
	hy9iybuTRBkTtp/48azIOSncRClnboyPITbCUmB7tZSEhtSVXUfVwBGEIuSyrBUxhSKZoh5lkqr
	chLBjPGx1xl56ZwYC0Mq38h2zKWiYjhFpqbbdx99L6jnO5Hh0Vf+cOrnVUiXiMcrvAk0kdpMjoh
	j3vjzq3gKiDspORZ9U3280uHPLXFpFXFPt1fxXa+tzc3FqYQZnX8qLKE2XGRgDKsuwe12McM+55
	JmMa8qAVxUYa+HeokmQ9mvz8TY3mEDMBxqWIza9u4Y/88SmrSea98OiKxSc/cwwnz1/1I2NgkH2
	dsUkuVLB/zIb3DAUtpTBAAdoFvaNbdIES/lwr01tZBnbhH7d67SzyN10PyGBU7l5fjJPxz18cHQ
	4pierOP+dFGG8sm/mNSS85VU/9qEF9HTm7Nq6ru/OZpqFuEKyLHtfgx5Qjqhs865qxfodJCvQR4
	xDI9FMtm/qr72/70rrU6rCahfJqAUG5rj74/83VGdDGcQ3k4cL8jqKdwAo9keobXHsWU38pKw47
	S8AthHf7iOgPm6+D0/Yjd8mv0hWNjNnu
X-Received: by 2002:a05:6820:168a:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71c5148e95emr1100633eaf.45.1797003767125;
        Fri, 11 Dec 2026 07:42:47 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad8d32917sm2253764fac.2.2026.12.11.07.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:42:46 -0800 (PST)
Message-ID: <2e05c978-f47c-45e8-bd13-207793514672@riscstar.com>
Date: Fri, 11 Dec 2026 09:42:45 -0600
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
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
From: Alex Elder <elder@riscstar.com>
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
 <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Content-Language: en-US
In-Reply-To: <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 7:26 AM, Alex Elder wrote:
> Your handler loop explicitly checks for a zero status to make
> the point that we might not need to write the MSIGEN EOI.
> I've looked at the documentation but so far haven't found
> anything indicating whether we need to do that in that case.
> If I can force the "0 set bits" condition somehow I can find
> out emperically.

By just blasting packets enough, I was able to make the
scenario happen (at least once).  The MSI interrupt handler
was called, but when the INT_STS register was read it had
no set bits.  At that time I checked the MSI_MASK_CLR
register, and it had the low bit set.

That means the MSI condition *does* need to be cleared,
even if none of the underlying interrupt conditions is
indicated as needing service.

I'm going to return the code to the simpler loop, and
will write the MASK_CLR register at the end of the
handler regardless of what value was in the INT_STS
register.  I'll add a comment for the reader to
state that this is necessary.

The return value will be IRQ_HANDLED if any bits were
set in the INT_STS register, or IRQ_NONE otherwise.

					-Alex
