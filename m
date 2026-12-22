Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902952;
	b=2J+gLZ8kqjiFuHuU7uXlcdfCrOWivRgEhXhR0GPkxvlJs2bBwwSaNK/LaF5fQeTHtId0
	 r2ryh06mgD3IbJMAABv1yRdGR4e+cWLjKNAurp+Y/DKEqQ1Pf54oPU/hBRGwnhprpYLfn
	 FCW40IZxVSpzHAt0RQqh9kPjvDfagfwbYnWFHHzcLw9i19YGeCvmCZ4dxtCxN+CDQAPTg
	 tpj0R+Kd0XM0rgXWFPK+m2YGy7hWPumpBWQFttPmYLatT/w3yjT4wcB24yi5S+54jXSNr
	 PLjLqr5qBchTC37nLyMCDk84TujsZYJp6UjqNHc/xyfwR1yF8PoGRv43PMf7TpnZonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902952;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
	b=T18ilHzM5HBc3UN4BRhiw6NJOapaP7yivwy1eD6Pn61BxnNs26tPn15blO7CWSGTTV8V
	 toPvNm9FIn2YQGEa6UJTrLUZDTJTdJShhXht1JHuD6ydhGUs62T3msTIBUsjK1QErn2tZ
	 NI6i6Qqq0moIrZjBWttx6w/hTly8vTm07CMMXHO5LzNizTCB2imi0Gifg2swRvUOaHB5l
	 YOJoXLRMVStoobOTkEGOHDjK3tT2a9b6h6l/5c0LCNF1myZeTIztMFIYuyY9u5qs3tpVv
	 IStPj8/ApHwSkcNwYSZwCGXf6kjICkXx8BcEUsgYOjD/+js0fAJFsUzgyL8eDezYkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lefteros.com;
	spf=pass smtp.mailfrom=fe-bounces.lefteros.com;
	dkim=pass header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=QjECfoQV;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RAWs877D;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08F9606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lefteros.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lefteros.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=QjECfoQV;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RAWs877D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lefteros.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-e48e289c54; t=1797902950;
 bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
 b=QjECfoQV/PBd3h4kwzo5gb8glZbGE3A9aKPaaDWTVc1nyDWNlvDA5Gj5IrjSg+sqREty5ryxQ
 H3ZliD9Oz1fgSIHpqLdcc3bpCPa9f6mvZ8KZyRWFa6ubgmXnOKTkU/tdxTjnk+QmsQwYG6wJkc6
 X4q4VEpWPSCN6nX/ILb4jDg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1797902950;
 bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
 b=RAWs877DjwGS7fsYMrdVBX+BS0+dKEZLHQyGArmgn7IveVzKSvuzipLc5qZSU3fD3YQ93PQ6u
 5THyr4xkAFCz15PuEf8XOGzHwCcD34r/h0JyINMUMNYtLoq0qQS5ETnjIaGcB7Qs5M7dYJO+JxF
 aAxksHFNSwwSMeC9XTcIXn8=
CFBL-Feedback-ID: 6b29d26419735296b14b8def:ce11aedbc251f67f03a028b5cefd7b19
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b29d26419735296b14b8def
X-Forward-Email-Sender: rfc822; me@lefteros.com, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lefteris Iliadis <me@lefteros.com>
To: Erik Peterson <emcp@enser.io>
Cc: David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 =?utf-8?q?Cl=C3=A9ment?= Perrochaud <clement.perrochaud@nxp.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Subject: Re: [PATCH v2] nfc: nxp-nci: i2c: Don't treat an interrupt in cold
 mode as a fault
In-Reply-To: <20261221-b4-nxp-nci-cold-fault-v2-1-017a4c58a2f1@enser.io>
References: <20261221-b4-nxp-nci-cold-fault-v2-1-017a4c58a2f1@enser.io>
Date: Tue, 22 Dec 2026 03:29:05 +0200
Message-ID: <179790294582.3756514.15323874697958384323@lefteros.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

Thanks for the v2 and for pointing at my patch. Yours went out first,
so I'm happy for yours to be the one that goes in, and I'll consider
mine superseded.

I ran the same code change (only the comment differs) on a Pixel 8 Pro
(ST54L, nxp-nci over I2C) when I posted mine: 100 of 100 plain power
up/down cycles and 41 cycles with RF polling running at power-down, all
fine, no -121 read errors and no timeouts. To be fair, I couldn't make
the original wedge show up on that phone without the patch either, so
this is a no-regression result there, not a confirmation of the fix.

Tested-by: Lefteris Iliadis <me@lefteros.com>
Reviewed-by: Lefteris Iliadis <me@lefteros.com>

Thanks,
Lef
