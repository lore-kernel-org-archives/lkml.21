Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728827;
	b=sfFyRcRnFLapXASFc9hhT3Bc2mtXeMcWWeEExgtl4xPZplsOZXIGojslyJs1kTg3Uh0N
	 kWjN3LW+zK58f9hujU/jnje3cwOf0VduU8ONhYP//mXZ0fugtOdAgjuss7QKeu3vKVnNd
	 Q3B2ILzV/wuX3/blDFEYjQ0vD38/ZBA4Fm2lGcZCAojhb5uYgg+/lkjCNwISxZXBynyho
	 h+JiCcDrAXkFtrrF9cPRMFwIwYrVwF616z3kwjQcm4SBfdKR2DBc5croiOCgndANFCukd
	 Pk/MBIcqNnmJ0q/2Y+GXpwoAqkyi0YD2j1rKR/jr0vN2P/FtIgvaTavO3M3p0Sd0W4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728827;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=e9rRQ7q+yuh9impalqZUqu2VQ1z4GTolhYJ5fsut8Xc=;
	b=ozCaQSoSkliaR92gAnr7ZE6ho15KSWZbMujkBp1xBRSpDXacy+FlSGhl0h9DAXqvmftx
	 HVxLUtaWjBDrDuFE5MA6XwzioxiiTP96pfzZS4QawXpNkwZTm8QKutgWJn3dkIsWtpUDd
	 fZJnom6urTYGKa8lSMFyFLnsom7Vn1OFqM5+OQXSnj0sb6VZr1ZJR1zzhVDIO2cZ3tifU
	 kEGLzkHVZlKXULJyBKmWW65c8rxkJ8MPWB/jNtQVVZkephZRE7+soecyjsVqKRvqu2Dj4
	 yLr1hQI1HO4hLLJAtZe7eM+S6QmJoP7p2ZVy5v5gY4T1e3rRuLw2dEE/Kb/hLyInlHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=YUm5IqH+;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07B9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=YUm5IqH+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 410A510DEAD;
	Thu, 31 Dec 2026 15:53:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798728820;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=e9rRQ7q+yuh9impalqZUqu2VQ1z4GTolhYJ5fsut8Xc=;
	b=YUm5IqH+OThAHYq22gd6VoFGG/59ZOBHyBSdhj9nvmNTU/47DfS2orz6/+2nUFfo0DDwAq
	AF86fxb4Kvty6FoVxRK4s/F79r0nSAk5C5fUDRuLzJ6H9/0OLqeObuAGMcbIAQgl1vDace
	rhSU+BSyqOoVESaeNw8mbS56Y2Tze1DGe0K9i3n7Co4jurapHmprgbm8ar82ChROlm4GQV
	ABJcIBbzWxa5fuhz2oxjmJSum7fZ6jIeVDphoP7hxfNtPtFdxIpTxmcFE4ojzYUD5mcXym
	gasQ86tHM87EI7LherEovMvCW4WNgNyTFwZqjoaUarbpu0FW0Yvka8cBXiSDgg==
Message-ID: <2532f7d5-12df-4673-bbbf-3d0728785915@nabladev.com>
Date: Thu, 31 Dec 2026 13:55:13 +0100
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
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Lyude Paul <lyude.paul@maintainer.cc>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20261025213027.842978-1-marex@nabladev.com>
 <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
 <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
 <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/5/26 5:36 AM, Thorsten Leemhuis wrote:
> On 12/4/26 22:48, Lyude Paul wrote:
>> Hi - did Dave ever pick this up? I'm back so I can look at this if not
> 
> Lo & welcome back! No, he afaics did not. Ciao, Thorsten
Could it be picked up ? My laptop still cannot shut down.

Thank you !
