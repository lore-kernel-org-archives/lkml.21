Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450219;
	b=dvbCWsucfBAaXoVkM9zMx+vvgDsgqA7asJNm12mMsBILU1ZdlbFqWjE566EyIJCL1yhy
	 UqoUbp3ZuoaZ8I+TMX+lJzxBZjM0oKcjuaSHBWZLg5oDRo6Qfu43BZFsINZKniU6b+IMd
	 DwFfGZimIfyZxjOVqID64n+mCbob9+WKYDptLw8xwE4xijAEItqOWgWVfJRQAEwbwE709
	 OJZmAZ0DvYyorSNjUG7ZC8qAZFvh75nCCsE2v22vDDUW7YUp9zCdbnSWUnU8BgsmvAOYn
	 2VtQhokTfxT73WULMKrb4Zp91cEC6SL+dGCsoX4rA/AHUUL0Sn9j/m4/motO213GX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450219;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KcyLeXbRf5ZwNM6pyIbBlOy0vqHZnITT+JMhe349PTI=;
	b=iENSNu3cH/8ylrRcJgohkrwmcnIx/UzBKUFecNQRQ2J7ZP06FZRjY7XYbF1WLVNd6pM0
	 v3Ll09zmaBwaW3h7jetHGxE4ZIbb2JkBDYaxE7Y1F/8XMPURBC3D0XD0DRIeI3w1VLOgr
	 4EYzyCOhj9Kh73U8o9frV9gldh8LvTQzyQ23dSxgFIAp7UZgxx3Ow5NQNDfsSFQexSRQ1
	 gjnprcTBzk++zfHNVHplU4aJC+FCJiZhXnGmVyJfifo/d+gpwaJQA9LmJ0ugUyWaZkNi2
	 iKvcNAIvibVWTi06uvsdxJVR9Q4lDc4ql8M8OdV7HnAQPghCtvUa+SzzArCF25pZi2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="V/Xdo6LL";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DDF606A322;
	Sat,  5 Dec 2026 05:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DDF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V/Xdo6LL
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BC3DD40E024D;
	Sat,  5 Dec 2026 05:56:56 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id PzBMVAIVCKC4; Sat,  5 Dec 2026 05:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796450213; bh=KcyLeXbRf5ZwNM6pyIbBlOy0vqHZnITT+JMhe349PTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V/Xdo6LLIB0HkvDRIN58wW5uiDW5LacIWrlnimOB7g3MYF5YGXAQIEJwMLlovm6lS
	 m90j7wyPfLZWzHAKlyHwqiqDqOxWIGYzncpVBFYBdlSUUGJUWYTC2vBBLzgUS77RyD
	 kf7e9T87xaLWJz8H5cOMozzM4v5jMO/4Kfi1i8RXbCm/A1EBu9ZOUpPquaVVgj4GBA
	 nwp6ocUYPhMpWjyfmRdh+H9ZAeIVdZOaNizCjdr62BF3wFMWx5ifUSoRgLyIzPbjNX
	 RB4tK48au8ct4QCVUssDxW9iDWUH0THMr8zdEYSd7IaRqFX+sU3jRKsctBlXIqmP2T
	 YlaQ4vv3LQol7Lg3CDY//vbJeowo6nH8a1vystcjmmg6WSOzC1O3gpF3d3NNHKIBTZ
	 BqjVFv5NYdW/Ztag6PH9ORN5nPLTGlHAXU2vYKSWQAaPsqSqNT3Ov+8ih5h12Zh7zA
	 /TUBtMZE9FEdGG7hHS4/1aOmtsKtnJvDvkfvWNYgknn9N751nPJPkpwNZQPuGQLZ23
	 m1fBAjFOUhNpd6EcVrBPQ6NQ+gkwW753iYd1DKgO+Psw5IP77Ky6mOey9NkpuMgr7b
	 ohinvJk5DlaRSiEG25tFb7pVqe8zL06eg5bIKuwz1jG9mhmHptVutE9+DrWi3q4YTC
	 1ZqifNadI0HK0FyMhbgI69jg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 31AB640E01DD;
	Sat,  5 Dec 2026 05:56:48 +0000 (UTC)
Date: Fri, 4 Dec 2026 21:56:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>, Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] EDAC/mc: Convert the poll period to jiffies when it
 is changed
Message-ID: <20261205055645.GAaxOnnRXnQ8E6Vfms@fat_crate.local>
References: <20261124-edac-mc-poll-msec-jiffies-v3-1-a377fda35aed@ahmedabdelfattah.dev>
 <CY8PR12MB729072D1314C6AAAA367C82BD1442@CY8PR12MB7290.namprd12.prod.outlook.com>
 <010001a20d6f15fd-e5ecc215-ea74-486d-89ae-59638abd8a2b-000000@email.amazonses.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <010001a20d6f15fd-e5ecc215-ea74-486d-89ae-59638abd8a2b-000000@email.amazonses.com>

On Tue, Nov 24, 2026 at 12:01:53PM +0000, Ahmed Abdelfattah wrote:
> Boris, you asked for "jiffies" in the v1 review. Is delay_jiffies OK
> with you? I will wait for your answer and send v4 with the name you
> prefer.

No, need. Applied after fixing it up.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
