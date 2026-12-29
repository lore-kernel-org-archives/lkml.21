Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563961;
	b=tnRHEeUbH+GEHecavef5QWOUdFaO15W6C8gTe6meMZ978ZoSIOy0EgTb/VgkERVIN8a0
	 7tkU5EzMv9+mDH9/W6JcuBlrFEqMeCd4x6Na9oKYvkuIDPSNeUc8OnvgOhhLpb91Dxl3+
	 yUZuhL9cu+kPFFPcArWV+znsGY1Ar+lPG9uwEKRMQ675Z0kqWNi95USRzDMZhNAUhNslr
	 jlYVILIuYkTb1445WC3XoE9o8vlW0G4n8MzJTU9hpF2QVcaM8f56+S4NGOE1QA1cyMfGQ
	 4LV+j3TlVQHefM3Cu4q65jygaC3e3K7gUdmZwTjNasm6OIVsboUkLment83SPhaA80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
	b=PmjTRGbFaHetP0YebXLWesvYBJBS7mg9qu+Mz0x4iezVzwa+dcsaXQyNKKJOnNl/liKs
	 IG9/pWmoYyTozjprBpXmk3fmkhUScDDBUwmufp4UXVRoMvXTWHa3I4IqOAkmdmbzCzHWB
	 jS86lukkaWtFsxJ/52eFNkgA+WJPGEjxz1QPBanyZ86fe53od3zYFHKISBJ1pHjgHbhRc
	 Z9GPVbhY0aL97G9v75qzC5o+yFCEvpnjP/Wse/MUdhckUK9jMzF/EXFnj715tWUyQHtPC
	 2zxHh6+3EiNPXueUVpA1lH9cJWVMksOqJhVZFIIg9dYvctNHGpnRNVO/Bq6otvijNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D589606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D589606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso56488305e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563960; x=1799168760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=OrMYjm+7LYLSR5o5TAO2i8BsDmL4SNk3dBjutHKXTTrGQRqEGQiBWZQlWgBkm8nA0f
         TlFNfOh6XzlyelRrUjeImuuB9qJtPa6oXBDNpfrW/rkvmBd7CCrZraqn1MPem/08D1gO
         C0Z9xS6iN3a/IkCOdGB3w4fNdpSecOmIN0srqQwPXfda837xe/ChLnm2c8/zD0w5l6tu
         iwfJETm1Jso5JIlNHWPVSfBD5GHnfg3a362TrbSYaPLOw8T5Yrf4HmtyeXroac0YsrVQ
         2HbQyveJlicgRDCoa5uHmnOFoNGx2eAPkeLS7lnxakoP+lpvj2FnGkQYveQompROBg+v
         n/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563960; x=1799168760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=jYjv+AOaop3rm5X6IWRgN4dTpkd/GIQnEcbnzhB0x9K9jKCH+vmD0YkbY6wc/P5nLl
         Uwd3hK3Dkd9MzXDHHSogrRwlY5kugO9aQzg3hJMl51qtMPEzp62bctqXLH3aoW0y9NoL
         TockLJI6k3dhBtuKwbY0qAHOruQNjkO0KNlqNoUg7u1tYP4dBq8oZKqoivxOCm7tEI8/
         9Xm3Bu/KxF6nDzOBE1PA9O0C2FDk000RHyC0xkFikexg7E3V6J33bR9gB0nt0IgEcOBm
         bdYoJq9KJ5XseYqR0v/n1md4X9RzX+/jgQd9r24X9k6iKCTW929ws7EVLcqFGptWvmBf
         xm/g==
X-Forwarded-Encrypted: i=1; AL+hErEcAduEGOhF4tJF2VrVpcbmIrBJ+GiwfEnkpxX728pnQTKCOELs3BslDLKXdlkkwAJMV2sFEJXoPhHTksM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF56sLSOxonKGgsZsH/NfiPYArzg8h1JdrKQc57v1mhdWfgE+3u
	2SaBDlfXG8LEtrklDHfxXPxIe44JaDXR4Vn7htVdr/0UqAcUhh+KZ7j8
X-Gm-Gg: AZFdTZfcomiT5tdISsl0cL/EvuXBp/H/3t6L3RJPzS3beyBudJTmAnIJqO4FVBE2CMY
	v7NfIlfRt3sjPYhmR99XeZD1ROVkwcJjXmiNx+6S38f+u04r3jSfAWpw15j0Ey9Lx9Fx5APcgL/
	j3xiuhUdWB5WTJGxKQd5nKaPcL6qVTfrSL0N6HNJ6a8N9Ar4F5rR0pPh45350mT8tMsIAj5NtJ4
	dAB4XcKA/UwSBHz2Hqn21H05Z3LdgkqBawpYIl4dGEyuE9oc3q5c4zNugWGMUjmXavfQz2/FAUT
	b5GpnNq0Q+gX1S+ZBOpDJ1k53N8fy4Ny/aSWvf4b0z5rPST8qWXR7FwIOY8UOJzrLXy5EdTEsGt
	AS+qAAYPjT+XH72phQ5aTuJkl7YQJ0y43FKkTaEfOwj3lUUYLHoU4WyV982+TNc9dGl1p0oAjrD
	iA9/f/TTWVh37cQKcvuPEzcRLJbBEZU3n6ZtVNrfKIyRSTLp+hn6mBuFl8Yi320a7h4CuFTJq/e
	97VYC5KG5TrcV0hbJLZMTefyBqsbRagYggnI3aS2+EB6AuSAvubbIvtYeeXlIziavhQQlhxegvh
	lRUTgbEG0mjOUXpNB4TRwKOAhOk8+DZRA2vAiGJJG7Y4TBpk8fujb3DRZ9aAxpgPQ9F9hYGamkU
	7HcAKl57e/+Oe7Q==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr378770365e9.26.1798563959822;
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm542992455e9.1.2026.12.29.09.05.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Message-ID: <b5acab18-6e12-4fee-9523-69cc67f3e8ff@gmail.com>
Date: Tue, 29 Dec 2026 17:05:58 +0000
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
Subject: Re: [PATCH v3 2/4] leds: flash: Add support for the TI LM3643 dual
 LED flash driver
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

Thanks for testing, and good to know about the OCP81373. I'll add your 
Tested-by to the driver patch in v4, which will be just the binding and 
the driver. The ACPI board descriptions are moving to ipu-bridge.

-- 
Rillian Grant

