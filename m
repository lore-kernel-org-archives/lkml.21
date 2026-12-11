Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010583;
	b=YQNuXEktMG4SB5E1StV3h3I4sGYc2OJTWZ7+DmYTI7AZWevf0dTaNDhYP1sSnXXju4IS
	 Ofa6IHQMVzy8gOmUj0WA9ASbCDMp0WN/2wz/JNaYStUM0p//2VmxDTJSFSdCAnn7oV6RG
	 VGZSvX4dqYapvvEfxkSRt6zFjOUjc9X2P3I1FrMUC+zG9lEWIcYE18Do1YuPuNSyoPZwk
	 L0rNQ0qpQMlFkhelhAvtZRLHM1R3QdrJd7YfmrBdyKNjNP6znpKfnEWCFBiIMeGn6/AYM
	 7b0yt83nGfc9ftRN30vHdn/2YfiyGz0p0wJqLFbhIeWvW8adWFDvatA+6zqo6SApVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=;
	b=JPQNqyfwVwagrD4BmMe2OPsTIftLlPBF4YzncGetEO8rLZIL0Elu/VJnTc+Dah0WhnHL
	 sWB7arg9ELLK8ol/SiCifBPO+r+wMUbDTTuPClxAJWKA0hhBHclcuWz5b3YMhg4YdKkh4
	 Uf6ZUqC7jwP95gw2+audkIdqUv4Cwvi0rWg64oPl+bv1CheTSeC1MY2D7CyT2cvMcJKhg
	 E+MJp4ErKjMgtq9g0qEDxmXGINyaTNbRoGgFAdLSfkH5ozm4rREqeXnyxvke/oFYaKTdc
	 zpGTTHwn9DioDN4KrYgbtju+ZFQ5ydjCkhsyqrCHVY4nWNGhXDmvWPfnKWFI8RySrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CPNOvSZg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8248C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8248C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CPNOvSZg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso935962f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797010582; x=1797615382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=;
        b=CPNOvSZgyG5m6AIVMDZfjJaGjl0DGqrgoObUPjZxAmcJ7cVs/jxsVaqUERIWZnDmPQ
         DU6HMUjva1jPkoDa2LGFamwZR7iiB5hJNk5/p+cORLznomJDoSVy0Brcz/LhVoplOcbG
         00yq+RIi4DvOQBU5lKSSKYVVn3WGPpykPfxgk4zUF7D5spJErPJHo5oKN2D5bspQcsgS
         n1FGzNsj658mqSzOEcB2/I7uYf74fzrzSIf1x7yqqrx1tlaOMnnNOgElJUNvP2232PmK
         uVP5FAireKX8tJQoK67BM64CHdmX7rqhbrlFM4mfqkOOVOVZEr1h3Ttdw5/vOGXTHUg3
         6ikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010582; x=1797615382;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=;
        b=Yl45TyasLVe+CnzZ0mv5jybubRBm0aoXjezLip7FvwcDC+nRAyN7zeYJrxwGdm7mdT
         qOcDn0+WmXJUZVOxIXoT7TVl3GcQgmKbuBqMPkK181Iqzu8NV2mfhiidguIHO5bIJ4NK
         XmJh18EZDOTDK+hsmT9iQAZT8FC010cDeXAk47FHflCk+np1tZPuKYL29R+1964OgOIe
         WRUUBEzsPLGsekNBsUAYj1euZkSvqV6F09UQ0fa7CGqZapiJ5K729ay1DEeZk77aBFzm
         Y5RY4+pCwB2nMm5q7VeveHZRJpQgy/oDyJgTn+XERxnrQaOW3neehDNnX0HZktBlgsnK
         U9AA==
X-Forwarded-Encrypted: i=1; AL+hErHHW6yY/uLXCPtByPCfIb994C6iBS1d85zT18DABtbnaeR55qVVxcrehMCHnXP+xtP/4VRSCezBoZCTQfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyPsobQcyFQAXborT5/nYTLuZA0TZOBwbOY+rlLsei8MI3pvnQ
	RpfkZ+Ozky9tH3bhh5HMnJKXz+/5MXsjAlCwlB0sEgNg4ZSTIJ0mPbHo8wchwrU9NoA=
X-Gm-Gg: AZFdTZdznj4VB3NZcgJKjPgnZT4AF4aF1RwX1QFVctexaa0PzOeeEDib2mBAzhRQpwI
	71/cwjLSDk8Gxw4PG6tc97Fz5EgqWbChXqpyUW6U0YVBsQrp3z9wexcE1o4G3NGysMZ4Sq1WG+W
	ceSZ3qcoVesfsKbRCe5Ps36nI7YAImbVXLPQ0Ybs2dg2zWJSiq9lD/BYF+mGjUf6lSFSYq1Qu+4
	MaftBzENVmmjiaYL/hoorkd/uH492YaqHzG0Q/63WNBAOEPPfk0YUGaLDt0S7trytmbQ4BNGVu9
	0xI+Rpq8QcbQJzMGJ/uYk2r8SDpYMlF9UgJjGB+SBOvqTg1EPwMCai7xSgyX/aQXErKCwxpN6md
	w6V0ns9HPqOyAmhIv0CDI45AWwfLrNy4+F43kdsehbDPSMfnKg5yvR1sJhmqFPAyzWd6B9nt13y
	+t+N0ziPfbs30QPAjzQTVJwl9r/n7/ducJmDtdj8B6JNB1YUBVKCW6hxWNIk2DGS1yST8rQc4I2
	qBhaufsFQ/xXQUo/j6iKNzhGvOCT0rImk6yOeSdzjA9bUetBeVcYDMjPuTCZ1xmW7MsJIomCtPD
	NyO5mSDAJ9n31o4G5q9oU69MVQ3LDifF/g==
X-Received: by 2002:a5d:5f86:0:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4e44cac42d1mr1832655f8f.46.1797010581869;
        Fri, 11 Dec 2026 09:36:21 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm6935490f8f.9.2026.12.11.09.36.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:36:21 -0800 (PST)
Message-ID: <d2b41a99-81dd-4b5d-a527-42929c544bf7@linaro.org>
Date: Fri, 11 Dec 2026 17:36:20 +0000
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
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
 Mike Leach <mike.leach@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211155614.730489-1-ericchancf@google.com>
 <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
 <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 17:23, Eric Chan wrote:
> Hi James,
> 
> Thanks for the review and pointing out the right Fixes commits.
> 
> Just to double check my understanding: when a driver only needs
> apb_pclk, the AMBA bus already handles it so .pm isn't needed on the
> AMBA driver; once atclk was added, the AMBA bus doesn't manage it, so
> those three atclk commits are where the leak started.

Yep I think that's it.

> 
> I'll split this into 3 patches with the updated Fixes tags and add your
> Reviewed-by in v3.
> 
> Thanks,
> Eric

