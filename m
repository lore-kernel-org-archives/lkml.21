Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049214;
	b=bZhjLLRv01KpBXRukVrtJOqgvWFZhZdNi+gljWj+SyKsncbuIgnDnsnIlJt8UOMr2dtP
	 tHfTP+F8Us8nNszh/z0u4lZW5+hA7A0bxoMhN8EoerypALz+rqihyHhRygprbmk3il0z6
	 ybtf4R2zhWHK6xXB/8IZtwVvwqlUjQNDKZWsWUT0Arg4tpWU/WSSZA0Ad9toRHiD8awdB
	 PK/8ReMQvXlBnrBjO1hQvGwkH0p2jZNCuWYwHukJYe9P0YrZGxu7Kk6F5eSOYjXWhpGWh
	 Dhw/jdUM43w+gpVKJQqIC+Xtur3xStT451wULi2qthZWtMpqh49eZ7LcvkJqAta7m9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049214;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LG+bkKqoclHTc3PfDawJJlCltT4PYbEP2nhUlttwc8g=;
	b=s04zRQ91B0Gx2MOkCua1ec0kUJI9lhyfrE7DC7TTpvb+DmUW55kWVoEXQ4E4TX5TQzZT
	 QiFqWtYvNn+X7MCOVDqz4gKwY/rQGDygI8tTljLu+B0uWiovgHaK27zvvkUZc7fAEVCzr
	 /DrzW2/VeIXsNWF+JriovZBbA8/Srvrwo077U8vJA+EFiQd/e57ExAUe8CZrDfgtQkyld
	 MjpE5TDAga8SZ1ZCo+Vap4/MOEIC7O81ukCJGs8D3oe+U+EcUVtrcZRI9Wkrhr8PhcJpR
	 +anSFwIrXnxhTtlhNRbfVaVR8qV/VKUSCblVHmDznSyPjTW9kmh90D6d7fmG50PU5xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="w99Kd/lE";
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F316F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F316F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=w99Kd/lE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798049201; x=1798308401;
	bh=LG+bkKqoclHTc3PfDawJJlCltT4PYbEP2nhUlttwc8g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=w99Kd/lEo3sy6ERBuy9dO/hgHFSPgdPMvOyQPe7uprYkPAc19iNnLFv3zWTM3CdR9
	 DxnEDwH6FOdjqfk+hFFcr8k1dYZBDEYh0IcwuWM8Wy1ryhWgWqmkjHq15Tkf2y55PL
	 pMPRtSxVjKarkx1eDkQwU+9mabf4w9ptuX0ygZgUqzOajzQWCVPXBv5fD29UZ7T9NG
	 3TUHU55jhAocBpbvEC7XVH6t1/zV0YATxf9BNoR7wqlFdOAXZWVnEM5mhxsRP53w5H
	 rRRXl1ChERt5FcBq9dvTZ+LDAqQ7I5VFV19TYpfjvc1JxgKTCO9GfKYZF/Gwd3Fi/I
	 djjIuP4NIBqyw==
Date: Wed, 23 Dec 2026 18:06:32 +0000
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
From: Saga <saga-fjall@protonmail.com>
Cc: konrad.dybcio@oss.qualcomm.com, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: qcom-geni: Clear pending IRQs while suspended
Message-ID: <20261223180604.1337647-1-saga-fjall@protonmail.com>
In-Reply-To: <20261021-ack-interrupts-on-suspended-port-v1-1-2747a58ca7cb@oss.qualcomm.com>
References: <20261021-ack-interrupts-on-suspended-port-v1-1-2747a58ca7cb@oss.qualcomm.com>
Feedback-ID: 243791294:user:proton
X-Pm-Message-ID: e97966106f199b5778c6ab8d1ace02c209e40ec6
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

On Wed, 21 Oct 2026 09:19:37 +0530, Praveen Talari wrote:
> When uart_suspend_port() marks a port suspended, an interrupt may still
> be pending before TX and RX are stopped. Returning IRQ_NONE before taking
> the port lock leaves those interrupt status bits uncleared and can cause
> the interrupt to be retriggered.

I tested this on a Fairphone 6 (milos) and it fixes a Bluetooth failure
after suspend.

The Bluetooth controller (WCN6750) is on a GENI UART in DMA mode. Without
the patch, the UART interrupt sometimes storms during suspend until the
kernel disables it:

  irq 190: nobody cared (try booting with the "irqpoll" option)
  Disabling IRQ #190
  Bluetooth: hci0: command 0x0c01 tx timeout

After that, Bluetooth stays dead until a reboot.

I ran suspend/resume in a loop with rtcwake on 7.3.7 with the milos device
support patches. The same build was used with and without this patch, and
both had two upstream hci_qca fixes backported (7e0167159385 and
c81ab223fd9d):

  without this patch: failed at cycle 9
  with this patch: 1000 cycles without a failure

Three earlier runs without the patch, on the distribution kernel, failed
after 149, 202 and 421 cycles.

I did not test FIFO mode, or suspending while Bluetooth is transferring
data, so I can't say anything about the two points in the automated review.

I used Claude Opus 5.6 to investigate this, and checked the scripts and
results myself.

Tested-by: Saga <saga-fjall@protonmail.com>

