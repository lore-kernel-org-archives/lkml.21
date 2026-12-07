Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643070;
	b=GqLh3mPhBMMW7t3hjN8LOnfGygICkgtVkeVaZuOYlc3n3iDq0GDsg6HUyuk8zQpKFMUR
	 AgwLSMw4o7FJDbjFqgw67XupyErrBcxzBKAtUiis0NaZvj422Atn6K5X/sPSqNR+3tTjX
	 jWoQPiUTKxrUQBOhhdZwx9X/n0uQkQBj+yHq1GeUD3r3yced40V61XakJeUESE6tVJfaO
	 KDgmp6FWruJ7DVNP2MADBvRUTZtb7qcAa8HwjBeagb5XaOByj8fILMTNcaUURQX+ii1PR
	 SdnUVK+jjDKc/GSto7QPGEz+eJgQg42HdD/4gxpR+Z/ftuSp5ypIVrods9h/nbJ21Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=t8JRY0e3PAwvxKkLdUQNOaQAMP2W21egYvClM8rT/8I=;
	b=PKEmfx/S0Liz/TwtH+ZkEYTYfGnRNOpGyZZdEqQKPmrj15DRAaNkpjq7IhZ9P683XKkL
	 Z3OpywpUY/nA0UMznVTv6uVnDQWzc+CKKmvjDFuntHAwKNFYU8XP+ZCzydfkpxvT1dcG8
	 Bde4yef1yhbvCA1kuPan1mnUSvdc5q+/qLiCPbgYOjqzhS7PkpJoKGtE/5QdUjACzmcUM
	 v/n9Je5ac75lKjcew78MpXQwYDrkejZmHYT8Itrn/q31LtcAMcA72Gm0+Wiw2O8Usv+u9
	 QslgmPZSxeCtJ5Q3EV/bDiooOKKg9G0qVgXS81ceHF2dlI7qF6sDazN35BvGK/lgUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X6pI9XsE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F1F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X6pI9XsE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2802936f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643069; x=1797247869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t8JRY0e3PAwvxKkLdUQNOaQAMP2W21egYvClM8rT/8I=;
        b=X6pI9XsEId7uFfqhwR0rZqwh9bFDuK9NiQG4nZ+2a9gd1C7O8Zl39kGKe7cDh5rhKc
         MrNiAxKgnVlnESYQ616E0PI0AlQnOOL6PBDx/nmnnmGJx1ECBNBu7dwJgeImDrrAhJKZ
         AfjyfewzIaWC2N6jowLfO2rGtQhjZsp72XPn8bQtOpoQffoK5R4k2diuUnGTPIMBtfWr
         Xua7BH2FiNTgqaBCEW+JAU+Z3WG8r5bfjs8ASbBoegu3LnKLEgCKl2XGcX+rlC5f80Fk
         cH60qiq2cqLp03Z5KndJf+JaNUqpqyopl0yPULYHjCLeEXFYQRrdq+K68T6u5iiyVdLc
         D8fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643069; x=1797247869;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t8JRY0e3PAwvxKkLdUQNOaQAMP2W21egYvClM8rT/8I=;
        b=AYmWVpH79/2qrY/7ucRTd7Funp4Wp4v1jJyVLQsXXo0CKZzaHGM2NgtTtLYGVe26gf
         GISkGIBYthHCpFXU+dYPNEJf+ZUADpWtrPBTsS6+EM+GY7MiwoX1UAQLr7LFnoAaelfb
         3MwjQxKaAb1hTJYUKJgQtACyuGNGE68QmjGfippLfWmxKwdIuPACWILGLlkrHV0w4wfd
         CmoZUm92a2smpXdlxOnKsVziD6+Ai+2Bzd+Z8i4lreuzGCk1NFv+3/mcGzbshz5IIOdE
         FBF73TJjaHk4xLwqUN+Ef3gBeXaHl9zJvGOoFgK7cQeAw0RfNRBwc9aLSKm1iZGPevcl
         4eYQ==
X-Gm-Message-State: AB4q+uGmQvn2mrNx8owz3VH9CfIx45qAiEAVLE+h43O+8kgQGhM/lGuc
	C78Ob82RUY2LlAscsn0F9dPwdww0/E1FsRuDqxC6s08yiYsAnztzYmBDDn/CB4FpuXI=
X-Gm-Gg: AZFdTZcvGnu9XCcl2TjqE2rGhLC7vD3UeIPg/sCsHp7IhVdLPpZ5GJI3iTNLDnc7VWg
	x5yKDqRS5TSojlh7fqkaQps/UTFE6z77MZbJiRStG7FbebUDfhpEqOoiFYwGTanOfBKYncgmSPT
	wX3W/FdhGzBRuv3JOqcDyPq5SHivag5H+eDgsCp+7+xMImZpCouAUtfvxyf7oI/rsxqOBRTTuBQ
	k2W0PVBMB4/GZ4yAemfSRVsvTm/Wjooax/O6+Ac0UsC6HVL4KvgriXDgbhPs1vf/9m+so5+RTdv
	YrkeCn2y4E+vYozPpMcTiQPDGi5ER6Ydg+/fdY35ve7FHO7dtRAZye7FdZVFOGyBYuA6apyIocr
	OlinlARWAi+qdX6mekGi0UritOF/fAd4u4sAlEa0ipekrtdvCJa4Ua07/4/AIjgPggjGTWUblw/
	TtTPTd03EtbHTWmsoJzV2l1gzWrKIytDmpfJ03LgUfDIClpSPVOB4gG/KvxUfRx3UM7UOLC6szr
	csryJz7FYzLNCzLD4qC8PvEF+WbtKGNA0zaUKgvoXwBAW1dAcyt9BuA5KZxTsZcdNqP2vbfHmaa
	don5JxwazAUEN5waQDs/c+uWuFY9Oh5QedB5MqXHjX9CyEgWvmiy
X-Received: by 2002:a05:6000:2b85:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4d1ec7292abmr13626422f8f.55.1796643068717;
        Mon, 07 Dec 2026 03:31:08 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm68588f8f.37.2026.12.07.03.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:31:08 -0800 (PST)
Message-ID: <c3f4d35d-c0cd-48d9-8814-a88b4d98456e@suse.com>
Date: Mon, 7 Dec 2026 13:31:06 +0200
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
Subject: Re: [PATCH 1/2] x86/entry: Move __FIXUP_INTR_SAFERET fixup out of
 line
To: Ard Biesheuvel <ardb+git@google.com>, x86@kernel.org
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Tom Lendacky <thomas.lendacky@amd.com>,
 Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
 Atish Patra <atishp@meta.com>
References: <20261202122759.1436053-4-ardb+git@google.com>
 <20261202122759.1436053-5-ardb+git@google.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261202122759.1436053-5-ardb+git@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2.12.26 г. 14:28 ч., Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
> 
> The __FIXUP_INTR_SAFERET macro checks whether a RIP value recorded in an
> exception or NMI frame points right before or after the LEA instruction
> in the SRSO safe return helper, as the sequence needs to be emulated in
> that case. This is a very rare occurrence, but the check is needed on
> every exception or NMI taken from kernel mode.
> 
> However, the fixup itself is stone cold code, so place it out of line.
> Doing so reduces the size of the alternative sequence from 67 to 32
> bytes, reducing I-cache pollution on a hot path for all cores, not just
> the ones that need this mitigation.
> 
> The out of line fixup is identical between the two SafeRET mitigation
> variants, so deduplicate it, leaving only a single copy for each call
> site.
> 
> While at it, make the implicit use of %RDX as a scratch register
> explicit at the call sites.
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
