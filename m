Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796523848;
	b=hfjWHAH3wgDjSFrjP84OQNZvZuDCNDpToIDwVJiqjlPfgs1xVjeQo+F3iDLLfjpKKYlO
	 Hy0THleOJYi/BoTOFbVn1kvcnnP/8VqOKjE+LxD2tSawuN/YBtNre4nbLYmD5x1gh+Ek5
	 awu/7Ek/bHiSmC4SmwTNtAJm1iSGyjutO7ueNapJMeQ95OWUmFIvjWsFM8XPAi9FueMwG
	 RCt5/NEIjHsVbbVpRURr6D217magZoKb4IpHInC7SOehlxU17mS8zk5Byjn6BjeXM//K6
	 VF6dyttonjz7IAhr7GbXgzxLbwU25Pg656TdH4famPXMtPYc/VQKJrrqoJCShKKmLAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
	b=cn4YHUeTfWj/uH1FgW6vgnXwh9vcLkbCnCK5nEh99jhx1sAZuoo7VLigwNFY4KE3XvUh
	 9VTxdY2jW+wE+U5DQ9OuXjqhzatiNz24FSHXyFVad2wZlDp19+qoDc1HuRK1a3J5zCelV
	 aux2c7frjoMdbmViZ/LZfC9mgdEGv8pjb7ivkZd6W5zywT6tKXXsrJJlaVtWrx4aRJC7+
	 ggdeR6d1YimO+lftIlCCA7ySveUrO/O6U5lqo6qLKKZXjYA3elWnfc8OtKsfnnCaCsLJy
	 jiSEn2LXvY3qGnoglhPworeFmu0d0wD0m6CtWurSjyaTBw7RqGDyEP8ewUCRbKR6Y5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=S+ctsQgb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF5A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=S+ctsQgb
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1434628c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:24:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796523847; cv=none;
        d=google.com; s=arc-20260327;
        b=aj3jsNdCyfoj2XTmgB+duhHBPo2gDIBcwj7fTEmx5Gwi94RlBLwHssQ7kSbswQ9xLO
         RlXz6d2I05DVhbZ7UaAhrvqOGM0qQ1y5CCe6EC07pNG448RyLO5Zjg38rpYTYp0uF4N8
         k5dSxb2N8e9Ys4WabtKOu9KJdRs46TI63VqDeQzbAgSGZn5NGGnITdketDWKyE6HdjJ7
         KsIglJXuqyTvnPNCmDQQTlAo+Kdiwzapyuc49yRxLkmjTBnzHmoAkdEXpKQbcKrOWL4f
         xWGuGeza+lVy3829XAY/0jJcG+P7ERClQGDLghHK36OAan/ob8tAAKOXaKCmT4dq/zqB
         JHIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        fh=wVrGbmv/zOdcGmLPrzXSh5QJoTEgMO87QPLTmOWjJAI=;
        b=HSF/FjaJ7x8KfWUg/PF0P+BhEcfb5uE+qTF3aeLHq1ADEXooZN286nJJB7wT3/TNcj
         5dZUP46pf4td8tRuInAq99+3yn6cbbw6g6RUqtH9lqp4dVXI4mUinOoG4o4eqVt4Mdua
         TzlzHK4ej/oY25Oh5SWKNh+Ag/uX6RdlO7cCAGwWkbzamRnrfJD5WfeiRUdtQW75GuNk
         auTamFp8Vy+z5Tz87u3VXxdDb4kLp6SvuC+uviAh0aZeHwkh8hpDHw/hVUVhtO5PA1kY
         dz7Jf4CQPi38D9bNSeLJTgeMzJyb3XIIdB19/42TsORHYdsGt8GttsCeZvQQxi8WMiKN
         a1ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796523847; x=1797128647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        b=S+ctsQgbxzbWQvxRb7eIvTopXSG1nV9BcnGmTGwDqu2j95xn4y383ZeWM51LUYekRx
         1xEWn8uhkcli+jtduiHbxmASLmImfuJplbfyJObTqngjQvWLoIpyth+UEHV8LlVcyHJ2
         odIP/MSl+l86/cJNbS1OLqrQC42WXbAFmQVr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523847; x=1797128647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        b=kTCFiq+lX+jIeu+7lT4UA79yPBCTgGJKbUGvq+BpQ3MM4MBgkgYFwOOVYIQn6izZge
         L7TQLck4UPKF7R8uJ6QqW6z5Ob6SfQsR7LGVwhyRh/MDzHkzGpyFnJvdevIOZp59bLWf
         Ry+VkX+75C5T7kP4pKGwWSrzaw0aaIQwI2R6YKssvbCrbOIP1fmK4c7GOjMsKqJ2NksE
         7FUsgHznrESkncHX2mW31pz9JFHDNDX0Mo7zExK7XnkKT49yz7XNF7cGITcsXxdmy4tT
         u+BeS1T8isuFoJ3elLOOGi3bd56Vfw+pgjNZNRiPfK6VJ1BWfSNYYsR1caAPOTsjiYLa
         0a/Q==
X-Forwarded-Encrypted: i=1; AL+hErFhqLecVIct4/EnJPreZH0HTLJ78GOH/lp4K1RAjfWppSffiv67PPLd+WOo7xOPNNAZeCQ48T/SFZl2nqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/O7apwNTnJMFzKs+tskQlWEQB6sYMSKUyeLC1T4/b1hf1L67jz
	blRWGguig4M7QeuQc4Cos5qlQMpK+x/Dv9YpmRvKJ/5233qDSfXJ1ESP8E198v9uiZ9Sxx/LiBV
	Qv0cb4q35fEzrzx6bQGma1gwofZgS+tMAFdYjisv6mQ==
X-Gm-Gg: AZFdTZd8DsCHCqhV59bBLI0l9pCVRaDPw0hcAjlDUqdJWimYZAGw7Sc47aYRRLWsGap
	DDRr2E4+AYg3uS7Uyi8IgsIXIngGcJB6Q3Uq0vCUM/F237jAe8eJpXCEWBlACvCQkB4wtCQjaQQ
	NN865XAlwUABv5Hl9vO5dB5oV5x3FkI2Mvg/8ptLi2Vx8TAu+Re0Z5pjeeRXDhie2lMm6ph3miO
	l3E+s92vmX0qfOA9sh3koKvNLILew9CDoxILcwWbGQvyjT1X0/FBFX/DduQih8hUg1gZLKVrbdK
	IMdiR1Un8VDkApFU9Zzy7WFez2F6UN/6RrkY4oq2vjyJHhT9so6QhXNyvzoJOXl6psyUH4r6kMI
	mW8/fcs/pv2p8WzfiSesWQ6qDyVCI3ch3HgooCg==
X-Received: by 2002:a05:701b:2089:10b0:181:6b8:31f1 with SMTP id
 a92af1059eb24-1b5ced83aadmr8688417c88.10.1796523846957; Sat, 05 Dec 2026
 18:24:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
In-Reply-To: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 11:23:55 +0900
X-Gm-Features: Aa3M54oll2wuaJ6-eAzjf1z7YI6YLvRtsxr3bRB5Er-STOK6c7kjFY9HMXH6T60
Message-ID: <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Pengji Li <wjjsn@qq.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Pengji,

On Sun, 6 Dec 2026 at 10:56, Pengji Li <wjjsn@qq.com> wrote:
>
> Add the CD EA 11 device using the geometry and cache read operations
> from Daniel Palmer's earlier submission. Reuse the existing FORESEE
> program-load and cache-update variants for single and quad writes.
>
> The device requires four bits of ECC per 512 bytes. Reuse the default
> SPI-NAND ECC status handling and OOB layout. Status 00 does not
> distinguish a clean read from up to three corrected bits in an ECC
> step; status 01 reports four corrected bits.
>
> The device allows one PROGRAM EXECUTE per page and requires programming
> pages in increasing order within an eraseblock. The driver uses the
> existing SPI-NAND write path without tracking the history of each page.
>
> Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
> Signed-off-by: Pengji Li <wjjsn@qq.com>

I think since this is based on my earlier patch maybe it should have a
co-authored tag.
But I don't mind either way. I'm just glad to have one less patch in
my personal trees that I have to rebase. :)

Cheers,

Daniel
