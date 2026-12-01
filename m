Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110809;
	b=0On8Q0FHyP6UqcxnkaRBRFWAHrmZLnzb4qcT0/wUlXa5LR9YQ0JBQ3dhi61KUO1Hk3Zd
	 kmJ0milDVgiv/bRNVU5H9+cACFcuDLg6fOwDxYu1VirAvPoA6J/+80FAlLa36E8jsJuYR
	 TWnVo+uxcgOIe3LviTpnAtkOF9pOROl6L7uPtEchRIH4u4koQrTXjwoiF+5/Xd+wU2WLW
	 OnRceCeGK2nCT5rtVlxr5n3GbZw69kURQbQQKuflk8Z8weH+cyMm3n7i64UvNw70RTL3R
	 9orAx30OXoMvxNWF0Tb16bAF7w35RsqxguVJPZlcYSh3zNwxIBqOzxnZPVs3SOzbZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
	b=ZAOkBEd68zPVe0bmdwCMP1jjHlb1I/TIgd8Uum9BKPMS1tK2OPyxXW8a3lg40/WjjGd2
	 u4goqUlb6CzZz9wZOgbf6SyJVrwoadvduCkPPSnqR8znesVkKfco+XCl1yIRNh0rd7C/F
	 iaQqnY8h4grCFZ6/P5DpTxgzsTt1NhEKQpr8Xar0npQjlgAQehH8CqHvq3a4yc9Gq9LZv
	 c7P6H0xA9bfIk9VV+1+Xu41e1q1S8WhXyXUYf09d97fGHpcTkoI1Qo9JbD+PWwW2kM0mU
	 1c/tZBNTd7b+oJU2I9nZCFTJ4DGOuIR0iqlK+W3FkhtMNUQ9Khre89yighn/qFcGLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVBgzGdM;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB8B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVBgzGdM
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4395d31228so1985033466b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110807; x=1796715607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
        b=AVBgzGdMYlAj2Lh4ZfoKEdqBArhBWnCj+pScjpGKzQ4w5jCa0JvP4MtmQRpxdjYpHf
         MvTmbDW8t0YCwmbLNijxY7Z2ceIQv6bYMxxuCwB4Jf5+GbTvJnEM6jF0DzKXojxF0gCk
         TxJgq/LoqDWmPbU0kkjW/HtJVUGghRDaioHLHK4eSz0qHILhGFdUlt9gXl1mmXn/tdmu
         zt54vK9HgAe2GSYUB3P4AIWi1vglZ2dxW1iznkxxUUpF/7LNllTT5e5AKQrnMD2QZMIh
         DkznwnRCzhk+Vn0yI/KIKFzLYS/ZU6R9ZGX9ih7wN4pYnJ1FsMTAaRjwGMSGkjVD1khB
         bIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110807; x=1796715607;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
        b=QVzDrVfSQTafdl5/Qh/s0d4CC75SiSVLGaXYxG6KriY5bzssGFMDymGG//XRs/BQ2b
         5i4AN9s3GHM8EVGmaiRm9WCwgEDxy54/E4NSYUwH+ZvDlvWYtS2ciFes+LPQkbBHJx3n
         nQRMGG+V2PC1OvBkUTQeXjIuziKIse2EwJj3k7mesHbysIvB41qenluxAl3Ncsq40s9e
         lL7a0t+xDWI/qEkqkc0IcV8aF77Qn3AUwO53BvxeaiI7ACdheSbDQnKwZi2csPDVN9Od
         o2SVw9P35cwHsSsuFXlPKq7L8tYpVHHM3LlZW70EKZLDnUxMqfoOBqlRrmbYxfd0cGm7
         yMYA==
X-Forwarded-Encrypted: i=1; AL+hErEnwpNOUFeIc4S5YC9amx6GUWcSC0IGm866y/BCKJ1V3H6hQ/DfM2wmgl5l7RkRqeCZDxJFyULkpAad3do=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tkcU5O9yoNXj1+nXtXvaXSifIXxu+m1y0oat8EE+qTzSZd5cA
	R0Kgmn319lc3zSCp99C0A1fjluoavuqmk4tWKUpdStg03TGbiCN6Qt0imoPxvvrn
X-Gm-Gg: AZFdTZdVs7HiAOdLzxIdF+q6BzOWbbb9+HDBXlDg/6d1PslzhxQe4qK5bSV/JRDGd7t
	ex8BnVm97w5sF/2ekwi1Y7eqi8hzV6yjuBt+cR/tdeHIZBR0ylHSDOqoS93ci+xHKlTidAA60oV
	4z1kPKi8R2SFMn+gqglulzgmJRfzs84zwEW6k9AEGCpL5fU2eP7LgPhU4AFL2A46LtBAHTBwQYC
	RbD5EMqAsVJvXevxe6uUVB45KQJoxRWqZfKqHhI8sINdTkXmJc5C1ZKqS4S0bDKD23c23R5cnpk
	IItsbrWpARxF9BqSW+hW9cYr7m/dfTwv2JDuMfdWZ9pizISP0yQdAj+QJj3HeRkpDfoBCDJpLdn
	5HnOcq6jNfoRtE5VwwNmXbNRkWOOR+dw6BGx4UAOmrKquo/y5PuURfaFCrJGS77YHStz0+4wWKq
	r5akkeZCG2jnBxVuWdHk8ltXdytzI2pBy8HSXjbobDkytwnXtMEk44QpQXJyaDns4ko/MQPGvlG
	T+Z4u4wT94XMcdjtAj+pkbyOBQGvn16OVxfdq/Y9b/09fU8r7q91NIvbAGePWJq47GzQ35vuZ4V
	wERzjn0MdO3SOi3lX7jlhY7h4Bjk+RJybXNX
X-Received: by 2002:a17:906:b04c:b0:c48:1977:e1c3 with SMTP id a640c23a62f3a-c513a818864mr2403174066b.21.1796110807011;
        Mon, 30 Nov 2026 23:40:07 -0800 (PST)
Received: from [10.38.18.54] ([213.255.186.37])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec5115sm1217960366b.51.2026.11.30.23.40.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:40:06 -0800 (PST)
Message-ID: <37d5e08a-42ab-4a81-9745-2b856f856afe@gmail.com>
Date: Tue, 1 Dec 2026 09:40:05 +0200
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
Subject: Re: [PATCH] power: supply: bd99954: select REGMAP_I2C
To: Pengpeng Hou <hppiscas@163.com>, sre@kernel.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130124436.74649-1-hppiscas@163.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261130124436.74649-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:44, Pengpeng Hou wrote:
> bd99954-charger.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but CHARGER_BD99954 does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 0902f8366491 ("power: supply: Support ROHM bd99954 charger")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
