Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447469;
	b=UYuARbg/PruWZO/5MJukE3XqadZ8OZNaYtNqgeAs16F++KHqsGiUirh2ep2gwfxs9j4Z
	 zRUm8jFCXglNorHVNeKzXfJTzByCkM7MFQiswJC93BgNVxCW3+2x06BI2PDOcQBS7xFsR
	 UUhff+eEZCjUlj96oMvH/3mD+MgSVG/eg1ZaE+PDIvz+RtHFBh1aelVhCCOXjFi52bY+O
	 cJfV1nEwar8udKR0Dpt7qMZhQqzRg4txU4RkE3YHiF0bYkK84UDMAOo5P8cVltadUHHoa
	 45W3pyyZs9wV0qaSJc+MqAXAiX94xkvfnz6Z2DyN0A4PvcmMjrzKHiTUVEYfYoCrBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=n+H8MgvBXSxGrSt874smKNPNyNX0OldfJMvaESWClvU=;
	b=N1dwqqtiH0z4RJn5MlPW1DG7CvRVoa27eZJKfkj3Lb4ep9d0A8bkroG9fepSU5OZg09l
	 WeHEVKwsvEJM6xUxls+RbKLNepBndukSs2NjbrqQl9Z3dNJO7DMtbVaxNAHQU+luVQm4H
	 LzI43PkL74GXBLjCElWPlShr/LaHZdjIoADF4Wv1cHEDKS272XJZAY73OqaWC7hBpkiPC
	 vITfVN5pXN97wLSvf+1HntsWKEFPV3eBk+TDbDJmr5zU6CKeEqWFfYXW69p4FPScpvpkz
	 86grMCw0uuCrFdKoXpuU4zajBcCIsqQQrpK4U4QQunD+kn47WDwnFU3wP4gD2EPf2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p5YkbSR6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8A5606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8A5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p5YkbSR6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso15101335e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447467; x=1798052267; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n+H8MgvBXSxGrSt874smKNPNyNX0OldfJMvaESWClvU=;
        b=p5YkbSR6SZc+s8tuTd1Lsw0zx4XTHL5yi9CDgvheaRd21aS/kxbgqrs5+yYrGAULJb
         uzZRdwOvLkhs+1JBwPvhIfI7t6oqBj04H8fAA4smtnutnm0CU9iu/ZvtDC51VhUU495C
         9O5F2jwgiJCqFc0TXdISflIwhfq3Czl4qvMq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447467; x=1798052267;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+H8MgvBXSxGrSt874smKNPNyNX0OldfJMvaESWClvU=;
        b=fjyHN429gW1AlXlvfXNlzJEuOFOAKtsAu4mXj244G9O3OkPelppYQo/njqsC7w9hL8
         PA6bSvoS95iWG8XqKzBfqbwwKYf7RamGFwQJHGjYn+YEsSac8lf0CNXK8+4yqSQr6JUZ
         eE/t9DeRQIHirO8PjMlZdV0q+UqdKgvai8Ww2mMd3yL8rgP0PTEnqKjxj25wYlVKOX5t
         x4ghHV1dsiSeYw/W6IrATAj4Q5C8Zjf+NqJbgXXvH8ldU1/mijFCaIDiapqKMq9Tkqk6
         Xhyrxbs+grDdrT2rKO2ldVA958ll0Oa+CEIMrjksQw4moljjFI+gn6qkkfRQtXgKFgiP
         K91w==
X-Forwarded-Encrypted: i=1; AL+hErF+cSQiH4riXmzTFTTR1saUDwmQeRAi3yPBChE4cooD6L6ltiKCKy8rFA6KI+ZoJwBeV2g06Wi+argecxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/vnXWZNc8oodpGgo46UuX0xN0YRgpCaDodj2J/NFPkd36aurp
	hpvZ/qt3DbsWuhQr6i5XvSR6EQ+9OXZXI6f6s3LOB2g1pvxnUoDWt+j665PfnKdpCW8=
X-Gm-Gg: AZFdTZc8WIWI4PNGxS+ExjlKRf6LBl6/kWRmJ8HA9aFy2LI/yWsBtpxx+6hH7fXTRSe
	RQCH4dePd7RNsNA/S5LSbBTBthYKD4BkLP6VcFz5GjYGtOXlrQuz+Fz95WPe0lptm4Lhb5+LE2S
	PIuPbItS0CrY2ovYetuOLvUXGFAYFDJX5QSWRiZEYqMvjDWZhHnKRJYnYATXa5pj8lF1X15vb2Q
	zx42D9iXAUzeMgjfC7h0fXLcTxCerpZb2vf31DKuPaFVwsBEWOXSK6gdVLqV62AqeYXJOwJFDic
	dT73ANfF8Pog5MxFPFCwGMpARR2YFkPwPcTEd91OQbadw84n/xoSXNcabHs2ujLuy2/msuzH7Bt
	1KmSnSvKk6QC1OllTd03WSn2s9c8oP5hVBBCyOR6GXTdKxSV3WdbOADzwYeB5JcsGxSdUa+pS2Z
	xzvH+r5mu4lKfefWKr9Wf+PQhy5UCgnt9i76FKSqDr6NDHcukl9j7yPiNVTEuMkH+H7SEKMeBpt
	uuQRbIlivUvm/jUyQVVxkuYQ/2bnRf34Z93p+o4uTiKVdxBTGGV6rp1SmJ6DyImWV1B7gi+KvND
	DjbCY3Z5fziGrVIxigFLdvxYxsbVDea4dxKVKT12GxmIoLf1e2dpNP36nU2NP37F5lrJLNml+uy
	rlFsyEjHloW3Js3ctGsS7/2ZGx1Cx6UoI3hpiSx2uennvrV/zcFpe9jmUSTBjG26odMS3MLJjlU
	IB/Atwi7sAJZ38cK6Yki6weMVDI/jMFJOwLjjD4I0WdKgihPaPfU5Se25BcfVohGc6qvd2jG9Fl
	gR9gZbmIRX6NdYzFpM+WeLHlLzf/wRrzukneGpmZzw9MCn8
X-Received: by 2002:a05:600c:1d15:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd92e52052mr72557715e9.33.1797447467035;
        Wed, 16 Dec 2026 10:57:47 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm47282905e9.5.2026.12.16.10.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:57:46 -0800 (PST)
Date: Wed, 16 Dec 2026 18:57:44 +0000
From: Chris Down <chris@chrisdown.name>
To: David Laight <david.laight.linux@gmail.com>
Cc: Jason Wessel <jason.wessel@windriver.com>,
 Daniel Thompson <danielt@kernel.org>, Doug Anderson <dianders@chromium.org>,
 kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Nir Lichtman <nir@lichtman.org>, kernel-team@meta.com
Subject: Re: [PATCH] kdb: Stop kdb_setenv() allocating memory inside the
 debugger
In-Reply-To: <20261216095930.2b0974de@pumpkin>
References: <244851da347beddfa2ec6523df9e3ceacf5e5146.1797371809.git.chris@chrisdown.name>
 <20261216095930.2b0974de@pumpkin>
Message-ID: <ayLfKKwVlpd3IRaw@chrisdown.name>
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

Hi David,

Thanks for the review!

David Laight writes:
>Why not change the above to char __env[31][256] ?

Sure, that's simpler. The only difference I could imagine is that it's now
in .bss instead of .data, but I doubt anyone really cares about that. I'll
do it that way in v2.

>(I don't actually see why CMD_BUFLEN should have anything to do with the
>max length on an env string.)

Tell me if I'm missing something, but kdb_parse() has to fit every token of
that line into a CMD_BUFLEN buffer, no? PROMPT is also formatted into
kdb_prompt_str, which is CMD_BUFLEN too. Why not keep them unified as
CMD_BUFLEN?

Thanks!

Chris
