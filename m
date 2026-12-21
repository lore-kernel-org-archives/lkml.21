Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828004;
	b=ZWHbvhASL3IsKg78gy1i2h6nFETz6DkVjlJZvXBOfn9JWVeZlxgse7Iq9ibDHUPLtEYO
	 tlX4wLO6DrT4GvmWusbIRoXDO8gnTuo/FLXnOjscC2hVICYzmXD+xYzq36wQny08PhJEX
	 cIHIXWrEVjg+TIGMuSUji5de6BdMJJnGystzauDT2vKdDVtmLHK34Kzf2H97PvIhJ0DF0
	 nmnL86oS7PB5PciK9PDuKol5pW8DU5/6OxBSOmQgza4XgLfognvpGAo78HeNZnuO/8vG9
	 LeRT5Oh//YkNDGfi33NDopmWXsnvjoiv3MB49ckClM2zTHFN19WxY8Ff6WD5elKg82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=;
	b=pbZP9hpTqU5LLo5hzKIBf/Kic8+d+lTk7Awv8/+tKK/2MjyMJY2bsGbPM57+wxjFisv7
	 kJHBrrhGAqSADQ4r3Irtr1Hrp8/RWRDHsnB1iUh92nnbaVm28v8D6NTOENyKvssy4PUSF
	 Li2hQh/X6H/6oqNvzshFX1+NDU95jSLY/as9obwfZ57EnGgyyW6nJ2GpU5KiARLF9BkIl
	 w2BWkuT2eq82b6e0cc7D0YPun63dUmi09Djo98sBZRNcscZoOD7lkWdBBeJG1iZIktTQs
	 F6Zn/N0aJmoWA1Zd8FbTM2DON2DM+e9HeZe6MZIbMCP7rsNWkpC4028FhBq+PRRpajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XCxuU7F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AC6606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XCxuU7F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6838060eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828003; x=1798432803; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=;
        b=0XCxuU7FBmJD+1HA0tJRFRsJ/CYKl2bwmMowwBsSeqdqHEnh4YugJfXGrxbVqd6ql6
         fqx9gOTfMSBYLJLGCtiSuHRLlEbORiz3aUSygqzSKLb0HxuNvSpc5rE7Ouml4GGfmXkn
         uUt2NLcWAhd8EelSVkLxvWiT4hXBeHim627RB47aVzMN2cMQyhPMVul4tKp9S5efJevI
         GjAQujNHIjawhLZRRcboioHUPWunWLi0vV1Mo+BUqXeSXG3uevZwGBj+IQGFtXW5clFu
         38tFHKNlKlLfI7mNcdOn9AQymkMUNkYCbVO2xyr9z83b9bTBIOydKRirE/vLlcybRVaU
         A0Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828003; x=1798432803;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=;
        b=wltlKNyOMXHpiUAAYcuJLpdchaauQ30e18beSjzm7w7YY9gII1yvnIRt1nBJ1JM6mk
         zztlrzyUh/eJ8dNTBr9W7hTtvRafVYly9PUToBYb8ZwwDsN6mPhroAi0IWO0uruEGMlE
         jaZZWwhsJiBIp1Wxnffspx1VXmYOiGGwv9Mj02jFdt1sSgTVrE4QkffSM8Rd4+ivxIJC
         0+zDbevtezamkRwTrT7sikLBVeCmcosqLTGC4vWs0brk1B+wp3JAZGGQPYer3jnQPF5A
         byWtD5kdtsBcoX1D5BABfCW9AxtO1ERaOCqi+F/l0CfI+y9kEkPpPKOgdvlkXNh+vX0f
         7XFA==
X-Forwarded-Encrypted: i=1; AL+hErEiznuSqIlNwpAa3iYz05Vy/LzFC/dVaRKNQ9q8lUh1YcpeOmtMYhHj0OjOSHAvbDppKgOeI32t+Y3Uovw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnlZLKCQMX0hNoKTL5eNDAHGU0gGTEUqp5DzQPNcVrv0lf6mcM
	56VJmnHmeGq9OJmlrDKw8Gi5k2PEAuPixeA1DjpZU1OnmKtazGA1H7EELKt1Ng==
X-Gm-Gg: AZFdTZeyc12JqW8LpMC0a2L4PxoKWrTfzQcq+of8yEgYG3Z6iZRnXo4WhyXkeQh4c+l
	T2yVottVblkvd+aT5kiHRXyinTn5HarkAOAk7Dcp3lGfT51KtYqrnP5QdssHdpKz9Ebct8F+vHO
	rK75sJbYFeyhhgBn/ux3DpuTYScjduEgazvTN5sPFoaaaXncd7t5Ul5n7ZM2vmXDeH0cl+OZH6d
	rf/Y3UnkErukMOWSh/VldBlmPCoA+ZwrZslgALP901EF4CRnN+e2ZSq3ayOQUbh9i2hwAZLyFS5
	e8x/GfYXgmbJBo87iZ82C4piDxPERvVBrG57Sn87kki4I/uiT4iIoVT/1REuQeLQMN3yne9l2C+
	pDkg43O3lKd5HuZiLbCBU3hnDPeaW/aou5jic5CetWW1iIQSWiO0JXdyifcp57XJ3ksDWaC7bhZ
	QbbhCpXaxbh9igEetccG7Px4a5iVM8+LO4R6DluRHNPBAaNCsT7h1O8IsYExMTT0yn4+ArCcB1o
	VxZuX7PPTZ5Omv7bJ546fz/AoS4a9R4fDVPDMXd6xMGE0AdiW1KwyGGXRGlkPHQeevTzilfpGT3
	YKWmqRzLbZ7Ke/NSIe9aQdQvFdCjnc/62UFEO5vra0Cns0PtFaGjc/jXSMugXTIKBa6zxpLoI7o
	1I5qF02g=
X-Received: by 2002:a05:7300:b213:b0:387:4726:abb3 with SMTP id 5a478bee46e88-38a9a55b210mr7788507eec.29.1797828003514;
        Sun, 20 Dec 2026 20:40:03 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm22309003eec.6.2026.12.20.20.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:40:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] f2fs: add ioctl to force out-place-update per file
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Yohan Joung <jyh429@gmail.com>, linux-f2fs-devel@lists.sourceforge.net, 
 linux-kernel@vger.kernel.org, j-young.choi@samsung.com, 
 yunjae00.jo@samsung.com, keosung.park@samsung.com, 
 Jeuk Kim <jeuk20.kim@samsung.com>
In-Reply-To: <20260828072017.44569-4-jeuk20.kim@samsung.com>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-4-jeuk20.kim@samsung.com>
Date: Mon, 21 Dec 2026 13:39:58 +0900
Message-Id: <179782799842.1077066.616868236840829595.b4-review@b4>
X-Mailer: b4 0.17-dev

> [ ... 1 lines skipped ... ]

Hi Chao,

Thanks for reviewing patch 1/3.

A gentle ping on patches 2/3 and 3/3.
I'd appreciate any feedback when you have a chance.

Thanks,
Jeuk

-- 
Jeuk Kim <jeuk20.kim@samsung.com>
