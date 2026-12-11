Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019663;
	b=tI5UXzyFoVXFlFLtOWs1qsbOIQhoU+GELutJy33nhCxhUCZrFvliYj4IIb0OaGgFG54U
	 dOtAx+Qy4II98Yy9ufXaAxw6tTLiBG9CiU/+ib/Q8yUGvg7ILO1NGRQW+87zlT6cYEAPF
	 Zrwocn+pUtNyzPvAZvDGxsX9D79mP8ZbOdYwDw+h/hcC1N1ABM8hy21BEemnSoSlgxbXL
	 8E1pfvU4H6gYHwtzSe+W1g6oFzGtVLazS34NNuCKeyi0NKn+d55nbI21GDmoarO6Ke/pk
	 KnbUadKog657AOrSkOaisqwGywaqsA7/LQeXRZww634dGesAOP87DmjLjxQV7B71rTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019663;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=UekhTZzi+vZ17FHNrdzasTwLLpKQl91ySLv5VijRKuSi4uqM3Nnu9VQaSj/c0XJW/i9G
	 9OdRfKtZEh7+5ST3CVS4A9XeP5A6xdxcyN3Z9Y+8Wq+8Z/SWxWVo6NUlSfwBakPSoo6JC
	 tdXy+82/JjlcbSS5Gd3GOKtrM9pEDhJsLHekW/ZfGgWkMIHuJAyFBkiKhmO6Gt5IOhEvy
	 RFE7dt7K7GESfbiV/84UfymrqUt5lXd6NbmhEpFq4k2I/y0MFFqkUThV09QMvNmpsmEBb
	 Ct31UPoWc9mpypE+f574BwDuw6vP6XFbEO+m3ria/xZLSRJVIDgiUWMI0p4ZirQbUqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b="HO9x/PDl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.172
Received: from mail-200172.simplelogin.co (mail-200172.simplelogin.co [176.119.200.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBF8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=HO9x/PDl
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797019660;
	cv=none; b=IWBgnjuiZ0S06oZVQnXqFRz1v0Z5rnZWkRVP+ymJAGWz8nAAVtANddtkdWX5HUluwsgOc3LtgEfHjU/JfkMw6iuCppB3gpPbke2Ov+j5QQEs1r3j4tko8HaNUHGlCJOdrrOw3kTRQ3LpjzhrTmNRwS2u0a1vcihTKa38FlazJUzodVRpu5Y5q1X/v9IBJIXBf85EEmZe0ig6mfxxPSwObZ4c5C9EWve80JSEX3sNkpkcf8X4H7VV1Iyk6y5D7CmhzM3ME5ywA4Wq+WmcdvQfNzV9eBNgdxh8PLB+VzVEXIhikfxFHXDzWcl6Tvwgt4BP8SyomzH/060NvWalXnrJrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797019660; c=relaxed/simple;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=2bPAABqDJLqO+2tnXIuQig4f57kyT+qvCAuDBhydhLu5vrXLvxDRx7bDHnB8D8hMiJAkzxN91P3aJuzj1kPMlPGWUni6/tV5ZLIhDYl/WsPgXn/4naU+1USfmBsiJfHM3SM+AnaDd7c6fsy8u8+1W1vSla/49cE5fZo+VJltXFxZPQpF/RvOtd1hBWQHqv+hRFZ6kCMOhfNA6y7mPqM9XqdkfTA2LkdggWE6ZxuyWqrN7WifigsRBMPYNkuDE7wOwVOzpKXdszXJA07XU3OzKvcpVmlTl7VNIw8RPwNqbu4fx9pwiG7hwrjW1mzY9nXYSKyWaKu+X1RenJqcGfU84w==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797019660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=HO9x/PDlXFKUq7CvbesA1Wk7xK3wA3n2gbmAiJiZ6TXAQsgUgLQHpCC/EQ131ZyRSOBVBJ
	DybBDCJc5rO87prEkDribZKtr0xo3L94xRN1SC5vpNGDv0OYu8YsNlxdB4RrSzi+EtK4aO
	g+uuSughTKkfIfu/FZ+EDyLGG9T559c=
Date: Fri, 11 Dec 2026 20:07:30 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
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
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179701966063.7.4608772741601792994.1853951449@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1853951449
X-SimpleLogin-Want-Signing: yes

> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
> 64-bit hardware? Is this even consistent with the current Debian
> advice for running their remaining 32-bit builds?

I needed to compile something in a 32-bit environment for testing.
Incus was handy for VM setup, but always uses qemu-system-x86_64 to
launch it, which explains the 64-bit part. And I bumped the memory to
4GB since I knew x86 supports it, an I wasn't sure how much the
compiler needs.

Presumably Debian should support that since they ship linux-image-686-
pae kernel "for modern PCs", but I didn't immediately find something
more explicit.


