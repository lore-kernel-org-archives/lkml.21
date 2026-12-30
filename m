Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618116;
	b=JWwg4sfnta7Mkpap3KE1xNSnaGN26vbyD+U+LQtZE2WIqfcgZ006k6LzUIhbv5yAAoMn
	 GBpzIIa3iKxL58/fvYM3zAHhfGI4ueAitt8rp4qq+XSwgK1+F6f9BrI58AtOYg12pHsQ/
	 EkskfSwRHi5uQhKtjNUb8ul0Rov38Jqc37qXZLtcek3+nctX/s1ZEWzjp1HGXH3iCdLF5
	 Z1bO+s0B6Z7oNfRQ1b4q9dTRxcxpeUTKLp+DcwkmZIBWrm7ZpOYx+aQzGCGNe8pk+7l/J
	 jDvbMUdtV0ZEj+HF5nBGRTUAKWjx1AEF4EJ1XpeuNJHkWQpNdSzHrJprqXEGQMxqfSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618116;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=9wEOGPG8QSqaWvgS3vXdKgh8SIO4kSVHwY+Dxx5qhvw=;
	b=JGuhecE43cZ09nCj4fq4lFXez6a89TaSdjH2Q5up4awjVwdIisrcpApSq3CiWbqoG5kZ
	 /4NYqXtB4BUs5TrHbDMioSXtQufZTGTpgCB71lom2b2rzyXps/wyrp+ZQH3wROnfmd5x4
	 LC4eB7v5Bn2plmF5UfFoTjwKHgE92g/NWAqIJdKqNzr3+Vf7A241lCul0u+Sc7kUTTQow
	 QUB1eguGz/w/j2Cn+NpfhcZjpTgdNhgA3wpLYBLyDwo4jwrkOuP8gCWvFVQgQPVA/Ecb6
	 QqvfM9ukA4fougf0OZvPcqSyQTgeCwSJqVcmA9+HQIJjFi7OQpRMkQhhXyxqSfm6UeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.149
Received: from out-2z4y-a149.jellyfish.systems (out-2z4y-a149.jellyfish.systems [198.54.127.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B968D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B968D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjPc5bznz2x99;
	Wed, 30 Dec 2026 08:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618106;
	bh=9wEOGPG8QSqaWvgS3vXdKgh8SIO4kSVHwY+Dxx5qhvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HgYqJ4Ias1eKh5tJ4zQ0wXwjvZKCLw6tboUurXB0CUCwW2cvYQDts8lZOQwO93/5n
	 5O2ocvB0yPZfuOH9uQ/YqVahZAw0NTjKEXJTEnEcP2lfQp9rVkCTCAq9UaZAgbm+oS
	 2yQhedLYXEgxjJe6jhrXdtdhzhluBEZOUOKQyFUva2y/WwCmF5I1bQf5U3oUcLQSz3
	 Yng1/8xXwVgu6qISAa40vmUrb6c6KPaekR0hrTKvAZ304dtJRW6ieIV6JuIxL8aGuB
	 pRNHpbqUzc5ZR8vizcb2c/VXR0o78SyUam7UuFdFi3xZmcRsuFzJZzQqi+37S+LPAm
	 mT3nI6jwd08BA==
From: eltavine <me@eltavine.com>
To: linux-mtd@lists.infradead.org,
	Shuai Liu <847807867@qq.com>
Cc: dwmw2@infradead.org,
	richard@nod.at,
	linux-kernel@vger.kernel.org,
	syzbot+0727f46a0571de01bf93@syzkaller.appspotmail.com,
	syzbot+48f2d47f83a4c223ad14@syzkaller.appspotmail.com,
	syzbot+e4484dcf0982d86ca2e1@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] jffs2: fix kernel BUG in jffs2_sum_write_sumnode on empty summary
Date: Wed, 30 Dec 2026 16:07:22 +0800
Message-ID: <179861779121.49196.5061084126336969837@eltavine.com>
In-Reply-To: <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
References: <179393007518.5660.257036208046697688@eltavine.com> <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi David, Richard and Shuai,

Shuai, thanks for testing and posting v2. David and Richard, could you
take a look when you have a chance? I'd be happy to help with any
further testing of the empty summary case.

Thanks,
eltavine
