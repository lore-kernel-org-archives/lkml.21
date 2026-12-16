Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409450;
	b=s7BYjiirvPu5w5lQs6uNhHTP985zw/JZmK90lrAdFj5Bqtekdzm371LPm9QLPeq7u/e9
	 gY6TgysdCpojppp4NBDZMjgsf87aT6Q5TsCnjQK0cHC6vhddZXtPYiKX0nsGv+UKJDh4m
	 4iN28BlwWUtvoOJFGdCx82QnfIacvlnvJmt4lwTGoQerX2g+V8twsVn3MTHMPLIjMFn/h
	 mX70LAuMsQWTLr1ENngXjCOUeDlxI+cvHonW+kHeGHJl0EdP0FeW5hLY/hi49yw4b5pgF
	 YRLqADHE/f0veHD+eGhWc3B6PIxZymUvTOb6maw0O9jjhBxdSIN3sMRjTKIDHyXyBnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
	b=JB7utaoKKStPMLv6kv6bA9NVnIHRpFsG8l1Y1WW65IDZrrRZUkZU7d6eo1pygd/Gx48n
	 0eD/Vx/oOScqJoPBxoOUmpdmd8NUYauWI4uZI2VRJKOG9UrBgKjzi1Vo2pMMN1P4kjkuu
	 HfZus9JcexkBm0U5aPvKN2+m2NzYNzsnMB4TtAjujeY7Fedob5MpnZzpayMjhViX2fzXE
	 iRDQVrDowFyCQM6wtggbMjqo69taaCDL748j7qddXMbXeVIbyYuWoYWeaOFEIuKIvXcV0
	 MIWGUYX88CPbnb023CMJeGchAq2of4IEtRo/g5VlJDHKDnbtx7fBmivwXEmX7A/to3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6C6606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6C6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15860325e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797409448; x=1798014248; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=EPLJLMl6IeNs1KugUKv4A5uszgQhydAyUYxK7t84U0ciC+ttpj5ewlw8kEksO/3vAi
         wkb8+fL0pBHoCBe0+/I+jgUk0SAwp32MBLXoB3rCelzCDmU4BHiw+TXy7y1EcIBVwsp3
         SDFgHy7ZK3QONtUKwaJV7TqXrdYfIIX8nsYwk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409448; x=1798014248;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=LFx4ylJbz4uquapzCWTGPQaG9lRzOs+iy+JFdPfon7ghfKE7IV79tQG6UTRu7eUEXJ
         8WT3gDIekVegQne9xEwZk6Wl6uCrbi/Ohp9E1eQZq91bFTksifluqvffa+Rpysv2iIEa
         SS9kd746LYnG0ZPGAen/zCrTa59hU9Q38wjH9u/8D/bKNVYw/CGOVsTgwdy+cvaEl36k
         WpMEUWmIU8RaEdgmHgawRJ6pRmrOIemvCaaC/W2ngUJUAjnrecKP7AHQfXjU/y6QKwIv
         OGaUI1BLJTUA5fFvO8bgkFyVyXazwK9ERmrPypaXvwv2gDDwNM41en8xwhCzzebfQgdE
         nNFQ==
X-Forwarded-Encrypted: i=1; AL+hErEcQTvnqLmDU+Zn23EtOx97G5kv9aibFocySYvT3YReQQMJPwcQ/yBKjsrlbh4SySAcxyIHV0PJvgTy9cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyXSsGljex45nX9Oz1q82ZwPCd9BwHcJv5Ii0rOMl2uXmjsYny
	bByqoBO8iLCxatMH5m7d1ga82KHIFSDJT9kASmek6ICS35Lq032yr2reRmsKHGrc+KM=
X-Gm-Gg: AZFdTZdwSOmAByvTWc8VDhP+bSmpiotv1ZvdmXa7o1ZipQk6sE/S9YkFkmHRNcgTtdI
	fy1a/4M1bwNcH42fANtiWdKTvPdaCvqUTqgwudx0eqXVW7wVOQ8IrOU1CWabRlN9OshUWSco9Kn
	oi3bSb63Y8xzqZvgabwqclfzlhiTwLgYvbHP5T3RKFPkptYOTuFxZKibSswdHnfX1yvRw5U/eJY
	9TdPiIiLtSGD4BKXq9W/kZmKUL/yIzCVZlP8iYVvFGABOpXTdqXrOUtpeS7hRPIe1we7ROJtUHo
	IqVfbmHwMdxeGSHrw7Jd1CMA64Uiwpc6flmDW7cG1YDa0bMoGhFd3brbfSJGJGIa3U8GdmSed61
	1QwFhMtMYjU/C5kQ+ZGxX02j6aePzWFV9ctcKjkZ0O72Kr8fZrfuGJyZxRL5B1PXv3INsALAhnw
	KnCAm9HRDMK3Lh6guXFQ8aqPfY7A4Wnll087iSJvcWbOgmYzt1yYRqG3YjkjWZEhhxBBQHq9kSx
	rzERIGnCy91bwGISjbjSgJrwoDESmSVTpow8eOzbbcPi45byosI2Tc8qtgp3na0Upgx60JlPvzl
	uAwhYVOtSL2jNg7dtKpqgUF9rNuWVes5qDGhQopcy1J+2An7Fn+uYn0ZOPydumWIJKsVdZhgM1s
	UOOrOYkYriGyh3r+VNEvgj9gsV7id9PWacdkw504Rmkwh+V/TqQrnMq77L6BhC+F4scrQPBszKS
	Vumg/JLFYVdmH/tdUhDtDj9xGaz8nGGKyxeYUpkyXN4p+xAeC5VsaG61KofidEpmLCJi023iAl7
	fVC+AgCLh9LBxqrVkn1L6+F2vB6fPcXJ8/l0qcQ9FJICTFUorpoFqPRvgBJt8DZpw==
X-Received: by 2002:a05:600d:6510:10b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd971ebe94mr952085e9.20.1797409447976;
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm120624535e9.13.2026.12.16.00.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Date: Wed, 16 Dec 2026 08:24:04 +0000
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
In-Reply-To: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
Message-ID: <ayJKpBwWfTEwUjnf@chrisdown.name>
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
>> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>> -		 name);
>
>Is this a potential ABI breakage?

Not really, since netcons_<name> only came in with 0d97bae9abbe
("netconsole: register one console per target"), which is in net-next and
hasn't been in a release yet. In every release so far the console has been
netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
changed that. So as long as this lands in the same release as 0d97bae9abbe,
users go straight from netcon0 to netcons_<index>.

There's also not much that could depend on the name. netconsole's consoles
are enabled without any console= matching logic and they have no tty behind
them, so this only really shows up in:

1. /proc/consoles
2. the "console [...] enabled" message
3. the name of the printer thread

The first thing to use it as a key would be /sys/class/console from my
per-console loglevel series (which (unfortunately!) isn't merged), so now
is the time rather than later.

Thanks!

Chris
