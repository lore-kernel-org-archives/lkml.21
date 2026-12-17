Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521027;
	b=tg+5HtKDOWPBt7GBiaPvSMP8ji6yXS4IZX13t59n1845uCVpSJWjPz0g9hLFFZaqIcWl
	 H1ZbZ9UNlc7P9yNM0BkjPb0nOrbKbexgnO+7zsXdAKZt4ItNP1YATkhvkA3pXRbcpdm26
	 q7eNjRuesA7ZNP9LGfDMFwmoUd4qtam0SLSIRwPyySeIvjUUukkFjeJpzyAw7tSEexkEq
	 U+S/5+vwGzkYUhXLwg9wKh5a/46m9hgG9xXMkgdcwED5gYH4myjG8h55OAKkR4/z3OqpZ
	 8W1lxAhvVFHZIxJC+fYw1o46rYUrHUr4EndIcnx5p0Mp9OlZf2KECVj9VMh1LEvKszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521027;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=XF1iOA3x65FutaAfrqc0wTR7nJMalP9+I/B44QLXHmc=;
	b=bvUjDeJR1QMTLSdWCaJeGqUBoRl+w/lAyBIs6asX1HC7roBIkCp5d3em5RoztDTMbjY8
	 LR6pSgaRsWqrjlW/vBoABF+N7aZpC+OaH98fDTcKyYf/tvTccjX4qYT82hwchbYY9fhuO
	 KI+4BNRE1uUWA0tksEHiS0inmrkzGV0V4KC3Dpeja+ktKkzj6oFLshKqLw4kG7x5C+V7o
	 9Z+PhnyePoz0A+PjpwYZKuHtDboyqkUZMNOAbaRpuY/xADNeNVGmrM/8mshNJ11PIOHcW
	 ZxvK5zZQjt7hyFfjFZ9T6in0afxmauM7MhmKx7/vLllTV4Mxu3kn6GH+iKrmrM+2Hbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tBiGHS4u;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E9B606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tBiGHS4u
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 99A5F4E419FF;
	Thu, 17 Dec 2026 15:23:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64459604ED;
	Thu, 17 Dec 2026 15:23:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A25B7103C110D;
	Thu, 17 Dec 2026 16:23:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521024; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=XF1iOA3x65FutaAfrqc0wTR7nJMalP9+I/B44QLXHmc=;
	b=tBiGHS4uT2v832+OdR96U3ncmkveTdnkfysed4mrE+PDgUpti7Mn6yzhmxfY1o23+xK/5J
	+BWq38zjHwDNwHQEzk3XVoKFKkStM+uLTRQmhDM6SFkKYxPl37vr/4sYFjdGvfshiVlhB7
	Cfrr32tTjNs/ehRNf7YeA8VEmWFaG9KzqY9E/ifhXlevpzW0wd15wHak28a0mZ2dAiaVWW
	UDlh67CknuZYXVeQqwXBi4zINNwvcPjc1DXk8k8bTXEgtLda7TyzlvKDW9cao8tPk3UCTe
	PwkZH1BDrJFMw9t6nIhouZBYyC1VRLc6g5zKP8Rq+oLDJwCIWv7rs1AxKtPFhA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 12:50:15 +0000")
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
	<4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:23:41 +0100
Message-ID: <87y09oc4n6.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 17/12/2026 at 12:50:15 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
>> The controller is arbitrarily limiting the size of the SPI
>> accesses. Patch 1 drops that limitation, which makes it suitable for
>> flash continuous reads.
>
> This doesn't apply against current code, please check and resend.

That's moving fast :-)

Ack.
