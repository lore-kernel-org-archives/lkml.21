Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632544;
	b=zt8QjmzSZ8lycB/DkL2/OnMttn4ot0VCY6dQr1MjcZhl3xmbnm0AXL3Ot6Lsj44d23am
	 9DsEC9YS3TfjBQwX5muHy2WtUwVhyap1AMX/3390nV+IdA+ow/vV4lW5+qdFos8xayOi0
	 w/LnO4jemMLbyZheER2s8HNBv5yN+50hadEODhWNv/sMjieqdKf5tGW/j+Z3lCP7WW16F
	 GDnbyQeTFrzAX2CFVT3jU3cjs5o2c03tIvGESpSY+aQFIZP41j/7bOSFoLtgnLYXATnMG
	 u50RPPLfCfuO5Vo6RPNwgP/BofAs2Bo/fZS4jtZNo5Btj928GJ/0CN+sSDvJnqfj10w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
	b=FuzCVJIFcoL7QZHVr9IrdBOz4nO+AeCH4Ir0O1xiPqqS6y6TTLsSOcQu8fQFkXIz2y0q
	 KUs1S0O/vcQElDXUmj/ct+xCdbOV/YvXmRN527FBOJ+e570UE9k/djERWjsb8A4w7X9FN
	 34Xn4jZSkd3VHSoNQPnTFpKckU7faMjzGB+iQPr1CwlgYAN8+mxdruPOlmwZ9WCj7znyy
	 tDGMArbgVPZxvwaBX5XZidyr92Vh3ixzFL1hGS98USdbXJrrbaf4H3e1cnJPB7modGNsg
	 H7uVOU5hPnSQzXdxF+CgDWzZR1rfUKBlfvI/wCNvHFKUUXVXLWodkN1PWd9X7auebYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3190606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3190606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-58197cf9018so128157b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:22:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632543; cv=none;
        d=google.com; s=arc-20260327;
        b=ri1MMHNmM4kjMiKolpuR/LE0mAjBhr7p2sw/SS8LLJOB0G5BvHfT0siragy3p3Q7vA
         SRcPDF6T5kVmtAHDVKpyShcSKE5+TaX21a/xLDqwVCRqLIo3DWu6VH/ZM/mYJxoCBdzP
         xdLen68ZIWE7i2I+Pd2c+c6n35ahJo8XbBcMlq3hmvTHBSXWgXdpJCFY62lCpu3Ry0FJ
         +Zc7Z7asIhi+uhXhAQ24+vWc/GKW8KrdC6TeIxTVqPeD+A5KH4GpNDmX6omqVbSKfYfW
         5xBBYuA3tyhVBxdjm1kS/0a5uiq9+XjtQoT7Vw+A+AMTWyqaROgYf0tUd4lK4pb2ZcXs
         a6Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        fh=aInwXxcl7dxuuAbyeQPg0ycyOAqu22DoopWFQ1uQsqw=;
        b=PDnQcZP8EMsQxZu9s45iwjfLl0PGta5T4DVSyBmndBHP0PKjsOjMDcbWthiJFYcMqy
         yJUUp6/FR3gzfczwGsNaH6NgybMmfkWbRcu+FM5KcFX1QFERDgW54U6njSUDfUQ1EKng
         y1QEYtwd0cK/TmEKPrb4cA2xHJUzS32O86Llf/HOlYkifpNULI6onc1ejcJOvd+pL5ID
         m/MbFCNsQm6nfoWOhljwoiOuLk8uQJh4TiW5WxBuSI54L2g3ySut5vFWDWIN75UiO8xd
         mFvECGtyJj/cQqJWfxb6rx8U93JZioiYk6zOs4M4H1WaE0iPgvHjarAThQDZciXAApEc
         PQ1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632543; x=1798237343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=HLIY4EC516/RmXEYoZvThAEWpdeYm1jmCiY0L1+MRKUCKrhUQQw0us4PX/1zleTrtl
         b6UH7lW/8IMgsHNJeDbDnOfz17ZtiA7oP9I9IGB0CpBH+bfLhwK3D9SVjYCsx4rEzIJ5
         bWtmxZHh/gb7KEJzyJy+qkQ9cvqHg/174qGNA2rm0dOckSAoDmTVP6W0dY5CflvbC9FW
         gO+JS/UfPxrczhveQJu0AHlWP6G5I4+vyS81fC+vFS6jwyUXtOI5q/FSPDpapLCTxAve
         XeuH6iIok40aRN/TCnUz8ux5YzDcQbBAPQ6ole/aQVydUAHLgcqKSzq4Lndk4NQfGTDN
         ss9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632543; x=1798237343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=lR0m8ZS6x/ng1ZfpJKI42yIuMamCo42Zd+Xq0Iru2gzPE5afKIFasf+tUfkuA7ARa7
         eM6s9cw6YB7uJO+RSAsc4rM6CjeZ628yl718AWsUz+M+gZqrQ0SDNo6zEDedMLHCVeDo
         IAVDTfYGhkTnY6u6qa/aeZHlv+5wjn10Iz8gGQySZWrODQGdy1PkWnmPub57fQA5YZCy
         ZbtvqYaV2yNeioIoPVuLGsv3ug/W4zr2mjiv5btkgTq44Eti15v0Fo4aJA97V422OYmZ
         RtFMFSLlGo1t7GPkG8s+3Ee+QM3jTboruLVv91zGhz/Jt8lJRqaJlLvMANXcy8Wna12l
         6yeA==
X-Forwarded-Encrypted: i=1; AL+hErH8sqrb1Cef//Rn3GBhahQFwVhxHQUGdz7Tvyaxnx4muWA/d7xpHKfdtUEwYAJuJBFe9zWn+wT/dzwkOiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPYnBXMiJI900FNkk7FVUtXJ1i/l2yxNuEWMioYi/cQ7ele7mH
	pQd4qv1Sn3LX+VLXvYT8pjantZE8alZr6QXH5uzsEnK/ltOQxd5PcDG0H3hTn8gtQFPaydv8C5i
	ioX9wkydWx1G0B9uy8PW640Djcg8baRc=
X-Gm-Gg: AZFdTZeUM3PM8wIWprYT7vAgGwBafAAfOCeBG8CAYZSwDrJJbzyDkuRDAOsi+2WalHs
	OxAPDmi8nWzRAXOgxjjYwtSciXwYpks4OrxEBlEZhqNcwOVM539/KSa1uq4RdJgAiEQYXJw30UH
	8U+sAWuLJqQ3pDywE3ZhjkxcynAaKwpC2exWlU4D8D6nvpvUo8nRpG1LO2dn7uiJSjz7HZcXYvX
	UzLMnbNzqAWvNBDiK7M1iJzGUMU5vm3GUfQ4XHRX8eDOYL1TGh5vgnpkXeYWmBAyXhJQHb5wRlR
	Hc1wLIy7Sz95SV2thL+vFDd28hBaaQJhz2Ru6CB8bwfDDYFC8yFfuOPC2esdj5BjxBW1RFZReYk
	atHiq9o3GOTf5fO1vkcwIqHZOTEgcJczZF3sSpQIpwBScv53tx5nb1eLrSUTp3JLZNoRpZ95JMQ
	==
X-Received: by 2002:a05:6808:8412:b0:4b5:7880:14ef with SMTP id
 5614622812f47-58542d0093fmr90407b6e.6.1797632542657; Fri, 18 Dec 2026
 14:22:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:22:11 -0300
X-Gm-Features: Aa3M54qHu8_hWQYZhjoFhcGRXoaehdyGeM_-Z_YcGL0o5tnQ1aac9KUEV8Mr61U
Message-ID: <CAGSyskUKQHbtG=L=drv0fkkrN7nAzJ2ttcqgPea=eCq2Q=JEmw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
>
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
>
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
>
>     sysfs: cannot create duplicate filename '/devices/virtual/console/net=
cons_target_0'
>
> and the target gets no directory there, so its loglevel can't be set.
>
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole=3D are created first, so cmdline<N> still has index N.
>
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
>
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
>
> The netconsole selftests still pass.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
> Fixes: 0d97bae9abbe ("netconsole: register one console per target")
> Signed-off-by: Chris Down <chris@chrisdown.name>

I would have kept the console name as netcons0 (without the
underscore), but I guess that is just a personal preference :)

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
