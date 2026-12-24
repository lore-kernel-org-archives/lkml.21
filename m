Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132109;
	b=eHdtd5fjolhif+1FapF2h3Hmc3ipgOaVVo8oC7b0Bp9pOih+X04JI4XDJUsth6FAn4Xn
	 6pLc9bg67nGy3bVawRfau+O9amAwnzu5UvSkT/rQ5o+SOfREGwQfIqTxK7ej5y9U55578
	 Uz97iGOOF50lScSUICIVCJsH6uDwom9FPrtzQhtymTBLRdYoOxR4UeJW+Y0L4BfOWWZxE
	 NCUVlfBsN8hEazorTC1Q2JQOpOJmeuVamhKAmESpzquphhTGzFEjrKnJU9PhVQ/F60ORE
	 z4zr0OqMSM85idLI17FEMdF7ZTcIJdBd60/Ya664J9Rf+3FJGL+80wqzR/PlB4TG5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
	b=ByXbWdjVCOyslew7oNiWtAxrsjzR59Wk4Zsx/Xx5Lb1g5m8fyxCkxXgattXYDDhJN4y8
	 HTW0/PioCgae7uhn9s49OAWecsIlfRm0vS9ANaeZAw3mVC4fyhDFBMyasY75Q1FuAQ0pD
	 I+N98fPxk/lbZTVXZKnRI1O6LleZO3dv2ruROeShKVCfPbbV9MdmMOT3tAKuu0PZJWJyX
	 ijDC2d93mCCfsgErATW+WByRTJ/GbEuWxQCJw8JOAFY/y2sUhy4+vChCHWflImJKWwSuK
	 s/r3VzalMkBiFXcuhpZ485SiSkBml4ZovrbkerS4UoC6qK1yRry5bo9zQSCmk/b0y3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=drZi92ok;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D54606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=drZi92ok
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5678b92ac1so406837566b.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798132107; x=1798736907; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
        b=drZi92okCqrhB7wB1fSzJ2coqQ23mB1qyQcnKsXV2TmMQHGJUmiHZq6jB53dsnVNoL
         1vkxzibzu5GZxNf46Yh16kbQLxQvArVoj4BHVtyWICfAhv9XiaO/E3qxXd1SyfA4n6gR
         XpaC7W9AGxVE3sMgZJJYHFCXAjRGLBlhRrdls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132107; x=1798736907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
        b=N0A7cDUiK7vM5nA/Wukh44fOHdETQjV2nlEtc3p5uBxCtbPna36eosg9TD49yCZqcN
         vlKGwRK8GOd/bMDMP09GelqQ12aIJgp6EtMqTeIH8EJL5FKKnPoHFozdOLxlVB3Q88iP
         lbPvn6LVOF1e1WnaEPZa6nUBtiak7EHtx+nCNUi2Oo8FRwxYGpiIoyfSBe9VXDR0oj6/
         DtSVu2mArc7Ky0CxXvi+7fcmObmMK0Tur9+LkskpA70CX3YmNScjJlfZ9+L0dYCNhzTo
         Znrqal04dp6JaUA5G8s1wMH3p7xNEQCpBI9REoPdWXsiqMJSxkDun6BiZPT3GUL42cGT
         /Chw==
X-Forwarded-Encrypted: i=1; AL+hErHEqqY0jtXlhtSYJwmip9Py1GtHRErg8Lh7+HnR90H8nfWqfVI491gHrVXuZ4sQc8+sJvxQhxt8fgRG+zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz2i5cgWv1gD5B6QKd5SFYGViePstHieiJ0+KmPIsmxdyOBlJO
	TBNhXKU2fRiJE/eDAngbUAQCPNSIooD0mDIJovJXJDx9zqIReDao+ktx1vXsoAXXv2gez2yhqZ2
	7VaXelb8=
X-Gm-Gg: AZFdTZdPMaxWXzdSnq+5KfrVm6DZAWAO+bg0/bGYDczbx8bcgriq4VYSfwF/hnavl9h
	Jd8Ka4zhtP3gupezOhvXgO1CYBZ4ayqCRaIgNzppq5R6U62RliOJXH6s9jfERZGTXucTVpV4kDd
	dczd9OJjGxYTg2ySLwJxIgjvMG6GTfT7JtFmpmLBTDjte1DaSapTbIJsDu/rZdBHmSUp9R3+ljI
	BaUaJa2i/O3lTW2LL1jaMwhdwFgUWOdw3M2EwTSTM976TwPpGu9yszhyRGHWdtKHFzYrRPEmAL1
	GMDY4dh1zLu1ArUvl5XnI2vaCxKZcbyvAEYhUKX/PjZ5FF/3agJ8YKLSE82sqbmq309HDMq3dal
	olrsXZzdHtum9YpXsNG2jkBgByXxSRHTSOGKWV+LQvzfN9YHSLbzctBNB7pNbpCxxg0qDGMCnNP
	7YNRXIYdh8jLKHfD0kXHXVkA9Ud/3EzecXdNI3f9IrtaDar7wJErNvzav03jzJRfn2oJlCM2TWo
	HgoWI5k6YpEOdn+I2wQMkI75x+OhHU1I6FgXn+Sv9BcxaUz7kjLiQThLdYcCp0SZEXw77hK08Hk
	89pWUrB3LU43HvqONT36HYWYikxxuyJ7AqBGPjsr8mVl9p1F5qXnc5uSaCcoxRQTZA2zGZZ0cQx
	s88H8apNb1SlXOczqeMT296Q+xoy8GFKaYRzNki3IEghkrA==
X-Received: by 2002:a17:907:940b:b0:c55:854c:3742 with SMTP id a640c23a62f3a-c59ea812c9bmr579355766b.22.1798132106907;
        Thu, 24 Dec 2026 09:08:26 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a77407asm455999866b.87.2026.12.24.09.08.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 09:08:26 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so3303636a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:08:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE18QWTsygnz3EWrQwQZ3Yh6gohewBQRO19H2XiU/Qh2nixE0rd86XCBqpiOS7AB7URueVzBQhbKLTUPnE=@vger.kernel.org
X-Received: by 2002:a05:6402:1f8f:b0:6d3:7958:23b8 with SMTP id
 4fb4d7f45d1cf-6d379585189mr5167852a12.5.1798132105423; Thu, 24 Dec 2026
 09:08:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223210358.GA4064065@bhelgaas>
In-Reply-To: <20261223210358.GA4064065@bhelgaas>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 09:08:08 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
X-Gm-Features: Aa3M54p9KwVxSSzMUq0vgtIJvugidTpCk368bYqAO7U9Z5kBHOkYgApXfOtYx5c
Message-ID: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:04, Bjorn Helgaas <helgaas@kernel.org> wrote:
>
> Xianhu Tan (1):
>       PCI/PME: Reject invalid PMCSR when checking PME status

So I did an emergency revert of this commit, because it *seems* to be
the cause of problems on my workstation.

Normally I'd do a full bisect and verify and do more testing, but it's
the morning of Christmas Eve, and I really need this machine to work
and do some last small things before shutting things down, and that
means that I did this revert on a strong suspicion rather than any
truly solid proof.

The revert commit gives a bit more details, but the gist of it is this:

    What seems to happen is that the PME comes from a device behind a
    suspended bridge, so reading PMCSR returns all ones.  That used to look
    like PME_STATUS and PME_ENABLE both being set, so by pure luck
    pci_check_pme_status() returned true and the caller resumed the device,
    which then clears the PME.

    Now it returns false, nothing resumes the device, and it just keeps
    resending the PME.

apologies if I jumped the gun here. Not great timing.

               Linus
