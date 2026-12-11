Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006194;
	b=Z9imnfQdSii3Laqy32JqbWzsWWnMK/rZb8RTJroK9biFGvXLl/ok+fIXnwKr++paSTAN
	 AR0CTAA5d9xzPll5uAEuqkXCymgYmg8Ca6cv8nI9OCcPypRm4lST5w44+toOEBPtqbSfL
	 tQWqo34X2Dw9nucdfuOUakJziVOmPRmWpGYhKGkWfRvwyiNQjNK3tpOaLy4wDnAlqN6Yb
	 ZZ7IHoa0Akw2dG2CzP2u/nY+sDFfx5rh8BS/iF033BvzNrznCefzc/U7DLZ501re8Qe9d
	 1jbl/Yk2wiRieiP3RlOQs3RSDgAWjW+FJ4cREhg0JWQsQay63QQMVjZjrWFYlsFzoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
	b=zNxLVrdc7yhAUH2G00LRNy99R6Iorv7mS9qhGAv8xBefo7LMsemixg3ChFsLG5meYiYE
	 QycpxuF7nEvNgfnbFdLiOH3qpKArlXPhqCTzd7q0xGPR70SChWWot0nahV4rynjYutVLt
	 UnGidxRXap0nzQH9qW7JelvhHh4FxN3CHb5vYARBsBSYIP4YzTGvp8tveYPpjrM/x/Vfd
	 8/pJU95nXYatJa2XOZPl508CzhIS6Awcn3rK+6fJi9dyJwlojzjWGL/EcDeArtUWqzguj
	 AtzV/Shyjd4xsvJGYILGfXM/IP/3imoBQxlJ87l72iZ/a+HGkb1ol1z/do9wRJ16OcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PasASJxM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DB0606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DB0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PasASJxM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso7717905e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006193; x=1797610993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=PasASJxMo5vjFYdT2XcjeAv0kScY2y/OSsztSoXaJzFopVoFRqASyfxtdnkZsru337
         sTMLnS0Ta2fxmSM0YqRSno9Sf4dmnJfe9HGMUmVT5T+Pto2j561P68WNs2GFOjhdRioq
         nQ7CFsY3CCERfuYWQX+ACL4Uf1onS0UL4uqi8HXccGpZUWPxamoZg7T4q/ihpjH2dPLj
         yYmvMX+WX+fbojNC18VA1ijnUZhppczwhwW2FS9LaCIdcV9yv/JVYICjfVJ1U9ZV47cy
         0WT0++HIECOvhnjN2rmAAhaY0vt+CEhJ247jfS5lar7dT5vdmtblKJPq5auQBsuFbket
         aVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006193; x=1797610993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=M3gk8xzQTKki21xlBK3bZuQgU3QUTmhZV/QoYCGA4sC+59g/n4uqTGcK/JjuwnZjLA
         KcOJfgADYXX2UkB1TxduQytevQoCEP4rZrPf2ecJPPLoloyirV9W1wKozzHfVjforWLp
         oydCposWDjqKi1ozccVUy1UBnUIgLSSiFHDfA3po1tBWkCSoRC5888YyPNukx7Rvv+10
         eNePSpKtNFcS8bnbpYbH+VnclfASKcSK3E9pEq/VluQHtn39zxqr132NbzRv216PabgO
         yFgm/LOcxzdajRMvCY33nrehnwm8S4p4Zp7d3DAllqFBPRlZlpKyEMpMG8NeymoT/q0+
         0zFw==
X-Forwarded-Encrypted: i=1; AL+hErGwBE3pnV+D2xyMyNwdPsxrmdOdM4Hrm3gIbilcaYN8NjphR95/r6rr2C34zIlfTEA+By4SZrkcD3X2pPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DLLzE11CfXwdqn8NrwQbm1Sf1PxGqNrLzqY99EvuA4RWUb2UP
	7XcU0iyQTthaHGixzRug+hzmV4StcYmr92rTEcZ+xrENu1AZXEpH4ZfUJ2Q7JPyfjsA=
X-Gm-Gg: AZFdTZciSQC3sFaouANBLVwrDUdootqON7UCIGMI+RnjUm3lDJOfempDI8ahrLshYdQ
	jhFR5on6Ee6x2l/LngkwrGemOM3gMrEX99dE7wpdXMZOiE2D9s90IzZ5c6maI+COV60qeaXrs29
	FM+WqjnavLE/9ImLRNsN143HdWQpPV7FTrLV5oVTuqwdqPxUwYow6eewyYo2R7yzZ3UOpWlKa3b
	ckmtREF8Qg3S4S+6r9obrivvh79icTLlAdhWIS+r52nUi/cCnRl3k8HJ46Nr8m/yK2cGNsrVwJv
	jPshwiP8aqupJ+0kAJypzJB9agqZuPu8keFoMSMoEfN05WBFY2yClC8d1ZAX4zEIPLslDQ/PsxO
	ED+JS2+S800NghP9w5OHRRqVneuFVfUqAQIvXu+3k/7Tj0ITAPhhY0bQ7ZGV5EwXFPwKFS//fk6
	Hr7I11wt6Mgo4bq3wk+N2VzlzhO+Dk8Pzvo0SN4f2SNhs39BC8ZCCGAE7lFcnRGzDgF96L5YcVZ
	7lBH/M8i1DcdzIDDX6kXT+CfSXhbTNEwrZR9cHPGqlhAGdRcJNdy4gMGhdSgpkK1kMeqllTyO1G
	RQAyok04RdyKujclrU9e5oqoKTPVREHmTQ==
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr62896165e9.2.1797006192826;
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab670sm58834105e9.12.2026.12.11.08.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Message-ID: <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
Date: Fri, 11 Dec 2026 16:23:11 +0000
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
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
To: Eric Chan <ericchancf@google.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Mike Leach <mike.leach@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>
References: <20261211155614.730489-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211155614.730489-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 15:56, Eric Chan wrote:
> When ACPI or MMIO platform driver support was added for TMC, CATU, and
> ETM4x, runtime PM support was hooked up for their platform drivers via
> respective dev_pm_ops, but setting the .pm pointer in their AMBA drivers
> was missed.
> 
> As a result, when these devices are probed via the AMBA bus, runtime
> power management does not invoke their runtime suspend/resume callbacks,
> leaving device clocks (such as atclk and pclk) unmanaged during runtime
> PM transitions.
> 
> Move the AMBA drivers next to their platform drivers and hook up
> dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.
> 
> Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
> Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
> Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")

Probably makes sense to do this as 3 separate commits if it's for 
different drivers and targeting different fix commits.

Also I think the fixes commits are slightly wrong. The amba bus already 
enables and disables pclk, and atclk was only added in:

8a79026926b3 ("coresight: tmc: Support atclk")
5483624effea ("coresight: catu: Support atclk")
40c0cdc9cbbe ("coresight: etm4x: Support atclk")

With those changes:

Reviewed-by: James Clark <james.clark@linaro.org>

