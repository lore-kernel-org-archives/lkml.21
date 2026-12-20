Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794145;
	b=NrgLOw4mAMj5Bl1pliPQEJ2qS7Rka4htN/rTXzy/eMPsMyd7acaZaNyENPh7lkfZE4XB
	 PysyoGJlALo5CzT7VAA6VROnr0gUY3ZIC60KFSz8pKOXSUkJLINm/mSR09mMDx2tgJIiT
	 +C/R/lcs2JofoRUq7KT457GKIsaqy9T1fyo45ZVaYxv2ts1Gsv5je1YL7yVyik1WcrzdR
	 7rVKyD+CxiNMPvzvkrxEnaZxuH8PlUsapbHpWuGu0yh9WN6ajNp/Tj1cqQ8s3aAmktfye
	 Apd+IhnEIVi1tiE+OnaCPg0Y02WuDV84bBrQlJB/6dcCnlT5LzoRnRR3DZgSo3RBGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
	b=v3fo2pXFQKsd0Kxr2MV9+1UR9kMcIjDW6DNu8rqnMt9m7OSUvMkQCr34Ga46T51UWdLS
	 sWOMK0LSVJ5QViNvra2Ukmq7GAhWTN+uhIZtK9wmo+yo6NxxilcPo+IOZ5NsTSeDX8kQP
	 HDzDn+MWU2W9HMykPwpzdIJ37C3zyVB5J3V7T111epk0SKXoTiPp77xCRNif6jPdEPBZY
	 06983GhgMbxDGCnvk4vePQaAYSStXGLShFmGWxBqrupagb8SJGoFRV8uXUfCAtlkGcHpn
	 9XMF9OY0BFmFB//q4uSw+MNKUgM9iN5Z1HRS41AEu1VB8cc12HQxyJrDOfnIII51HfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6CA606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa726c156so61017f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794143; x=1798398943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=jpMKVtT0ZrbGmZcBMUFlxOFubnmqOFywBNYgOLUtTFXqBWfFokEJAXWRdwcmyLbGNz
         enqw0STSVYckpi+qkmRiX0Tf3rlEt745FIh/xJ7IkxLYMwAFP9yQ8wZMvKdZEGIkue3J
         bIp4Obwmg7Xvbnf7AY4HiRSU0zoX6+DcMwscX0gfryst/mdkZ5JGpyDiS0gOd97TDdZI
         //JDtkidNYm1VJkUO0OI/Pz6bH3X7hQ+JTo781fVSjAnZyB4JIDnrjZmSn7Oo0PokuOS
         UbzWyRhLcVY/IcQaXW8DZAN6nUQ4mj/lBz1LRNrchFAzMd8UCKuqnwGLDKRYUGH5X6xY
         u1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794143; x=1798398943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=W3ze3snpJoMQz/sM5XgB35T8U3zZDrMQ3Z1C5750Wa0nqzxHzbmu1BPZDmjvYLmxRY
         ysDGKeLxve8ezufu9N+6kqnVMclY4lADsZRHAyCJY4fhAlmA5cajMscKrS0j67b7zOyp
         7GNKfVJY82h5+CtU2DlY6D5dWzNBjMp8Esr4hb5Vt7RyGmAMVNVaXXn9CR9EnwEmG78o
         wvOrrKiDfhgbb4snFWUlhlaxf8rac7DUvN/NbochGcdGhsWXmRnJEPoRkLJrHc5eLh2Z
         9YgdF92UKuPvJjB1E2phWvhyCcQZGFl3owqh8ZRaWzMFqiuisaNR18cgEUC7PoezK/1U
         VJLQ==
X-Forwarded-Encrypted: i=1; AL+hErHUMjT0uo6VnYYRqqA4YI78ueK8U+c/sb6qSJsylEHLSsoOBSlx7jFqb4lUYjbznhdWim3WufemDLrmB8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAbX8eqAmdwztiuZnsDPBuU5IPnxQGTqIdiV32KqSni0kvUbSS
	xc1GtrYKBBAPqK3TbUE8WJbREk+3I7Js523k/Px6MVZRx3npCUjUgsjiKCYX7DlN
X-Gm-Gg: AZFdTZddRp+BzSDNthokN4fEEopEitAtnIGpRUQ3cpd0SPFtz61AM2k7q4rqS9b/64R
	iGLSTPOeHQT7/Vb6uMNYShlcXWPkvdPmUMQV72nBFUBX1Wj3q6AE7aZiOooD7ZWNdtwmU7vt0ap
	bXQEB/fQYDIaSDKZdZ6IOMTSellNlLTHmhHS96Xz1/FGtIDT66zBBwQ7z6et6JHD1rUl6Cz7Ndk
	YyuiFBNAlPXBfu44Smm4kTo6KEXtDUCTJpouRneNufMON08THaYQl/4iZ6Fj6y7D8S2F3E0nYIs
	OlTJ6tc/hct+P/1eLQTk4dYFBBG/Y2Hye4AT95q01Zkk8GNda371Ms4JXNsTTSAkCwHohRs7gmQ
	n2ZZZcipsaMW+t1VXN3hJmTdgXSfsXBhbEJq9A5Zr2/tPuGfZiJP8xrilEi03mKP44EUdpRil+u
	a73q+tybrVE1bBbmnTxKXuWhFb6HVmRpxniTrmRcry5MF+ml7vW7jP1gZu6ojpfqP/MkXvn5gbV
	YfIo6qkCVJWDnFYeEU6l3Wfwi8McCeGzshS3ErOkgv1PIr3DXSXBFarEeetyAG4qEwRK+BtoYTF
	Pxdn10pgajxNh8f2bsKuc7pP2Fp4msli76O0MRZ6eUquWpB8+w04iKjaOjIB3Gqznc2M1kDHcTn
	4ALyq/F1NaKjP43KRQlJ+9B26LLaDuZjiFBs=
X-Received: by 2002:a05:6000:4388:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4efdfb5d8ffmr221533f8f.2.1797794143318;
        Sun, 20 Dec 2026 11:15:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12151224f8f.53.2026.12.20.11.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 11:15:42 -0800 (PST)
Message-ID: <252a871d-4fc0-4657-82fe-a50cae8f8938@gmail.com>
Date: Sun, 20 Dec 2026 21:15:41 +0200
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
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
 <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Right,sorry. The tag is for the two driver patches only, 2/5 (GCC)
and 4/5 (RPMh clocks), not for the bindings.

Best regards,
Andrei
