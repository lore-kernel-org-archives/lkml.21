Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785565;
	b=TTsRa0MLt3QeUk2jnWYsNkRzereQAiN7SvGhMYPrcj9lGgJ4pXIZcXbzBhkDA4hYoxHB
	 chzJQCTQDksIS4oTjLlKnkTUQKjmyxvdO+N0XROl6uCeSfN/rkBeMzMTq/qdTq/YdO6Aq
	 QP58uFt8bNuCCrjQa5P+MoW5RixSPcVBGhk1d82E13cot7iqwI+Jmb7EfgnCpD+N8eDDj
	 Xa+a/+aOiL5Vl9AohQWHuoLpDVeNP/1vPmCu3FkyIxStgYjxteqyiD/fwc6SeGJWBLx6S
	 4X2xb1mjoQipOM/2Ox6Y63rxDND6dggxNmsmMKKwUx0vOPZ4tPTlOma5vFRjzdJA39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
	b=sy7qUSh5jxkTqintApB8Xu9BefkQu/llxtVrR/TpVCYY9RU72SWogEsrMnK4rY2YbcyC
	 H3Sy9anj+DHMgE0REwdzON7zZF0HSUuzp9e/6AgRuoJV5XNI7Oxxcys4kWBAhUWWLs68f
	 lMxtQEPiBFPyN53SUtmqltSZkx7F9fn+DUlFehewlOSwDzo18H5MtOUu52K0Yi/2VW5/r
	 TjjG9w1do6Q/I9gSIq1X62VfArrDSK6IFlyf88DKkhIPQELXt1B4ksb5PAAzVvMr/+Fzv
	 zWmiUKX4G0JQ73/drsRHcqvMn17om5l5w1YK5Iv5ScvrJum/k6ufRLIu4AI2CDXu0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmsRqIUU;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBFC606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmsRqIUU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so7236021eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785563; x=1798390363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
        b=BmsRqIUUCBj7Loy+CE8V9EsR4+xZMM1i9wKp95JroHAuCGRMO0/Wx++8qE8yB8qEnp
         2vRMT/xuuPSCon3qxI1OZxNfKjXjkk4m893+VgUL1+WBhfLNUBmFc3fZNH9GEKA4mKT2
         mfrI/Z+TM209rLcpkwBPMzd9pu6uq3jtf+buoACPIge+/6r5m66FJxT31NVavCWfUso2
         S1yn4n+ds458zK1cDVqftKQvE62stn5ipTFFCVTPc1wgeNqkNrxHrsKHzt+Tk4lDKKJP
         XU5wZIQvDNKeOzeyw4OqtKrcoMUYlJB85qL4gE3IWV3HI8LAZkwNJvhOdf2wTXgnsBzs
         /8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785563; x=1798390363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
        b=rQq7ev7si6ApCK78zY1hXeFGVrvRXhoNpxXqv0i5KglUEQ+ulxgOsuCPKRfPjgeD36
         9c327bgTXSLUOzqil/CBi/BUeQcvmcDba+qqNF/h5k9OjORAb1tHUkd9xZPWZLxkjVqh
         KB4bxqFJUcx2Bn9J2IY7eAkoJn+UY/3O2ktl0LNnqOVmulfASykmvqo0c3Eyxl2VSo3c
         JH5YONDOhbqsvc9pV0e/VkfpisASJciAUNTVb6V1U251xcDVcKGh7ny4bfLS8Dok2p3y
         iuIVrxgkN3hlNh/dghQipVhIRsuuOXqAn0kXypz5GGOAa71SShVD/IvdIZtJACzcU/aa
         BqiA==
X-Forwarded-Encrypted: i=1; AL+hErGol7m87k4YEp2jQiAHGHuqYNdxmSr1Yl6HJSfL0r+ZMioPMrDS+tECw9Cg0w1jtWT9zMA2wb+HQjy8JOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhh/eXQuULhA8bXABiWcaImX0AK1wDoMlFeXg9bcogOJaMZI+y
	iewZRTjS7uxeECbneaCzIctWD/Op+JiCxCd58HNW0t1iRX20ku8E15OG
X-Gm-Gg: AZFdTZfLSkrCFAMZsMd1VuY9pZHI6gF00N6kWxyDirLLx+xL29TairYEHSm0sgi510H
	S5dXvVZdw6rKjfQl34kNgSoAU6fBBvs1EL0K8kF/CLqO/qdXTxWSM+3+DlA9DBsCRzaXmF7ZISS
	flxaxHaOJstwHvJCryOvtLhzSn8Pb7xc0HrHTjsicF+Jmg2NKYqpK9vWihBMD1XuPUOIpVkvsSS
	8A/tgMeBag1F6mM7YXa6X7AsW3OlYfinCt3GnYTcs86hEZvG3dgYWllBUGBjXrvULqEaZlzyQ3v
	ndYMWCd3m5OsYAN/AfAEGheKQxXmTnX9EnMviXLyFr2cZoUMKAeruC025vL75GullQFB4peEKkt
	OBgv7QAhuGsFOXfQoRl7BUMlU0KSfn0IUSV1ZF+8SusDh2EkE2H2EhKAdYFvLDB5LcOhXwrZKch
	HFlVo7+NRjlA30oi6LOKimUn2We4I8G1IEHhl407tjyNOArHySqSuSEXvws2TYafLqRwccbH3LY
	hkaEke+HtIXPjV9BZB9e7qa5+XSewu2Hl/SDDV/66QINoOEsw9Xf19OfFwB1GO5cY2/TEqlZyO0
	GZkP6hQU0jNc+b1qDiOFtv4hwkuVAOHrShXi29je9FzyF0rgG/lSsLprPjfIkuqDA3W/4qfLutb
	Ho7zvLpA3tovyc3Atyj/gEQM6
X-Received: by 2002:a05:7300:4350:b0:369:21a:dcca with SMTP id 5a478bee46e88-38a9a33edafmr6974932eec.10.1797785563431;
        Sun, 20 Dec 2026 08:52:43 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16574988eec.11.2026.12.20.08.52.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:52:42 -0800 (PST)
Message-ID: <27bf85ef-d13d-49ce-88e9-0b28e6a34895@gmail.com>
Date: Sun, 20 Dec 2026 08:52:35 -0800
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
Subject: Re: [PATCH] MIPS: Use the generic spinlock types header
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: kaloz@kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Waiman Long <longman@redhat.com>, Steven Rostedt <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 open list <linux-kernel@vger.kernel.org>, linux-mips@vger.kernel.org
References: <20261220035756.2477788-1-f.fainelli@gmail.com>
 <4afa04af-90cb-4482-a808-d481afcb064f@app.fastmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <4afa04af-90cb-4482-a808-d481afcb064f@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Geert,

On 12/20/2026 1:33 AM, Geert Uytterhoeven wrote:
> Hi Florian,
> 
> Thanks for your patch!
> 
> On Sun, Dec 20, 2026, at 04:57, Florian Fainelli wrote:
>> The MIPS spinlock_types.h includes the generic queued spinlock and
>> queued rwlock types in the same order as asm-generic/spinlock_types.h.
>> Use the Kbuild-generated wrapper and drop the duplicate header.
>>
>> Keep the MIPS queued_spin_release() implementation in asm/spinlock.h
>> for its mmiowb() before releasing the lock.
> 
> That's just a FYI, as it doesn't have any impact on the patch, right?

Correct, that was meant to explain maybe in a roundabout way that this a 
non functional change.

> 
>>
>> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> 
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Thanks!
-- 
Florian

