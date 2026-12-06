Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595464;
	b=nNyJOE0UDMpAiCa8cVwb/cJOA0Fp0R1SQgpxBToSblE/thpwFt+vQPFNbx2tHk6T69eE
	 z4TKylcuFfQKp9vsQNqPx8kBJJuH6sbcWuNqgckLfO9hFkjepy1qdNHidixB/sDwoaDYY
	 LGQxJ/K53P15aqkx7BXvalONZhnk5gCefl7BVHF4xj06pvAlIFfZNp2uzvn2oa0LFszWz
	 NB6YVe3c13AeQg0cULDa5451/NA1E9jVJo6DSR4CnXLZRppxwjVPadWMQo47nNCh7dKpU
	 /sXva/gnD+cbI+d9sgLLtsaODs/ETxHFx9lIk9urWGSxQNYe3e5vrPAh6Xeb1Lvg+xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
	b=yQ6riykIhesgQQodyGKCCczjZtVrm+SmGcjnE5iXS/kABwAC2Pm42iZf1KWIZLrXHlV5
	 eKv3koUEBQIEcQtOi4lEmQY3Or0hkQB3lqJltYh6kGlO/mI9qBwDbKIFC+/DYapQ2FSDb
	 ybPrVbV357ALApP605VHazHbM1nUp0ZWGkXWuJMLN74mvJW9mND1Nvja0NlDsgJk39leM
	 H6FLJ6Wpp8jAM+yOplFG1u1J9z12gE1uzt9tTxEeJWCT9Ug2KhdU8PTdMcNyjXnczMWEw
	 mHAAyUqfbKayskaQhNjuVx6s/MFVXgp7GpGvTvZFf1dXuRVPeGfss1/CHLI9Zvp34cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2421C606A68C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2421C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4c2da74c0so13147507b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595463; x=1797200263; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=wYm3yAGZIdArKZbL7VM/CHRkGDgD85pYML8+/dzW1RdgJkCK0SOT90PIwfgE20w6/S
         Xuh2pOIU+Pejq/S3p+uRTGAS0sfYIYl5kztY/QB442tChDE4OVhyD+oo5IlIKCQsDNQr
         ELi6hPDfGyrsUX/WHCh6GwpxcYWoBLEglpXr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595463; x=1797200263;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=LMy6+yltZr6NXBUaM5IaTE1NIwOQ1IfKFqjyoW2Qvm+ZOKwBLk9aPBFpehmqjAh/G1
         VkzofQW5ZGzbPZZmhR9IAKNTkhMAuoGliqgwn3qfE6FmrDMQPhHg2m3sVY89G7xA0gt8
         3bxlq0mzbPfoIuT69XW+++I3Jt9WcwgYY+Rwl25mTJO2AZUzzR2PHaO/BlIK2Ct5Fwjr
         LzaQCFM7PBgqioilvftFvakBe1YCT/FViAGiEd5Pi4cZHKXMjOfhe4l+giMy3nup6u9h
         9Zm+D/p2jyPbJ6+enGckh3GkoWbxj+ZNhSmVfVhKUDLwDpo5PN9el8W/ew8Pw1aMA+hp
         4Z9w==
X-Forwarded-Encrypted: i=1; AL+hErHeLErvW3TOVNuTXKPJfA3T4qpv2W0Rrm9RxttzG2G4nJnD+MSqs38m8DrTNAVtO6BbKe06S1CCnHFsOH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJEw3+qwRp4eJK0QLtyF2GlL4X8mtropccdOqSyMgfXuF8CTzS
	BA7m1Qsb9Ls86VbPrNSMNYGMZ51cxoPZI/cppCw25aWhorYGn2Abugq8AB89yzSlZgZ7TD+RDV7
	tjZH3v3jvRLkYvcU=
X-Gm-Gg: AZFdTZcUt5CxWxvL0UJwq65kArPofCX88V0N8Mfukt9MtMVwbYbpE+06CUM2x4vog9r
	Og/VuSPzFxN8+JdIwDWnZ4zybrmnWKCeDux7hUHwkiEsI6Wgs866gUANqeEn6xDxrejXax0MJAW
	X99RpiuM4PvE6b6izJn2imlcdJV46DotSSDEFM45DRkMPaEADM6AupPNtNbYQUj0U8c0x0hSdzi
	IhCclbu7z+XVvhmh0MaPwW6nNDaf3/fugZ7zuUyoi9pqJFkbcZnu3OXddSFedCPAacOqcOJZZRE
	ty816SjaI/pLoyL87bzbkPrGrDqxhNf3gMxnhibWUGilIfiYg38tcXNQgJuplPMfi4ivzL+gtQT
	U8jbjm925EC0r2gN33cD8x2qTjVYLXUo9/aObxiYj4JY//nCc+eUJ10KduPRSqVWKptiIe5kfVV
	ix2yAoN4DbVLb6Dj2Qe5MOEGW3j2AuyIU6V0EMeUGwxbEpnzcsYVVFvnUfizkgnq0q5SeQNZHai
	8UApbANoRDundVaeTNQuf75XW5x5O/dq/j1zsNMHGCExbYJhd4SF6fR0GSLxO4Lq1hzlmU/wcem
	1tJzk/HDBmlcp8kcx1Qzxd9BspvoSwc+iFkRJFLZEjydTSqoggNu7WuwA3XKHk4FtfBpSD756el
	QSW3Coy+4uEnjG190CsJ1sunbBPh8ADyzw/lc69ElDwxuCjFgI7e96+EdOefP+fK500EAsnKDbE
	n0oD7sBunoei9SA8chZ/oTdiq7k8QWS5R0+/hWQKHBNP5DSNdVjt/uuZe9fbjl8IoWNxbcMiBGR
	GC4oWfQEn0FTXBWaQ0R5SY=
X-Received: by 2002:a05:690c:c253:b0:8b3:2af9:11f9 with SMTP id 00721157ae682-8b660661e24mr31672437b3.26.1796595463219;
        Sun, 06 Dec 2026 14:17:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37532787b3.1.2026.12.06.14.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a unique
	name
In-Reply-To: <axMmKtBfzEW00KSR@ashevche-desk.local>
References: <cover.1796410817.git.chris@chrisdown.name>
	<17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
	<axMmKtBfzEW00KSR@ashevche-desk.local>
Message-ID: <axXfBJnlDDxHsGit@chrisdown.name>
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
>Convert them to Link tags in a form of Link: $URL [0] and so on...
>With that, drop the blank line.

Sure, will do in v2.

>You should decide consistently which style (network or usual) of multi-line
>comment should this driver use.

Most of the multi-line comments in netconsole.c use the networking style,
including the one just above in make_netconsole_target(), so I went with
that for the new ones. The ones with /* on its own line are mostly older
headers above functions and sections, like the group operations one, and
I'd rather not convert them as part of a fix.

>Would __must_hold() also help compiler to catch some problematic cases at
>compile-time?

Only with context analysis, which netconsole isn't built with, right? Let
me know if I'm mistaken though.

Otherwise __must_hold() looks like it will expand to nothing, and turning
it on for netconsole would also need dynamic_netconsole_mutex_lock() and
friends to be annotated. So I think that's better done for the whole driver
separately than for this one helper. For now I'll keep the lockdep asserts
unless you object.

Thanks!

Chris
