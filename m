Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=146.20.161.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639658;
	b=QdGwN0jQYyOqBwgTTu0O48lumxtKpY+wuLCJeZmsGF9y0wYvQ1koVgSWO/dQ1Z2walt7
	 nDse5g1n3P2qMSTkvaH8/2//7wJt1H73CusVI9s6dnrMRPP6ThlCFUg6x19y6hznhsk/k
	 b0ZEhFTyaOG1uzMV+gUdTWXFO1+WVHp7qWHlG5dPHgjhXcHPVeJJraFm5ihGc9IQ1/csy
	 LToan+tvZWaRnB+wKH2wx/0N9mx1DYeWSkhQZrPcUW7iVA5fSvDbo6vxPt6kT+kMzPhec
	 GcLO5esCCzxKz+HcJKIr+Xl9wnD7724kCHVGcZltMxCoE/gm35UPa7E3IG4mzZTcehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639658;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Auth-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Classification-ID;
	bh=G4B2BbhVYPy9NeQnLJQE155frVpiSw7+Wjg/wTsFP+o=;
	b=KDFhofzYiZqDEpv94oRRmiTT0kjHCVTEsx1mGz66xaq6He1vTcwmwrNhKNpLuaG5mMs0
	 nyFDBje+fL1YF9SZJ1qjfu3lJBjWpKJFU4ZkCfl/ZrI7k5rL2TN85upZaRgsIBdzcvTKO
	 8l/o9XBXP3iO53GdwFrs+EwznQARpRuRZi+beIxOibKxPMXeYOm3lMGxPmWIxcfHEhUWP
	 JSEIAY/aIXHHnX8XjtFtp3ANFf4HRLizjaXHRMkm7XUP8ZX1//3nmmWzrj038+q0JjkmR
	 37w8cw0uIkJY2tyx5voNFbMrFl9RMvdRjE5HBbTvgxJttfOgU4yWC1ggijboHwIEnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mev.co.uk;
	spf=pass smtp.mailfrom=mev.co.uk;
	dkim=pass header.d=g001.emailsrvr.com header.i=@g001.emailsrvr.com header.a=rsa-sha256 header.s=feedback header.b="fuLY/cVi";
	dkim=pass header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=gPBtF8XO;
	arc=none smtp.remote-ip=146.20.161.118
Received: from smtp118.iad3b.emailsrvr.com (smtp118.iad3b.emailsrvr.com [146.20.161.118])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2936D606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2936D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=g001.emailsrvr.com header.i=@g001.emailsrvr.com header.a=rsa-sha256 header.s=feedback header.b=fuLY/cVi;
	dkim=pass (1024-bit key, unprotected) header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=gPBtF8XO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=g001.emailsrvr.com;
	s=feedback; t=1796639651;
	bh=X2VgFHyxUQIJ7tKiJbFuIqVQFYfBLS2I76XSyVho3rY=;
	h=Date:Subject:To:From:From;
	b=fuLY/cViTt/inLOGd/CfkYaUlIWH241xXqHXGTxuE0Pc0RPVtDMlzSTmFIOAaT/LK
	 hZP5WmAOjmyJTl4kNf5sf08bvhEwXzS8EO1YZwLV95cZ7BoFiOqXROKBZ2Nev3GH4G
	 L8a6675Kp8sSR9EsKTjlR3nAhW3N9BbhTr34UiEg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mev.co.uk;
	s=20221208-6x11dpa4; t=1796639651;
	bh=X2VgFHyxUQIJ7tKiJbFuIqVQFYfBLS2I76XSyVho3rY=;
	h=Date:Subject:To:From:From;
	b=gPBtF8XO7Z/lY2ersO19yCceA4YTa371EbAtgAviCbJi5JxbbMOrAtmPqKEGDYlkn
	 WIippOM5CU/FVGk1m3Y010TPVTGK3HOUPjPYItSkr3R8ousxtgb4Id5obgdJVoQk2f
	 eytbhWwTV3hTX4oaNsf349zoZvwbpMsGt7rp/ayc=
X-Auth-ID: abbotti@mev.co.uk
Received: by smtp15.relay.iad3b.emailsrvr.com (Authenticated sender: abbotti-AT-mev.co.uk) with ESMTPSA id 52664C0179;
	Mon,  7 Dec 2026 05:34:10 -0500 (EST)
Message-ID: <97e5bd88-5234-4012-9edf-d6621227ff09@mev.co.uk>
Date: Mon, 7 Dec 2026 10:34:08 +0000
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
Content-Language: en-US
From: Ian Abbott <abbotti@mev.co.uk>
Organization: MEV Ltd.
In-Reply-To: <20261204135519.1759-1-thanhnguyentuan2007@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Classification-ID: 22479adf-6a42-41fa-96a3-f3477290f726-1-1

On 2026-12-04 13:55, Thanh Nguyen wrote:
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

Perhaps it should also reject IRQs for which irq_is_percpu(irq) is true? 
I'm not sure of the relationship between per-CPU IRQs and per-CPU devID 
IRQs.

(The test for ISA interrupts in range 1 to 15 that was added to this 
driver recently may be redundant now.  It used to be was possible to use 
this driver with PCI devices if you knew the base address and IRQ.)

-- 
-=( Ian Abbott <abbotti@mev.co.uk> || MEV Ltd. is a company  )=-
-=( registered in England & Wales.  Regd. number: 02862268.  )=-
-=( Regd. addr.: S11 & 12 Building 67, Europa Business Park, )=-
-=( Bird Hall Lane, STOCKPORT, SK3 0XA, UK. || www.mev.co.uk )=-

