Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496325;
	b=XexTLzJo10II1Z6qNRF6WBA+ItYe0UDxD6dk42l8DYQy+RJnIFvPK7gu4yawGzgQ8EJR
	 fEU5WHKiF4ejEEYpwh+A3n1qV/6MgpjOU6j/I5rDsEq7M/BP773qRn6k6jRDg5DuZD58y
	 aoPRb+GenmWaTdZNKfEXtxxvcDYqS1pZ+pH1YYL59KxQaRsGG3tvOSZInk0eDSc0MANH/
	 K5W0OQbcp4l0AFF1vZbk4Zz4N7MYKFXTmKA30Qs8gY97uZ/9+UdkWO9jpQeI2QTPgGiN3
	 gTVm5zliM7MDFdncl0RXlTS8ojzu3QkZ4hUTyHO/TS+K01LFGjeOsgPrrKdQYnNo1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496325;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=dJ06uqUiB8TnE39e9D7gaue7eUiHvoTfYC5O8xkbVjI=;
	b=oYI1AifO6OKSbVEhQ7DRxrSNvMj6OKUk630I/SHJT2bpzXt18EhnYbU8vFzv0WpB8TS0
	 kXZ44WBlWuyxueYDq5rd1a54LkPQks+B7vxfjfrZRqwctfdddiY/wP65R8mjQlFozlvVD
	 nT5WRirsnzk/vfpHmV6VRD/JxBtCDvfime0iBMpWhTyBVwjW/zuCc1M9WJPesDoduVZHx
	 l7CVfbSa2UPt/Sn9b6G/uBO9yRS2VHJGYa6TF7agzollcq5XuTEMU1rr+FubbH8b17PgC
	 VSSMsifDgg7LSpfFyYrbwilEX650/Yb5vrJK9i2R+Qy2cEjZ65IjgbJNrMuCRix6d6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wDKbJxzs;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B912606A329;
	Thu, 17 Dec 2026 08:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B912606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wDKbJxzs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 89687C072A0;
	Thu, 17 Dec 2026 08:32:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C40B604ED;
	Thu, 17 Dec 2026 08:32:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29CA6103C1F81;
	Thu, 17 Dec 2026 09:31:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797496321; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dJ06uqUiB8TnE39e9D7gaue7eUiHvoTfYC5O8xkbVjI=;
	b=wDKbJxzsIKYgmh8ZYZnD+I59vi12L969NOnJg98jOLsrvwF85RZnHcMHZTWVi3jawVlPz3
	GYYwG46H5FxcTtFIkH9UtdI+QPIaIjcsSGi+ueMFQDSLwqBdC8TcboArJRqFgRfj090SEU
	IB0r4RbGs8hkJVWLrFOk+p+9T9VOrV4/AVv4vl0FMIzOc9lagSIdVMfwxo1MEsaGkzjCz9
	gvkPKZUc/LPYOblbCctqhhpEtmkrct+Gi02gmM9Lgvl1vJ+oKjpiAQG1hwJWr6Xm6ptFko
	SCPigtA2F+Tug1fyyMqcoIy1DDBOs+epteyfrvQD2OyugV8ZzsNEpxQFGs3BIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 0/3] dmaengine: Add support for immediate commands
In-Reply-To: <1fbb0a30-58a6-4124-8e8f-841fa747b487@mainlining.org> (Nickolay
	Goppen's message of "Thu, 17 Dec 2026 10:47:21 +0300")
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
	<871p7hb9ss.fsf@bootlin.com>
	<1fbb0a30-58a6-4124-8e8f-841fa747b487@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 09:31:56 +0100
Message-ID: <875wws71fn.fsf@bootlin.com>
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

On 17/12/2026 at 10:47:21 +03, Nickolay Goppen <setotau@mainlining.org> wro=
te:

> 16.12.2026 17:05, Miquel Raynal =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Hi,
>>
>> On 11/12/2026 at 00:13:05 +03, Nickolay Goppen <setotau@mainlining.org> =
wrote:
>>
>>> The IPA v2.x block, found on some older Qualcomm SoCs, uses BAM DMA to
>>> send and receive packets from the AP. It also uses BAM to receive
>>> commands from the AP (and possibly the modem). These commands are
>>> encoded as "Immediate Commands".
>> How should these patches be applied? Can I take the mtd patch alone or
>> will it break? If I cannot, hopefully the first dma patch can be applied
>> this cycle, otherwise I'll need an immutable tag.
> You can apply the first patch and the mtd patch

First patch is for dmaengine, I cannot apply it without an explicit Ack
from Vinod/whoever else might be in charge of that part.

Miqu=C3=A8l
