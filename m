Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830486;
	b=PLuyVlgnGQvD21DlL7iDPIAQN39IHbndOaxgMTOECDhlXfws0O93VTnSaCML0k52F8Cs
	 WGdsWYK37tSHHrhTSdrKLff+QN9LNFQW5k7QgYyYQrWMgqraCP5QDgpDvP9IBKAnn2FEx
	 bDFH/NrclOShyjmXMIxbSsfJPDJbKSsk0geUV2k/VOm7HlqUfx7/U1deqCMA+8ZjkSNjN
	 NRN1tXsk1Y1Qlf/YD02AE1t4/iaY4DCtV+xScPdgqjcFy4BjLXJLYvkmDuJJw8X5Jb8G1
	 cCXnWRKg0u/QvyVNc+LFnPnOaAdfZ7f5/pFFvM0i9OmXQi8rdI9GvcTd3rx7dmCYAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kScOK83Hy2cP8WlyBb5XfWV13h2F2AeMFGqi7+vZouo=;
	b=Xo8vE8sDg7PgmaJ5FpWPG5OFViFoBFME4350+0oK3eX93vNeJNwXRYjI2eWB4gshw24a
	 80w/Am6cxUGOESxVDtzyAb+6Uvk0g0CzA8b3qzc9yqePodCeRUkA4yvtl4kH5LSK3NNMN
	 KVGA8hHy5oWaw/onuMENU3SIN3IRcM/IILw/heBAF617QIFxwKC3bS6X82SjSe4GAERtB
	 SWp8Pz2wq9E2wi68mw1IoTwoxr0DxA9SPF8FFUj8Vr7rnfzIvv9wmODxm9+FkMilATpxo
	 bsEcdW4qy95SEA2hjs8ucMGnSXZL8H/y9qvSsPfRo196ZxheAO6UEiRYif/RgchOOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXi1+Z34;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D8F606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXi1+Z34
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso81810265e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830484; x=1799435284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kScOK83Hy2cP8WlyBb5XfWV13h2F2AeMFGqi7+vZouo=;
        b=NXi1+Z34nf34E4LN/NPeRD6Mt7WFl6rBQsQezwP8euCCB8fc87tcS1HR/8wWFEAMHX
         YOGqh/4lwdQIC96yIk3Fv/wC0F3SLnLzZRJmSyy5/ojeEyqq0VLWwKYixbUFafFKgtpY
         V0qekHfy0BAqPifWrPzmU9X03XXxXQRJlpBI+fn2cVib/Y+kX+CXRH9vJ3VLnIOnoXk9
         bcjAYe6lccMOR+coIt5iudaDrlAKI9IogcGLaia0LxyGmZg11YhG5NOhOeuWTPLnTtwS
         J2KMLMex66DLHQIMY3zu/ZGlHJv0B11ZB/C6ZrzNlpXbfCxKIynq7iippmJPdQEGWcMo
         Vvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830484; x=1799435284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kScOK83Hy2cP8WlyBb5XfWV13h2F2AeMFGqi7+vZouo=;
        b=W5znrYIGwFSqEDzFeQnEcc/gA8XryvU+ky95IbvHwzLDGX6/tB6ANllVJv7D6TS8I0
         OwuCI+RUsEHsD4KqFI9GTftIdkCgQUkKUJKQ4y8u1odc5H7TNPi9SI88DNFpZRJHimQT
         8LqRgyzXwKOAxY64uAxu8GTLSZHfoQ8fEWaAOp58dToWg68bne4V9e5+bKkRaPpv4abi
         Mdj19yEDUCmeEIFdnsosQLjBkLGf0wzD6ZGLV9gMJUHWlbAUZWoNl/EffsyT7tWUU8Jc
         /P8Qq94s/Hn9sgmo/orK3zqmicVvjVcFqJnBnEi2JB6pWTXYnyLJfkH8K0LtFgZWV/6h
         fVJQ==
X-Forwarded-Encrypted: i=1; AL+hErFqDFLpmRrc5KqLG8A/rVCNjYTpOANK7CFbNTOmOo1FlAyLQDqZxZbxh8Qh22mZ2Fc6GcG+NoQLDRXO6ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZteIsXg0znYalAHMAcKfOjeCtPjzB7ljKOPqyFFns2ASZT/lv
	U7b1fQQex75J5iiSFXefhL0QFDQ6wSLvLa58kyG4mmwMOpytITfTVXBP
X-Gm-Gg: AZFdTZf1tekvjs7aKMC6dRossCyCof2yIfyxsObxFO1hAqDOmWzLUab/A3oRv56PRKR
	wrl1eCLhBNvQJKnwV2ocymJdhOrAARBA2ORk0Zk0XMrLjSTcHNU5NpPhgqTL7ZTK6ZC7YD6iVEM
	rsYGyqC1Yg7KW2Yw6BIIzU8fVtsiozoyCDfUblMRTqZtCFo3jKr3TssI687qT5Ow6yIK3Hce5Bj
	F9kRdxRSOhVUc4SwJCorDYxmBp84xnEH/kE7JB8E7X10YZrUNmkliap8hNfDU7iz/Hxjw+oazD2
	645uQZoyUbahG6B4UCFNrAjayIs71PYOj/bRQTiE/horI8CqaWfqLiHCO2w9QbgvruZBjB4xy6v
	BtAPnBy0WqVak5G6dx6CdCYQBs3jGdnq0v9bHAQdNoXMc3VkkkCLv0gloG2ywbS3kREXM732Fe+
	wINAIjPa/vZDEek844ZzTP6NZPHdOv3mOk9pb2B5MVe8vOgzRku7Azkaqg7Ysh2M0IurjgLLBLe
	jeGDtGCFxGYS3DbfEIpkfQlJ9NYYjce9fSuCYOV+TOTFIPtpLjc3fISvS3PkumcWpU6hri+u1vI
	WV5EKrDC4NTLA+6Rth6gVXGKS0eGFbakkwbBcP4sNh46gfrmYCBFI0eiPogWnQq28K1Gcwk8YZt
	tgW+gsJWHjQ==
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr374009795e9.7.1798830483993;
        Fri, 01 Jan 2027 11:08:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm43116509f8f.4.2027.01.01.11.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:08:03 -0800 (PST)
Date: Fri, 1 Jan 2027 19:08:02 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Andrew Morton
 <akpm@linux-foundation.org>, Chuck Lever <chuck.lever@oracle.com>, Daniel
 Thompson <danielt@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jason Wessel <jason.wessel@windriver.com>,
 Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, linux-kernel@vger.kernel.org, Mark
 Rutland <mark.rutland@arm.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>, Puranjay Mohan
 <puranjay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, Yury Norov
 <ynorov@nvidia.com>
Subject: Re: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20270101190802.1154ad76@pumpkin>
In-Reply-To: <20261231092656.1c359e54@gandalf.local.home>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
	<azY3vdarOoutNWl-@ashevche-desk.local>
	<20261231130355.7fd497ba@pumpkin>
	<20261231081438.4df26d55@fedora>
	<20261231140511.62f38d80@pumpkin>
	<20261231092656.1c359e54@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 09:26:56 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Thu, 31 Dec 2026 14:05:11 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > > trace_printk.h is no longer in kernel.h
> > > 
> > >   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=4b9cae768eff5f92c9383738e8bff21fd3cc3eb6
> > > 
> > > -- Steve    
> > 
> > Looks like I'd missed that actually getting applied.
> > I'd remembered a different (larger) set being proposed.  
> 
> That commit was also in linux-next since November 26th, as I wanted to make
> sure it didn't cause any issues. Some bots did catch a few missed places
> that needed updating.
> 
> -- Steve

My patches 5 and 7 which change includes from ftrace.h to trace_printk.h
are probably still relevant.

David
