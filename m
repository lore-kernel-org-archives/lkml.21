Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810270;
	b=zvO7S652yy0rnZqcWarS9O88z9waMjRz5KqQ2dAkv9Iz5YRnrTA5Nudro4RPgTVN9Gbm
	 qRa2tLqBuWb3tRq1JgtiMdwrf1FCjBv4O+D8md/I9l94iub8KCuAz+5wMQutO+OZtaoW+
	 g+2xTaw21Ln79+23MOAC6gSURoKTVeudlCCj1tBgV7rNeQCehI6a1eBSNurlHDeSaKPtN
	 EAiUXAyTaNII/Bng68iPwDh5+NpDL5j7wdKXEGopX8JE3eeDdrXT5ViRyC4dHgpYNfVl+
	 lQAaQp4eu8xQWceT45/DgX13efdTXfbC4rjOORUh1m3y98yXXtuPw4EqCUVLHQtBkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
	b=SR/SKZ1zRGH4a67Fm5eHK71ADHSqZWC45RLAcCpRrhBDIJM4ksnGjmun4R0V5HIv9aRi
	 HqslM3sjgaBJM+bUVdHbBXKKC1dvoFOQk//7VsvNleOfS28Z172IYcVJ/ZCflczKTJtSr
	 HUzkFRLELdTWF9MGrceFhdsqcYQ8dDFO4antv+BxBXsjKqJEglNvaz7JczfyvA1356Qjb
	 USEeNwjFoBhD7RfnLCgTmKWchTh6pbBjl8EoNZbVQoEmaDD52gC2mG5PoiFsMBO7WJbPX
	 yxvvXir9Uqyp31dsjMqo1Ln+hPh0K1caF+mt/Ou0w5tMsrlrnk32rPNhV9VGVq5CSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPsqSU2C;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDE4606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDE4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPsqSU2C
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so7710406a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810269; x=1799415069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
        b=FPsqSU2CFG2mJYaH4MCeRxbVMk5Niey8xNYcKbytoPWW+WVz/NnTfy80ApfvG8j9ih
         dohqy93Og2XSZ3Pxyyn4manoUhfrS0whKgSUsGyh48VVeNnKpxokBVcIzEMzCWZ/v2Fo
         M1GF7g0Uh5X1TzdEdwNFK2VCPkVKJaf+LsdBVTE6SdSR9k+vkJ9/B0GwackEo67mB/b9
         KCxXnN+D9g0jqvfP568HNvNccFMgvcFGRb3tp54dS9PDdgLG/nRNzZoX2+E1zOe/ovGr
         iXHDpQgiXcY3Jr8pEt8UIn2I4GZbnOA2gDw0VDmGR55z8H8dP4Fdq64/Dd4aC+juE/nl
         WTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810269; x=1799415069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
        b=x4sBq5CsVczjvkgMMJfsero164hxaI8ELAh3X5CxBIWs/+ismEJEleEZM2mRYgJxIm
         YbGlR0ogc0C4ml+fWDcOgnfBUu7MuNuI+k0dUpyko18WqJZQ6Vmvar4Fhzgkz/X255ma
         MkdsWkNp3PDAc8edUw71OMFz/IOSMdX9MvSJTsyiXez1Y81Uu69VLKsldJCTZ2bhn2Pd
         lXN1w4IrWu55Vfpmj/qkxtzYVayCf1oE+tjrDCkrZJhyWgke5W6rW+fdwQmJ1Eebvk3Q
         yAQ0b49t9RUe9iwrwt1XdkyY/jT2Eygy7bCHTTWvnOnrsS6OTsZf7VWjnzl3GXODxhl6
         /6fw==
X-Forwarded-Encrypted: i=1; AL+hErFHe3Jt1uLwVANvxW8wlRhD6fxEZAMgqahpTgDPUtgzipmYRWm5ZXe50EcSV/Kv3nKMrR0jBwAPcuJAuDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoM5t2c7/zvSyHFNo0Uu8HoLm2Hx0jAEpLnKTP6Q3w7JfRJRMJ
	TsHEOlLnxtXOK9+62NS2/kyUKG4FmxT1+A4z5jO2grWq0BmmItYV8aZd
X-Gm-Gg: AZFdTZf2tD70p4TngxSlfQ3XhlCy2SsTH4f1N8orMuLOsTUi69C9XVhA4UvGscsvI42
	52d/zezRTxxtl6uYUZKC4qPyGklrzIWzfn6NLFPLNn9B45UKqunFrwnvQqgEj8BCY6TfT1nBnZ8
	d+7bDUwMXjes6+dBQMuDripXuJB4xLUAd4j17bUpyRKtOY7KUFWAL7dkTo0QPoWUVURo5XgxBgZ
	iEk4fQox0RdBIfqTZaBwZCJFJByCejdltreEwFKjZ3Zan6VddjuxNNo70cKoShhCiAFqxYM4Rc+
	Fs2K/XUZlP2W6GBaQGv/cOafhDXy0Sw8igpfAkcmI3yIVU9ebplhfDebYuNagVMoYDHB/oV68B+
	1nVYkb2qcXYDpMzOn7Xj7oq7t577nc5RocFjSzi5OC+dvBC/u8vcJ3i8OAV3PnL9eWFObfJ+ZvI
	OqvHrSJ9WycCjKHlH0DYfSQV84pSPXP3wgvLTYmBvh0Ow0B+zuyui47JpnS/Zqka6CmJ0j18ma3
	04Te294yyGMnq19qVPniuFEG29eIFBIazCzkuirFrr9J0AVPV/xCXndFWH7eXXt50WSUAqXYMA0
	GTzPAWlUgKqtBAc1BbuRFKwmLk1WS6Xu9GYu7tf9M+fyniU8nMpmbynDk9Kb
X-Received: by 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr25541263a91.6.1798810269243;
        Fri, 01 Jan 2027 05:31:09 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55922717a91.8.2027.01.01.05.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:08 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jay Wang <wanjay@amazon.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] ftrace: Show all saved module init functions in /proc/kallsyms
Date: Fri,  1 Jan 2027 13:31:03 +0000
Message-ID: <20270101133103.748700-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230225926.32422-1-wanjay@amazon.com>
References: <20261230225926.32422-1-wanjay@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 10:59:26PM +0000, Jay Wang wrote:
> Index 0 and index 1 both return the first
> entry, and every later index returns the entry before the one asked for.

Reproduced and fixed, on a79543c10b20 under arm64 QEMU with KASAN.

Note that this cannot show up on a stock arm64 kernel:
module_init_section() there keeps .init.text in the core region, so
ftrace_free_mem() has no records to save. For the test only, I removed
that exception from arch/arm64/kernel/module.c, in both the before and
after kernels.

A module with four __init functions plus module_init(), loaded with the
function tracer on:

            before                        after
  listed    init twice, two() missing     all five, once each

The same with a second such module loaded. 60 load/unload rounds while
reading /proc/kallsyms gave no WARNING or KASAN report, and the saved
entries were gone after rmmod.

The release/acquire pair on num_funcs looks right to me.

Not covered: x86 or another architecture that frees module init text
without the test change, and I did not hit the WARN_ON() window by
itself.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
