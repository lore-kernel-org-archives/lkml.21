Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413816;
	b=vbiV0l0q6sPZ7YKXXCj+kwDVc5UG2uNTP789wiTMnzR/rCDxyOEDRE5ItY2C7TxrvHha
	 Or+vBmCyyY53ucfB2WnfsV8kKT6TdG6w22ehXAPggxI21rrgEpeB7mwX2e/it0y6e1Oq/
	 9l7iPY056SA6EcSzcRQoOSQyaG4Y+qaVghr9sfSPDZ6Mja14wMwsftA4KCsfNayCFWOqj
	 gucKRDHszL6cla/tdA+LcH2JDVeJUw+s2Whl6yRwI3dfnMPHYgkuRBuoCsvHGjfZXLrZs
	 DHPoDqvmRvchZxkk60V5mNjwVQEzmyiOELViy+WGu+spo1oHPJI3Egj3gGAxE4trzyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
	b=kO2ZEbcAXeQel28G4cdaftw8isFlUGYO5VBPnSMdeZ0sM6JU4R2kV0OUCEPnBDPmH/n9
	 BhMgoS4r+nt4RQJc75AEC3czvIJBouPmTSBsuGR5leZ3p7e0zHdDfFLs0gmTWy+LuHBw7
	 loWVpL9dABC+lMI6qo1KyYkaRWQ97h5DJh+SusKRXg/r8hvnsreLDW0SzF/QHjnY7ESJn
	 h4qjhcvVAcv4AUWNPdSicYV8m3YjMfMIRYXyLTK+cBf63HmnYKLibrNrkzJCSLFb6Edxh
	 zxplmAgJFqisXmrwFbZKVoVozpoo5A69hBEiuTx+4M492LP5+qnXcJrh9DQWlwLXs7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4301606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4301606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1316490f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797413814; x=1798018614; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=TawYTUalibnP9uOkoMSZlM8Od9LZ/LbFUcxJBOk6e8uKttxJXwfglp5KHe6UvDTfrK
         Uzei01X4cb+XAy1ZZtzhHlE1GR5+wFbebca86yq/M4Dv1bPTmRce1tIrxE5nDbDLptG+
         tVVeQbOZ8hyJ5eg/AcrPmQUVQBIqn5tFC9xPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413814; x=1798018614;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=c410YP0MOCv9hLth12HgWIhBFeULdFoj12NIJ3J/Q/wnDlPQ1gfxEatVeOOEs3tL7K
         VcR7kE0nB7XOSzu8BeR/RTKcDoPvJ0y2AbKPR31rYvBIsC5HBmpMGpnmkky7+am7EHbj
         A6xI3vAmbTnOExsSimHNsudWtwdntxxzQG5ucYSFDvPqrfAOiMuziJR4A0CZCGB8oOzU
         8riHAd6WXyjtHuYNSaj8364PXjxfPAodRcavI4V8xPMs1DQW6TCsWPfOeMsUmqHeDroa
         FUYn1JTeteohROXZPvt88LOU2mDOuJOz7FXd/RDnJyX+REE/E7zygWCmKMdrdMX6yTNm
         uyLg==
X-Forwarded-Encrypted: i=1; AL+hErHyLwv4FEaiA7365UadpwMi6q6Lj3dFhMQtPduamlxmguGSKB3UIB739s7DpXEsVr9Z8JR42DOBzTRWjRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrbFbxzjBm9rSrDEax9fpE2qibbZcePxLAq6isc7wTN6udXn+3
	+j/NWY+Yltg22up5aLO1bR8GmlJHXvY2hDzVSoXgb0YIggXbv1eRQaW9WgmTrH2sxt4=
X-Gm-Gg: AZFdTZdJcXAwuJbEzWu8yyxV3YtoAKfOvWED100SXL/VZaI5T2QXkSVOpEf5U9l9l8c
	RBPRSlHvuGaeik9w9M3Z8fvPEgz7Xzo+H2QofnE4HnARaC34IdBjgJ58a24BRiGHqLYFdsBvUsq
	oz1e/7OH5b3pjhVSwtr1FwSKsYq3ZnbmZKmughGFdMvdO6y4RrvEoPyJ8qtRRLlHN8rXcHDEqJj
	7QPpWWUAEbZV1qbz2BFSfP/5Z6fGr2ZnyPR0uZi9fvMAOtJi9mWmlcSuL0KA5ahDjcijuTmw6mM
	Ny2px+PcVnEIaF/jX9uRIM8S0JwADAhPDurZPI7YfvlueejRTWqDOqqNGG92SmgjVHIYIEd+vHH
	YmUfPVvMU5yqHWoyhINdHZWuBxKhTKGP7RlbOvx9l+irYmuTv/yw7TiflbuxMHMbsGZ16hZpBum
	7rs9SYVdNqLroKtZY2qbJYubc2MLbYLH04RkXa2IrAEDgR0u/hSnhJcN/4Ivg1dZV+Mdb7pyghy
	Pon1oCaU/VKSx/0CAbFAyxmUDWmAe/Vg90LXtm3ktyzLg8Pi48vZAZrGvyYLYInGsS9ApzUKDbF
	AkEGvLVlEIAuDu1EuZgMBYnAILquu6oPg2aSaEbvJD5Ee7OrZQ1MYfaNFj5W/U/pmL8KAVs84Qr
	jcEpwaHoJWgWjF71dIcChyGTx7ur2UdcboP9piixpqMJcI2sek+/gLd+SB1F0ZxKisRgd1hffNd
	LMPu6ETlhVRrSHf5fxXVYKSU+DunGwqV8LIORH9es3WAfDP08SfNTexBoqjFaiBuwr54fYf++QM
	NQxpUAK6ibSl5rZrtMGf9pPBAbPobpJRrOvwaMGzJOu
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2798388f8f.40.1797413814214;
        Wed, 16 Dec 2026 01:36:54 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm4289568f8f.13.2026.12.16.01.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:36:53 -0800 (PST)
Date: Wed, 16 Dec 2026 09:36:52 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local> <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
Message-ID: <ayJbtNe3XTUDfMOz@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>So, everything that depends on it from user space will be broken.

Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
one console per target") and not from this series. Or are you referring to
something else?

The commit message for that series already says that console=netcon0 no
longer refers to netconsole and shows the new /proc/consoles output.

Or did I miss your point?

Thanks!

Chris
