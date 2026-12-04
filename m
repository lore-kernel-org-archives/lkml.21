Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421025;
	b=2JG0TVlzJYQiQlb2JK+12noBtJ2v75vkewdtTv/HrEXB1ePDsO/5lbWA4tq9EOkxHPEB
	 s8RWvrchLxg7Dya8PxOi0kweGdHkXc/Mhvn5lst/Otyl9LbceYX9mlPbawp1/lXZRdKW8
	 s7L+5NRLFL2wGPCVn+VVcil+lUObcivMa0NeU1uK43nkPPbDafrjP0iM1N4l1mfccLBDG
	 l0wHKrWG5DukBBGFChcOYVwYwUJZOVBvt8HEeGfSmSGzj2WH+7FjsK0ZIpQgT5lFy5LY8
	 1Js9kpjEu+zqS9b6s7usy4g1MEu7XEVryOecxZDA2wAKCiaIif//2TGjjJWIUkCk1xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421025;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=xc0mgalFAEKQJ9OfF1VBfESP0+IROSgSsQqQPHpQ6jU=;
	b=1PvdQ1NSQLxeN2Vz8n91pOx3aUrA2wItybX+fjepyR2o9JVx/n6EKB7g0tMi2tKuOxMm
	 TvS2xdh+9WohpVmmHGik95FBcghZ+J7+ZyTeTbRY8rcZ1flFEs9IHXhZ3D56O9gqHwqVv
	 JPa1vVP7/TwEUi6FHUN1EMJWCh9YC2TkZosa3YIgjk4HCA21R3ZWhwIzEoiptyjSyU7NI
	 /H7OXNLaNCchvaDryqzvUSBc8bVBuyuLhoz6UCbnVQYjbs/FWRJyBBeUrtYeXTP1RxNPe
	 kST9nD1ohzqGfc0q5tX7zcr2VJxMda5zMSqKSEEtWTSAA9aTlO2l2H3afp9Vo4u2ruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X6BFzqSN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E475B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E475B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X6BFzqSN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9E1441A1963;
	Fri,  4 Dec 2026 21:50:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74761603C4;
	Fri,  4 Dec 2026 21:50:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B210811EA17C9;
	Fri, 04 Dec 2026 22:50:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421018; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xc0mgalFAEKQJ9OfF1VBfESP0+IROSgSsQqQPHpQ6jU=;
	b=X6BFzqSNtC/K9UdTkLHr+YWv5T2NxI5z7j9mPeA8ZePLcV9A5hBAq2QlPpY53nS8Zvfy7X
	O1/yxrjXp53tnx+ydA/Y2KMR972Mo3w4y+dwghDCe1My4mz3CA+GcYAiO6GWaoMoFzZWnh
	C/A6uxdpnPTwvkByB4vo7htWH5XtEXrXyjUmpkDWlNK1rIQm8j/TmRV2eijaiBH1oMElx5
	fMkLGejMsAZOHin0GJX/hNSphh4xfSfwFNvrS8pdq2uytp9achqxayfGdBXswYJN0B+r1T
	7+EfLugsZEY1iE6qgkSpNxTBBzvLEXkyRv70C2zJ3mmU3a4xezZaB8U4mNJ0MA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129212316.3517322-1-julius@bairaktaris.de>
References: <20261129212316.3517322-1-julius@bairaktaris.de>
Subject: Re: [PATCH] mtd: virt_concat: join the parts in part-concat-next
 order
Message-Id: <179642101759.1389060.908270256136214085.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:17 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 29 Nov 2026 22:23:16 +0100, Julius Bairaktaris wrote:
> The partition that carries part-concat-next is the first part of the
> concatenated device, and the partitions it lists follow in list order.
> mtd_virt_concat_add() however appends each part to concat->subdev[]
> when its partition is added, so the parts end up in partition table
> order, and mtd_virt_concat_create_join() concatenates them as they
> are. When the partition carrying the property is not the first of its
> chain in the table, the device is assembled in the wrong order. With
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: virt_concat: join the parts in part-concat-next order
      commit: 45a08275da561ff3747ad52c44d11e6a0eaa8c68

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

