Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866200;
	b=vNTM70e586xoZOPRR4FdSmE2sj0aLcWAi5YNLjo2SYDuNwQT+KvhgtUUeQpmYLlwL/U/
	 GAfZWyIE1zzCJxHyT7y2imPQWs6nhn4gjtFvVzkOST7eixeXIT377tfdM53cRbYgZLfDk
	 GvQ1oPkQzHXgiBXdlnN5MASwFyfDwNTW0fP9KVudXGVdVkdJGLZUeYISph+650TjatB2y
	 2ywOQVJnBAbE9QHoLuEaU4rbvLs+OMB2d+wBuD9Z2tJdTud5fcgnT4A69/+DqVnblKCCd
	 Q3B9qyJNcIADFeXb30IKJw7HFBa7qgrksaWx1raqdoJFqg1mexJ3wuNiI/48lZ8G91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
	b=bPJdZeY/B7iZwPpfdqvOl/jPn+hDDkKv7svZ5kEflr15yhBu+JCpLNTL2I1o0Qxx3nH2
	 k3YSbwKR5bETnA48WGm3plCl6kCA0ixCZ2AOs2t/Niu4uewutwhVDOiuIm/F81LnOQKD9
	 NnszaycZyUGBrEdvEivxG02kYf04O7sb1EgCtL+IEZJA8KcLOwRKEmnwhwzsnjaNoI9rL
	 FA3nrb4smz3zu3qIkM3zMhfE0QE+/YJai7cu7muBrgBhmzyTcmG6+MPyrV5Isry+B/Iuv
	 ISy3eqLaGKEcHLvBtHbosOo20vNqEJmk0dAIK9LexW2oul5oJOVkdFwvlHpAaNwoNIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Af7aXHO8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD9606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBD9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Af7aXHO8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce145bdbso747675f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866198; x=1798470998; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
        b=Af7aXHO8z0K5Q6O4z+rCSbEzcvUyMiF7tXgvu9mFQEfB0hQottuZ0fkE9PbIy/me9S
         LYJDbolEAtsWcWjJdY0LE+9c+mGERIcjNX3ZQCz/om3IrLRtOdiXiMAJxCuXyyR7PH4J
         L7rXNPK+DOP6t5e1O75pMxx1nNLuyxMqXbMj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866198; x=1798470998;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
        b=bDeVlcKIO05RcVFacyVLJnI49Nlau5zWV+vpqajNIHQ/SD0Tr1kKlsr/BcI/aRIDLW
         kXDpd8vIV1nF/aLHbeSg0ONwxE8m7Tk2pZ9Dv51JMeoo3Vgd4kEiaBf/OdkxCTlQnxNx
         adMHh2g3TDjQjgeRxcWZ3AW5RF1e2rsD21DJN6PKwuDIvasEXtdX6AzGHIxmnoqrFIBM
         N0B/7QsdI/lWSoqLsCiRGLHwT0lVI1JyxYLWsH5dHe6q2rxfw9Xz/Ecs2I7CzP9HNPkW
         H7zhogqn7XvicjLQbo8jZRo8Ne+hDmQGYP/7aUzLmVPIkJ3XrattVciddKFJrlULJbUt
         BDpQ==
X-Gm-Message-State: AB4q+uEBkqY1Wr8psYzQbHszu9LfcNw23LSeyemcxmRplPqcP7dGo8+H
	nobHyD5pmtbjG3ezHI6y4d4NH+qaZKpRJ2WocmPpFNo343s7Du0X5GPH8CTPRYP/2Dg=
X-Gm-Gg: AZFdTZd7aOCZcQRUQsS6ysEPyCGB+YE20o1u5q1MhNQ6R8ZNS3C45UsY5LaaDWJppCQ
	l9meKdWd0MJEFJxnD6FNXzgdn+90ggF+2maIPwsuwDDKMqH23Gtd0Ppqvwrb3HQtpB0YaL3EbK8
	tZKPXzddYHtYiCD2yQyST2ifdcJZ/hsljj5tetANFq2wQiASAdjJqq6qxFE8pb/HAb3t1Xu+1V7
	PP4XvUg19GT+5YTzD9gDGU6RJQIo+Qd4wGpcylKF9EiMrxdderNYzGlp4NO0B86kvt/WdaOHJoV
	RipnrShTDqXSoEBGfef+X7OFxzAjP7PKXcceyW5hmflH0IcIdK9+AHMne/PD4PoQR/cOqFj0mBB
	WpDOtd9k17KONmweWWRZQ2scWKM9eMVeeKCHf1JgE2xAnNyAQEDpjfmwd9b8SwyMDZUM0HSZNa6
	mH3+ktFSl45E1b3PEgLPPZQtV/ygDB3xjeTEZyhLydUn3ayYMqJgGEb1I9VKmwcd/IqO50wzEkq
	8YVuBFoSYRShOAiyKE+rSdJbzW4Mr0K8rubDz/zCpsKM9ApI91P4WGhE4xIticEGb8SG5Ycy2r5
	+6RpTPcqXW6AewKghgEWhYDU2z0wElwNf54WQgRX2Eq9CJ0P6Z18Z5LZAYZkwJQMODBoCC1LFbA
	TaO+HRZ3V+pG6XYapRkpZL3ejnL3dbL4/ffQMtolqgxvrWrz7rPpEqgoCZ3g+zT5fERb8i+HN1d
	qJTPyGX5VN9QUzdR835S4E4DsBhDlCZKD5E/p3rPDnuQrIuD1EJzfWv2dL8qgFdowN2d+i6JkFy
	s05FcVDG0653K1NOH/bokWaEmWtFDU=
X-Received: by 2002:a05:6000:4285:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4eee103ca82mr14865960f8f.12.1797866198472;
        Mon, 21 Dec 2026 07:16:38 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm14297370f8f.3.2026.12.21.07.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:37 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:36 +0000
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
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <aylC1ISoM7C5ECnq@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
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
In-Reply-To: <ayKUJxABGgdCBE_8@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>It might make sense to implement this change first. I proposed
>introducing "force_minimum_loglevel" variable instead of messing
>with the global loglevel. I believe that it might help to solve
>some Sashiko complains about the related code in this patch
>series.

Sounds good, I'll do that in place of the lock patch.

>Great catch! I think that we want to do it everywhere
>console_verbose() is used. So we could do:
>-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
>+		printk_force_console_enter();

Agreed on doing it in console_verbose(). The problem with
printk_force_console_enter() there is that nothing ever leaves that context
again :-)

From some testing and code reading, after an oops which the machine
survives or a lockdep report every later record is forced onto every
console, and dmesg -n and dmesg -D no longer have any effect. Today one can
at least lower console_loglevel again afterwards.

How about keeping the loglevel bump and setting ignore_per_console_loglevel
next to it instead? Every console then uses the raised global loglevel, and
both can be put back afterwards. That seems to work pretty nicely in my
testing.

I'd still prefer to do that on top of v10 rather than in it, but please
tell me if you'd rather have it in the series.

Thanks a lot for going through all of this!

Chris
