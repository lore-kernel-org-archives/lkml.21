Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540559;
	b=ZphCmnh7JKlVVo+MnkTsOE4HMN2VMpQVMtElmCPAoDgzzB8r9+WYJ/5hc0xG66zCw666
	 5icIVfyKRmeuLu6Y4Eq2ovDjkRapQ/o3IUT6quNPLg4fJ+bwqBqm/VkbGwGYV4v81Q2TR
	 K/g6qIFuX1yQ7HAtm7GrLf3wI9QiudvOqmcq3/lqsYfKnsrUbYFBN247mGBob9B2Oa0UU
	 TKMe+1JQUIQmzVq2FFY/MUgXqmcQ1qSXPzQjPVBMeX5flSrywtjOvSS7xmJiYPxx3lXJm
	 6pCGnizgj+XHyrF1BzVvNo4g6keIT5m3p6xANQ5V5FUHH8FFsoVqWHhW8M+3xghl8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540559;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=;
	b=WUX9T9CwLPahKl2SERIUlZfQ6Ow32+kAglyDJNUkeCs8phTJXu7w2TUVsR+Q0MLn3xAM
	 0QAZvb4dXhvQiQajNXhIoOOXdXjo9JSB/3VmjeuEr8C02Rxp+yf1xX+HhXoPY0TfkQyKx
	 wBXvNOum+Q3tQFFNDug7GbDZH/re4rs/yACiHttuzgM0BrEhd5hCq6Os5N5XbMoSid9sU
	 jt2vaiEOSMJdqrQ2yosbTDbWWCzTx1o1BM4H62Bsw9jDoIucEyP7aH94aTYcJsqUf7YxT
	 VgNCyuaytV50VUVYFittp535UuriCnZOK5DESrEgRsU3f9+Rkxdq1YAnPTU6ddsQ9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BEIU8zj8;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071CF606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BEIU8zj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=; t=1798540558; x=1799750158; 
	b=BEIU8zj8gwo0b9OmkG21z11bvmyREXO7J6IQgzJEtstaymgFYGI+Ht6ZPgceWfQDXsny2Y+kU+n
	VqRBBv9jLoqcXFa71AwukRzlX3SJ2d4ihwOZizKYxdgx9RA6fKlZbpfiviHcZpb0Kbr11I8hecKTM
	F+DD+klWuvb5C7pog1BlL/S+My1YYoSogpZMiYSfGYMgZs6aVgJsMM49Ewm2t860iLajDKarlHByW
	V+zEnB/KnTWXmAwI4GfPXhifyCxCZCBizzNvAVGV6zjOa+v+9ReUX1BEQbppoz9xx9oMLqhzYG7av
	w7KP4DWgjUaJTRKmyDSrXfoPZZdcAvwdrWAQ==;
Date: Tue, 29 Dec 2026 11:35:49 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off
 and restart handlers
Message-ID: <20261229113549.0a542f3a@kemnade.info>
In-Reply-To: <20261229060013.3907266-10-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-10-oss.patchbox@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 05:56:24 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> rn5t618_i2c_probe() installs the power-off and restart handlers and then
> calls rn5t618_irq_init(). When this fails, as it always does for an
> RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
> handlers still installed. After the module is unloaded, the next restart
> calls into freed memory.
> 
> Set up the interrupt first.
> 
What about using more modern hander registration, including devm variants?
There is devm_register_power_off_handler() and devm_register_restart_handler().

That will prevent the issue from reappearing if someone adds something and
does not change order of initialisation (not relevant here, but a different
story with the ntxec change in your other patch).

> Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with an RN5T618 that has an interrupt, and a second probe.

So you have access to a RN5T618? Then I would send some RFT patches to
improve support for that chip and enable common functionality between the RC5T619
and RN5T618. Then we could also reduce the irq_init() failures instead of
only handling them correctly.

Regards,
Andreas
