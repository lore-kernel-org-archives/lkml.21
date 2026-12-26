Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251561;
	b=Ak6FIFZgEsH29t+qXbLKlwmnf5ihVnfyunDvC/P5T6sPQGONJHcbBdxTxaUGR89IXgF0
	 9z1qIl8qPzd8oDiWsUhZLy121qSVRXm46mVBcjfpbzCj5q437Oyr2CwUNaCOE5g1JbgoK
	 moobZZO/nDwybawtnNChBt3ViEseUFBLsM8xaeGCxpcvKhipdS9b2gXjBH81pgFsh6tPL
	 rBfE88WcKoCASgwuxd/X7RH1S04ju9Z1NWt1JI1IuAs65QdVJWadUdx349GuhOrdlGG/S
	 U5EhMo27FsACxhvX8NJt2ckWn1keYqBsF8MlIMrpt+7NPW8ELZyUEiKkvjyzgm2emGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=Dig3hgumaI6MsXJjTx9JCaofAM9UfygEa8hgURoDm8huYioFpz9bmTnZAPQMg9/LAG2O
	 OFUIBLMo1bSoJcgBNiaNO7ca3ByDsCJOOuYb7z4tYW2ozI6rk72BkCmoKmgJtyIIRFsGW
	 N+bGxVI2oxXQ+1YtusE/hCvaKmluFitOOiOqEgCNWVSfB/3L9LHCy+mRmFgdVsAcc+KYQ
	 CEZxB7zxHgejW2cHZmGuk6K/2fkLbvEtH600YsdFAiWT/ClECx2rxw8xKYdndg55kHnE+
	 oe2z2DLl/LBe+g6nj4aCHQOcT0oso0RUDmvVxmIVgZqN124/7E6zhlcvaNYwqj1JW3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB460606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB460606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so5083379eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251560; x=1798856360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=Itx4r1k6ZPb5G7SuaIdFYoRfn3rkqLOZfFeCST+5pk2wtgy2puE6b11Z1mZcuwWwTg
         SxmZI+31ZSST7qFEGcX0hE1OnLrIUb4fMRe3j/JWxUq8yT/yQXGjdFfOi+vm6y5FJ4lV
         yTUz2c8tZ3KPDDe/d+gy2RaklnADSUUB5v+g4U5yJH4d0cNDuIKFm378lX3J8WyZ9gSJ
         +gOPNkJUDnrqcB+C/nDyOlzoNHqifccXywkMkXPwDtH3YwTn4AwNrn3j0dm33cRMNYNE
         1J34PkrznkLecGiExuTiK+TlDiRmro0dUTAJ2H2G3nuyUB0sgh60OfIJSYPwzm0CGpra
         aOeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251560; x=1798856360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=ju/y/AVzbr1q7wc+tEw/2HAA/pfWv68hwTpV76WinEHXyYyNR2aXTLUKAEmi3mASYT
         brCGxZFpu1n3ChlPjnmrvpxPgY0ojGewTpOWVmoHYNrXTt7pV0ksInNDDi4cj0pI+NH+
         7MSMYUYSC9P2VcFQ71Q8rsq2recRq6h0jZLsSZVAR3Zs4Bqy26zoPPLMAVHFWUQDhOjZ
         38bvaGPWNHcPErK2zhs27oakE6uMRSaSFrvByfFQ0hv8lRJWH5gYZOVmz0iUnrfqiV0M
         rLjid4PmWT+iUGAbiZzgHM6W45dHqqOIiXuGLpDDqQz7OkNpaZsL4u959qR8gnc+SuWZ
         SduQ==
X-Forwarded-Encrypted: i=1; AL+hErEKAFy5cemtCBnLGG9w972d23hf/4Y9WsYGlE/mZ0Pc86e54eU5YkeXES1Snwb8HY8BT2kQlqkKNsjPxf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE94JYQj/w65/x2kEG0q2a4fqvq0/T/hZx2uKkuccxekE19AjZZ
	R5QLG7BlR/ViX4k2RLZp+noFgyM0D7IFxBXad9frtesyFYAl6OZJ8CZc
X-Gm-Gg: AZFdTZdmqGwgzOl7zTVwTH4vKGhi+D77XrNWqeuf3ZwVNVGWG2V3rkMWUpoMYThWlFV
	CJyCJzahOxmcayJANaZCnQ+Qe0n7AGdqzm6sLCfDfkmFPKVJe5ncAJpXeLye7AxjzEhdF96LC7A
	c6n3ba89eZFv2bYe1jbfR4WdfsPueFSKuVv3EigMnxvvmE6frcZm2fm8RHigCZA8k0vCFC82VXl
	tRSohr4FkQDK+eCFKE+1Jln0dqWbxIFqVkC5GUAGQC4c8nG70+sRmTnLZZf+ptmPkYVLRtLTIE8
	FfJEo4xprepVhx0ZeanTlijxEWkWS39HRiuUw3pRG8cMInXJvuWak3//sGogzNOhkeckFHeXDQf
	51P6YFCQvoBEHqdDXIuWRvXSQZx0vKKrPsNwwfEvXDszwTc3JgQxbviS5An8qPloAX8JxKMFUxi
	4lSeBHha6FH7bIL92lqyv2sb3iWT/AmI1EqAUuSt5uO6uQOu0w5nYFlXQXhFkhzSZUC3jPfvHnk
	gZSLTZDJXV0TxZHX7Jny/uw+2iQW5UBiNu7MRk+QhLHPQh/auTxD8bzTIiCGeAKMxQ9aEwjCOLl
	fD/KyGm32QY7yzSWen8eUQdq7hIOHdfFvDNnIbrExqrCKh6UhrZwUJa5hTZa4ESNazA39mYp5G6
	K45qZ85XBvkQDvI8XUB7NQpqmjikp1E++/M/VIw==
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr18403955eec.8.1798251559785;
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm41989238eec.3.2026.12.25.18.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8kIMl9-4grVrQ_@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
