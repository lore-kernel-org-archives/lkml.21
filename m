Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161810;
	b=FKucO1Wyv8fZstiQAhJERUIxOwFogwrn1EHPzhwuNiFlp5Qh4taAYFIQQzMr8P5V8ssu
	 vUFFfcp+rG0vSCN0x2+XPBz+4OjAuWZwPxyCqXwvwj8Ud9cHMXeKhRqe9QB/r1wiqoxRH
	 VviFcVbf/KtVD5l5u7TEKG7O979l4h1tKXXEfDcWBcWlJ08uGztlWGMClms5VS2+/ZT9v
	 sddj/kgV+s/4qKAECYDDtaQ7Dh6cFM6YDeutyCIA9dUnLZ3YNOIztcjynbS2A5kq2416E
	 qLuMGbdnPSOF0+zpeiIWQ4dUJvvYkhWEoV1Tz/LTXyoMKKWk3hePTX+0KymtSheIXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
	b=jdqcjXJVIgGKxUmwDypVWkcSpcM8cFXnGfZYvklJfV0LwtjTUsvbPJ0qru5TUDcBicDa
	 4mvuKYjG5sCu2LEhb14P9wSKhz/dnYOCeJOmW1JPBxdY2gSUXFuKv1sLMX0pI4UrH3hR8
	 1x9NyqaksByjaSQ1k2TsXWYVB8eRg6gHyktfNIOx9KmIiPKK5A0c+Ce0O/7Ev71eqrNY3
	 +GhaURfXOLRJu1L7RurTbZoDb1QbGYXhYvisSgpnaNe1ZjOwC2jQ5Oh4ObKIJemUfrwoi
	 DGgnbbeLVBu5LpIN2653yVLKOF16Z4zlzB/vwsue61CvwCA+aaU5kz1Q8aDERqHYFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxxYGlfj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F31606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxxYGlfj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso109249245e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161809; x=1796766609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
        b=KxxYGlfjKHfDtwnVA6vDwytyD9VLL+WnX6WzryZuAqavR+QEFHl3XCU/WHfPHa0aTh
         cD6KvYZZH0xjbWie+J7Y8NCrViR/Jq13szS7UX87AWjXcpDQDqKiXjeVa5XZUcBOqBAX
         w9viLrDSnecD7PHyg4ixryIitXpXMQz50TajfvTFr33CvXAbJwZjfQDHM2J6jyUaTEH5
         kobKNuwnS2P/GU2a5G6ujzeUVA7pG73ZCh0Wu7dlf79nT60zzTNzLEV1kcsSUBuZWcNM
         uWh5vo4dMTttqqhYH9zpkPVQBfGTQrG741goqRAR6vWWLY1rVq+/WkeNAVnkF/1KGQnz
         dA/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161809; x=1796766609;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ShnZO6QUAo9yVV8LqbqpTWCCGXAQuijz4IV5besOC2Q=;
        b=QtyCWtcsRrSEsffJDS0KRwasgIJ0NHYGYjzqBv043yiBHmjG4nsIqr9vU4b9NB57Gm
         x03lLsOLI85mI9LQa/H1xakE77xeR5Eis3tnDDRYtG1iazugJij55/FPu+sL7W9YroR1
         oJUeJ0OeCqrMEPszfybvonQT4tx/UXnxx+26HzABtYmjkBaLvsUSnpQSc4W71mIdKLa8
         ycSvXQnJysWHSPOHp6b/asuBSAekxsy7/baTtAOq4lc139nRKG8kSMD2xR8MMlRkWNZi
         MXLOxsO2wj7DB6RUWMAo0hJVOZVYwOf1tV0kHvareMOGEIoQ+i9TbH/ri0jEfj02pf2y
         HYYQ==
X-Forwarded-Encrypted: i=1; AL+hErHPW5anYYZe0WF4tYy4i/Cpmf/fTIN6C0L3B/H8SRhkVHGKypzrPk7fAmrMiMVpiiwKKlIchTrx85u27EE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tZ+gTN0/bXIEtkJciFG/sDzBPbK4idrzVX3Wmyv9PtZFowrI7
	Xkr0wugwU4gw2kn9OErx+VuHFZkCWHUkHZxMZaKi/8E6fkO55BuRUP6hSWGxVA==
X-Gm-Gg: AZFdTZe4B6cBZAQBwDYd6uZG3XENxC98NCDR45B0RNnk6S7W6i4wBi/vlzqpdgXWUyR
	r1qjCzJodELzexU2w6hbN0i/UFWDyJHQeNezto2SWEHSd9j8VY6Wf6nEPxE1n3Tq2O/9x3FIBXb
	3TY0c8svJHCmU33JycYvM/wvZf7Tasly10hPD7FFQDudqKm3wCnE6XWG2RuSVcyVCA+BW2Oo3un
	Kfe5fPoUt+icroYhKTXHx+3d9NB5RAkA18e3FaE7uG9RWR4ltEUzCYbTDHUQvpsvRK73yHxt2ya
	qXcr8kctfeDTbtV8ImktaFY/8A0EUdhxPCov/YcfpCwbZY22VRuBWIau4Btm9mD1kWhNc5vFQqy
	pKsCk8W8/WLVqVmXHNeDBKDZt1DZwAvAhR4rJrjd3nlO98uXxzZykDC1fKF6G6aT3UgFYeHE4nx
	eq/0cLozShOrxHsMb/Zx/P9+VTrgX5U0DwJecH5OcjaMl1WyVxVEz47joVpTSitFT/3e4I6Xj+v
	U8CMQ74U3mia57VPY8/So8XxLtWbbIk6wUD7KjLaZMePhEVEhCv6GQgyCccEh0xx0Jn3l0sQ47p
	0lZ9wfH3iFoYOWGHKZyxaaxJ/5CRdEqakuxHTg==
X-Received: by 2002:a05:600c:64c8:b0:4bb:6848:d433 with SMTP id 5b1f17b1804b1-4bb8881d141mr724154915e9.26.1796161808855;
        Tue, 01 Dec 2026 13:50:08 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1411313915e9.11.2026.12.01.13.50.08
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 13:50:08 -0800 (PST)
Date: Tue, 1 Dec 2026 22:50:12 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Munique Feitoza <muniquefeitoz4@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI
 controller on resume
Message-ID: <20261201225012.35ce8d72.michal.pecio@gmail.com>
In-Reply-To: <179614798712.33165.6390246372882963885@gmail.com>
References: <179614798712.33165.6390246372882963885@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 14:59:47 -0300, Munique Feitoza wrote:
> On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
> 1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CRS)
> with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
> reinitialization:
> 
>   xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit
> 
> Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
> so xhci_resume() performs a clean host controller reset directly instead
> of failing CMD_CRS first.

That makes little difference besides reducing log noise.

Can we know that no such chip is able to resume properly and this
change won't break systems which work?

Please check if commit 555040535119 (in mainline since v7.4-rc4)
solves this - it has fixed similar issues on other AMD chipsets.

Regards,
Michal
