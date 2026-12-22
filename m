Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934716;
	b=RlyrhfmERhJkY9bDwptAWo5+Mt31X/eIa+HUKDjyuSJ1rczDViwcZH3YrXfM6J0wzNHm
	 c8uR8vF6lwprp8cReKmiJF6iR5E06c+vB8/Mz2/hYunfs1HR2bHQCvv1CCmEMEkIA84Ja
	 7AWZe0mxhR5PCB5riZ9hG0KSfKJTK1Q1pL22VfWDd7WFcPNgJgBYZWp8Ne+wcVuH6WX1V
	 ZnvmkVI+J6O/25JPtRUhTNrlW4zfNsZIU7yvRrN92GdFd+ml//fvLKBwhT2vlmg/0e3V1
	 QEflN7WkftZpGqq+NAUZDMO7GCVw9itQjE0AnHQDU/ZwFtoEZlG8+hoZmUqQsSrMOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934716;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FS7a3iU/WTm/Rpya9pLUhv/jaGO/HERpbyK46t7jEwU=;
	b=pRAEmH0yTFJd97GhllPM3aoKpcfA078xm6cxz/OZOFmjx1lSf4YynCi/G33Y+j57cJER
	 eFqZZ/MVKL+GeBLw0xsHukgRHNShSnf5HhlnRth4aGAFBt+klG5Q9EYkiqdzGSeOlP3a7
	 /a8DyPBF5apTtmuisUsgW7hnUDwnXFyPLi7SAT5l6tKS+9PiP9T8y962l5e1wSj/CwRPq
	 9mR8dnh1iaD6h9OobfdaoKwXaCCXTT54gBLr79Py76G7rOj7KsM2I+bzmM67p4KJG0AIS
	 90IpwCnFF8UX6ydVBwyFiC7/9OKcMsRcH7QL0PToQv8M/tFKObuou1j6Y7bwbi5yc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="hfA/dXUM";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E341606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E341606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hfA/dXUM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2B542C0729D;
	Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C49F9602E5;
	Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42E49103C1A89;
	Tue, 22 Dec 2026 11:18:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934713; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FS7a3iU/WTm/Rpya9pLUhv/jaGO/HERpbyK46t7jEwU=;
	b=hfA/dXUMoqf4SAzBnhYwLHy4ZKbIAMKRioMhBfIjwgxKiWXNbUKXG8q6xFQJVDXFZgXnPj
	zu6R6jMt+z6vxprHolkVFrH0mUl0pl78zm+jugXNp1/jge7X0eiRJWVFKKPl7UnBr8m3kv
	NEE0ap5Kk4DBOwxT2W1Yo5nsCJVGzeeIBjpFkXlMa+dnHfeeANsg2e2OaHKnmHmF3RGSoW
	JW93w9hQ7PKra0UmYR5akSkp6QPTruinHRWj8wrZtQQWg1Bp29UR8UfTwCQws/lYxvrZxb
	jj+MeYnFiPs6EuvmY4/9xe9UFdCWcPfoZQdh6kABmRSJN6zI24nnWCPn5oeSLw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Liu Chao
 <liuc63@xiaopeng.com>
Subject: Re: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error
 addresses
In-Reply-To: <20261222100116.76262-3-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:16 +0800")
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
	<20261222100116.76262-3-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:18:30 +0100
Message-ID: <87fqvp8vpl.fsf@bootlin.com>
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

On 22/12/2026 at 18:01:16 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> ma35_nfi_correct() takes the error byte address straight from the
> controller (NANDECCEAx & 0x07ff, up to 2047) and only classifies it by
> position.  An address in the padding between the three redundancy bytes
> and the parity code, or at or past ecc.size + padding_len, is not a
> byte of the codeword, yet the code still folds it into the parity
> offset below:

Because the controller is trustworthy.

If you face a real world problem, then we can fix it. But that is not a
real problem.

Thanks,
Miqu=C3=A8l
