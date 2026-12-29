Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525610;
	b=ovdPkAGvTRDlfhSMy0EGRhz2jviMFH8sIuJAD6IFLlSqORzk0kZ+ikgwXYWCbXXs+Owy
	 W6cNArLgKL+Vq3Bkm8wcP5BQLyLa2GxrOVOiMbXEZUZA2vQ/BflOdsu61GpwTa70FJxkh
	 qvWf3tQEJubz1NFA0SjpFvU0iHcg7wvnTM+hSQqdjDT4qQOTBURsDgiPpO7eFJTsEIXZJ
	 b3MWavCtdQA+fOJCer/og/llkJrBDTkVTbQo3os7QZOoLGnpwpI5VxAEyDzj43pDmNzbU
	 Ks8pTsY9ZcTQaOshSKBFGNNf84Cmvwsa7BlLpFkTEa2UZiD5i9pNdHtZD+okUKNgWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
	b=nohFY9xYRda2Gpa2Nl5lEEf8kVnKqOUgrB2/PUo++gf9kpW0Clf61bJNWBpejt7urS3/
	 /T52mX5s6jHOiW11by5FuRqwQWHzF+/KMPDvUZpdEA/Ntz/aG0bHtefxSHPW6DEO3hsjr
	 mZzJEg+f1yZWMxmb4uYqslbnUnYweZjPqzMl+vFleaJ6uqVKgEPu1y79geQoy08Snyd7g
	 wzNa1loTz3Hh4BHZcHOfBGYbP+Lp3UEwF514J3IGs5B14CyGtOE8Uz5gp1dgzVxkgJloF
	 F7tngjP6mAxDt2M+kzxdzm8kC1fMea7d6GPe5T9yd5qB8Z+OcHjBp4KXJGLmGU0gAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ge7bP4Ws;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1A5606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ge7bP4Ws
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso11260089eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525609; x=1799130409; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
        b=Ge7bP4Ws2h/asCQBC2TVznymkbFz49Sy9rN1QFXWYBhrwkaRRyKbG379c1LGvHL1mv
         K7LmFNfObcQsnNG67lwjBRVbBv0D/EBKfqNwfTJ4684jy7yOCB90uzWpwHpGYCCNUVj7
         gzkLtmSTNaFwNkC+FWrvliSOsW8wkt6siLaJO1VHPO7dTytGhgSevemRNZqOpT3UPwYI
         PDfwl6WT6fMXSDK1SwSICUi01FUysEA2+jVRPmiFOWxcKf6GuoGAwcP5RVAoBHYYvpqi
         usbNRIX19WtadUoN108eP59Wy70c2Umxxnh62/YvhTAFWta3MBuGt649GLbpZ/wufslF
         3BkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525609; x=1799130409;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
        b=fICKi99mWo+oYzKiNO2NYC8gSwrbbAb36SWY0UEnngZI/i/bMi1DMqJLHupUqthb2N
         m5zSAAD1cb2X+JDyLQREuVY56D7PvtckFsoEIGo4vDyc8HkN8CQs0FvtQG5xrQLtklre
         2KktnJYRTxANE/C/WBug913fyOe2M652dLkwEkUnKYKNclZeEusiqyWfbmLVFWISh9Pz
         Z1UdOFhYCbCEuZXde9U7hMhsGKElF+N+rF/9NLqX3XQUuYJUT+Z+8+6UnIRzd0IzbRHr
         fpdnZ2HBDGzeCsepT4h9kJbM+YLvnrxWChPwrqmuyhZ9pgrNZ8Lu7Wh6LP/UwMIVRYOP
         8I+w==
X-Forwarded-Encrypted: i=1; AL+hErGLPvp+CDRn9H107FLLJgl62zzF9zdGHpvVShMdkf3NPMsK5EuSFTxEvh6Rqst8PFmQ70jNuM0wdKavuKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/CK8BXf+ublTWW8nHsh0yWxYOB73WbqFAf3UxP32s5thd774D
	Dh6draBLeqT4MZfBnvZhxdCe9fzBn97slsNlJjOl0JbtvxuWaR9WSRCr
X-Gm-Gg: AZFdTZdpmDMvPAHXeycl/imNtbFYlpBxcMhmu5wDE0oYZ9IAonIdjbizAAnZkRwBt46
	/KzgnAhl20T4zMZ9SSJXSZ+DNL/hjPBVotqmDbxlPgQKbwvzVoF+yH92gZeDOeWp3cCi/yAzSzL
	SkATX2eER3Tt3dQc/lUss2FUxatnWjQYUMS7TQvLEs6IA6qdQqFWYvSWOSGEzVyw2Z0wVweI35+
	g4WOc+7mWIoqY3B+uvQW5u1esJVrQvW3VC0OpTKfMZz5ClG6tSCqxc7ardb+yXS8wWN6xqnOxTI
	rtVFABK4FRxP/NrxbBUusD31JdAa+FeYwFmWUuP6Co+uTYmkWCwfN/hzBH0uojo7/TNTGDmzJTz
	/Wb39IA04unxoALtnSKUuDcYfgCRNtwzzU/Du9dtJesSeO4NsBxujP7knN8S5nqNOEysyQCM6DO
	11W7FLBXRcM7kQg/L94EdXbJNYiWjuAv8zutOfI2+iS7lFgkHlp+vsy7VbC8y7A3GNgetqACVq7
	vAaGguR6nWNffuC3eV8FUSMsa3/fnuyOZwXpZisiTEatOPwUADcEKUpcQCqZRkBOZw9qOaCWObv
	6ae9WNgUHNis01U0Vsw3TGy717/uEROfyfLIr/2eVoT0Q5jacReuKgZlADsgcHpzVPj+Kj8twcR
	nNEoj37i2TGorAZDR
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr31533342eec.23.1798525608943;
        Mon, 28 Dec 2026 22:26:48 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm32486561eec.10.2026.12.28.22.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:26:48 -0800 (PST)
Date: Mon, 28 Dec 2026 22:26:46 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] input: hideep: Roll back regulators on power on failure
Message-ID: <azNSj8O2mlbWY_xc@google.com>
References: <1795076094831-4-142a2b55@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1795076094831-4-142a2b55@mail.zgclab.edu.cn>

On Thu, Nov 19, 2026 at 04:14:54PM +0800, Wang Haoran wrote:
> hideep_power_on() enables the vdd and vid regulators but does not roll
> them back when a later step fails. When the reset command write fails, the
> probe returns before the devm action is registered, so both rails stay
> enabled; a subsequent probe retry then enables them again, and the leaked
> enables make _regulator_put() warn. The enable failures themselves are also
> only logged and neither propagated nor rolled back.
> 
> Disable the already enabled rail(s) on failure, return the enable errors
> right away, and disable both rails when the reset write fails.
> 
> Signed-off-by: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
> Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")

Applied with minor edits, thank you.

-- 
Dmitry
