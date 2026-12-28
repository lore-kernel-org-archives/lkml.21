Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475728;
	b=lwqD1A7AGCtiwafQ2ghtWb09GHI9Xzxo65kdf86GmYZLVuo+Bz/atkESmGCpsU0SeO1U
	 ACKPCDon0O8s6+N3fFM2Rb98y1kp1qSy9KN4BMTgq46OSovC3ZHbgTXb0g57cW8BwizuJ
	 GyT3WovLBoi0Xvsu2Qqs2CF/lpy6mWhPmNOFuH0abiSyHWdqmiqgBn4S8PLLbQ8TjRn+M
	 fJagHRpmN+Yql4AhlB2zEED1Ww8ZSuyG9FFEEk8d+kxkP3tjuoeBifCJoof/ngUUcKIsQ
	 Mx/b9xOfH6F7Ux1ar660Zzg9WOHIB+Tmi0dlXWR3t/ESKskpGmllkSKc1tzj6GIF1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475728;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1TGmeI+kCH1Qni8H1PriZdcX84euv7i4PtmPijiEuik=;
	b=NtYQDg/1EH4UuBHQUqc+0Byy7AsFr0r5nnc/pESVX3GrQ9pxHNIH3BBGqxd536dcObPZ
	 /FMhbTY8YVxzBTYKVCm6L9edwdwDwzJpRfi0euWWbpDrcoo69/KHdYqvq5RGFgR1ZcSJ1
	 pV6GaezyJj/5bjDMCWve8e9wntBV4n5IcJOy4MdzcO77VDfRTYSaqmC8NxEAuf5XV4ZAt
	 1YTU4DW8A1nPav8ezsGC++453emA3pVvr+cZsMi2DDa51GxD/qK7a9D4ME7vJnCbenwkM
	 InT3PTobLpvQLfojvEBTN5YfzaOimB+BYDWZK+pqL8ztVaj66fYnmpeoq9VNpcw0qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olxm1tlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B4606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olxm1tlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2BF1F000DA;
	Mon, 28 Dec 2026 16:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475727;
	bh=1TGmeI+kCH1Qni8H1PriZdcX84euv7i4PtmPijiEuik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Olxm1tlghjurtqRFVlVslM2Pnt365tUWXhx4+S5KsSwFnizfXmrnfUO8UK/qbSQSs
	 eH9voXNXOPi26sePmAN31Zd3xp6EWonAs9Axu+BtJOxXR8YfxHnwBV35n7PFH2TgOy
	 gFz6/G+RbbWQ771Jd0aq35mGbXXMhW2w9lgeM9BeqCyXh0prSif/GNqvZf0QB2VYpw
	 fcAbX9PE4+sESGnYZycAxafUQRVplq2Tq0ejMHcFWQcKf4VDpEBKnEVGa7BXmGOHue
	 2n2G9aYoadxv7NP8SRc+fZKqJ/35FsFcC8YJnl+BltXUx/lcVNNA5Y/Tu1fwuE9P+R
	 1bLg/kOprHf6Q==
Date: Mon, 28 Dec 2026 09:35:23 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <20261228163523.GA1723001@ax162>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
 <20261220075925.47b4482f@pumpkin>
 <f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
 <20261227145240.10a197ca@pumpkin>
 <87fb5240-b099-4a70-b3f9-85b2ad8c8696@message-id.t-8ch.de>
 <20261227180931.34a4f8b2@pumpkin>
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
In-Reply-To: <20261227180931.34a4f8b2@pumpkin>

On Sun, Dec 27, 2026 at 06:09:31PM +0000, David Laight wrote:
> Hmmm... godbolt doesn't have a clang sparc compiler and I've not got the
> cross compiler downloaded.

You can use an x86_64 clang with '--target=sparc64-linux-gnu' in the
command line to generate sparc code on Godbolt. I don't even use the
architecture specific variants, I just use x86_64 + '--target=' when
needed.

-- 
Cheers,
Nathan
