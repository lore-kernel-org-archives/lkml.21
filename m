Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280522;
	b=vS5Gk2rbFfmIz8P0Bc3+uxDKf5zIkjCCDZShigrPY6FeCCTEj75YqglW9nCdxYVGtbIu
	 VOS50QFLzYnoFttJN5VekpmMaF2hnm9iW4CNw/ybIm1dxqmTz+cU3J+kNgwUYmn0AhynI
	 rFZJr2wpPgATN3CZlF0wH0hlShoe5JhS1AvDFPSDPQGlnqfBVFLqq+Vcsy68+VdJ/Q370
	 12FjHCCRVdTN+6igeF6VkGGeHPIC3IQYUn8IaV39Lm9a9z3gMj67c+a1r4Y2wi8B0/3C4
	 21PZEbk11CnlvJ6zQSG7+k1PFe2eJIPcgG+J5PpeTQCh2V6RCSoWex23Fiv2FZHRXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
	b=z6bDUqAGttZFkJOlUswws2Ct6/eilmYd52FndFtaboxgJPuzcFqfyTX1aLJ5/S82iiAE
	 JsnmY8Grh/AoVv/pZhgfe8Yn8ctbI7DZAK6Ceb976w7aJORWMeyBNiSUgWigK7FraZDGD
	 AfFkHf2CU0pP47hcPpaORXDvnDfTzT0B7Va1aFR/iwqS+kZvG+tYCkLylY1kJRPP4cTYr
	 O1jfaVcIGUea89/x+Pku7K+YMVGrWjc89Tlu4CiF3LwFwwStD+Vx9hhwaXyzNqhL9/eV7
	 ISgK5uxa8xgpo4g6C4MRPXz3qZN+8XiMfIm0vkX/me8VRVOFWYpi43LyYAVHiEM/c7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=A5ECRqMR;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A632606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A632606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=A5ECRqMR
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1892f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280520; x=1797885320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=A5ECRqMRDcMyhV+YF95l2mD/bcODs7r5U40knTY0zknBObn0/3j+tfSXlRfyuF0Yhv
         0ftEzjmIatM/TWuaP87QpxOMf6BO8gAN+ew9LlJ60g2Fsxv6gCu1QCNIvFP8JO/ZW1xy
         /VH1KDts4LSif0YHStaa0q+yu8Ro137Qr/XQ5o8uo+BYm1j3IzThfzHjmqEVKQyZ/XNt
         xDYgsDACvvhGLwV9+Kr28fWKYPiAJKp/FFA0ss7EN8cBLneAS4klnbrs/zQpDb6fyrRq
         JMXJzAaL4C4kYtW1OzFb50oRJZHJs2Clwyrqm65wXfm/vySGcdHgVnC8p21GjJsyeYQp
         rcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280520; x=1797885320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=H35GrgneasuAPRHXUEn1NIM7mKIsz2B+b561iluMH0xIqiFjKtCKF5Q2Cj1zgHVNa6
         xwGoKhA+IImlu37SelCajwn/H86GMF3+rLueLODMy8pJhr2PBKec132U9yTNHv2i23Hj
         yYE7V0ygPjM1mnFwJR7ioUEz6eeAZ8vVS0SxUUY4jU1DoVc5jxIdVQF2ZSu0OkwSLF6I
         NbwjLFn6CHX+8GdxRjSmsDjrR9+k/hvxHXmNwvGDqaxOH35N32AsLBrbzuKVHIhHswQ6
         zhqWmmuD1W8yzHZZf+ARKU2bBxuUN4BDJKk44cZoW8ER9iwMwYEE6zBFwMt64NAzENtP
         Ylug==
X-Forwarded-Encrypted: i=1; AL+hErHSANrJy+xOO27FRphWVlCjg7jzXKC1+3bpVXZsAalRU8H1THuU8R9EQTUMk61icnUKS4OIN135Jm3StnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSWl4l1T/fiV/ETcJL/Hlwyfg8Sq1ofEgiJsxBg3zds2dylb42
	Hr3r6QF1xe/c2UigQ6IuXjaAURp9WADQygqSt3Z2etS6uaMAz5s/2d/Y26r5fd6uRMg=
X-Gm-Gg: AZFdTZepXUF7jx1Wop5v8jzxeA2XHAW3mrMLDSDyi4kABjyELDQ6kUXvtkrDgbOlXmi
	wHoAD+gdBylpm5t7HTAlNC04CutNOmLADd+ijNr+NXq8dfUgynGwVIc+1G5CF23kla5xM+iOQAZ
	OsziEjPuP/oMfOldOk7zRrbTfqakuym7VcPD/p/3tar6PmYdTWXWh6We0N0bs3pU4Dxc5TdWyqd
	rK842C7cGAj0mqDURHc1Cas3ugKfnSWErC/tDV16ffjVv0yW42gY0DbaDrJaiJwAlyfso+Hmbed
	4LWv1fc2z8Ttk3N5NhWGGxvqK7jMcCuoxwIjC3ws/aR0F1V9FxY3N7t+hXy0+BIxSWNXs1gPDk1
	yG/0b3oDUpGOeFYlYAvMvo678Gj+Cj+ZLn0vkK/ZZDWIzoMjsvAumn83uHi9BgGBXcij25l04yH
	yPdPorp5Jiic+XXUSLB3rU3Zutzw9qBaIo0W4Pgr1ZOtD0VEpz65B9szv3G9e4XEay3huoa2RKU
	G/F6S5QnX4sqU81zWhkPY4FwwbHolv4W/909vUbG/sRIIIeqYRTrBAfW9jqG9IBlTnsAXWrWvNn
	Q1SlS5/Ymva5MPg27au+LGU+JDcUccOni+3f8A==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr13185302f8f.6.1797280520460;
        Mon, 14 Dec 2026 12:35:20 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9041c2f2dsm258962f8f.33.2026.12.14.12.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:19 -0800 (PST)
Message-ID: <6ac56f32-d118-49ee-94f4-cf3ed1bdd9ae@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:18 +0200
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
Subject: Re: [PATCH v5 14/16] ARM: dts: microchip: sam9x60: Add OTPC node
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-15-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-15-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> The One-Time Programmable (OTP) Memory Controller (OTPC) is the secure
> interface between the system and the OTP memory.  It also features the
> Unique Product ID (UID) registers containing a unique serial number.
> 
> See datasheet (DS60001579G) sections "7. Memories" and "23. OTP Memory
> Controller (OTPC)" for reference.
> 
> Node disabled, because not critical for normal operation of the SoC.
> Can be enabled on demand by board dts.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
