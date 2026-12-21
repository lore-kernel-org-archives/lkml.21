Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866184;
	b=o6iwWx8EeX++HJ2Ye0SuYpOxSRYQxdKSAOBz5GyROCYHj8SrXf7rr9ULEygh31bQVzc8
	 4aC2SnUT0lZhSpXlxLyLade1GJHKYB2lRNoNBWM1zcRbC4YkM5ElBigQFaTJzpEGtxtBI
	 gtQzIOU4WZrU5o53scSNwc70ednR+9Bxu0DElgXTQvMj+jho2di5SggwFh/wMtWMumCLa
	 25aOhDg40M62Z8DmCbr7W2inrGUUsgV8KKShCY7Qyb72pUdS34/1e28ApWTxvan6ohLJA
	 Zj7aNDThc+BEjeaYtZV6D+P2cY4S5md5Xybsg8dNNsExd8WIfbl00SuR+XcysS6BUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
	b=ubwmtqRM2m7gjkWss82vOLf5lKD5XtpcvOZPhaebYhCx/v0Pv2szXiDIc9+lXzfPvmc8
	 9oQvDVZmDvcKyTYpJIL7f+ng30tyQFvBUuTmAkiYrobz3izA/+BU44G6y9Zo96f1wzhRs
	 3E7mtO9I6bQ3OrCN4we1B5RyoN4GVf+J8Hv/w/Y/gZbuBkvOG9+Estcg5tqtCTn154+o9
	 x0sm73VHnAfTLhrUGCZ2ds0+50dV3wD27D+NpDC4ACAR+nrWCAYesjAiyyA5QCA2mL2hr
	 bolvIVbgyMHZwuq2z4mO6oSRFDe17PbMCMxj5Ba3IC2HXLvjR6PpP+1LeQEdD852fPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=os3cdUXZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6914A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6914A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=os3cdUXZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so42944535e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866183; x=1798470983; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
        b=os3cdUXZiJjVPptjXAURA5+yNLDkcWdhyl6o5dPcblqyzOd0bBK3Dy5lafbq4wwJW1
         F83lQos7GNnXwIq8UMi9Zmwb1DMoM+bd4CWiGAzFqf93qRF+W8fKAV09NzcMUxAFmpek
         79k1/6IRGl4FRuDd2BXA4oE9k5tV99DURP+BM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866183; x=1798470983;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
        b=j0i7qK+0Z59QwF8ahST5dNen7vYgEVXnjdiDBOE9Qkh9HOOKTvuAGiRGtJvtZ+kJx2
         zMnzScdzRQaomcvwhp2Mjve9Wns6TdQviIzDQ9V3HjBGVnB2CBS12NoCuzTmq7xUrTzc
         ua/ypuJkTWvKR8Jbe2QSKBY1Rz2aZGRp84PZvcGkphXYLST87Gh6sMKjKJ6fbrAoe1Vc
         q/9TwSlASHhpABY3C/u9PtJAdoElNYXAL+/YxjDoKxwumvZZ5M0VU5Os9DZ381sRqIcO
         6PVNCWSbJ1bu6ct+kspSOGZPdQJb6ZiwVmxzGze687yreMlxoPawFwYae5u1CXTWjZZa
         3jYQ==
X-Gm-Message-State: AB4q+uH1Q7WIVjaxRdN6aKTDuVLFlEzGF8zzXDkRBg5ucbKWGxUMN4kT
	0BsJ5ktrFrIFD3rPowCBUVFqmDV+YIE0uULkUgk5vPT2SMekok3/ZWjU94xyQVbiEHo=
X-Gm-Gg: AZFdTZckV+w0Kps+B2jm74olcDGYVFn6uLJrIuqEsbNtXA4Z4cedfd+xUbpGpJ35FR0
	fasVs+zYMSdfrLz8Ilu5VY729tCFL3bkrzjETS9v5gSKLGV2r3C9YrzPBlcudOCIMPmsp05nRWQ
	uN2mvV7Vt4X3Lyyo+y8uFfb8DuXBIq6VdWcLYwGVO28HPQd4No+ZLFmumd33mC8RIDNS5duywlk
	zvx3J0GVWxrLVmIM1Ip18z2+z1KvQw1Fvq9k5KdqGNO4OjI2gqLRtOp3eh4rAqOLh/JFSTZwn+7
	+kWqkx36+meKDKQ2GeE6wYI2+dh2kQH2egg1jy09lCaJji5fSxBkvLh5S8d3gPukaEOS+72foZl
	OTeXdGdUEd4xsPCAmTyPsQya91yHNGj15c9G9L5VfVpUmgjz1uShbi1M3EakZVIV79UGWGnpSv+
	dg/zZS3+Hz/h8aPIQ9D4sRlncnAksIv17NXUymsaHsaYnKd6rHOIahCdvVFjMshn8nLCmju6L+O
	yqCeHUDmRnUY+nrLiyDll8AJNszy+7e+Z7ecsE44y+b+q4yFv2dQWLFxSH/DhrCzfYeUA8sgqAX
	KJz1Srn1lCj7wX5uZ64wiIOj/7wYqUOMvXNTSYj78fdCrrwJ2ubNVUpZJtvWv/u7Ifei0oU9rZY
	IQO4oTLX8II8pGth/vfDrJOFZoRHjvsLch4WTskRdanjqGOP29ZWn/COuo/B1na7OVrIk+5q3kv
	Zn/PrgmiC2AVlTB4WjXxD6wrzlbyXLe8/jdfiJpelWgcQsYgG4aPHrzowK8gn0PLNI1CDnYioll
	P/YRLwRDQ==
X-Received: by 2002:a05:600c:4443:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcc4686e7mr19808075e9.12.1797866182713;
        Mon, 21 Dec 2026 07:16:22 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460f8sm18846705f8f.18.2026.12.21.07.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:21 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
Message-ID: <aylCwhZQ33IRTA1J@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
 <ayE6EKwD0RpJlxaM@pathway.suse.cz>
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
In-Reply-To: <ayE6EKwD0RpJlxaM@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Note that the race can be fixed without any locking also by
>forcing the minimal loglevel via a global variable, see
>the POC at
>https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

Agreed. Given your reply on patch 11 as well I'd rather do that now than
carry the saved state for another version, so v10 drops this patch and
adds force_minimum_loglevel in its place.

Thanks!

Chris
