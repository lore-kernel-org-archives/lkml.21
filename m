Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394755;
	b=dwfaqmL6W0mWsuKMPMrrKQMxvEL8Hvygute3fk8LsekZXc5+Kf8frwemWCB/isiaZCIV
	 KQ6AaPOZj6klvjN8px78bOHiPXvXdcuPfDie5HELs8a4WrUqut2kuzBPcUC8D1q+NSN9D
	 zALmWUH6j1ZHco+pbClo3K9iM7VT5TzVO78RC+2bkmi0lgzCKtKiVzrC/x6KyPVVSu4KK
	 UbkKCy7SE/7ZTigeiaMmyLMclnHV5nWjFAKJu2y7c17eL37gX9g4uzrnTu273sQlrMIeU
	 CZzmUzXS9wdDYHK6X3KRghHzb7Pz7QFOXwXdOm6nLr7GYLKxBZzkJeb+f/hgxSE9SDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
	b=KjzTbSskDBsHgp4e5rQ1gDJoNtGVFCAKKz4ixeYuaRWupk8kzWApbn2nbL4r5dzQl8x2
	 xaa7sX2HJ2GEGhmgYMCHOXheBvzCWap8b6GUHSEyLJujZZCJM1OQvTQl7aA7BPc9ZYy1h
	 3Wft9FEeuQQsEiFy5o6awwbs5O4wReO4BTaba/TyIi0InH2fOkWHmco+m+AE3HqhrhVPg
	 jEBksrbszwTUzcJIeBwpsVw/UoH1FoqogZ4gF9sbHs4nOhyrFWUWOVkj6hVosPEGQwR1i
	 oVEkRMHhLhTjauELg2p7ioGWHcHQbvkU8QHktvGPHeR/orQ+s0bn6GrGl9GNWB/MxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ0mzcBF;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC610606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC610606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ0mzcBF
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f76bb5e893so36771585ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394754; x=1798999554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
        b=kJ0mzcBF1UhcE+BF8baxNI0S+zOrzYeLbKQkO/5xgka25738ZjGy9sAyQCo1ThCirL
         DDJ1tz7h7lbAAC5xBOoBWU91MmFXyNKTs40BAFA/Fni9gsLWdVV9y0Vs42Qyzhj0tXXH
         gDo3pVrZizYCx4T+UtiNem+4id3B59T5MMWB2vXebffstwfX9M7h3IG58iPVSfhvKQIQ
         vCoeVu9DSs+t43SOuPAA4n2FjmplPNnKBXzd2D2TdJQCImJa0rLivW1txuFKTR9OUKpB
         zGwmN7ocp9Gf1SdRq3f+VYn4vUm9DE/EOeah7gkocz0Y0USec4AG9+xFpqKBed84Yw+B
         X3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394754; x=1798999554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
        b=TzNLDS/53LA0s/2m1ftK9GXr8+G+FcU2JT2xMzRFsQQm3Zf+K3eCBdTCT8Iwv23OCh
         Mg/xUucPYFzegHmTSQuVGLleWRI0NKJW7pGKUlccwJue5evmMl7sTpH0/bUszRm1iw5z
         dBt7l74l01JJgw4yT74dG1GRDDOi6QxkZYCz1/sV2esqF3nylgvSbaLdAEQdyvTdCiQz
         Ptk1zv2vIM6Ll1J6zEQUUmGa0Yr//cTNfcrhjbeC4ieNlCxUCMIFVf4/YD9g7wPCTKoy
         BP3MaTPsJqQanylaYtMKoi3a4u8ivflelZ1gBqaPGDX9/FatLPW4LuVABNKYwbfaoKVP
         o0iw==
X-Forwarded-Encrypted: i=1; AL+hErGBZE89Cw4usvDViYcD4mCDJAKBtaA09xT8JgfHtCBMbFitkWwWVq3RUJyFYNAzELdpvInS2GqsdCjdwwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSN52xoYU/RN2p9vJjU3rmZWlbBvYbq2XiCnZVGmUkapGRhv37
	A1AJFTjh4YMte27m1zhi4L2OGwfbs5os0CfZUOdjpnf8jWGMLPGj3Js7
X-Gm-Gg: AZFdTZdkJ41B1i/t3L60tP93LNbT+kGDIrZZL4FMIQF1RsmAkjzhYDdrNtvAyA8Svlm
	ExPq1a/kcRw4IPR1VzXTFh5j8s+2Y8SamQ/vHzv5ATNM0E+1xjMXVjYfNEdy5LMMIbdvsx5stYI
	Jwq9bv74n3rfMxP8nKCcawHP4KzCJo63NzJILLqKB8+W16gvbvruEzlATgMUoB/EizGwdW9AoHw
	KiyyELRaJ6sRI8AZG8H6XQ4yqnqolLBnGAEW/a4sTn+6q9na07aMFt5GVA0MEIbxw1g+BAEMzw+
	90bwuYUYYUdIBL6pV0GSsuAqIASax/aKIMP9NdLGAtMtlhwjqRKpvWznifC+/Xa2KtQXkm9RYCv
	+Luex7RnbIQLVAen9KliiE6NNvynnhy6PrdHonKPa20d2O7V6+FQVmcey8nyEod3HBXvD9FNgF+
	nXEPHIAYVRfo+S+kZKfOYfVPxE2PGJ1CILFzRkAo4YEMfogWKXhJMpzrYqPNEOx2bobpLQpXNwY
	bKhR4lHP/HEw8zO3DwaG9NJdIdVj0mP9v88naRcpCY4CZyEduqpDg0D6KKbSOlmncIWpraDB4SE
	z31o3X/2/waBjROZkM8Jet5c1l7D+u2lYtgWzdTT0KSEdLX02w/2uxyQQY66id2JakC7KWVAdIp
	xySjoKSn3xvo93/1jhKnN1cjDklO8+xs9Yzw=
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr16581040637.69.1798394753580;
        Sun, 27 Dec 2026 10:05:53 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm18579613a12.6.2026.12.27.10.05.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 10:05:53 -0800 (PST)
Message-ID: <5dccb0fa-62b6-4284-b655-52d47c4affa1@gmail.com>
Date: Mon, 28 Dec 2026 02:05:50 +0800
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
Subject: Re: [PATCH] Input: xpad - add support for GameSir G7 Pro dongle in
 Xbox mode
To: Alexander Gollings <levirootsmanuva2@gmail.com>, dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261115135814.34031-1-levirootsmanuva2@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261115135814.34031-1-levirootsmanuva2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alexander,

I tested this patch with G7 Pro dongle and T4 Kaleid,
both enumerating as 3537:1004.

Both controllers work correctly, including the G7 Pro Share button.

Tested-by: Edward Leung <1971701189a@gmail.com>
