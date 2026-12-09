Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825849;
	b=sHYRhELqbHpzx7jYIH9A5tBkavtE8t3bHW5GENSxeMX1Zd9GmPIqg4ye0nRvlaAXjoRr
	 AqMnQ5FfyUgQjeTmSZzyl1UCWwBT7+G5qalz8eo833IjNFIb7wxOgidgH83bDZNkguCsW
	 7E6HY9U0xAgtT4MWVGFS0bOABnZgH6v6Qn/zTPGxBxRyY28fEso+tBkPMCZpOPrscWgO/
	 EirZSIGfaZIUjyn7ZXa5sERpYac7fwzxjGd7lF6Vz5+Mmryo2Zrug10rv5M8n7GhGKXrJ
	 ucnSB+i+B5aPpygKQdybyZkwcB09oBU/RFeybnQkF0Iv13G5u6aN0u/MSthMb60m2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
	b=iruM5kLuORCNFAchrxj3zY1HY8WNiLd4s0+Mpc517htIqNsWwjWUCq4YkYf7n+Bh43NY
	 KY53lUvi1wqWzqVxTFx5fRIPiMy0lL9p44Ao+D9TebGVl00kg3nM9j9+z5i1pDS+n/9kW
	 Lwtxd750hPEFhTE6N4Xq7ApbikCEFl6FmJ5AiBctac1qHqLMLcC+0ZcxMuTJj+4FqIyl3
	 GGdWeN8HzdZf4ktNdM3VR2h1CxbQXCCBLYdYZ4pt20fOv+TcaLkNbHKHAwB3aMD0cq6iI
	 9f1QMZrrpKPUqlw2CpGVgxIzZal2AtGu8FwJRw+AT1dcxRM493s+Zme9tW8wZhCFmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A4E606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A4E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so6628875e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1796825847; x=1797430647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=OThJnsv+XpQajp7GsIBhXOjbG4aAflERUScezbtQ7Shi8kA5tiTbbZZoknOrmcl56P
         btrVdrkg2aH5JGEtAV7r8vMBn8anyUelkCWNgc42AT63+c345XvhHM61vGA/5isg/9wM
         WVajGU0S+0ilbpRuTuFP+4lnuKRD5RQuulVA9DRbV2xmIC76m4+W3ucp7zvGyckyv4jh
         jHP5H67skBk1IGD4uHrwjcM6RRtzEerP2/cFYM+X3DciDRBnx3nMLopmhXXHM8EWkz+f
         MY5pPYdJxfVdENKJJKggk6jrgg0JcnzRFvgBWhhpgD2LjK+sETyiPNvNNG//8dqJDTUO
         Hn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825847; x=1797430647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=lT9g/zRAqvHDbYoiZlrlJKe6a+Hc+orjyC6r4VtiMcj1d4fol2BklgZgXDgjEfQ5Vu
         I8djE9RjXsU2peBdv/Ajke5uMpklu8yyGbfeZM4pLeCBUCOE1ej8iYZX1xSNd3Ktsf8B
         bLpgpNX144Zh1CuSVk3gmJlZTFSZGN0kvzjaDXYceI0wcuHsh6k172fkTWiuNewfDRUy
         232Z1vY/QCX8EQ5TgsXZW03Dnjms5MO9+r2I8jRNZ0FPhjvl8orq12Cp83IdqzZvcg4a
         +fpp0MDd6raC3W9iLiHFJAIgYJUBSjE9D6ulfiGK/IOQfQumM6lPraAB+GIiiz0AfXPN
         if6Q==
X-Forwarded-Encrypted: i=1; AL+hErHpqBFl5mlM6SOUR9M6KTFs8WbrCmobn5mkdl2Nda55k42pbnyWCNhjfJLh24eW82mqxZK+osBuwMdytC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ENoIKPLzjF1u5r30muT3q3Y7wkI6PpnmN3ma90YY8Tun//fnE
	NpVbtR+CkwaDdYKzIxAMQJYn1cf+60IvN9V3EBOUeUkua7JPHsZPiijzBLoQx1MB6MM=
X-Gm-Gg: AZFdTZdquikwUUA8Jbz/a+TF5MGtBH4ivzBpk7rqdPmw/8eqv++BhqECG5x19sKxt0d
	Nn+5VtITU4ADa88LzxjmpZPpg/P3Wt1qvFzpFkji+OrSqkglYy4Yj8JAqEJE6+VEymGdIUK/0Uc
	ZopcqcOMA46pxdDKbVymdMuKyQYS3x7sGW88kDFph/e6R1lHteKK07VnTf9robf0sfLPtaOOQiT
	sXREOLujpy/DUDiNiAE836JlfTQpQOutstD9K8R/7ATWMUBt7Q54HTeciKf9GEp5fsR7CMJj29V
	f1Mg3ieA2C+wymSOegOvnU1Qfhm+I+fW5P+SdMwSSOBE9bN8I1Da4uIABijG2ZGMPOfEsNP4tKZ
	FuiEUnG2eVFhOjbfj/y9U2+xKcrdsdPyvXOwaTUoS/n/NHbeK6+gf6a2qhjBSx0OqFDMSBTtFdm
	O+jxzJ3jPpmKw+S0Y7SaMuOw9e+1j+m/b3xtInHUSiZqJObJdTaApv7JoKkOvx4BVK7deEybrXO
	cR0bfF8rVxnpMPDjUTDxEUYrjEduLLuivOrA1DiLL5UDE2bpLU42I4FjxcbzEsaXEvDuJ/uC2a/
	4Bw//ieeQlWtg3KcrgIbYBQWSEgLMs3OSwrJAtrtAswynMeYvTBUfkv4
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr54760485e9.31.1796825847019;
        Wed, 09 Dec 2026 06:17:27 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm5333199f8f.19.2026.12.09.06.17.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:26 -0800 (PST)
Message-ID: <ed22c460-1c1d-4857-bd97-56074d41548c@cogentembedded.com>
Date: Wed, 9 Dec 2026 15:17:26 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: rcar_jpu: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Store the driver data on each video device right before it is
> registered, so that an open() always finds a set up jpu.  The rollback
> paths already unregister the devices in the right order; they need no
> other change.

Acked-By: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
