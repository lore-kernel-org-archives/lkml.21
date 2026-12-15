Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363874;
	b=a22LLCujxQQaqAc8zA6Yj5LWQ+D0iInvhbzz2hui0FlbHFb/pVBAXfqyUOdwEsKgKi0x
	 zEBMzQfNgTvD99E83of/jlSO7bjwZ4ldBt3Yj44CN0CqmFb70Kn27T4iOMOlc89nzLn5g
	 W61jbrp5aPJ0r6hoX9AsPg5SLqC37ePGTSN8TF+gdi4+YUopC+RdjhzzvPDjzesV/BgZg
	 fTFSa8SfNoOCwjzSdoTWtHWaqQS33ft8xtd58np0lVhawx5dqriyrQjqlXRmivfkqZUWm
	 QqJHPS6nLuNuybJLsbgtR+9EoGRdhfKIbGx4NG7EaztAz/v7Sp8Rt2pnvB5BySduo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
	b=a+f3rmhomB5LeBY2x0WJwU+/LAo4jHAQ/AvmjN3PeHuyJ4Dp8J60Gvfw+pRgcBygzEcG
	 pg1ZO7yUsTsi/f1HLrxbCz4j6C1kdpjNHX/tokZCCtBP7OC2Qs8Dkro1uvPXHcljySFpS
	 Rp32xf+rBc8nR3hkTtIKQZjIiiXdTGJYgyoIiwV48LKxlcgko+sgc1ecoxu/m9FrFJW+C
	 DTCUdsNtxvotjsrZgMm4QG0jRpMoEfDzxpqcLtRJO/PDLSaon7u+A39dib1hnAioxQPwD
	 RBUzNNoGh0jNHS/bDgZkPufhtwiw7VTFT08hj67h4pAnNERQbosgNpBOAxFpdp3OQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900F0606A6B7
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900F0606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aj+Z0mdb
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so860329f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363873; x=1797968673; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=Aj+Z0mdbIAUkGnGI/o78Co82ifOceilBQycbiJhItQ9vdiz9+DYAsYac5GRovUggar
         DxNzyNTXBxokn646gKBvvC3D5vcJ8/4Nhhp+jH7UoUO6O2GO1GhRwr8i/+vm3//zqAqE
         DeTczBA4rptDbGq2ZZ1bIweiJ5Ic0i5q0gh1c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363873; x=1797968673;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=f2AwzuhrvHPxmFk/Pw9X2/A2e85cixK2NUIy7Nu+D908YjUSfvSwvEqhgGXLqaDDM4
         tj+1TINGa5ZswF9eig3SZFtUM+VLGA0QhwVMuAftTudSYnKk6eZDPDZAlKh5x4hBCCoy
         I4BD64AtSj1hiS3RVBa767SbzmlT0li9MLGo5qvTyyehsi4oObXk3dVdDXY0Xwf/yywC
         warFGRBSUKqID9dhQV9oh8btmZIxpt0z8mow9/+ot7t1nN7W4uhYWdWeWCv8Bz0nvjJi
         kfIz+36aP3S7HJXVGWi2jQdTD4sFpiMe2g6tX2fAeT+yXRqClLA+4ANTYsNeNVzptcIg
         69ww==
X-Forwarded-Encrypted: i=1; AL+hErEWoDT1qbUqL83H/BfymjUqiLnk+/1bdm781+FCeyRwrjVrMyP+/lU5n/O8YLCN52YAL3p6qwPKQTnG2EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdtbh4+gWh2UIif51Gz7mmTn9jwEDXyLgRzZlRsJoI1miO9K2U
	3DUrc0RHf0qF97chB8LupHX+UKgCwPCg/DE12uu5CCDjWGfVAQJLXVGNzHIZ2zWTDf0=
X-Gm-Gg: AZFdTZejRj558jAMZm3nF71VKyX7lrNcAlxBCw1WY8PrZU+KBLnrASFcP7lFR0zlNdr
	A/fGdam/HpcjcD2hdYHP0B4Q9BBskwFAt9wsyYEyO4gbwzAoyVuT9Zpvlw74C6mIi+m/2fER3O7
	9rXXh5eOLnxdx4L8A2KulwVA+woUazlzT3U7dkGvwzpzj2peoex8PdFEl6S5bLBVrrzaaQet8OX
	i8hAI17lzrKEf6ifnsdPw/2vXYLB6HuxRU5CKMEuxLgLFFPYKWFGwGry6+yHXjCTc81cCPoEFBX
	qB6kBPmB/6hqVElLQGpZJWle2cBg1An1kE562mEb1+3qxOf3rISbIFMQ2blA33jb11Q2RSWDte8
	B5njHVFclvCOOOm3rGMCMPhfoxWSdFH/qrSCnKjaK9VTkZwMC9KF+4dUsDn3yKtyBAbB/4Hv9Zd
	B6Lm/sIjHuPO53f1rBT1u80jz3cA4PjkkFS/ZwwCEPqOokIM2LQklNnz9USXj7I/Ghj9GTOukVK
	W253iYGV/ixKy07IQ6ONpWHyw6g1Xo8RX9ZjOYD2GmMsiF/F0PvItJPKDQBjq+SRANqXjfJYj+s
	OvJd+z+dKQJhi6eXIFSITjsFwMW7kt89jz2fKIoZL3Ii2DBOWX7OPzZVvei2WJS/gUCbBPJARPS
	dlvWk7Ey4jkoi9IEqHurD9f34LQUbSAdLpahIyNE3q29luBIJk6KDZ1zZasS2iz9zWOgpd9ZIWh
	xIHmWYLez+gIIPL5aXXAAIwGFSWxUWn1puaSyEytV7w7V/uZoDec/yBfmayWQ3Sq7BPAZSfMb0H
	eQtoUxjeoU4BcNMrcRRJFbTB5HL23RbDzdryo4mVfUG
X-Received: by 2002:a05:6000:2b89:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4ea5b993aa8mr316696f8f.17.1797363872810;
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm483289f8f.46.2026.12.15.11.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:30 +0000
From: Chris Down <chris@chrisdown.name>
To: Gustavo Luiz Duarte <gustavold@gmail.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Message-ID: <ayGYnjYLZGGnCPAK@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Gustavo,

Gustavo Luiz Duarte writes:
>What if console names were a fixed prefix plus an ID instead? A single
>IDA shared by all netconsole targets, configfs and cmdline alike, would
>give us netcons_0, netcons_1, and so on. They would be unique by
>construction, with no need to walk the target lists or take extra locks
>when a target is created.

[...]

>The target name would then stay a configfs concept and not leak into
>the console and printk side. If users need to map a target to its
>console, we could expose the ID, or the full console name, as a
>read-only attribute in the target directory.

This sounds great, thanks, I'll do that now in v3.

Thanks!

Chris
