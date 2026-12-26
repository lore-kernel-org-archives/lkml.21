Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317926;
	b=1Wvu8JpilEND+rrxIOQLTlypuZLpqOsKreu+jVwd5bSrZLzkW2oy+I8h9wA08R9mkgFi
	 Nv0H0u0Pommgq1HawubyJQrlQguipHmSyvBUFCEDfLg4XQLoKqXvQChiDnDnqVocITAQP
	 UGLDW09L+h510XAcgEBF9J5TVvk0Xn4lidxs1Ah6mX0XHpSyGzslO/nshX7V5Sps7aUyM
	 knV9AUIPgQ8qgIen3dYZPzF4jkS6Z6DuchdE7zxQl4qLxtHNscx+drdpbmIZGNnDpJwC2
	 pBTKsBa0S9Aj7snmzZtLkOePwkFgaqSGqCnJxJ79Or9oNNeGmkwlSLrprz2tzvy7T9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
	b=fwoZuwZ8iQ6SF0Er9XK1/DLnGhHuM35xM7z4C8XZRgjDItpCXKa7tWgfitppftg3sByo
	 O1HEpWBPuG6QSXNtW4WZIcukAiB4YOj7LCaExGHzv2tf77egEK0EHjOv/hw414Ep1H47F
	 aXDCJoOh4mxvvW/aP22D4FXsmrZentlcnOa8IUi2EwVJ6BSGiBDQawUopsZRdVxshZLbe
	 7AC9ltJ1YhBVznkKpDHT0TRO9NDXcIWp+6EMs7CVdPcodTsg/1XL/CQY/neYR+08SnW2G
	 C6hAkX19kTtZUVJoPXNDf7nxobZnJHIbq73yPvyT4X2ElJ1ZoDyqbdvrf7NR01enJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ng7J7H9Z;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE053606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE053606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ng7J7H9Z
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59f8a10782so436414166b.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317924; x=1798922724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=ng7J7H9ZSH7Ea+SVL4smOkmFGN7onDyg0IupYyzjssxphZcEljb9x6ZBjOA+3ttn2A
         7a3RnZtJx3wT/P/VMtnZvsPsXxI5h/+JRk2LfxofgLdlR+OQClDRpeU+b7NXjXBKHUZa
         Ukpr8sZoxiTl63umfJaqO9FiC0VebrVh/HWoZ7oAJLS7YaEEkQJDU4ZycbDH1D6xC3xH
         Vn7ExbFX7z9bsokt0EusR0+Z/JRr5pY2Rfj1J/ZCeyQ0tK9UNRckGqYJgydJmP8MmM+m
         IXgRZKQP811vomeEaXBxwLQ7rQmSslxP08UYT9SyFcA4btF9NtvsQCWCkPRW9FfKmxse
         vSbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317924; x=1798922724;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=ljZwrEjSJgyxeIJvQ8wrobVZsr0x2bgG9B30tREDpZKIJeJvL2NPCvfrTeFyidDePI
         0umVHNDFNkmRDnPwUC3l0hzY2a7bXKfqdlF0fRN8RPmfMoq6leBY94c1ZNRVzbQ09dZV
         PmDadUDrMZMuNz+hW8aZJruoGgMWABRyaN81LvYIRgA/9KnNTVAyQEfAZ2l3shep47jF
         HGD3rW6ryv1fVoF5yzrYUYqAVQGmjqs0oFzC69yi6/B/aCs4DDIoIQtnKNngEzlM4ObT
         W7H22qRHxJvSKZg0rVg+xViTqk1Kl4CQQzhOg/WedrwvmX7IQcQXqqP64//FOqMw4/GC
         RX6w==
X-Forwarded-Encrypted: i=1; AL+hErEEhcmimztS7BqwBCCU/dJghU24zt2dS6zmJPvb8YJe8MUKbnk15Fe+d8vCCdy80lP+9UAI3pvTlvSdUfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHawrn/VfG6tXxO7UpX7qld24sGMPWW6Wwf7FlrykrnLsixvfV
	SOz1nSv6kYVKcUXAOQ92Xkv+Km/6XjVOiW5+PDLe8dle/A/sgsQPT00okWDgUlPHew==
X-Gm-Gg: AZFdTZed2XnsVHRr8I41AuJa4khDeMgM/ucU2qBqYRseXuE5OATUNj5zEr2HLu8nALA
	emiFl5snfnOebb7VFg7qMNXmbzqprvgj8TPGjrKXsRGi3QwOF6Isbl6o7ogojY8ep6ceKBrT6El
	geoiGXOWgUtCoKUSop6730cR7RX5UJ71GnbN85phTYpIDDdcMPkMWnwNsCBDHvGafUhWSNPUK7T
	AsfsELAja5cSJzIneSLkjrPJdmUGy+1kd0C4jn8Aako2Kp14qnOnkXq7rINmYRl5U5SeoNdMce/
	V64FB1wEYeN7qblbDGxcLaqsCLS0py7NxhNbXkTe2taydVYcJzSGFNOZztFG53j4/WKzr6Jywxu
	W3mzwRKJPrsSOuNdlRs/6ntzGbwma4fUp0Dv6l22amOcFPvDkoom4qZfNOczwdTh4ShO2X5s8+1
	3+xHQI0j5jtrRn6f6f6mDB73pbIguPrTBCvgl4a4wS16jmgmGKuc5LwY/pHCm0pHpOiL66Lvcvq
	XEf3T/A6AMSnG+U4amMsZnOb+UhaiOJjGPdJYwFIi/n6QnNRURJD2Sa6yL6u9JWke482UBY1NdG
	NxbASjvJ37JwYmTB1qPOUjBf/ZE80PYiIDrgMTCNCqp8HWhSe5urU5pGFlgLIxuiLIcS3Z7L2z0
	ANwEaMYnSM2jjQ29TfsnNxTeUnVJcr4py21Mz4Q3bWFhr5CadLaSsxqOjqiBcR0XwLr74SGPzZs
	74CkbPNebfLNgadDvcvU9Qk14mAxCLY6YsJCH6urofht3cl9pAAwAhJ1QSe6JhVmO7CfXL7HAGd
	ztuwli2FKo+N5U7dLem4V0Tvy3SfkmF5Z3U4QdqW1C6MzDZUxvbGeIc0vCrtXePQLr4WGjoW00F
	bLw/oQLK8pmyh5tPcnMWlhQtzzIZomE/nWzxAivhtopg0FEElmkHeRa52AA/IK071BxTWtCB2L4
	=
X-Received: by 2002:a17:907:608d:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c59ea80eb73mr957747466b.29.1798317924304;
        Sat, 26 Dec 2026 12:45:24 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm612306466b.80.2026.12.26.12.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:45:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:45:22 +0100
Message-ID: <20261224-11-1248681-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> Reset and teardown fixes for ath11k, mostly for PCI devices and [...]

I withdraw v2. I am rebuilding the series on the order that ath12k uses
for reset and teardown.

Julius
