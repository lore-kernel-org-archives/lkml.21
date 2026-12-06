Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581891;
	b=B+5r4zulob7x4w1ebYXTzGoBgj16mN7yqm/3f3GyLoO8z3Xd+aa5kmy89eP3gXikTMKq
	 cSjmNIsif2chCo3dMO5rEs82rCoOf8axm3I0dEqQg/X1IVDMF+itcOGKG0LlJvstKldw+
	 jx4O2RXnXxWzu+Dj9kX7tuKBKAxfwWOB9FVDZJvJU5TKqoPc774gwljOEXYqsQjWDsPNX
	 jQ/LqkeMkenm8mmLwpD/sphovKptLflSLuW6zasFTtpfVe6JQWlGVNnHiMcU+ypZlNZtO
	 tTyG21sZILpNO/mfB20AbmJBSzsr6sWDzwCNZecsaZqtjxJtQRvee/+dhuuOyxV561g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581891;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rseKd5kgOvGOYnV10cUumh5femfWJEzZj5GjDe0Vpow=;
	b=PfVAYT6wijdwMglKcKvLN4FqAgXW6Hn6lU1QV/C89uCGMLSbQVk7K0xvxgKCclV1k/s8
	 ZBmZ8ZqauLFL2Vhnin4IEaenxJCrJMK3eyW39CbqhuhloxVYql5lPR8ff2euKwFnNVY/E
	 0NvZ+IPFRVNwydwEO0inYtLfLRClmaI3asQef/nJeaWj24WiBYBglNPLxT76pH/Ub04d5
	 aHAapeffqKXeuqn+m3y3neYiTb205u52agi334IcDxvZzwrxdi5Y+nJxjgylRRpqbzeHD
	 o6B2Fw0DMv/Z7RCDz4w4so4BhyTVTb3a+aCrUkxiaArUMcR64nAUUnKo8fWmM/y8JJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=aQggx5Kt;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BF0606A322;
	Sun,  6 Dec 2026 18:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BF0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=aQggx5Kt
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 45E8C40E023A;
	Sun,  6 Dec 2026 18:31:28 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 2htrStXKPnkb; Sun,  6 Dec 2026 18:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796581885; bh=rseKd5kgOvGOYnV10cUumh5femfWJEzZj5GjDe0Vpow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=aQggx5KtmPjoJYvF+rYJZlrpTjMx8EY+YVHi6KLMACShR3MQLbIEtnnyJ/RzXZN/Z
	 zG7fTBbCwcxtLzJZhKWomEj48fYw6W2jSQNeoP4evAUtkC2kRFMsRMGpY9xuZiqwcb
	 YXM96MyB9CV++U6YgCuR8q4IAT/wnjpyDxkJVa3jiUfTeFcORuJpAQiXO466p36tGu
	 H93cSDQ9n63IVEArB03xksWEzmbaGkFP5ns6tuv7eD8TKr4VNb/6Chdy2c8mQ90PQI
	 /Jd0ASQJi4GXlFUz4ZtIsGl88UzNiBNct8UaFcgR1CvIGXaSd3s479FrV35L2+xyUh
	 vcNe1BUhYxqyVADbbJFvphHAsgnPEPZb7k9Zg/8UjaJDirZLN5hzlrF/+5OxUUc83X
	 xDgQN0D4gOHY6gkXUO3KP0o/ZcaFSJNbFvtGUdC+zQv0WpM1fMppIk2zwo/lNxoM8r
	 jBdzgFtGTBnYzaxNNahpVSnTZC57DAPrFgeaNqXoAjHiQHH83nn5fCyl4Tahr4ap9/
	 sDOHEu2hviQvWYCurSejqVJ6CsXUplcaRqzsPzlON4c+yYHfp9Sa+9tBluWqR9rXfB
	 8zut4f6MoB04VgzCZa1Kb8cCYhaVGZWXVKc3JU5Xzzm5wXXhcd6FzQxOqF4OxYXdYY
	 6KnUQqyhREM+J2Mf8+qGv1h0=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id AADE440E0222;
	Sun,  6 Dec 2026 18:31:20 +0000 (UTC)
Date: Sun, 6 Dec 2026 10:31:18 -0800
From: Borislav Petkov <bp@alien8.de>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <20261206183118.GCaxWp9hT_xo2vX7F9@fat_crate.local>
References: <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
 <20261206142821.101-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261206142821.101-1-chenaibing@cmss.chinamobile.com>

On Sun, Dec 06, 2026 at 10:28:21PM +0800, Aibing Chen wrote:
> Please drop the patch; sorry for the noise.  I will be more careful with

I wish all new submitters like you would be more careful and actually really
test their stuff before sending. And if you don't have the hardware and you
cannot test and you really have analyzed the warning (note: after I asked
- you should've done this *before* sending) and still think it is a valid
issue, say so in the commit message so that we can find someone to test.

I don't mean you but we're swamped with what is mostly bogus or silly reports
from people who use AI now to send a kernel patch. So much so that we cannot
weed out the crap from the real fixes.

So I'm saying this to you and whoever else reads this: if people don't slow
down and stop sending unverified and untested and silly patches, maintainers
will start ignoring them. I mean, a lot of maintainers do so already. This
cannot scale and will not scale so people need to wake up and smell the
coffee.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
