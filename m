Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256056;
	b=v5TzQWv1qMVmSgaWaI0rKVovHTuIqBHz1i/IqOYQAN3pNx1+oBfmCIjISuqqgHDjAK53
	 ZGd04JsAACMf29X/uWXh7kVETPZDaUrlN6HGpDXo9iVg66iUdewOFPVx45cnHwMcvjaNH
	 JkGnVBckJZyJwEBDllhO1B7fm5l6iEXAyLsRWUKNDRCz/xstd0w7WYFtr8nofk185RECN
	 9LaCUw/1eLxN4wgnhUU5fYfSg6LWhOzpkUZuEM9E79McjmebtZOK9ED1BX+qz/YNmu7bH
	 nTtOiITbqLK23rIVg4QVkfTxhPAUZrex3ETnbE6G3cv9gZ5Bb4tSY5V9Oeo1Gxnz/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
	b=lTbsO/hzG8OmC9r3ULBKsHuHUv2xJkQFeshtoIayGD+223gnSbRtdM7kumZrGadnWRTn
	 w9nd9L8kVNCP52FVD/djlncgYYl5FHqbI6mOQN9wO2T/gZ6/aeXNmY+Rr4qfM3jToBfel
	 9ngFvGbUa2s1lskUPUTgSCKstWrnS8/KSx71B9Pkrhk79QDvAs0OzxG6YYcDTdl6Hm+n4
	 u4x0xvfaIo1528pRY48XRs/S3UOQFyHkQcWRgmlpsj+nCOz3bEqQd+6PVe91nwqb8CXgu
	 Ym1G+P83psKtaxYznbi9mUEhKVYipZkvog8jl7yRhqCRKiDLJDiOhziBEFNNJxAxKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AOYVHf19;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5011A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5011A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AOYVHf19
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso8847315e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797256055; x=1797860855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
        b=AOYVHf19srn3QyGxjhIeqQx0R4ktLrISjDyKnP4RwYCxbmPiJRY4mB5KYCgQ5UqfST
         Lvlb7aKwMTAjjEDO3LGPKZKziW1WifWtpMu6xRq48G/MOkQ2rU27tiVTo1/0P/cCtsMC
         ix5Bl+oJxbszdNTxZptEqUgg73k4itu/lPrgf61AAWmgMCc5jzL67e7hywpBgKLgsSbq
         0eInoM8NAihpPDmQ09fNs1jm8GaBGTSr2k5+bXwIsyzv7DTAwj3+vGpqRhpEQLdExuqX
         0XHXrl4O/Z1kpvSGxBO7DS/sNyEEViIhS5013r5dgJQ8PBpBTpNVMvZR4cq1oUjRdeuZ
         6MYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256055; x=1797860855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOeIckVn/DsV2uC0T0jtlehXhfGQAwVlukxJ13BeoLc=;
        b=R6zyOuVKf/01tMnCMAM9srIw8ysXzE7m2Jyw1XeSbAiXjwVd/HEAWoAzmdGSsTB4Mg
         9Ct/XfPyt4prx1Hn05PedSUNUpax9fH2Kj0+Br7pMuldnHaCpwY6iuuUuqQf51ScFLVf
         tZ+0cPlLe5Hh4QxmylpMSMvMQvu4lGcTTIMWc/gx6LsUQvUwl7NiQ8mUCdQ4746a7Ytj
         g9VE3Wa88Ji7jwGfjpqTHX1RC48DAn3XcYmn4Cjs9YA9cdnZFLBXovyWbWPdU8M5gPaL
         RziG52h9LkAjfNkTYkfO3dpQalLGMmzBRDoQQlHbuyM/JLXZyGfaLcuRI5kaTFjsjyU5
         LL1Q==
X-Forwarded-Encrypted: i=1; AL+hErGZA20rXOlI6upQwN/34cvvgoIUK/XAinpAUcT1F2CSZTNJlTO5twlDtwBRTJ5Mm6Z6saAm68Fu/ZbWCVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A4XQdyLC6m80RAK/71fwcpU9Brqw6zWm3LNnkJYfhNk57Oz7j
	z8WR7N/s0fbHNmXCa956UpQ+LEcJ2akxxOSuummCzDwvz+ehc0Q7twPBhq5UJRrtjQ0=
X-Gm-Gg: AZFdTZc/1X5rA9uzidgoK2zv4VMZBolwaFS8q7DlBIzU/PMVqjqzjMUcw/Ejr+4thV8
	y8OqA/LUNvNAn52keCjLlFCz9kRb8JWyNO3XkE3uj+3YIOPYXH+wdmC9SaRgu6Jlq47fEms7oPj
	EKw8IlbvjFgOfPYrUb/h4Qt9ZOS9zdKHQQfLajYypEA1KzZNn34thjr9OcY/1nohRC8JQHD838x
	dZ5niuSk/2lqVWLaBxVYwCnbFBBd75AQAICszjdn3BAadWaml2bJN3yb+mrmA31qVYi4Wr9mB1D
	nvT5Dp307PH6N2D+10TM3cLXqJb7FapG7IWVV24t9uTe72Bxa3qrNk0vCAI168E3r6G80Fuq+UX
	+2b/0YLiOT1gy5fO0IHyWkthTRcgdMLH0xpoBPnRqgbgHkRAvtEWxb6RwaVn3BejrvdEo1IN147
	fFXFQmhjnozv9uRro5bD6x59VCla2DuvnES5YMSS01a981ZxADjJthgkLEBbSAUQnndLY+VuwUu
	gCQxqMi/cdxOYBbMLmS7wOBpH5B590arH6LHTu7Wsh3CDfgG8gBHuMw9B5p3wMFERmtc7DHWrgV
	SnBf6DLvRJbXNE/OyaKD4vFKZAQxiLaIje5jTIxmzo1WobO1sa3KOPsrCVpKCmq0jQ==
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr151117095e9.33.1797256054544;
        Mon, 14 Dec 2026 05:47:34 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm258740575e9.5.2026.12.14.05.47.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <0398fc29-8f08-459c-b6a8-d06b72f2c078@suse.com>
Date: Mon, 14 Dec 2026 14:47:33 +0100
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
Subject: Re: [PATCH] test_kmod: Stop worker threads outside thread_mutex
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 2:55 AM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> test_dev_kmod_stop_tests() holds thread_mutex while kthread_stop()
> waits for a worker to exit. The worker needs that same mutex to
> clear its task slot and record completion, so cleanup can deadlock.
> 
> Take a reference to the task under thread_mutex, release the mutex
> while stopping the task, then clear the slot under the mutex. This
> also clears the slot when the worker is stopped before its thread
> function runs.
> 
> Release the filesystem module reference in the worker that acquires
> it and retain only the lookup result in the slot. Reusing a slot
> then leaves the stop path with no filesystem reference to release.
> 
> Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

I've queued the patch on modules-next for v7.5-rc1.

-- 
Thanks,
Petr
