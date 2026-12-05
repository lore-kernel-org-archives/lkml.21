Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428828;
	b=NGHpy8Yn6f4Fo6lsfBB3MLqSlVuVvFoL7LfLSBDFjWYO/maN828osqBEy0ek/lef2JwW
	 OWq6UU28aG+J1sfOsScY3jYKhbW0fst1ZMz3dGI6htr74hFsvtMFdvt58DdSREj50xznU
	 iAbTDvWnLVBgJxAFR2cxnS5kGbiswh1bB5j+ku7vTgLQy6yALVx+uiOMzTICjpYT8G5sy
	 IjiusdfyiM/sRYJHqsZAgMTK4xDN+g77ABZktZ9Hn5AD2bL1Kf45rCBTrmt9OipB/EsDi
	 sCoIWc7pWMfkXDfPHXf5P2Yvqb0yf1jY1lp5xMRmeQ0jkrH5my/IPPro/GCovqsvhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428828;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zWoMnxvYDBHsaa0C7jD9nACuLm78DB3OypaTjrP0hi8=;
	b=QhJRki2NwXH5JqQ9X1ZDcrjGl0KaY0PS4bmtiJeWXuTpwH4EhhIAxELl5dbN0WH6fMXj
	 rt8wVvxCFwPeHvCNLKhq30AJeWzRSeOPTPOaoCfH8vfG8DLA7YG62hx6/mC5cMdYNtmEm
	 TUBpd/MK9zRO+gZXnUPmSjxZc6iqyI2cPynaFFNw91IccjSjRWQjSv2mwj5UBRpf+D8Ru
	 /YdzZUwmhaW9KtwVgWc3oAp4z5iw0X+bUfucHcQepWjGQRYYyNdzLN8+GG61rRBZek2Sr
	 x1UYZ1cVhFEpoIX2IvfuTB9ni45SkSkqF6ntjeEvWUqn+K7C3oYYU2k5s3d8/MIRdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=jIhZ4P03;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=STYB3vjw;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7BA606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=jIhZ4P03;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=STYB3vjw
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 753DBEC033F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:00:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 19:00:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796428827; x=1796515227; bh=zWoMnxvYDB
	Hsaa0C7jD9nACuLm78DB3OypaTjrP0hi8=; b=jIhZ4P037eXP5C0fDGdbUBR6J5
	Nmzb7iCttyM9sBth38u+Jm3TP2XevykZGecs9Ci0Ka+Oq1ikV8+rxdVjKMf2XL7b
	gM5j4EzBZdppp75RivYh+GOK6AJQFVfh3Bvag6nzl7Y5i+rK/uMkS3b5RENZ/fBu
	wE6HSJ/r/ldoQoHoavARdkBgPk8ApiaKceR5Wrpntk9YLEX7RQRqz/sgvN3oMIrH
	XOomqRxv48EtzEJjAg7aAyv/ieNwBVwfQymOB1KG+fcpLflA81+jCDPGqb86bJ53
	/FFShpHHJSxOIfddr0zJVPeorvFuPqJt1aWOGEZN3OHJtXuZX1K6af6S2IPQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796428827; x=1796515227; bh=zWoMnxvYDBHsaa0C7jD9nACuLm78DB3Oypa
	TjrP0hi8=; b=STYB3vjwQo1KcisRbjWSJdO1DN+DQNye8H4NhUS8tWE3Q7MDKyH
	75PZ7uP0FFhiq05JeMsabelDFGxMQZxIbu6G5GFe7rSysvZLoavcQ9Nlucw7W+Q3
	nf3WzL012iEBgFQo8WU1Y842xgnrzs+0nig7SXTjgObwFf5Zb/ps3aG7bO2bkipV
	Mz/eTp67T+3fKB6Zl7YwF8nkVei8suXY0FqwQaR25iO2MEGLWvvkFlg5MYlmSso3
	HwSD5EAIzuZuyYgBClcWhdHsQBtIFWrPy0q3Ukk5bLO+95sYIR+v4mPil3zynLvL
	2xNtHBXoPVlwIN6ruN3sdbI1nVFwxgODo2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796428827; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BGSoerkXKsRN3httYu11AooP7oNxLbggPtuAt4TJQPrVLeg
	23waMgDT6kgyUjScsar7oQUsrK/5NQinI8KYBhXhmzcYaQWZjKs1bsj4s9FkMz8j
	7r0sWnAFyFPyxANFv7eRqi9QRabAtFKlW5aHQDXMMZEr7tFpfu+7ee4/pBIFxC8R
	rYSeC1ag7T29jTCtcgLjKFHXcsF2j57PjojUAv69HH9+k9jtxp2YN4alVgc4Csl3
	11flN4R+ni6uf0sbzFDcyv1kX2y70Ev7GJAcIcSM1iL2h/7Um1Xtx/l8PFIFl1wx
	ThAaikv0WRAgJopD5Y7bO4tNtrpUSOmksNHiaYQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:e83DwBlMQGt9DuQFF7WKZNFOggg/TB9qU5Yt4//lWyY=:wxEocVTMariIxxlsNwX4Z05hfa+M/FJdN4+CfEESqdk=;
X-ME-Sender: <xms:G1QTa-0iTCCIGax2IrSrMC6GyGlZOX_XnKK1k8XUqflzxuucpxk4iQ>
    <xme:G1QTawjxrvs38Wt9vkREGdE_alKbH57KpBiQgWPjAyAITeQMZipnL-jXgA-_Yi9DA
    yWfgxeFW8xdUFMr-YHhMwayL1uBWpkszJD3FIoj_yxf5pjNd-s>
X-ME-Received: <xmr:G1QTa3_VlA0WBHOkgq99743XTrsx8ifsE9MvXmo_oav5SH-KDKbAtAccFLnK>
X-ME-Proxy-Cause: dmFkZTGWZCPJkt9gP9jqiu81x+Po3OeaN7ScDrNu7+Q8F0J9KUfrLVUuDpGzT8rFBkkJDv
    S+A+iwmfBfVkGVnxEP9L9ym/XTentUYEMlg5B7M6juafM3dQ/STB29yuIstuAkpUh15yTV
    agv9SciNUZfOgSTeRqFUX234CbiN4lvGX7NDBt8sNLop2WXx7RxpUF/jfy5/K93xaRXcNC
    NsQl/1z/eKFZjtAHw84RD/vS70Cg8c9NUYfenJKgM1H9pn3oLgYEUWpUcrRe3F/CEaTPmP
    ztBOvwQ+oURXRPMh/cBa+CBsNZ85wz+tQvSPBRcxDP2Jk2c9cNxNYF+DCBuXbRSwv3wUkG
    qpE1ZqsA8Xf8z+vPcWJ/PwFz8JqupNx+3EywQnBcLw8tmKD0Z2QwN5ASP11oHS4vfZta7i
    bSHjAb8lCScX8CZmIlx5WqpUsI3aOde+4w0qqTpK5/viOkFndgTiG0imJBvrC9VgitBI1K
    PlX1rIDPd9XVPFUSL2CH0LttjmkJq2zNBWCngQtLYeQLsLY8tMYJe0dqsIj1lqPXZyOboB
    fDZeWJaQs9Vaui6rxBlkCGBJHuNPNAmBzSIp2qyC2RbFOmHiwAW4s38hlz0IXmgZ8PJ0a/
    K/DaOHScZu+7uk1I7RBrterGxl/Xn2a7aV2Bsyeymw2ldF1zezDA7zK27zMQ
X-ME-Proxy: <xmx:G1QTa0J07aZzjbD9LtNHGapzjFuaEAOwUmtkCYGe5qHudSLcphITyg>
    <xmx:G1QTa0w8STPRgmA53dczBp4jduQcuDMPB9ajZ5zIazyga0Dq59ly3w>
    <xmx:G1QTa_3D_HanO-ZvOnMaYEJoedPifNQPTVDWZSMWzG1pO_0oFq3bsg>
    <xmx:G1QTa1_Lm-92m6IwqHXRWLZZ521AS0bNaxvpLBnVYT88-VbMEhYl4A>
    <xmx:G1QTa52VVdOdiByFteOCHZtAquxiht4Zv-n0Iq5LIrkWAmL1R_s9tDWm>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 19:00:25 -0500 (EST)
Date: Sat, 5 Dec 2026 09:00:22 +0900
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the nvmem tree with the char-misc
 tree
Message-ID: <2026120554-overtime-canopener-cc45@gregkh>
References: <axLlkKak9xGCiX9q@sirena.org.uk>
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
In-Reply-To: <axLlkKak9xGCiX9q@sirena.org.uk>

On Fri, Dec 04, 2026 at 04:08:48PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the nvmem tree got a conflict in:
> 
>   drivers/nvmem/core.c
> 
> between commits:
> 
>   ed86af5dba81f ("nvmem: don't use devres in subsystem code")
>   cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admission")
> 
> from the char-misc tree and commit:
> 
>   96139b973a2a5 ("nvmem: don't use devres in subsystem code")
> 
> from the nvmem tree.

When the nvmem tree rebases on char-misc it should drop the conflicts.
Hopefully...

