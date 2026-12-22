Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974546;
	b=vD+pZPiW1BBG3f2erIrsPMDaAOty05MzQtTC+C4o0YmYRLl5rzlBf/fh3z8NtvtvIppG
	 n7+ngyXD6Sh+1HWZJ7mwLxhNoBN7xdrKpqD8wSJKMaqoTxVduetVOu6UFWjJQyzVL+nBo
	 AMorAe0iNfmQJfo/UJ/TiXAUcdRmIGz6hCdbnS2qyPBC9u9X1eag/mCtZfhw1LBNWeSLF
	 CeNTGp+yJPYqAAniP7MG/hnIH91erR1b9AnyFM7BbUfd56kyVNEWV++cS1wr2f8gOfpb7
	 33E/I1a2rIzvWtJMrpPPnwT7OH8YHaTxBZ88/kbSYfWg1HoGkm2X0tS2y55QLxZb44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
	b=c5EYE01lXOSOIsqXpmWi/ccSZ+gtW09thY6RYpgx2WI4YU8aRWDokbQTMpzm7Ut28K7E
	 kxzLh5VN5J9fxJ+tTf9ZssQCkQiaVOexwOJHiL70tiZ6qB0dYRU6S8/5Hog9uGL0oqqun
	 6gh99HXoGx/YPEUbRWo/lNT6zm3TRRqazfWmkNA+NxS2ZVbIdE4Korfon45U5Ph7c/hMi
	 4hBc86qapLePiIquO4Vr2W4qU/F42w8k4hBkKPR5ptKp3yDy/ovtAMYUujEfAxBDRhuxn
	 uolYr921Zcx9fo2nKTOIpzrSSvfBfjw/jCvblKRBzLic3aYSFG8N4h+oSezS0KtNP+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337BD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso260835e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974544; x=1798579344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=OU8D7qAsbFLEJQNAUdr0fJL7ef+f/wWbG4+Rv8ivjXFnM0OIRSDv8DF3/7TwzfXZbQ
         bx7ZH7+N4a8h2ss/wuARKOlwtpqmezQ/e/mP/Sc64RDUvfktgoChTkXTORYHgq48ARck
         A0bMhblgwPMje/jSoIAR8R1aFXhnzi6e/fyelBt9AV6QsvB0yVLyaRcS8n6aYALPDcAZ
         txQVHbl6pFYp95S+PSHb/XTCGiK9Fxsf7W3VVkaABWSTtAiFa6s60zPKqFNNFIDhA3bY
         RbodTKclLsTa5rIwl8OeUinfBns6fSStzU2cPT0sMRFxY2tLtEGegPf8RTJ4emiynas1
         rEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974544; x=1798579344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=jG7Vijci5AB3D/tQazbaf4xC+/aVzNYNwBpyPCo6swdjpnnAqzzZtBvowY3f+wkzuY
         yv7e6tSLK69pg+ztJbtfGcRrTyZkJuwBX+nYgwJzT2ijUa9dB9wNdWF+jWCOf2R5JZc3
         aDzgSzuuWkuJWZF0Od3Uq9078GLSBTJHzu/n5RaxEQU0x+GDTw+wslinihiXsptwilby
         PHmAqT9oxVT6hu43ZCdAcEEjCAav6SXwPZIRZ5DMItIHKN6ocEYOIStEbG4LcSMV/kjz
         tPm6v8LsJdfC76dQ4iwJ5yxxDAkP412McjZXuOICsES+UEMLSEijzmcl71ys3wmtVPSC
         /IiQ==
X-Forwarded-Encrypted: i=1; AL+hErH3mYYFVM+tzlM8HscN+vNkoHE+TZTT1fWKQ9hP3VanfWJo8kHyP+C1wKIcRfnZbo1VIgYwg8xNOFBwk3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9weZnZ3ZoegsK/YT0aFtmaecgTEHShL/jsfqTUPQRHfp6QRrW
	yob6wBmHozEaX0GbpZYYppC9IgF2SRbO/CvHUF19XkB1kM2kDsPn/o8O0ND5JEks3hs=
X-Gm-Gg: AZFdTZfyzQ/j8E3jx5NTVGEd+nB+vsB4VD+tf63KNC9fPa/2GXM1BUWiwVT2OU1g3lD
	yZ/+POFoB7XDw36F5R/o/op2b9F896CEDWFF86IEbg9BZrYHJ57od1F/OnrwjnwXQT6L1Fk34Uw
	PV87ivGfGWU4LDZSUX3gdqc+RW35r6b7Kn2hEGT8Cp/nZigpvkkBdmxxX7Og9dicYy6AmbUhLsl
	krezGwizkV6sNdezv/64W5DLQ49QzgH+rd6ixjNLkX2TBdba+hyTLp1hmhwkfUVJWRI6mR6ehVD
	jsahHY3nTafIu6tI765rSLVNn34aM+GXqeMsupk3m+M+Q7sqs3XepQSzEATyVZWD7vryl5Sx6pB
	P3Bk/Lh1KHAMlB/A87h3rY5/YWZ8kR3uZLy5HopbAPD3eBt9bvAx31KSFZZDgRErJHqKdnLa8pO
	kGGXEEZoGLMX2X8szc3CtBrQbKfneoxHygP32+SqAGXjZ6Hxn2yICRCK4z5Vin5DdHUzA2yFxCm
	csTdUNXlF45FlZ6BqX0F4ukZIWAiwbJ9rqqDre1e89+ebxCq0Y6h+3+4udYLe77Oi010k1C4erQ
	2I8WklmmMxxx5z9wYPv2pHb5fH8biAbhCbm+AQrCw8LQrbfy4XyDOfMyiF5qicw9BXtRFd+/Xe5
	9FGwKjxvlwJymjg7N8XpRZb4ZLTzB8aOW/7fS2Qj86qwczw8fru9OzFO7
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr43958545e9.2.1797974544459;
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm405848685e9.8.2026.12.22.13.22.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Message-ID: <d0da09a2-6272-467f-b3a4-68abb242c19e@gmail.com>
Date: Tue, 22 Dec 2026 23:22:22 +0200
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
Subject: Re: [PATCH v3] dt-bindings: media: i2c: dongwoon,dw9768: add Giantec
 GT9764
To: Mingxuan Guo <gmx472@qq.com>, Sakari Ailus
 <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

For what it is worth, this works on a second device. 
The Motorola Edge 50 Pro (SM7550) front camera has a GT9764. With

	compatible = "giantec,gt9764", "giantec,gt9769";

the existing dw9768 driver binds through the GT9769 entry and
moves the lens, with no driver change. This is on
v7.4-rc5 plus SM7550 support that I have not upstreamed yet.
