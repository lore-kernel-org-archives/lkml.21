Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977307;
	b=Z9pthf8cm5ljyumPkozS8FDNLjeZ9hmZrbEVqASNPJPg4hh4d163dUbiCVJJVtLPMAmr
	 DWH5ZHg2XzSFB2QSA4jg9rbhuoUrpiwjqXngXgQL2xTLCNRHExgCnHOTjItD1bRzhIUBN
	 NZ4sjdGVnj+ykWZ0w3nb2Ba4uJr5UEJ5QSpNXMX/kamOI2fivDbe0esqdL4J/GENyRTrQ
	 0ek4/Q1ZjQuoy7/2rhxuRuxGO7PH27F1Rx1RD0ztKN3Rhrpekz7P6AmN1j8+WW13q4nWY
	 jWUM9FUJJMfgsxJAsGemJNXL2HgsAiI7woBxg1Ofz2BDe4G+1QwifiwWvopSt7/xowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
	b=nO2Xuo/OwwD1PGCKc4h+acK7rW6dZxUXBoJwKFrbl3imrvu9BFIOrn+d0imEfxD/3jVP
	 fPU8hOycl4c8U9eDv9T3Q5Bhw7rcYHNk444pHZGcmG17L4mSvi26uS7V8S/ueta9TGEan
	 KvaRLqvUgW4LkUcQohXt6v0p8PST4hESWxniXwSTY+Bj3jpWgOVoGoTljxVjhWKVf9Mqh
	 /xMSkAAFTk1Zk9c0sTj+JUZ846zi27dnQDl8KgBhu0nNidOnxZcaFQaAPWrVdDtDUYiiC
	 M8p4r6gZ/ISqGcjOUC99RONMHnk9FzTKzl39BTSB3J1pxI2OsHb1uKcosKWpTfFyLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIrHbKEq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E8160A2616
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E8160A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIrHbKEq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6417785e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977305; x=1797582105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=RIrHbKEqh2a64QrhiwQVnbUeUxpXrvEPH3q+Vtk7rBWRsxcLH/heoM0TYeq+GmS82s
         BK2OeBN8MLLGO09lfjZ5H7pNngjeB1pf9zXzhpJxFU5Rt0ahycRclop1DqiPQfIf2eWQ
         SGg2TldzqqQuvkPZCnHEGESl5xDtwwXDEbwtbpkNacubHUApKPxLppI/mNNTqGbr9rPT
         WV/NZ7zxZVqTuS6sbly4s+I/8msv6wJAIauUrhmg0IV5W8bc6TE4t5jlXe+LL/Az9Diw
         2So8CqNa+rMAvB3Pkh5ulsEpA2eHCjaMBXU++txzFAz+v7oFXAalKCFG8j/CW+iWm/+6
         Q5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977305; x=1797582105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=QHvDwBJW+dK9n63v9q2e94VMjsw/tePbuqcHDIBsWhvbBnJUOBIsO/VBPWBv+/KyqL
         leqOR5z5E/AtAis3l3xpkYHSwjCeOp0MY+aFZ4sWvg5Rqgr3PJK1Q2/7HeomrgGjnXDy
         nFR2SS0umy3+g1Bjpfps8v5hfd0+W28knu+e2MZIipFCGKRT85KiJ7Wg9lM4yTnC+iDm
         M5UCvMRvbDb9JD0soNWE69zSWfjBjokjtf+UTc6rE6th2doMYevPw+mX7hfRbLWUI0pO
         M2KhyaincMjcchB40Nrrq5jLYLNgd9pJ0mBJU7hqrCfuHZ4b8+S4mXsv5+ionqmYWIu8
         0WGQ==
X-Forwarded-Encrypted: i=1; AL+hErFve643WGboGyB426Ge2Buu4kVjIXV8N+e0mVqFtm4b6SecZE4NwA5cCbaEekJiOoTZwooBTUoxULMYZ7A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ySz/h058aOKjoZm+JD/c0XLbqMRe0DF/G6+1SB6VDCUKZT48m
	4CM8ogMCs0pwNbyzBd5fuP0m6eAtk7ff+0XmTyKdyezU6aIDhYqgaWjc
X-Gm-Gg: AZFdTZeffbQn3YNKAdDu3cTSThh5Vp0fKuxJjFVOU7FEpATwtMCyeSpwfNgdXv7BaNQ
	MmS+hqNAqhKxU+wdHMjhUvdWLOD6ThPMUYNQ5Qa2TpHO1p6ExMbVb3EEeEjeGTFCP+6G5przlqJ
	3SXuQ8AEkZ9joDSnTl2thk3A0rODnaGgWMCJw90tsfzEH2swntbQnXJUeRm1dqk0OiozCLknH66
	6Rr5RyWbTlXo/PqSYqmmawuE2LC8ooD+VclyB2jw3WCy3M1a0vqLSjhnCCSJgawpSqVufLophfh
	DJJ9aAgeawZI91InHodF8rTJd6H+ijBojG9h2a4brkLDVwYysTA+BAOMAXBcwLODdR11m0q9pnc
	MCYBW+M3+AsDPnHGqA6kGtVAl7UFjwp4XL8M8Pi7uiRLaIOkRTn/noy2u8qH8z5I1K4UZ/9yP0p
	/IIPePxHUCiFGEtxfMJL3pOVDodrCjdyRf+yVhbZOSmbuW52yIYfeamUGV6B03E+6D4QVgvFt+a
	Tymi/MUwbcbph0zt0eMVzSk7QKmZImnp2jy8Yi7ltV7a2zQcQk9CjU1vZGtcTzXWWrF/3ENs538
	bFF4a+NertB19EFfiPff7eRuoH3OBMRrtdMaa/smhKn7JzwkMRMRxvE7XvCYJaQAA9WaqHTa5pM
	xBQ==
X-Received: by 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr29609865e9.19.1796977305107;
        Fri, 11 Dec 2026 00:21:45 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm27289815e9.2.2026.12.11.00.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:44 -0800 (PST)
Message-ID: <89b3b0ca-2f15-4434-8501-6d53d0c8ce76@gmail.com>
Date: Fri, 11 Dec 2026 09:21:43 +0100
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
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, kexec@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav
 <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:13 PM, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
