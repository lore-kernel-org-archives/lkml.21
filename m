Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423369;
	b=HAHYLNIT++CDVuj4OTor/ouvCSi8trNrf8m+cCyf0iUMz3hZasGJN9VhTgbi0+VvJpRp
	 gqB/8a7xbkK/bIVjGYBzipcBmYwU3N6BNyUc4j4ZCYnm190yEIkdI8olhNU4Q57E6NL3r
	 JGYgnz9AWoAnKnAOd8geNGCk49XZ7hJSNVgs+lWCSNXdtvK5lggfSgO7v7Bu4pLjQUqgu
	 0xHTUsTVWC3B6ifFsvxH8dsVB+1E+o9JdXnUeXG384DNiv1MMqan/HMAETvnSvj4cdToy
	 P4kBnWdBt9DqZbDVwgvWwROhmBpvk+bWt83HwKEnlyi3hMJcUODWlwa9o46ZvFKNjFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
	b=CLlc0oqUWAfZ1cQHK3ziqXHi5rQJeMLRtASqstrq69hg+9XYaTkgGN/mqSyzO8Lq7Qfa
	 nK3+LIfWV7SgAy+5Wwt8UZvBk7G/PrmE3nTmrUmmXgu5DeJCygGcpJdmwd+FR3c97Crlu
	 N6ax+o1zzFB02qylOpaGUSkInFghxPhWOM6JG7bnhOlZgzvboK2MfAjD8qaLlji0fCQQc
	 XR1D8O+E4NWGiUg0Z+U536vuIsksPeihlAQp5ghH0f8qix/Zp/7QyvMQ8IatehEUpdBdd
	 EHrNCLKT4Kt/8E6miipUc2La1ojMKS0u5dpLYutrrVNr2VB0sjZpVxk832EYTtTxLFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D4B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so111558366b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423368; cv=none;
        d=google.com; s=arc-20260327;
        b=JYN2p/16FKp8U7tMxFTD920FjDb8kqR/1KeWW0Vy3QzborP18jZk5Elpad8f6Jmarg
         3rHWv1hOtE7Mzp+gp6ojVk4klmdmtOdqWJPMFE7igC51lInr6Sf+Ohz4Py+Y/R5MRwkc
         dqRp8kWcy816Soy2xadgK5NIo32ABOkNNTnPFhGN3MdJQfQnos6rs99DjKgLDm2bD4W1
         ABJMHvSNTESJhhJ6nuOI91PLf3Fsr7fJvdfopSQZYeXY/1alr4D93iGo6i6olk0CMfe/
         9q9QZPoXaWhk38YEYlDeg5rSdxvCKLOdqcPt4dmmbasAi94VFAmqGQsJtYL7WEQ/oi2L
         D/pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        fh=kfdZovFAfu61hUda11ShL729820YhhQram1MJ5NdZMk=;
        b=bWBnuL8W2tve4/ROl+QtjvOAtOwzfrVZByemMlWWkuxyhCkAq/Yu4leKFO2KhPJjZh
         OhzRplJbgs2YyjabHpFwzqpCuUVLAGdm8nzD11k3vtlhkFxsxPsq6VPVR44ze4/AjnOC
         oKMkjoFOkchtqz4NIYFjoHliDyl75b/m6aFt8Fwd0zaWahTIArA29CacBfPSBJuoEhD+
         xDWiJTnZg2GoHhajgzA3ExReGUojdo75KBJ14Uf+AmadPcBxvqGFBKI0eNh3+J+LuSUJ
         OG6jCjHblPtvyu9XvNwL50GPaxN7ow4acNP1XsETRjZYVvDsGJhlAp2cU0iZUZgE5u7V
         ZInA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423368; x=1797028168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=Gki2kuC1zBHvbYNO0fNT3rXMJU6C5FFRQE9rq4KxaXt78WVysvFmn1GXBm1GjoJP+w
         DvS93iefCDewzffPZy8igkN8WUKf3/3qJ0GWEv9+wVbekVQaoUYLIeWd/UTdt2hTSIA7
         hUaq8maR/NPduri9mw+dCsvPXzZSocGZxbdBmSONV8BqOLKnt27gupDT5cCzlfcs733F
         abGwsxasOkKlRos6KOjHSIGy/RotZf9SIO4L0aBlEYE7/ngu+31/3JCYesE/qtvEB2aV
         +uKfAC8piMa+9rtUJGf8zmlX1CCkgx5SA+kZkmVJCXbHZR5oTP6t1AAtGJ/Z5NmLjXU9
         Rg2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423368; x=1797028168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=J7/efnlYwEeyPfBN7ZSbm6Mg2F+fGWdSa7+i0JlrynJMLiFtfcmpYrM+TUc9BETmgo
         wy+Ro6fb5l1OZ6vV4q5owzYeOFeYs52mpgdkoXkxQcYzQRlwLzcwhQBK4OMsKVwlvI1n
         gwv6jFC6FgUCqjFJs47DsgMoCwnecT79xKPg4Aqrfmj3rq6cOqJ5xbpZnQDaiajw3nDP
         yT6kOlQN+NMxLsHkE2r3NvyFITDeyYbzlAzQyrnAzWWEVUil1ZM4/zUNBsrQgTvo38Vk
         AJ/SqXfHvPW77Eo6cFCA+ZCwJPGfAccrobQDsLUJZ/DHcD4NCNCXQndWlnkibrSLTU5P
         YR4A==
X-Forwarded-Encrypted: i=1; AL+hErFW4/XFE7WyI2x67s9bSnbGrQRYG8sGC3pOekbB6PbKA6oAIf1X1ilLLpcc/4Vgji331jn+ZxRVARPEU7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+S9JhxBcNnB4H+XmuKwBsKaf9EAKb+jP31ZJ+4St8KXP9NDmMK
	S3LMovpLuxKDY59QFx0RInRKCe3biong/6VbNl6y/5Bm5VsHiNI9ai5U4STjTvAhdYBDXFz8HNK
	H6HBwgV+pi32K3Tq7loS8wd0pVlznaUM=
X-Gm-Gg: AZFdTZdBmO6CImR0kM5Bj4Cen9UfDsDPVs93OToSv0SfF41mx6U7h9PIOrk3ppmHOCM
	9Wb62CuR5iQkKkq6L55DBviGSSrXbasNUb7aEiakY1N3GKnECU49oJncv0NtPVOeU50u5a563hy
	H/w63nCW3U+E1rw9Lil2GNJ1JuL6yo50oymfdhTMcSxAiicskd7wLtQMvyju3q46gI6l2WWPs8i
	ja6JDKNOfCI+UQeTdkAVCoCecKJ9cu/L/ykXzFKZ1Osfykc0TVqP2bFD5kLgDVTgdhDl2QjS3Sm
	/yHCTMKSHq76iNEYTd4+8p91LUSpdYIWUonc9+8S0rbZJL82uZGjBq+wLBjJjPpjcMWPFM3oHSv
	7aLYNvaOgZ5FF/pP1ukH4+q6EGsZI4AnzBtiE/oW0Wm7IZi6khGg=
X-Received: by 2002:a17:906:ba97:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c5262207725mr239937666b.18.1796423367575; Fri, 04 Dec 2026
 14:29:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local> <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local> <axMh5IiENa75aWem@google.com>
In-Reply-To: <axMh5IiENa75aWem@google.com>
From: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Date: Fri, 4 Dec 2026 14:29:14 -0800
X-Gm-Features: Aa3M54o-9BvIwezHjnz6ODQhH6x2OcEXf0RuhVsZth60K3j8EWtQz-MNQg0iW50
Message-ID: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Andy, Dmitry,

Thanks for the guidance. I applied Dmitry's series and tested the
plain removal reorder in mfd_remove_devices_fn() (without the v1
shared_fwnode workaround) on top of it on my Intel LPSS /
i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
cycles, plus the platform-device-swnode, property-entry and
software-node-links KUnit tests. Everything passes cleanly, with no
sysfs duplicate-filename warnings and no -EBUSY on rebind.

Dmitry, feel free to add to your series:

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Moving device_remove_software_node() after platform_device_unregister()
strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
primary node is left with a dangling fn->secondary, leading to a
use-after-free on rebind. So the two must not be applied out of order.

How would you prefer to handle it? Dmitry, would you like to carry it
as 4/4 in your v2? Otherwise I can send it separately with the hard
dependency stated in the commit message. Lee, do you have a preference
from the MFD side?

Best regards,
Cesar
