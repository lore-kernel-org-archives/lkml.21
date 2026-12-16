Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433046;
	b=GmJ2I218eGzDW2PcrETrTPFs/TeDkmTuNTgsl4QKnhPIn2cMax2XayxwrvYQ7iunhHHg
	 Y3NvkaTP6xdZmk0ma7ZSbtaCB6TZlYE7lRdkZgI6gaWHWAI87usf0I6PD00cR54Hd1btQ
	 WZR/pidD+/IsjY4Z3IZctADo+owBbRWgjN3q9RjmQ727yyCyNcv16d6NX8wUhh8wSpeeo
	 WRFMbvEUMoNwwldgMKdd8ilOwATnOwA9+g9yMzomo3THh0FU4m83+9UC98/rCh0kD0lGs
	 Rf2kgMpqPZ5QzrrL6kMKzxhQhALpQstTkhxgrikouk7uww7GnsD9HZO7oFkwfrlZE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433046;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=fUIV8ta9UWzuvdsPJ7V6zwNDnv7OVO14d8pkC7iBUnI=;
	b=gF2Lr2cjGYCYWgXkqWjj5MbTVPnI+VEbQj9njtdQcMGuA+pKmU376BD9AryRkNMIE91l
	 PlKufBW63tiPb+O9peHzRyRAUjt2npyjvyudx3vNEp3yS34hGxbb4U5nqLdPuV0xXJ1LQ
	 aVs6POa+b0jSmlmEGhhLS8Qh0cE+YwQjYHMz/gL6CcD2gQ0kcaIHTpzAP2GND5venIiop
	 1xY5vF/DfuqDU+MMfLeZ7/Dd8ISCYk008MMeQlGROBhIGuWyy9WVv3vX9C5Bq5K9uW0XQ
	 6hW9eUe50VK2kxJy8MdksC3o4d8/zJqfE5JEAa75FpUsADa2FJnGvnS0pQfHp1FkRtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Lq5cq8nu;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54232606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54232606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Lq5cq8nu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6FEC8C07290;
	Wed, 16 Dec 2026 14:57:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4602960887;
	Wed, 16 Dec 2026 14:57:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1CD1A103C1F1B;
	Wed, 16 Dec 2026 15:57:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433038; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fUIV8ta9UWzuvdsPJ7V6zwNDnv7OVO14d8pkC7iBUnI=;
	b=Lq5cq8nuZuuh2Hx7zuN3OFDdG7zWeZV5XPjuur0vBFf94mljGvEdZmfpcgZo4e9gQ+lkGL
	TrrTS4viL27SQeoOjOE3vzbDO0+cGWzmlXDDXHTd+VtaPaDRSXcxm0b4Rk0/auubUggzTv
	LoNB4sS9AmmDGKnigpHLLHohm3vjTwvPi+c0+q3kPK8ZGgDEZZmLnfsQ3eOJX7W5/lMPoi
	gT0v6AvK1qy2odWTGb3fmBRFdu2s21Ye3sE7uQUf2T0idACcjAPk4qurbVK8jMFsiNnE5s
	p/LDL21tQTxoIRHtRthytN5VV9lvJdt+wDcVJn4jJTkYsqCFuX39yPyKVOn91A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: HaeImAlan via B4 Relay <devnull+me.haeimalan.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  me@haeimalan.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mtd: spinand: foresee: add support for F35UQA512M
In-Reply-To: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com> (HaeImAlan
	via's message of "Tue, 15 Dec 2026 16:04:05 +0800")
References: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:57:14 +0100
Message-ID: <875wwt9stx.fsf@bootlin.com>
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

Hi,

On 15/12/2026 at 16:04:05 +08, HaeImAlan via B4 Relay <devnull+me.haeimalan=
.com@kernel.org> wrote:

> From: HaeImAlan <me@haeimalan.com>

Could you please use your real identity? There are rights associated to
those contributions, we need to be able to identify contributors.

Otherwise lgtm.

Thanks,
Miqu=C3=A8l
