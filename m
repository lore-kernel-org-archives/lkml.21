Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427217;
	b=pvQBXeOcB1lfJGVWm32bQtiXdOGvOD3QbYw10WF9nAQ5oGbzbq3otrJJphNBr0Mgi1I5
	 tL5O9jARA4apUjWuehhxMqGWOmlRLv+jB7haF5ZjV0U02vM9SiAFpexr+4qGqN9IWo6DI
	 C0HLE15tK4szfIXHB+fBE5cCHId9i+tBkWR3p2+w/8ZK3VHG9hnfQ2ErVqI5fyTTA/rI6
	 wt3vgdOicki0yzVN1qCCFPsYbtYNlZx7kMgqx4RADi/ra3wqIyMBLZup1Q6Nwq6E/xB/U
	 q+3FQgQYtXmVMLs53BWy4O76PTyDOEcVsho7q8///Hj0oHGg9M3S5PtEWjCGaikgtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427217;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1nF4PmhtZjVDYSZo8ZxFxYFyQx7LLciVoaRCp0VJclE=;
	b=QGuK2DPh7YJSHEoA8zlTRcwH6nNCJVfwLUz4o+5A3MKoWhjeGBAijW+x5+slFxNR01yE
	 ENf/3XwzHUj2coQzWhA4bX9XFIsMDuYHn4EY2c6g6vCoDZwd8evXeqRWPSSYuh9LzzuzW
	 abtBNGipstK2h9pYTVU/PAjhmUsmjJcziVny4kqovKg9+86SvV1mI48s9x3LJOXjGVWeG
	 iT9KMTnpd+10uUa8866lbo3cwHJRKTOOombHPAznVfTrY1o7EnFiz9yHOLtsmbMHaBu2M
	 gwHUQmPbhq0kl1LVzRV6SZAmKSxd67DgheTD3RKyJ7EVzHs2Imag1L7dsfEa+sXhlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ayos7WzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22E4606A31D;
	Wed, 16 Dec 2026 13:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ayos7WzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35B51F01562;
	Wed, 16 Dec 2026 13:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427217;
	bh=1nF4PmhtZjVDYSZo8ZxFxYFyQx7LLciVoaRCp0VJclE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ayos7WzSip2j6+05MQHBzZ7QbbU3HycHOcl9RE1/0GcMt/IrOWNhbgvbOVgk/mH1o
	 fwnr7xfKCT4GGaHUpQii25wxIpAS6A65VFXRY03QcRSlegMwNCEGNhT9Y9MpJpHCx+
	 NlKTsuVddMDw2Exu2C+mTXmLkGGcoy8d+17GEFmSgyBnImpvrOdtt968WQCBhoYasI
	 nOaGouklA5t76uPxS0MtBi3QAjwdKj1GLrZYjEilk5aiY0f9hLi9uAtO7+9blb3pHK
	 vUAi+vR5Z+4WY2VwxajomrClMV/U8TW9pUzS+R6wTijXqIxrBYM7uDT+QyExCI1Rf9
	 AapEADoa57quw==
Date: Wed, 16 Dec 2026 18:50:13 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Oleg Keri <okerixx@gmail.com>
Subject: Re: linux-next: manual merge of the soundwire tree with the origin
 tree
Message-ID: <ayKQDdof_NDHr0NU@parshuram>
References: <ayFYTkZDwdm-VQA6@sirena.org.uk>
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
In-Reply-To: <ayFYTkZDwdm-VQA6@sirena.org.uk>

On 15-12-26, 15:10, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the soundwire tree got a conflict in:
> 
>   drivers/soundwire/qcom.c
> 
> between commit:
> 
>   6c067677192f0 ("soundwire: qcom: disable the interrupt before gating the clock")
> 
> from the origin tree and commit:
> 
>   3a872d6a6e6c1 ("soundwire: qcom: Check clk_prepare_enable() return value")

Thanks Mark, looks fine



-- 
~Vinod
