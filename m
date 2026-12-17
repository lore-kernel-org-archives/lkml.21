Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530835;
	b=jJHGK1zrE5WjPnLwGudgMukgrPnv1zq9bNBfAD7buQEtuPQ30UjOTDyYYStNtm+UtKCE
	 yhxXh/d3unymWD9y9Xr+OQ4+3IRo4YoXI5/Tq33yTrlneus1egvSLRUurXBllSH4VAQTg
	 J96e/EyNOOxa2oGq/oDIjQUKoT/TWS75tnz5GOn5d3SqjmeOoJEzRRdwJFZNxfGpefdkq
	 tBC4UzuSIkR59bTDNjcsDySjuB+zHYX4M4L5vngYQ3xaX2wnB/uvaIPRqzfqQv6jNR2k+
	 1YsMmMqZJAMBr5qUDa5LhdwRYmqy4LZShf4mCJNd17KlbvNgMx2KtyRCHIaVhBJbwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530835;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7rzFOGQXKHMaqT/im/rAh5VxdHcNhpRUqZZTco7cjeo=;
	b=1KUP3fyTZs5Do2W4wLihmzAN4Nfmf9BCZmjzGdvhACZrH3QgTwUuJNhLZW26PkSNb2tm
	 AWKkc2TQL+N8Q7O6jjiuT15bvuVEXgenF0NOocXfzlrIaK/rC4llMRtKychXK5LrSKfnw
	 zcbplF/QCFUjNyz/ya4O3lVEFbTdByoisAbSptOU8GZ01yeeHPn4mOArggPP5wrQHZejg
	 Wlt83+deCL3BAkDF0iC8e12q4ktygkhaadIzChrWX8/g2poC7i5Hl8ryVkFOIwaSvfW7T
	 Q/xU1vOjFiwOXAgtOvXGFv0kswUWCdzxdyP7hLi0Dq9fYtIj0sN00BFuyecEmxSVtpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V76+ZdZK;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC531606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC531606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V76+ZdZK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AA2CEC072AB;
	Thu, 17 Dec 2026 18:07:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0979E60439;
	Thu, 17 Dec 2026 18:07:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 078E4103C1126;
	Thu, 17 Dec 2026 19:07:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7rzFOGQXKHMaqT/im/rAh5VxdHcNhpRUqZZTco7cjeo=;
	b=V76+ZdZKY1DptK3Iq/uLKle9wKQc9MbI/Q0hu6a46NLGD6sc5S+BqlOdAT83Yr0i9dFOKE
	H3R2oSd093+JFq6SrvTpkpmq0fI8jcnUs+eEm5/Qx7xwipKV5tRbuh+SDnset89G/OXbyz
	2AhxwPK2wfzz779oC8yUmzsIDHd+AWdhujVflloPiMuLDuA1e1yG7m2PGt3OfIbmkOIYjo
	jHKkd0/3g39bmImxfaGCcwwWJoqSAYP5unX+UKNfQQYkezp+xXZ+qsJ18z/1OdcBfoVZLe
	wW7+h/lz6XTBlcyAe/f8/2LafnkR5dokMOwVxxj+CCFLMGanCI9PR6bonn7nPA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Wong Steve <shyckless@gmail.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>,
  alex.aring@gmail.com,  linux-wpan@vger.kernel.org,  pabeni@redhat.com,
  edumazet@kernel.org,  andrew+netdev@lunn.ch,  davem@davemloft.net,
  linux-kernel@vger.kernel.org,  michael.hennerich@analog.com,
  horms@kernel.org,  netdev@vger.kernel.org,  kuba@kernel.org
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
In-Reply-To: <CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
	(Wong Steve's message of "Fri, 18 Dec 2026 01:56:10 +0800")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-3-c4688fefa57a@gmail.com>
	<87bj6l9tr1.fsf@bootlin.com>
	<CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
	<874iccdjbz.fsf@bootlin.com>
	<CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 19:07:01 +0100
Message-ID: <8733rvdbne.fsf@bootlin.com>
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

On 18/12/2026 at 01:56:10 +08, Wong Steve <shyckless@gmail.com> wrote:

>  Hi Miqu=C3=A8l,
>
>   Fair enough, I'll drop 3/3.

You can try another approach maybe, but this requires a wide human
understanding of the problem.

>   1/3 and 2/3 don't depend on it. Can they be applied as they are, or
>   should I resend them as a v3 without 3/3?

Please resend.

Thanks,
Miqu=C3=A8l
