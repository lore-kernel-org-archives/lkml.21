Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=146.20.161.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648587;
	b=QjkTQjqlmuwAuaCGWT/ZaZ0WwcwQoOHkmSvHT/jyzsOfusT5pZeFJbN+kKGKhIu7D6dO
	 +48lLTZeG0k6wtno3IGbzAS8sLTako2KcBuOy6MBp1tfoLqx4kVjkiEh82lozmRNbMEzn
	 BAJWS3iXzkC0rX561PZBFuCQcRA+TjPhWZvDGma2bRTeWOohkQcY30GfgKmV1SHdyWsIR
	 ShXJdcPpvO0/l8VvQvC6m1D+LnFilzmybjjY2+tQrpmhHDFQqDmcmNzamCU1BzeX+hwB5
	 0+Uc/DambAwBQBCd3yR2cWW4nsv/S1ExRLr+aPDyoT0MiTvKV5uS3k4kalBIUHK6DWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648587;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Auth-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Classification-ID;
	bh=sOpwWW1DjYJOrdLCpro4pLSnuKRrZhx1EeXJ7ZE3Jng=;
	b=1gtnX2xY6iQOQEs2HfXJTJEiksYmUvRuHAX/o98biBxGT1B1/gRllfJQDPNWjSfkLx0N
	 JYDwoF0GuX/oe5wt8a3c4hvnJbCKFsDiXknle0ShGCuUGZLl7wf122rqL1/xXmC5BtK3Y
	 Ditdqwb4D+KZ/N6ufvE5XyOptZtRzXbJ7myBHCVaCTYkePMh2p9mRMCi3ntrXp/9o8MQh
	 dnrtSHKJjvioPAZWsv2XwigCjIy/VFZ96sXABjSi1WPVX+C1S8BGCGOpEHPoDG83VzBtx
	 ZRhIPqt/PgRoQFmFs8OvmjptWq27RSJ5tYiUdykbfRRjQju0IVjqHGu57BrS6xG5nbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mev.co.uk;
	spf=pass smtp.mailfrom=mev.co.uk;
	dkim=pass header.d=g001.emailsrvr.com header.i=@g001.emailsrvr.com header.a=rsa-sha256 header.s=feedback header.b=pEoTGXbR;
	dkim=pass header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=wpFRTXnI;
	arc=none smtp.remote-ip=146.20.161.82
Received: from smtp82.iad3b.emailsrvr.com (smtp82.iad3b.emailsrvr.com [146.20.161.82])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B9E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=g001.emailsrvr.com header.i=@g001.emailsrvr.com header.a=rsa-sha256 header.s=feedback header.b=pEoTGXbR;
	dkim=pass (1024-bit key, unprotected) header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=wpFRTXnI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=g001.emailsrvr.com;
	s=feedback; t=1796648580;
	bh=UtJrujEonhyUjAjESEDAm7MyMfI0vZCNNecAp38im4g=;
	h=Date:Subject:To:From:From;
	b=pEoTGXbRsjR/ZFcGo4S8nZd0czTS8R9VXvo0+9mrE7Akzy8nZGE1Yap5KcOmYRy44
	 oOi628WtFxGrs5rx6NXw6dwwk86mPIrtdZdWh3ILrCa6b+QCFyc7hButXrz9zZB7gp
	 b8TXpPgHLIOPY5HRt1jEf60I4xvndFY/bZYU5Tp8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mev.co.uk;
	s=20221208-6x11dpa4; t=1796648580;
	bh=UtJrujEonhyUjAjESEDAm7MyMfI0vZCNNecAp38im4g=;
	h=Date:Subject:To:From:From;
	b=wpFRTXnI8CCIoBUtNbkelx5zypwFILltW4758mGFwNkFmb4TTENLGTJCDrAUIUMYQ
	 G0CiIOXUWmEQHkDpZTOrE7UqLR4v9GGioTbduXn1mZyPn8X3jr2hKvkrr4ah1aAYOA
	 OTJiny809eerFVh2jJPE0Vce/SKOSduuxFounIJY=
X-Auth-ID: abbotti@mev.co.uk
Received: by smtp11.relay.iad3b.emailsrvr.com (Authenticated sender: abbotti-AT-mev.co.uk) with ESMTPSA id 7BA30402FF;
	Mon,  7 Dec 2026 08:02:59 -0500 (EST)
Message-ID: <448cbf5c-6009-4066-a763-2610628380ae@mev.co.uk>
Date: Mon, 7 Dec 2026 13:02:58 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] comedi: comedi_parport: reject per-CPU devid IRQs in
 parport_attach()
To: Thanh Nguyen <thanhnguyentuan2007@gmail.com>,
 H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-kernel@vger.kernel.org,
 syzbot+516526e174b85b412d92@syzkaller.appspotmail.com
References: <20261204135519.1759-1-thanhnguyentuan2007@gmail.com>
Content-Language: en-GB
From: Ian Abbott <abbotti@mev.co.uk>
Organization: MEV Ltd.
In-Reply-To: <20261204135519.1759-1-thanhnguyentuan2007@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Classification-ID: 287c0be2-5884-444b-8b89-036ee1398465-1-1

On 04/12/2026 13:55, Thanh Nguyen wrote:
> parport_attach() accepts a user-supplied IRQ number in the legacy ISA
> range 1..15 from COMEDI_DEVCONFIG (it->options[1]) and passes it
> directly to request_irq().
> 
> Because CONFIG_COMEDI_PARPORT only depends on HAS_IOPORT, it can be
> enabled on non-ISA architectures such as RISC-V where virtual IRQ
> numbers 1..15 may be mapped to per-CPU interrupts (IRQ_PER_CPU_DEVID).
> Calling request_irq() on such an IRQ triggers
> WARN_ON(irq_settings_is_per_cpu_devid(desc)) in request_threaded_irq()
> and returns -EINVAL.
> 
> Skip requesting the interrupt when irq_is_percpu_devid() is true, so
> the device still attaches without interrupt support as it does when
> request_irq() fails.
> 
> Reported-by: syzbot+516526e174b85b412d92@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=516526e174b85b412d92
> Fixes: 241ab6ad7108 ("Staging: comedi: add comedi_parport driver")
> Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
> ---
>   drivers/comedi/drivers/comedi_parport.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/comedi/drivers/comedi_parport.c b/drivers/comedi/drivers/comedi_parport.c
> index 94284ff15..fe444cb6f 100644
> --- a/drivers/comedi/drivers/comedi_parport.c
> +++ b/drivers/comedi/drivers/comedi_parport.c
> @@ -57,6 +57,7 @@
>   
>   #include <linux/module.h>
>   #include <linux/interrupt.h>
> +#include <linux/irq.h>
>   #include <linux/comedi/comedidev.h>
>   
>   /*
> @@ -244,7 +245,8 @@ static int parport_attach(struct comedi_device *dev,
>   	outb(0, dev->iobase + PARPORT_CTRL_REG);
>   
>   	/* only ISA interrupts are valid on a parallel port */
> -	if (it->options[1] >= 1 && it->options[1] <= 15) {
> +	if (it->options[1] >= 1 && it->options[1] <= 15 &&
> +	    !irq_is_percpu_devid(it->options[1])) {
>   		ret = request_irq(it->options[1], parport_interrupt, 0,
>   				  dev->board_name, dev);
>   		if (ret == 0)

Looks good, thanks!

Reviewed-by: Ian Abbott <abbotti@mev.co.uk>

-- 
-=( Ian Abbott <abbotti@mev.co.uk> || MEV Ltd. is a company  )=-
-=( registered in England & Wales.  Regd. number: 02862268.  )=-
-=( Regd. addr.: S11 & 12 Building 67, Europa Business Park, )=-
-=( Bird Hall Lane, STOCKPORT, SK3 0XA, UK. || www.mev.co.uk )=-
