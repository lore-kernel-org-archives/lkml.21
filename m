Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241798;
	b=C81UsxzVxaSQcS7maWO+gg7aB3Y6tsZxEoHLGbaw8rhWs7R3lgU2EFxN+oue+e2GGzoE
	 YXboszb2ShFDuiGWZZwzYJsmb9/ovIE7Kuzi1U2Pu9KycPupLR12obqpSub9i1KR/hGiH
	 VAjtmTZ5tP2K99nqOX2IGX0koeCu0Dj2HAx0Ufk1bdGzBgBQ3ctgrQPOrOvWfWas6lr3B
	 wTXemEAN2MbSl+r8341QB9QMju8osE3n3cyUSv7HeIUo6ZpKtooqeZJdH/OpoD7D1BZt7
	 Rs+mAy6yXKOsXyPm6Shl43ZGVYhbwewEHJvQLnIyZyaoJtuMdouXKpmGdvkahA4uubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241798;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=oOPFTsj1RkzddpJ8bv+vbNt6/zDBtlbIQ25I5bZ4Z4g=;
	b=zvGIBkY9reS0JyqF0xTihp2nHWmO+QrcD3tTlN7oKwvq6tQvAU871540BjjoO5/bsHBM
	 lKn3aR+Nj6Swdgy4z8qZQyK5XojH6auEncv+VFpMp6nZgkuKCkqnSV/XjkxeHSamAfvRg
	 YM9K3q2m5l+9oexBNUAyIjcIP2C72bRTYLz6nXdHkKafYnvIdASgIt6XDG1RxVJryW3fM
	 zLoxIaf8Y8ov9/KQgNzalvfa7RN3pCvrmEmQtW/HYJ5BlMEmmiFFvHBFkWL4/HcdPGOPT
	 A2aUdkKuYpJvfXp2H5rFvkNdQU2clAl9pQjOPVdlp/4Ue2l/oMZROBJF6ujRJFZdUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=fdUi4U0r;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D6C606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D6C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=fdUi4U0r
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 0B10240B2D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796241797; bh=oOPFTsj1RkzddpJ8bv+vbNt6/zDBtlbIQ25I5bZ4Z4g=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=fdUi4U0r0cYuF79lu6mjqFe3vx4qBfRj/JzszHkFzqWPcYbqGoOuc0NUrm8t6YFo4
	 rO5izO8QUSzL4ca404aQRcupXkq5oe7OFoJuCRKQ+P89PmM5CtbFuMdBLhUXpDRcXD
	 MPiewV8aQk3UpGbBUQGxp7PXmMrCB3MXo/3tXUqH6MSTk/k/XQtJs8Sfo3F7HyFgB/
	 2TglHcqNUy3zI74/lY/Dh1TcToSNL4j67crR5c2BKJLBrwqL8g0njBE0+icfSZDNp1
	 xJ52CeE4/Lq4NdMs7BhcbxipchSpDasnB+i8rKTaf415foLNzF1NlpVuyl7L3IV8LR
	 /7sEkHarcvC2w==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 0B10240B2D;
	Wed,  2 Dec 2026 20:03:16 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Zongqi Liu <13343032355@163.com>, alexander.shishkin@linux.intel.com
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Documentation: fix typo in
 sysfs-bus-intel_th-devices-gth
In-Reply-To: <58d68e69-bd98-4663-a53f-a52f8a7863dd@163.com>
References: <58d68e69-bd98-4663-a53f-a52f8a7863dd@163.com>
Date: Wed, 02 Dec 2026 13:03:16 -0700
Message-ID: <87mrqna1rv.fsf@trenco.lwn.net>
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

Zongqi Liu <13343032355@163.com> writes:

> Hi Alexander, Jonathan,
>
> This is v2 of the patch. I added a commit description as suggested by 
> checkpatch.pl.
>
> This patch fixes the typo.

For future reference, this text is best placed after the "---" line.

> Thanks,
>
> Zongqi Liu
>
> From 019f6e2d84c191f20418bb31656f9cb29ad39286 Mon Sep 17 00:00:00 2001
> From: Zongqi Liu <13343032355@163.com>
> Date: Wed, 2 Dec 2026 10:41:10 +0800
> Subject: [PATCH v2] Documentation: fix typo in sysfs-bus-intel_th-devices-gth
>
> Correct the spelling of "maintenance" in the description of the
> STP sync packet frequency.
>
> Signed-off-by: Zongqi Liu <13343032355@163.com>
> ---
>  Documentation/ABI/testing/sysfs-bus-intel_th-devices-gth | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/ABI/testing/sysfs-bus-intel_th-devices-gth b/Documentation/ABI/testing/sysfs-bus-intel_th-devices-gth
> index b7b2278fe042..c5037ceb0658 100644
> --- a/Documentation/ABI/testing/sysfs-bus-intel_th-devices-gth
> +++ b/Documentation/ABI/testing/sysfs-bus-intel_th-devices-gth
> @@ -49,4 +49,4 @@ Date:		June 2015
>  KernelVersion:	4.3
>  Contact:	Alexander Shishkin <alexander.shishkin@linux.intel.com>
>  Description:	(RW) STP sync packet frequency for the port. Specifies the
> -		number of clocks between mainenance packets.
> +		number of clocks between maintenance packets.

Applied, thanks.

jon
