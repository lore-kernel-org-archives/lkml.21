Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147039;
	b=SvpWiHEBi1fBkQQX7BwENsOKnOFeoaRx8Hf/qD0I1IX49PvkFG4A5iuWqzjwOFbCUVBi
	 YDDxyI2EfqQIU4ta1bSUoC2l/ZRdD3mTKkWrKW5WOLikDLYkFXEvOzZiyKFbqAvn8R/PK
	 iVM8s6AG9CgN/oQ52noZGj2j3UBzA+JPKKXo2YLDRzYpwmDthAnvkMaQ83ByxGQDuwNNZ
	 73fzBCcOlv46CkV/P0RddqkahqMf167MjeyHOPZRUYWI4yah8v/6dLD332lvcB5vTwMXh
	 Ns92Nq5r0eLbUrKoNaUfMIfGYH1AgV/EoLdR5vRQnUwsb/RBDQz6m5f9IeIPprd2H4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F2PJFf4WfqXxB1k0B05Txy6f1J8jTGdt+SmEEMsG0AY=;
	b=EhPWZIHrZyVQGcYHdWYijbMMwa6ciduNuatJizfTS69acwt/3DwuLnP1Qs89w09CdH5k
	 nYj7QIrtAhYHZgYle4LLTzRNEUVk3ftcB939MV+w+kuM9SBz1FdQc8xcJs37557ldASgo
	 ewcZFAODXcmaqz4Dbzuz5pDKUYjfdj0EM4bTxtGLzxoP0699OSaBmtaX6K7CMcotC6GjV
	 W+bVKY3pVhpC2iVhhfNOLCD5ssqthJ78GeMZ0/wOYRxTSeB5ff24CxgwSyfYzaUD4gc+D
	 5B+JjaPaitOxIIq4CTmFPs0EwgZFEryRjuojktuak1PZU92lKKCeJH9jn/8IYT1IMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzGx3W2J;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753D7606A690
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753D7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzGx3W2J
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso120264811fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796147038; x=1796751838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F2PJFf4WfqXxB1k0B05Txy6f1J8jTGdt+SmEEMsG0AY=;
        b=NzGx3W2JtARQlv5rz5YG93xNaW0DTVsyicUBci2tPfZaM3xey7+qqdeoD1h2ciE31S
         sgraMAlgkfhFxUaBlV5go283WAxpPHFlcGp3W+5IGj5zpeeDuuDSLzuMPKlxJkWQQbdv
         aZRL5LU7ORhuP02YbsSskKZc+D0QWC9QrK5nW6wS56GGrKOTviLIQizR89bwP96caDD5
         Qws7YshYEnlDem3BDEkiHrTI204lj2e879V+jff+kkGRvVt9/CBCkit/EleqX3aHeSXZ
         mfJFYoNwqKVLg9uMXj89owHNm+iEHLkSQKHAszc0FqKDwwqTO9mACYB9B7IjTX/0CM8P
         VdmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147038; x=1796751838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2PJFf4WfqXxB1k0B05Txy6f1J8jTGdt+SmEEMsG0AY=;
        b=V78pWSdstIarfszU7nCnRZ463paLMAMMmHzkDgRDIK4UjaCYru8TO0/DSbgu8H8xl3
         hJfAeWpqXrHyLXl2VbPkWhPj+wPWBLUVDELpFLiOELvMJizHmz6KMEVpXevatE5XfhgC
         gMHfKBaijApM61neYTaqRrvWKUkpUFmj8T1gXHZWtBqXat9xfgksiVJNem4KglLyul5M
         osmIHOb3Ln5GfodVct9MArqh5pS7opiCP8OZMy9yf2DZWI1FUTXRJtq73jYftRlRhcsv
         RfUQrhZz/hq0Dnzlicaq/iqHmbGG95cJCbL8zI1XEoKvwGv79b7YjEbmHWJq6hUwxmMS
         n9FQ==
X-Forwarded-Encrypted: i=1; AL+hErGbpsGPxqoJw8fqyijdgsfvku0ILf/zUgdjJ5ua1+A+psiIlJXu4mhBQ590ayQ7af/HAYVaL31VnmUi6lQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/synvUqDdxXXl0RhUA2rH59r2gtIBCSq3X2o9omBsIiAFVTlWg
	T3EusH/zPkXQft9TBIlzYzOyHSl6WUC6YflE98+c+zxUOvew0tionA4e
X-Gm-Gg: AZFdTZd28KpJL1w0QQ3ZZ0CuDPBzXUtJRPcvuok3CfXETSnyzUB430YDVvpMo7pcRrj
	WwGUTTVohKAK2VFnaM/JKVGFM3p8Vwi9U0CSMXQ3t9UO8qhI+DZ0/54FepWo9uURIb6zfiM8jkR
	cIu61MWsO8nlc7C/5WT2+wChF7rDMZaB1FHpQaEQaRqpoY2udavDDSQybync0nDUVia953fhIHm
	93RFHG0+qUsHI5YinvSsIjWM+ysDSC7U3mo6lFGdcNT0G4cOQIcyfsN+ymCL4/nuP9boDGy3zbC
	unBgCYc4i1nOhoiuv0WOdlpa+RVW0FkCQh582fsv63cjMrJfWt++wi1Tgi4rJmEoK08wh8hFzP1
	+N229S6zkTUztgC1kr83GUmx/eDHEgYXRc4ZPZhLnpgdRMqF+M3YiCuuXk3YHmuLQ4GgrLeGNLn
	UvxLq/3v/F+SNxRWE4dqZ9nfp/XQJKLOMbubDhcqXVmcggZ0DmPLlHx3rGrFy3tVz/+DPmnYffX
	krnPCjsCmGu5tTIUO4lEJQLpFJOeATHipKH0vRZaMA9xVEcbvthEHhOfJb2ajgGFOjIoR1jMH5S
	CmZIFbKwVD5fv3lM7cVGiS7tTwM8xxwtGdYjV41bENEMABTt3WQU8c7G0b1xzWU5D8xY1IjfnIe
	ug8MHZ6Hh3SCux9vE+IZhfI740EuPAg==
X-Received: by 2002:a05:6512:a819:20b0:5c3:182f:bad2 with SMTP id 2adb3069b0e04-5c3182fbc8fmr5664836e87.0.1796147037399;
        Tue, 01 Dec 2026 09:43:57 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm8962364e87.52.2026.12.01.09.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
Message-ID: <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
Date: Tue, 1 Dec 2026 19:43:55 +0200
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
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in
 watchdog_ops
To: Ian Rogers <irogers@google.com>, Guenter Roeck <linux@roeck-us.net>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
 <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 01/12/2026 19:19, Ian Rogers wrote:
> On Tue, Dec 1, 2026 at 8:19 AM Guenter Roeck <linux@roeck-us.net> wrote:
>>
>> On 12/1/26 00:03, Matti Vaittinen wrote:
>>> On 01/12/2026 00:54, Ian Rogers wrote:
>>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
>>>> watchdog driver module from being unloaded while /dev/watchdog is open,
>>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
>>>> try_module_get(NULL) succeeds without incrementing any module reference
>>>> count, omitting .owner = THIS_MODULE allows the module to be unloaded
>>>> while the watchdog character device is open.
>>>>
>>>> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
>>>> require_explicit_initialization attribute.
>>>>
>>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
>>>> Signed-off-by: Ian Rogers <irogers@google.com>
>>>
>>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
>>>
>>> Thanks a lot!
>>>
>>> This made me wonder, would it be possible to do some macro-magic so the .owner was automatically set upon driver registration to wdg-core, when driver is built as a module?
>>>
>>
>> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
>> or by moving ownership out of watchdog_ops (no idea though if/how
>> that might work, and it sounds complicated).

I was thinking something like renaming
devm_watchdog_register_device() to
__devm_watchdog_register_device()

and adding a macro
#define devm_watchdog_register_device(...)

which fills the .owner with THIS_MODULE and calls the 
__devm_watchdog_register_device().

Not sure how big of a hassle that would be though.

>>
>> It might be simpler to just add a check into the watchdog core
>> and ensure that the owner is set when a watchdog is registered.

I was considering this but if I understand it right, omitting setting 
the .owner is legitimate when driver is built-in. I couldn't figure out 
how the core could check if driver doing the registration was built as a 
module.

> 
> Hi Matti, Guenter,
> 
> Thanks for the review and for applying the series (and fixing up the
> extra Fixes tag on patch 1)!
> 
> For preventing missing .owner in struct watchdog_ops going forward:
> __must_init (wrapping Clang's require_explicit_initialization attribute)
> just landed in driver-core-next / linux-next for v7.5:
> https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/
> 
> Once that reaches v7.5-rc1, adding __must_init to
> struct watchdog_ops::owner will catch any driver that omits .owner at
> compile time on Clang 20+, including built-in or unprobed drivers where
> a runtime check on registration wouldn't catch a NULL owner. I can send
> that one-line follow-up patch once the macro is in mainline.

Does this work if there are drivers which can't be build as modules, and 
which are omitting the initialization (assuming that's allowed)? If yes, 
I am all for it. Do you know if there is a gcc equivalent?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
