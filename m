Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239913;
	b=fB2fYNu9KHZuvATgqiynQ3Y5yw+F9MXWOBkcTIfhS5iHMCSzl5xGaDDCldGSjVETm8K3
	 /QotYLBqx/OO5N2k4Ly4kbYKWVw5bS+M2xxAEaiiRIGrLbRlWXcmCPz1OQl36iYoi7MVI
	 +xWEEtcWDmHBkGVaaTfE/K+F1Dowzq+SC3Rp+klxzXZxbpznWYG+g6KrGLJc+4qYZty/9
	 cmvSZ1Qmtdy159D/hRitIX63Ho2nRtYMxIGfGhc/iMGQOLHTVPWP5k/EdVE9bswxNUOPB
	 rezH5doxKn09tgv0ZwMY/jTdaOmxWHDOw8QocE4K9CsVI1m5NJdQewKPOwaXKj6knYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239913;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=NGbWCd2au8+bm7axF9hF2UHzmOIRkwAdM11x+00j5tc=;
	b=F8CibDaFPPBqKS4UjtoUPUkoKGxKW/NM2p62V/pxVnV8Zx3lvYw+1tBwpqjdG0/Ao7cP
	 IMguF+hWlBWZFPRMhBr89AFCbsnz8qJcGPGlr/CzW9y6Kx0yq7hS9J2RMQzzsKB+S/o+K
	 UCADOu6AcM/1h5g4hKoNpVHgsnGekt7P5a8gPVVmltQYMDmdpyiPVSawXOXJNxmUJ8FNI
	 23rx73n3IxbNFxJEtOpc0QXyw9+Zu4DxT5vpiZCnalX3MQu2txf5S0GPMfTawsArZJTGb
	 8GqpfFr5vgfhO4Rh/Mz5r6SgsvcVP8h/NCMsOtrYasdK6+caQMVxqN/6Cgxqn8ik+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=hTLOX7bI;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C817606A335;
	Wed,  2 Dec 2026 19:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C817606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=hTLOX7bI
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net A81E0415B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796239911; bh=NGbWCd2au8+bm7axF9hF2UHzmOIRkwAdM11x+00j5tc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=hTLOX7bIN6TDoCvaQXXLWHY/3yMqNseI9mIBcDORv8DLlwtXSpzdmI7iFbECMQDGG
	 gq4cuFfVUs77Hqu5vcTDiYuNtfyDqD7bHhLT+L6zyYKV87T2vEwE57nz5yqXw7pN4b
	 0fnfbyOm0f7XBIbu9cvrDJBxMaFi/VZv0gYRyuUbV+dB8QyQ7e+OMAq6QCCGnSkEzZ
	 6S/BWUnZsI9KNKHwovpwoGH2mi+zi969wnRp/Hldj7+dqLD39lgBiPBe6D6ayJZYI1
	 9Vv/lzpCOAUPSBpDukKvxNuPgLtPf1hL6SXB8cc/3SWKYhQV75AqQvXc4TS04Ugjtt
	 5suC0U4KcsApA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id A81E0415B8;
	Wed,  2 Dec 2026 19:31:51 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Daniel Pereira <danielmaraboo@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Alex Shi <alexs@kernel.org>, Yanteng Si
 <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, Chen-Yu Yeh
 <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, Federico Vaga
 <federico.vaga@vaga.pv.it>, Akira Yokosawa <akiyks@gmail.com>, Carlos
 Bilbao <carlos.bilbao@kernel.org>, Jani Nikula
 <jani.nikula@linux.intel.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH v3 0/2] docs: add a guide for translators
In-Reply-To: <20261119041009.63651-1-danielmaraboo@gmail.com>
References: <20261119041009.63651-1-danielmaraboo@gmail.com>
Date: Wed, 02 Dec 2026 12:31:50 -0700
Message-ID: <87tskvbhsp.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Daniel Pereira <danielmaraboo@gmail.com> writes:

> The documentation has seven translations, but the English documentation
> has no guide on how to contribute to them; the only one that exists,
> Documentation/translations/zh_CN/how-to.rst, is in Chinese and covers
> zh_CN only.
>
> Patch 1 adds Documentation/doc-guide/translations.rst, a guide that
> covers the whole workflow of a translation.

So, finally, I have read through all of this stuff.  Apologies for being
so slow...life has been complicated...

I could make various quibbles with it.  Some of what's there duplicates
the process documentation that we really want people to be reading
anyway.  But there's nothing that merits sending it for another round,
so I have applied the patches.  Thanks for doing this.

jon
