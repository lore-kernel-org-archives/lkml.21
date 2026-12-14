Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287088;
	b=yljTZ+oJJTb6QlrZzZQUoETE8kw7QQVdlyp520JhXwZ/naPXBcwjkhXSU82co0v3l9r9
	 PnhUKajOw3V35vWgmcRnw4PSSUUWiSlAorRFdTsxGdn7s/CBeqDVCGvq12FjlIw0SrDq8
	 1AJddO/2ka/hCkAhICVwqOiY4k6WrxtoJeKjwclwlGArrYxomZpFjaVj9wZ/Q+1mG1SAA
	 u/5rrZJ9tbbzrdXrg+8u2CO/6Nx9px8jKC/jbJgR+IG1E2rcTawhRTMQ5Shx6t/vRR2pQ
	 Jvpnse3+bYgUNGA9JYm9WW+AIk7MeTeW5wUzOuk09yGuFKOoFmvGGPu1QVXc5cwp4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
	b=DMm1ALRNoxfSgUp6EImTG+B21CUKYRrioMegkW2i3HxSiKAP1uXui74PuUwZvKHfaJkl
	 okbJq81ebyGuYJ+damWLZTSuKTc/mmY0f9LfFFL3uO1cteQlMX2IZe6tRWMs4NNg/97NT
	 LY4uQWiG5ZW+few1UUY+BRRab0PM5gQNYSLhQsQddGP9r9+g6Rr5v0upjoKkMNJmZ4F3b
	 mTJVVJOQQeV6/oNFK6/rEDCycoovvAk6CT0bCqwbj9Ll3/JzRcc7E0GSc+zTpcJAs5UJP
	 ZDVw9lB5rtv4yMRPR2uI5mLC8nJ14q9ZnZIXUHfLbiDJgX/lfpLHBVCw/hzEJ7RsS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGr6pIAo;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B2606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGr6pIAo
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so72498c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287087; x=1797891887; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=pGr6pIAoxdsqdHDIpyDTOgp8PyL44kruEs8ybXGB3E3inufbFKPa56v5xaI3eo/zCB
         wlGd+kt2dWAIMSxBaZrZ4wElNdVSp7GrEuoLJebLRCoqKaCCA8jQBM/t3FAQIdOEKK9q
         RFLr0/vzUL1tbNboycfNB2qCcpOJB6zq1LesFs5OlZ9ieSHwgWSH0eMtNaqZMQOHYWE1
         ZF2gKkiQ047RS2005VQaxRqNsAfZJn3BncJEZj4P4+8u0OiTs/34r+BsdKsGa2oDLR52
         UrMJ2YNXed+OxsuPQBjj3B+qKe3hNHg/Guj9Jke6QgphsBdVMYsBrGuHZmY8lEP72RJe
         BawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287087; x=1797891887;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=l+vIFE9W4L/GpHiqekCOrxEq8A+mf+dPOA2uM0VdcDOwTqgnc2ARrZXXkjKLHrycDn
         QlbkYNyE1MMxN6/NEYhw1hmG3TwT+UFaFe/RQimruAarDoFHn47AQDGpFQUuo6MWuMbc
         t3rSil8WJdi2CSkOwjJKediAZQtLdho+lCtGisCvp/1/p1bZcMtgJak/r6vsVGopszMs
         0S0APiHInWBpDdu8i856ySZiN36HbnMhy6wv2py8z4D/uh2JQabNIthrNnUO1P7R8c0C
         flrYzd9BpBmxmJC2GuOFu52/vfokZ9irWKhX/5hlxD0IkN5I2h3pgIHucpwkc3TiExKa
         fQUQ==
X-Forwarded-Encrypted: i=1; AL+hErG41Qud0HAO4ThpFkAVnn3XXk0+6xObqBrfCEivVqelZsRMEQSKqm+J8a77sKArbnzGTyimlNCvQtVikyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g+R5PAFx9JhqKCSM2yx8AiTQVxvzAcPYoh0Yz4dfl1LEv3eOR
	m5n00Njg/d98vQ7Bfsy5MKeM0uiwNCLHrkJDD+MZWQwi89I385zDqSPg1a9D4rDURbr8glElHtT
	+6w==
X-Received: from dlar27.prod.google.com ([2002:a05:701b:21db:b0:1b5:f910:ce1a])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc91:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b783bf4fa2mr38330c88.15.1797287087181; Mon, 14
 Dec 2026 14:24:47 -0800 (PST)
Date: Mon, 14 Dec 2026 22:24:43 +0000
In-Reply-To: <2026121427-angelic-release-e0f8@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026121427-angelic-release-e0f8@gregkh>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222443.2469120-1-elkin@google.com>
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-14, Greg Kroah-Hartman wrote:
> With the changes here, you have to find, and then test, this on real
> hardware before we can take it.
>
> thanks,
>
> greg k-h

Understood. I don't have access to real HVC hardware to test this on, so
please drop this patch.

Thanks,
Elkin
