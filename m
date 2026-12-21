Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848911;
	b=SE4ucxAbB8wRNZ4NrEItqL8tJ3g1jIlbr4aVhtmwQdPcPOr+YsR5Anw6IeFheUJlvicy
	 C9oXhW31TMbvwbGoeatWgA+ao9trHe4f0IUtpY9xMewQ12/AKhlrZdrqx+bnAgVILtgA3
	 hafcHIaBRx+azdspZ3w+N4LacMmLi3C/qo80iTc9SRd221kvxTy2lg25/HCGJe6LIdALP
	 U+UQH/C4Vne6r2DIJ/FVeMjscnsv3q5bltQ8igV4TQEALOahkKcfCCxcgTDLb5nJ/Proo
	 kd0YF1rmLsxtnnSWUseSvG29nx235K7fKy13yA8xDat8hxlzC/3W0bQbfpf6C7OgVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1CITGZJO655Xcn4mAEJVP3ryJwYkRfygjAwuXZTq33I=;
	b=cazMFvU/SKiVjvXXXV0BMNJUfL9mnGeDbwh1ab4JCYsB7ETuY9oTl43C9FpfvxIi7NNN
	 X5V2iKCAVOKdPXvglFJ6UjOj7bCb2lXDkqJFo1HItPmbcDXJ96mv1oDND6D9SaftSy66/
	 7jV0DQX6+yqeY1QLhaQCM5ETp3qbMzgAhTxwy50rq19nCQlq7bnFgvaht40sZcQYgdmph
	 zCo+SjC6777DPhoXPqKuzdikEwaa/3aH6gpqW45O3OcG3RP6er1TjyNZJMp4hOaYM2JPz
	 /NkyeHxX7Rjh2RuZyGzxAATfF2HDWoEXI2eMRTXtfOHDaHZEyV3uNipgWgUPS6kFG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U62PboZs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A60606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U62PboZs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso552758f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797848909; x=1798453709; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CITGZJO655Xcn4mAEJVP3ryJwYkRfygjAwuXZTq33I=;
        b=U62PboZszOTLMY+R9vZh7uSKJ8ASzIOmf0/x9FgepA+HVgrOqgSu00fvNuaJC2avth
         BI0U0UVEqwFZaNCg7qStC2gWR6SOp5XdK+LPRkwfUXCdxAD7UExmawhiAj25AjtpHz5I
         gNfirQF/RuFMusFkrowLtZPdvwUESuSzf9ipIf+maT8u5H97NhZ1lzjoXI/EWrure4PL
         y+W6r5xWtMIkbESfm9KUTFCDLoiUHgezgfc1Bk1A4lPzscajq7VgryJ7fq5bri2obTIr
         8r//5/tNIguTTFBg8/JnCFq4NikdrCU1EdWC/2r2cINwsDg11Pbkra+FRfUyW9Q5nyt8
         umKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848909; x=1798453709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CITGZJO655Xcn4mAEJVP3ryJwYkRfygjAwuXZTq33I=;
        b=OroJiHpt6V2HqTWxqU3/eKtxLo0cI+h3osByh+icJ46QHaT0sQhksyv5gODPhgdEH1
         bChSSTXC6dHOmvvzs1UGVXKQAHGITIwyvWXofUPAbtFSFcoWvcrIXimaneilDgr929Jh
         v1gAXQvkOHKGt3R0MyYgIg5S+tg/02CKaf+4sjQYdCMrqXjuj4bNfGynrMexjc6toDKl
         qj6UGZeIwWG59gEitNN6Bxt67MH2V9Hrf6cjcDUEaLeKVjF6wCpfDENreMH3+fqmZ1pq
         1y/zDfGUnrcr7w/9NLZYpVT1uy01BR3tvW/urFtSrWN2xmWxMtqCCkWhmyoKsXDNc5LV
         uOLQ==
X-Gm-Message-State: AB4q+uH46LKwZ37DkyKd8LXAsAPWth7JO/WPG7R+U7YwsTlKqN1q/iWu
	fMyva3CFHzMJe/YIm1rdjkfDBX+uuwJda8HHaOncDMMw/ho4YePg3eq5btxq7Cgzjp4=
X-Gm-Gg: AZFdTZe/u7a57qpu0D4cNeIy964jLo2eLoNW1CvHJgywr5L/esTRlPE2JkzL54WGUzO
	HPmH3ePfQyYKM3byq3Z4fkLfY5H1H2v0SYwyzJvOKrUdKyQMY2X/Oabma2F7Ra9ehe2kNAoozYt
	zjnMDmzX5uW9DQFW+RlMhZ3kTwM1LOE2zDlWngJVG5Sho+3yd9yKyAiPgS9WsqTg2IhqgPavN4O
	6TgIQPrcNQd7ZhxDB6Xu1veXH1rGEZld2if5ltwsx84m2qe7MsqI1iRO8yvOanggnEuaaLHvBz/
	JuItVrl2uBjKsX/RxWUdIR7NiYKIrj2ETGynRJSYusd9vykhPQBzh8kAnslikGEz/ZDcq0Yven/
	GYnPtIwJ55ZvBstogEPaYXLzO9k5p66+vvhdqRE4jakvE4XQk2uADyQEhiqdI8RzyxlvPmfwBza
	8wRNT9Ph0fHER2+2D0j4ZPcF2fgkeSc84rfdd8JG0NFH6fJMUZWG6sCH169pNyI3lCMLDxR0UYE
	rq9oWbR6E1byQpH6V9xwRlavYyPI3B+wTGONrA3/Qga03Yn8iWsXXPl1nnfaL8Us0CK45/xUsgH
	TXESVEd+3YVvuj2O8ZudjWOU2Gxzd0Nr36d8pESLRM0vNDFaeCrFYIN0Ow==
X-Received: by 2002:a05:6000:2c0e:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4eee4b00a98mr11816631f8f.55.1797848909375;
        Mon, 21 Dec 2026 02:28:29 -0800 (PST)
Received: from localhost ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm3275219f8f.31.2026.12.21.02.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:28:28 -0800 (PST)
Date: Mon, 21 Dec 2026 11:28:28 +0100
From: Marco Crivellari <marco.crivellari@suse.com>
To: Tejun Heo <tj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH v2 1/3] workqueue: Add WQ_PREFER_PERCPU and
 system_prefer_percpu_wq
Message-ID: <ayj7wgY63RTi2XcE@linux.fritz.box>
References: <20261210170725.895691-1-marco.crivellari@suse.com>
 <20261210170725.895691-2-marco.crivellari@suse.com>
 <71713653dd3ea24699026fd24a866c14@kernel.org>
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
In-Reply-To: <71713653dd3ea24699026fd24a866c14@kernel.org>

Hello Tejun,

On Sat, Dec 19, 2026 at 05:56:25AM -1000, Tejun Heo wrote:
> Hello, Marco.
> 
> On Thu, Dec 10, 2026 at 06:07:23PM +0100, Marco Crivellari wrote:
> > +	/* WQ_PREFER_PERCPU is meaningless on an unbound workqueue */
> > +	if (flags & WQ_UNBOUND)
> > +		flags &= ~WQ_PREFER_PERCPU;
> 
> Maybe reject WQ_UNBOUND | WQ_PREFER_PERCPU instead? Also, can you fold this
> patch into the next one?

Yes, it's fine for me. But I have another point to raise: what about
(WQ_PREFER_PERCPU | WQ_POWER_EFFICIENT) with workqueue.power_efficient=1?

I was thinking about clearing the power efficient flag along with
WQ_PERCPU when power_efficient=1, so eg:

  flags = (flags & ~(WQ_PERCPU | WQ_PREFER_PERCPU)) | WQ_UNBOUND;

What do you think?

I will squash this into P2.

Thanks for your review!

Marco

