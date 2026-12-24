Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149414;
	b=OHyBu/yri2fwJ+RuQ9aRtTLj+IwYlpH0ru7Rl1xJlA0+guPoryZNII1sctTINW5YIN8J
	 WdyWApuoLVnbNEf0EzB9/5j/OG/KLlIwzaACIrfjHxMBMq8x1O6FQAvdlLGkz4iAsBaEv
	 aDLfwBEX3iFQUU4KKPB28cvoiMFVWnEmuLtsQurdWjQAktmLjI/hK1vyMfmNRdALVi91E
	 GvZ1mcg0QQi1NFxaev7JX5JOEVm27MpA+vLkl3GWJvWSfPVsaMYVH8EdSyFpqplEjdQf7
	 HTh58qvu84Jj5eKqnsQhMlvExBtmtpHyJafgK7xrBOxp74Nv+27IouANfP0Unx1MKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
	b=auY1QrHHpVrNYgQewHUuLkVoVxsoHvutZJG0k3jo+EqjmsTGV90T/P1g4INvAzDURG6G
	 cqApGbUy1h2jk1RmvryFlNLXM6Jk0SegFqVTRkYoVo9zpzU0xJUCOuKGfi+k3NZXP/PCj
	 SQpdyqz6vmDQHb1Yi1AfeIPM6a7l+Ln2cgj20+K5u58OLF4cTN5SKf7CjxP5Qn04Pw0ST
	 YZgokjqREWePnaadXVz0w3j8gUBljcPtFWfw1Vp588DyuWiz99EkVhqh9xQ+9FW6IQrW+
	 mNi1dZKkBoq7fFH6rJcX8haHRF44RU3XxXeDbu/rQie8jYVHKua2FduiOFzP/Szccsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RoFy8UNC;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0029B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0029B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RoFy8UNC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so4898574a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798149412; x=1798754212; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
        b=RoFy8UNC1Bt3+I2p7WtsWmWsu6ruL9qg5mIGCM8mJtqVDpJprH9YgEqO0iuzYiqhF4
         xoCfEGV92imj5UiPBwhx3NJZU4xL6T0luGKNMYRfTqL0HLpZgANEekv93AC4WTXtWsPZ
         8bAMgGr8pjdv72gJs09J5iystetrptCLhyFrs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149412; x=1798754212;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
        b=BhoMp9EPbpTGlQZOSEovQaikmQ7tn2caWI1PElS0HTT6G9rsdVKdmA3TXjzDAL8JpG
         uQEURUEbD8sSnCCqkgj3GdcWJ4BGyJSbrmzmbzeWMW25HlgUZ2q25xrci972EeUobasZ
         hd5vToO8H4ozm9W9E90FcTD34yKRtLRX4YhKt7Ydyki1Wf+xgS+Hd1G7OhnXvn0VNikE
         C1mMsOpJZNFA6k7oCqmyFda72oOBDkH6CwXv5jcBMCIMsmMu8ykShiCzFO4Uu4Fh3ULF
         YS3D20iWbJMkAsoAH1XTWuknmDutWUpKSrkw78PkEClWgwZeYWxv5YOEUOTbisHlTdjL
         GOHA==
X-Forwarded-Encrypted: i=1; AL+hErHZmJSm5LeqLBM1fFGmdEb8m2AEh4V7/1OX5AbmLZz47gIM8d5XcMcXN2yCFoQ+KGehXJMcBJJVl4tpfIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDOvUm8icwQ5pQBXvUs6WLJCR9H39jqJqaWFyQCtrQIDZpM+fR
	XjPiljajY/Tv3q+EOBa5O8JGgp+1PbQ6v9HfsynhhdFPDTUJuIvTAmpq7SvjsTd+Mq2kxoCZrlu
	iVVNIgXOUuQ==
X-Gm-Gg: AZFdTZe+yHRq9ukDGbDwcYBIOdC+e13d9lJF7GXDPTgqYhyatZNyf41vEwRpCEYAOZk
	GlzXh9CEfCI3ZYLOODSVtG6HGYKSV5k35jTa/8m3JZqI0B0Ewnpk7pImD2eNw6vtaVvHem1N80K
	vtmPGY+I8PH7VSrMpZugcrnWpqyTmpMI52HvyM1oDiu5qG14CEWKqzuylER+RldwlW8oWJBscy8
	SKbiEN4EJlTJ8Bjot613qrIeJj064HUmC+UIpiEle+E23laWfQoslsDei4syaKDuXmIhVK6Sgzh
	8NdUWyN+/iYc95oRs7RY1ohJfeU4jKCA7SZDyu40LnF6CicdOmy6i8JM7jtvT40cdVbFcE4rY64
	pXNAqdomjggBjC4sOU6KaazYw78AMuq651021ApQZ1QRmfRO/I0igrjExjK6IxD9itkNU27ReXN
	nu4yEHjVa+2ciC2tTMN2DkPywRobXkxozSbaTfjbzDaBo+Gcqtn+NGRe99jqsMNdzbGWCYKeJwv
	I8zCg50M0xO9fi2+G9BPbCo4jmJTi5wUws2Xis05UQIsy6hhfmgheX1x35YinOCX6MQVVUr5Rgg
	pr426gEycHHErebAftG/GwXxxas1XeCaoT5MbhFqjaUd9qlcQh0sTOql6+gZaCKD1+bJalSR3ap
	HpwOIsluKftvJxAxm9qZOtyat
X-Received: by 2002:a05:6402:5024:b0:6ca:a7cf:d44e with SMTP id 4fb4d7f45d1cf-6d2ffda417amr5576072a12.40.1798149412498;
        Thu, 24 Dec 2026 13:56:52 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm2865396a12.17.2026.12.24.13.56.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:56:51 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3553336a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:56:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE62CtfvDWmydsVWjxwr/8lz33V6SNVC+B/k1B9U3GCFG/QI2ptH+3lhe3O4wWuwQbGKWqL/gHoIGwako4=@vger.kernel.org
X-Received: by 2002:a05:6402:280e:b0:6d6:4093:6baf with SMTP id
 4fb4d7f45d1cf-6d6409372d4mr1749573a12.28.1798149411144; Thu, 24 Dec 2026
 13:56:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223210358.GA4064065@bhelgaas> <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
 <ay1laqjLLcimnjYA@debian>
In-Reply-To: <ay1laqjLLcimnjYA@debian>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 13:56:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>
X-Gm-Features: Aa3M54rRv6mRuYRKUleOM4K36SLI6o0VofcPuEDMItfRUKiT0sDykwrfgeozzGI
Message-ID: <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 11:22, Manivannan Sadhasivam <mani@kernel.org> wrote:
>
> The log in your revert has:
>
>     pcieport 0000:40:03.1: PME: Spurious native interrupt!
>
> I don't know the bus topology of your machine, so I'm going by your description
> of a device behind a suspended bridge.

So that's what I think is going on.

  40:03.1 PCI bridge: Advanced Micro Devices, Inc. [AMD]
Starship/Matisse GPP Bridge

The things behind that bridge seem to be just my GPU - an Arc Pro B50:

  49:00.0 PCI bridge: Intel Corporation Device e2ff (rev 01)
  4a:01.0 PCI bridge: Intel Corporation Device e2f0
  4a:02.0 PCI bridge: Intel Corporation Device e2f1
  4b:00.0 VGA compatible controller: Intel Corporation Battlemage G21
[Arc Pro B50]
  4c:00.0 Audio device: Intel Corporation Device e2f7

I do want to point out the "I *think*" part. The problem hasn't
happened since I rebooted with the revert, but it could have been a
one-off.

And I haven't been at the computer (although that AFK is exactly when
it did seem to cause problems due to it going into low-power mode).

Normally I'd do more testing and try to reproduce this and actually
make sure this was the cause. Not today.

So that revert was an informed guess. It seems to fix things. But
"seems" is important here.

               LInus
