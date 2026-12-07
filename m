Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639057;
	b=Ionv4JXTApCDsZrDnJ9N1s/HdsPhmKLufmMu8ZelAI1KR3uWho/afcSw/X1qqZkJScW4
	 XHjvqz9lMGAXBxexvMciNf4Muw66K1X5DaimY0hqidnr5+uz5Dy4MNZGHS+cfE1iX7apy
	 Yd0qeBr2kCD071i9mKyLfd1dYDKhBrMGlue1Kja3d6FiIwnB32sXinKQMl6Bxk0KA/eqS
	 cAkDeQ2+Wc+RDn5jz1Y359QfeRUkEjKVCEyhz1hZslwoBNuEr4L6AW9EGIjzs6LxH77E3
	 v9HYi+5KqveT637t5yHiz161DAor1h/NPbWDnMnS9B1ec+6gS6DbR94YDYR8LRgfAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
	b=2g9m+4ZP+Fe+yHrTipURvMQNja0J24xarpW1dFMQunos+Lz05ul7SqjP5D33CHX8cipG
	 E9fONbSg2VKEcA4jcPcg5aGnvhLcdm8AUXZmJZOsO/98TNsU3olDP2CwunZSar5o96Z7Y
	 8xV/IpjGp3N2NcEk5j+7vfcL42/mEnXs4PJ55O+7737TZ2J069/6U3WdnHPuIy/DklLfa
	 WawUbnjx6c3Buo+7WMEn0vP4Qx0orQE2EuP8Oz8NNVrG/pSUdB/dilS1zBjFktSwZBuaA
	 qmbBOXNnZqVFebYGBTsqbwLvkrtZvvN+09JV/sojoSuIy5z64C4s92kgkdSJAU+y+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50215606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50215606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2629572f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639055; x=1797243855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=WtWrR4jPp3g/nu1pmpSqjcxiudi7HN9xCWVo2IT/bMDCoYsTuSNsIb3YAogrofvDPE
         Hvab1PJceqihd4gbE1oUp4rnxsk3k/L+5gISlIpya6okMjk9eIkcQYmQN7PmNLNOIdS2
         io1QB8SswwLDKK/80O1UGnK3dLk1ar3AxFa5/YsrZ7oUcRb2Kg1bAcnUsJi87gX1gA0c
         gS/CDcitbMZyhZYh2wFzofN4+feBP5URGouKANstp+YMTRfep/rHehiP0gjm/RQpHDM6
         v7aVg7a0ZW9T0dXHyndRGHI4/kKc8bgMCFuCmyCrCQVCVJrLi1hQHpcfjK72npd10plM
         ocMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639055; x=1797243855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=j3iVoWUmKC5PFjT35A4fi4XHptSQgkG7aYjsFTbNBfZsjiJ2Tvse8M+GLtf3ytFDvJ
         xIAWas3GU0njkJ79nnhciJ03mC0mwGem3BjrVYa6QjohDS1ps60pw/HRztdxAZm47bIA
         8IISmOYtQpgmfIuiQrDPj1N3hD4+XIvK0Ri2RYMuCottvLV4x17p5s+j81di+faiFpvl
         wuZf9OS78vvBLr53827F+BhQGoNIJiCsE8RlMPEv83S93216TRpdEejCbwY1lN3L71Ny
         LSoDwmJuqo19msMAnTgR+qJMesl1CPPTKYhDlSrZHkcJUIEHtZZ+erxF0DKY6a7szP/v
         3xCA==
X-Forwarded-Encrypted: i=1; AL+hErF0I+ZirGLF9Z67DFbMyXnvj3krdmled+NnzAwx81wQCMdeizv5IvYBYhrGXnL6n5EqgYce3x0XX5l5eIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/FdA3KTiV2aRrSsJYKs10kXquBzu7YdpLh6/ppSrf1jV8nMcX
	+w1viaHe9YZOyQY+5CyYW22s+fSAvr5R0QmLGJUxd0y0f2dGb80ISDOi
X-Gm-Gg: AZFdTZft7q3WXF7I0HIPFkOtaDZG2aKUzGBPteLEV01KbQHG+PfyzdTBG7vI9yeXUEm
	olGAwk9jSUDXjffIJN/4grzQfGyqpx0ty7rnPSuJXBmSdjcytNt2ztkMoFkf5vgcfaxa/FBG2au
	ObNLk5pmOc9aWzYy7kIosIuecLoWR3Amp5oaOGHdVe1N2fRKt61fzltq/k0WVpOOsPWg4aWJNjJ
	nHdbprZtvFVH34ONWN1g9jCLQb+gmVNI7pBuGqzt0xOWVcMKAem0KOAmye7JFiHTvaaNos5651I
	n7qqx2S5CsFVrnhG08KpZu/LObpICXa21NqsLornG1WyKckZhS2N8dSsFWWx2Czw9uUY5XrIiZ/
	BaOjDGFISD2evckNhBZ0g8rTKWQWkr7MFy0Ckpxp2fOSFCi9662QvWyQWi+xXo+L9I1+rLIE3sQ
	/qr/cAdh/u5gL0R/Rksj7E0JrPEW6PLWSLz+9oYQJWHXGXcYmETq1kGKXWXS6p/eKbrRa+zE7qN
	Lyx0BbVPSqdXpcHmQ5Fr/FvnyWqCPCORg6bjbMPrRFPqjf5ttA6Sv+vb3rB7CDc6+zPISirlR3W
	kfs9ZNJytysTDOa/wghTK6YT+o9WIeWrtptA5SctM47/qrTUlL8IMWs=
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr17126334f8f.57.1796639054672;
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22799093f8f.15.2026.12.07.02.24.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Message-ID: <b971353e-396f-4d62-940c-3ecb13f66675@gmail.com>
Date: Mon, 7 Dec 2026 11:24:12 +0100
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
Subject: Re: [PATCH v4 5/6] mm/slab: Support disabling
 KMALLOC_PARTITION_CACHES at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
> cache and spreads allocations across them. That costs a fair bit of
> memory: Harry measured about 18 MiB more slab memory after boot on a 64
> CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
> at build time.
> 
> Add partition and nopartition options to slab_hardening=. Partitioning
> is still enabled by default on kernels built with
> CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
> normal caches rather than being created.
> 
> Unlike SLAB_BUCKETS, the config option still decides whether the code is
> built, because with it every kmalloc() call passes a token and picks a
> partition from it. Kernels built without it shouldn't have to pay for
> that, so partitioning can only be turned on at boot where it's built in.
> 
> Let's leave kmalloc_type() unchanged since each index simply resolves to
> the same cache when partitioning is off.
> 
> Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
