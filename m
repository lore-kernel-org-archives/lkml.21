Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013425;
	b=uNj9kuJmrsS4RdvqeNvr6nCzYjEREmpTTph2myTZnouo0E3UGlq9/eNanBx80lWG78oy
	 MfENUzncTa/9wsqyUHUWB37NW4BMURUR0zNTJMSguO974VLoSTVUgQ4KzisID8OYhISoq
	 I4sdO3lSyvSfUxuK6aHiEqY9SfeBvDzH+uMpc+0p/ixYxSOIB8OE0wHkFFR8wW3pr+Trw
	 mDfU6DRoz/45Em8PjeqX1DX58Ly1hO9QYIZHAHKol1KOQTr3nLC8JOC1PalyIJF5FaizB
	 AmSMA5X/Nji2ChLtZvbkGwlXfy0KiQ5aDisb5neW7obDDlbYU47YbprSRvpCOHZh/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013425;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=cIwidCCxTk4SiyhK+tLd82ReW1hXnqjnENRg4pfGZBg=;
	b=MGGbDH1woHzTGpgjTjXejI7W7fcV1Z/r0jeuL1DIGMzMltpKMPbo9WWzOgkItqmjBV6E
	 kQpGchDdZ4prFj1GvvPFKtkyM8FvIXBOnJHUNe5KgBetDU9Pxxf3jfhe4vaU04LUGldd6
	 1Lmz3abBCibuHBH+dbzzaI0FZ1Lkq2GHP428FCAoNZuGWvG0udv1AgUADQxEW6hL7ZH55
	 lEUE3MAOx+pq5jKOOEl/XViAPgHK9/EzSpaJ4XyVO0I67iRMxRViKCwEnhYQhIKQ1hwox
	 6DSX7o1zzMvyfJhSqbALU6c2jw6j4dttK/9Ws+GMrJzlmbTHXqs5wAbAaOLRRnLLgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=FKfjngfq;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4256F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4256F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=FKfjngfq
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvPn90HCbz5BNRx
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:10:21 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvPmw4rnTz5B7RN;
	Wed, 23 Dec 2026 16:10:08 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798013408;
	bh=ydT+H4kR+/UpKMUfSY7k2v5jTvWY2ytAJU93wHKOvd4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=FKfjngfqVDUgvVEMTood6RFbgroS8AP1qF9/XUAKcR/Maoj29nZJOtlDtzIY8xDab
	 qVkp8ZS4IznEiX+8cHMwX2rLfvSOBXQfAvl3KsqblmFdsyQqL9bz4xrA348LbK+A8t
	 TxNwzXZ3KYYb9rd3fiZUF020+sTzWDgfESrlIgv9Zm1IcdhhCXlsBeuhWVNkfweMvd
	 ft0dHLBJJKz3eGvyc1/6vugQy0wmggrZCbrGZTy+NO1/yvDwEZgyyo/G76PZY/2AeY
	 Oa5fb1fTJtp1/0YAWveD3SPZCSC+ITkNNfWcvu4fODhrzzrInrfJh76xhxazcvLcXC
	 9P69NMsvkC+nA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BN8A2dJ015859;
	Wed, 23 Dec 2026 16:10:02 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 16:10:04 +0800 (CST)
X-Zmail-TransId: 2af96b2b81dcf58-1efb2
X-Mailer: Zmail v1.0
Message-ID: <20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn>
In-Reply-To: <179750677183.120437.6214198827388922203.b4-ty@bootlin.com>
References: 20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn,179750677183.120437.6214198827388922203.b4-ty@bootlin.com
Date: Wed, 23 Dec 2026 16:10:04 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>
Cc: <richard@nod.at>, <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <aambrozewicz@nvidia.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAwLzNdIG10ZDogZml4IGRhdGEgY29ycnVwdGlvbiBpbiBwc3RvcmUsIG10ZHN3YXAsIGFuZCByYXduYW5k?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BN8A2dJ015859
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Wed, 23 Dec 2026 16:10:21 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B81EC.000/4jvPn90HCbz5BNRx

Hi Miquel,

> Applied to nand/next, thanks!
>
> [1/3] mtd: mtdpstore: preserve retained records when flushing removals
>       (no commit info)
> [2/3] mtd: mtdswap: account for the swap header page when discarding
>       (no commit info)
> [3/3] mtd: rawnand: propagate raw page read failures in nand_read_page_swecc()
>       commit: d759c32ad7899fe66c9a371e78ed150ae3184f3a

The notice only gives a commit for 3/3, and as far as I can tell
mtd/next currently contains only that one.

> [1/3] mtd: mtdpstore: preserve retained records when flushing removals
>       (no commit info)

I'm not going to send a v2 for this one. Adrian Ambrozewicz's draft
covers the same detach flush writeback, among other zone-reuse issues,
and he plans a proper series in January. A second fix for the same
hunk would only get in the way, so I'll leave that one to him,
including the non-divisible record-size case. Please treat 1/3 as
dropped from my side; if it is already queued somewhere, let me know
and I'll make sure not to duplicate it.

> [2/3] mtd: mtdswap: account for the swap header page when discarding
>       (no commit info)

This one is independent of Adrian's work and still unfixed in mtd/next
as far as I can see. Could you take a look at it? It still applies
cleanly to mtd/next 714477f6119d and to next-20261221. If it is
easier, I can resend it alone as a single patch.

Thanks,
Shao
