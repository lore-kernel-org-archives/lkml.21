Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520873;
	b=NYaAL2jFkZ7wJeGTyd1z/U4kR0cIC9/44r2lhZj6YIDstmFZ9qbid10MIyYHWKEI4DRP
	 r2loNtrUNI8pP6kA+l+TjY3DZmL0beo3hqzaqGRVWdg5pW76Tvmr2DY0VwNYE/vFLw/Mv
	 tvYlHd/ZGpLvYD4zhna+LRGlrVq851HU6W7bG5q4nUoK8E9QrzL+ehd6O48zUEFZH8udA
	 5jB38UZT50TN/sGOa4FoCg9Jb1zLKRMrKDKF5gga2BY8ICA1BXUSrwCgRVNVKddsFj7s3
	 tvxtmh6OY4hz0Sw01P4JLIRz4BvfaEFo/1qMQHtRUrySjWm1Cp7BecITK2noAjqNseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520873;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=h6nF5ru4MJnM4WROyCJPD25EFTFSZv1g1hp15jLcJtc=;
	b=0F2ZR6cTA2KdaIb6/l2M5V2QRJiWY5zIxRPXwIRZSew36S2rBkYcphK1q16BGbD8yBzF
	 Gu4RPjM5jqL7JeECx9NNp6xKDWKukpA9oVi7pKMVzQG1X44hHfbO5+HCTp6NhPb22WIaV
	 vQppFyzXbMtd126rddQHTZn+58LOdFHn1jYUHOJ1GrzmxDv3jmliArOBNZhLZKG7pETDa
	 IWfgz3tmIwboxIh4owg8WdogSSevWibKhuV0bovLoU/8e5ZygsW51Mcd/bCN+Ao5jZfeK
	 U8uuxlw9WplKd4o855QDpDKNzSuBLMrCXjySeGaw9oT7DwRqZE5KDbU3aGT3jtzw3KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="S/EmkARL";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F83E606A323;
	Thu, 17 Dec 2026 15:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F83E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S/EmkARL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1AC51A1AFA;
	Thu, 17 Dec 2026 15:21:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74D22604ED;
	Thu, 17 Dec 2026 15:21:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 739F1103C1F37;
	Thu, 17 Dec 2026 16:21:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520870; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=h6nF5ru4MJnM4WROyCJPD25EFTFSZv1g1hp15jLcJtc=;
	b=S/EmkARLQ5zZCSpQBU8gmjrGSUm1wmIBfltusSPD2MgRTb195lzLO0IbtKNd+9jtfTuF9w
	4EUpE+Ywwu6R1S7RhZG7Equn7h1S2EOnveJBk1vj4UWScTEadgKMwF8ggr7xW83IAjjFCZ
	dXBVHthrbPbvOziEjD3OTFKFGngTvkDW7yClyomqP8tc3+hFcWJPkZ+gGEdSRxNcEm0CFT
	o0CrzpTCH4aHrfbQDZAwPvakuLJoVWwfC7DgkuaGua2sjsW9Unb9ApNCZIP+EbDGXSJfR8
	Zdx1Fpc3hjcj30I1IfjxX3PYFpUBhh0ek7arqIsYLF2uiWtc8vFuWUztX+VIPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Wong Steve <shyckless@gmail.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>,
  alex.aring@gmail.com,  linux-wpan@vger.kernel.org,  pabeni@redhat.com,
  edumazet@kernel.org,  andrew+netdev@lunn.ch,  davem@davemloft.net,
  linux-kernel@vger.kernel.org,  michael.hennerich@analog.com,
  horms@kernel.org,  netdev@vger.kernel.org,  kuba@kernel.org
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
In-Reply-To: <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
	(Wong Steve's message of "Thu, 17 Dec 2026 20:45:10 +0800")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-3-c4688fefa57a@gmail.com>
	<87bj6l9tr1.fsf@bootlin.com>
	<CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:21:04 +0100
Message-ID: <874iccdjbz.fsf@bootlin.com>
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

On 17/12/2026 at 20:45:10 +08, Wong Steve <shyckless@gmail.com> wrote:

>  Hi Miqu=C3=A8l,
>
>   Thanks for the reviews.
>
>   On 3/3, I looked at waiting for the worker in the cleanup, but I don't
>   see how to do it there.
>
>   mac802154_scan_cleanup_locked() is reached from
>   mac802154_abort_scan_locked(), and both callers of that, the
>   nl802154 abort_scan op and mac802154_slave_close(), already hold the
>   RTNL when they get there. So the cleanup cannot wait for the worker
>   before the RTNL is taken. Waiting with the RTNL held, for example with
>   cancel_delayed_work_sync(), would deadlock, because the worker takes
>   the RTNL itself to set the channel and to start the device again. It
>   already did that before this patch.
>
>   The worker also calls mac802154_scan_cleanup_locked() itself when the
>   scan ends, so a wait in there would have to skip that case.
>
>   The patch does not hold the RTNL over the whole worker. It takes it
>   before drv_stop() and drops it after drv_start(), so it only covers
>   the stop, set_channel and start sequence, where the worker already
>   took it twice before. Sending the beacon request and waiting for the
>   next channel still run without it.
>
>   Did I miss a way to do the wait there?

It's a complex situation. I understand there are downsides to the
current situation, but I haven't invested time in searching for a
solution myself. LLMs help a lot but tend to paper over the bugs rather
than fixing them, and I believe here it is one of these cases where the
locking is not ideal, but this patch makes it worse.

Thanks,
Miqu=C3=A8l
