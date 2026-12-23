Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038524;
	b=X0rSgWv/iUNcZ2g9pN4R9ztXNzTTbwVRITe+JZ7jaBh/Y2gCKnoVfZ6NFcqc3kIqtB3a
	 3RMaY21fntwDtJDQRO4z1lH7eUhRnbyKvOdG9jJ4KDMzAibYcE8Hm6vo23JBLdlgTwaMw
	 fwS99lxdVpeeHXIEI00IJNB/delCmRadN1cUyAloFh4VspUSVyzZJwF6zJfnbRXFl9uKi
	 i3EMiWE3P8dmOmRLkVmpT0Q6+QvlykMLAAFs11XnGZf+stWNOlpNxEr/Ovp/IUnZhyb4t
	 dnVZ0ucfDpETLqXOFRuYsKdj/SRYEF2XU6IKpNjTjwHmwp6ILI+JMI0b6vpKjHeo2lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038524;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Hpvj48+4sl0T5CiHpNfTty8uMd33VeLDWqmAaNUl2Hc=;
	b=BQyEXkqehhl1X8+nv01Pppelna/0rKh7jjWWN0DtyQsNODwcEoTIxl1c0xhBYioQq0c0
	 BOaVb+breaB7u5B7iR9a3wvN7GovS57/z9o6vliCSgKGe3uc8+ZhD5THPiIKwBpnzyE1q
	 GDb1/kKqqjCuqbg6B+W9gt7CRyHxr86xQZKl2zbteyLjZcxLXl+uvqb6OqZggiZ0jVXQo
	 wqtmHXG1RvEt0M8r7HDemw5AcGTG6JnHT/cAY8U7eXobFIzIH87+eNXwjd8jh5SKCKGkW
	 dMjSG9Yiwy13W/B/stkT0uto9FUzlBkpYPCLztC1InDgulAEvasgh7KaHzqoDBmic3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QonuoKwC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775EE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QonuoKwC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 95453C0D609;
	Wed, 23 Dec 2026 15:08:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 528C66088F;
	Wed, 23 Dec 2026 15:08:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 623E3103C1210;
	Wed, 23 Dec 2026 16:08:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798038515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Hpvj48+4sl0T5CiHpNfTty8uMd33VeLDWqmAaNUl2Hc=;
	b=QonuoKwCmsmmFCWxUm78HTQCy5OxZz/W3yReXwBddB8OBlp9eoMVPECu75YJpJ1bvlUqCs
	MpZUS+r6QFtE9MPr9z1DgNnJouCYBsM42LO77iffoWO3Q0PN4txVHDYiJKedlXEPnggNKq
	qayleqMAGfampStq450aRVk3lBtZf4pheU6xo+0+G9gioar62fWHwidVkqwLqiMBxHZug4
	9Cg0WPsF8C3Lbic32xullZcQBd6+0peGLCuHTyM/RNsoCxCvwl+koP/nSL20KxubejwW6p
	p8Y/3iivmEwhc5TWP2apsF1ZnDhXuxgCwxU3vIplO7N8JHtcry+t1vUrsCXoDw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <shao.mingyin@zte.com.cn>
Cc: <richard@nod.at>,  <vigneshr@ti.com>,  <linux-mtd@lists.infradead.org>,
  <linux-kernel@vger.kernel.org>,  <aambrozewicz@nvidia.com>
Subject: Re: [PATCH 0/3] mtd: fix data corruption in pstore, mtdswap, and
 rawnand
In-Reply-To: <20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn> (shao
	mingyin's message of "Wed, 23 Dec 2026 16:10:04 +0800 (CST)")
References: <20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 23 Dec 2026 16:08:30 +0100
Message-ID: <87qzf8591t.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 23/12/2026 at 16:10:04 +08, <shao.mingyin@zte.com.cn> wrote:

> Hi Miquel,
>
>> Applied to nand/next, thanks!
>>
>> [1/3] mtd: mtdpstore: preserve retained records when flushing removals
>>       (no commit info)
>> [2/3] mtd: mtdswap: account for the swap header page when discarding
>>       (no commit info)
>> [3/3] mtd: rawnand: propagate raw page read failures in nand_read_page_s=
wecc()
>>       commit: d759c32ad7899fe66c9a371e78ed150ae3184f3a
>
> The notice only gives a commit for 3/3, and as far as I can tell
> mtd/next currently contains only that one.

Yes, because it was ready and standalone.

>> [1/3] mtd: mtdpstore: preserve retained records when flushing removals
>>       (no commit info)
>
> I'm not going to send a v2 for this one. Adrian Ambrozewicz's draft
> covers the same detach flush writeback, among other zone-reuse issues,
> and he plans a proper series in January. A second fix for the same
> hunk would only get in the way, so I'll leave that one to him,
> including the non-divisible record-size case. Please treat 1/3 as
> dropped from my side; if it is already queued somewhere, let me know
> and I'll make sure not to duplicate it.

Ok.

>
>> [2/3] mtd: mtdswap: account for the swap header page when discarding
>>       (no commit info)
>
> This one is independent of Adrian's work and still unfixed in mtd/next
> as far as I can see. Could you take a look at it? It still applies
> cleanly to mtd/next 714477f6119d and to next-20261221. If it is
> easier, I can resend it alone as a single patch.

I don't remember why I discarded it. Please resend indeed if you
consider that there was no comment to address on it.

Thanks,
Miqu=C3=A8l
