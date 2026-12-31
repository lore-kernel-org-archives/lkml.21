Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691706;
	b=yS4cHLCUJKAkF1PN34SuAyiDUnDEfJwkZ4vVnyhiiOTG6n7dcZJ0A+ogvxF2AJ3cwFmd
	 0IFYsP1Jzz6pFXNWTKTqdaRaTdS/IYYlSt1JbCj4QC5IrVJGOfG4+GYaNy4cIeWrGNcGr
	 qu+qXbmijfzlqcZyf1OoqLju4FRHEiQOzRaQ387LNoLfvnKKro6Ny65OCnNiBgtzn2FS9
	 CHueViOdC7M/MuG7Mpa98GAWvHnRcBDt3et5IXxeXd1WpXyagwexy9Aag6HyemHVyUFgg
	 +QGpCTRtLnLO4y+a7IDjh7yNizJv8JUCC3qkrXXisZob6i3Ry0YUla5RhwtWEcEmRug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QdpUVVsAjZBzOObck5Rk7O9aKXXB94S2E5Ks2VJxrt8=;
	b=5I6DxRd1jnpVDQghBUZQXmRcKvGZcL/xNfLFKBBfxZYr4BhJPIXVsTFk0Hk/9NCDUCZf
	 V2HxCRG31RSpQ2nR5F37CU6KZlno9NxttqgbMMyQ3nEHZl9Ibw9c4CzmX38KryI+d6bUr
	 oX5R5cqq59qTSz7Zh+o4y/kc27duaVYwD37dY+QhcnvEbNa0uZGynG0mrpHLgWiYfHTFm
	 inIfwfV3uWNpI1T1Ft2hGfmZATWEbiDZ8CJaygxi/GLecZam9eIYy6JorWIVRkkhsqcxY
	 iwzX2gdrv7F3xPucIh87x5Fch5ulM9765XZalywRbD2RSeIzjx+CVzSvRjGK/fIt6yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM5xGW6K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFB1606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFB1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM5xGW6K
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5aefeaf05so6259656e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691704; cv=none;
        d=google.com; s=arc-20260327;
        b=qGE1quN/Jd8fcyqN96fV1feSbQ95ChJc0dkqfqk4dSgMyNgYSKFx8b4JPxx2Xaf3ni
         FGGR0IRcSNnxCTeMEEOHrt9ObPDihrOIQ8vzqOmysPNW117cjG7veug0npMP2vrszzl3
         UAy69dAI5PZynbPllJdxJB3mTNYHKiD9dOVA9FVlWK0pwD3fbZQmTTvOTBTNIuhrHtHJ
         /HYZJ4WfFu8mL+UhbFVgqX23Jyen0lks0XKApmJYaPH2ClBd2rqx+d+n6LrEpV4jatKR
         PA1D9CJnAIqwt1f5setlEPzdXCii+yoHHMy0U6ysaA77tnz+6Gt5dYBS9l/YXKkeOGZN
         SaDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=QdpUVVsAjZBzOObck5Rk7O9aKXXB94S2E5Ks2VJxrt8=;
        fh=6zS42zcyV1j520Jrc+3MTPrXOAN2yDpb3Z4jmrJsjBo=;
        b=P6tBMAmexvkuUUPEU1Qb5dP6US0+i+GnBzkC+Aex0zSjyDL1WycVD6w0v5k4XnFdSh
         yAVuCC1dlcLIJXFhl3lDeu9oyfkdqV/ziix2+9xSK2+5MUZABEKwz12HFdyr0jKD7ycI
         K42gDggAl1dZ6iR01cChJu7Ydr+wPw4LoTijVPUZcdi+QnmGuWxK8C3WO+cV4Whxu0g9
         G0b2MEgxsvEPQwfBNeDAzmXdlX7zTNNML2k9DX0e+1DYrbP5YaPFLDRG1yBbULyeMBTD
         VANNAzk2YUZHXCA6mxBbag1CGngPgwPYvZ2rQUe31Ckm+TJ/ca3cHnP7k11suE11iGO9
         qxZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691704; x=1799296504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdpUVVsAjZBzOObck5Rk7O9aKXXB94S2E5Ks2VJxrt8=;
        b=TM5xGW6KfWDMCthU/ulpppXBcRdDLV4LVuJf7LBt59Nu+e0jMnsDgn1DcxUnXIUCAK
         +47kYgpehPckizVexHPZohPFqAUYKyrOrcONtu3zAYq9JY48omTHFUL7+JuWPdbDzCc+
         Ab//5X+ut4skaI7LUgIhKrBk077WBEDSnxRDpPn/Zbb7MjqorVWt5NoMpHFk3u/JlnRr
         rXaIUV6prSSg3DtUvNK2sZ8QibNRMwNwOlOytPRAzrwWeKIBPyfzE3cYSaW4l/CRzYQj
         OLPf8A8Y71PUsrmMEQuXq9sohymeace96qDNtm0mzrQwS5x4uTVtERcZLj79ELYO0dEd
         t/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691704; x=1799296504;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QdpUVVsAjZBzOObck5Rk7O9aKXXB94S2E5Ks2VJxrt8=;
        b=QzxV9ODzI1/h/vXwPssDQ/uCZhq/bdx+9bQXpUkNtjqpP9e3phxv9pVsxVwYGTpOO0
         En0sDwU5urf6Rdg9ayrvpItTe6CnvCzaIzMxbq4naJQq0EVQ46HW3WcbhSEfo4u7LIEE
         Tyz8LEorn/SWwumvkhO9rrH83zi3BbfKBCHL8Ir+t2bMaBABf9w7gukNpYJtcMBCKLOF
         8n2uFA69cJMTyn5IasR6XuixcGibPmUv4/GwIaEha2BQvJ4XD2P5khPp70MV7SfZ2Lvj
         hwr1IEHqtlRZRx9EYSFL64hf1eouJVZgyXhvmeU5BAS9FED/Qa4tE7u0y9g09BXSjdAk
         vKuQ==
X-Forwarded-Encrypted: i=1; AL+hErHMzoHpFf+kDENEuJO1EoNukmd64VdqUcUIJOOzRtlq9E5iIVx+PbMqzs3U4I/XRNogrrgle1Nr0DG5OVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEriTeAkYMY2stUiTV+iZXW/CMbskyf3I2atuGRW06mcR3yJoGx
	GDqS3XQPzYbzTiY7k7UNfB7QeaktrIyFQSrtNT/MAZiE0DjtqUqZQgTnlF5Tk6++0L7mklfGNFA
	KgTpyymSw/GeIJh/FTmbVEETr5iljWVo=
X-Gm-Gg: AZFdTZeoISx8GDYiT3sj+3prkL9/1n44wEOm2g5xRm0teuYpdWBGOKOH+cHV/QGjmQC
	jSMi6ImwY6+/Vj3nij21IJRZpR+0FplHkgUa2qSWFN4v55rF9n6M9GLQRJKVCxWtGRmcJBWwdGN
	f+P0Uk5NQgvL3j7gH48PQzafL9pxxYkT08F44ZG64VOptYFjAXLYxxI38R0ROiYLXx0H3SxiJsj
	WEPpNWwtiRfAmb8vb49KBwn6Hdn/DKgwV+cNVNDAe5yUb8OXk/26hDdFoEY26/Et2AhBqSZjBIW
	vruBwGvDBx6/RZcBMBNqDira/gPETGkX3dJDKKYpHxm2JkrWf3w5vNTOUwHU88AVTC4/T0jnoiU
	zp6G9ynYq8w+xjAo6DfohyXuHkjcP+72viBLvxxtFwUYEHBnt+JHdzYBXRvQIZfHuF1rOrJ4jw7
	HNDvnXajbvfjrF7lZW9SMLP3vlRvRmkmvJrjy2Z6wfRw5izSQcTQ==
X-Received: by 2002:a05:6512:a352:b0:5c5:dc1c:d4a6 with SMTP id
 2adb3069b0e04-5c5dc1cd71fmr2536370e87.11.1798691704060; Wed, 30 Dec 2026
 20:35:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:03 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:33:30 -0500
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <179818867462.179043.1742656349045314313@kernel.org>
References: <20261222084816.1993819-4-shunsheng1218@gmail.com> <179818867462.179043.1742656349045314313@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:03 -0500
X-Gm-Features: Aa3M54o69vyjn5g2-JkYokFdDFyL1Y7eSucViD1UjzKd-AqDdvaMsdhQy6lXr5A
Message-ID: <CAGTEBTZzMtACMASg_QQ1yAne1vvJUMsHPWZfcJ2RhrXOKvwpdA@mail.gmail.com>
Subject: Re: [PATCH net v3 3/3] net: usb: usbnet: terminate URBs and drain
 work before unbind on disconnect
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the FYI notes on patch 3/3.  Inline responses below for the
planned v4 respin.

On Fri, Dec 25, 2026 at 08:51:14AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > @@ -838,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
> >  	/* maybe wait for deletions to finish. */
> >  	wait_skb_queue_empty(&dev->rxq);
> >  	wait_skb_queue_empty(&dev->txq);
> > +	if (!skb_queue_empty_lockless(&dev->done))
> > +		queue_work(system_bh_wq, &dev->bh_work);
> >  	wait_skb_queue_empty(&dev->done);
>
> [Severity: Low]
> This isn't a bug, but one stable-tagged commit bundles three separate
> teardown changes, each with its own root cause:
>
> - the dev->done kick here, plus terminating FLAG_AVOID_UNLINK_URBS URBs
>   on disconnect in usbnet_stop() and usbnet_disconnect()
> - moving usb_kill_urb(dev->interrupt) ahead of ->unbind()
> - the extra timer_delete_sync()/cancel_work_sync() passes, including the
>   ones after ->unbind()
>
> The commit has a single tag:
>
>   Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
>
> That commit added the EVENT_UNPLUG / usbnet_going_away() machinery and the
> usbnet_mark_going_away() call in usbnet_disconnect(). It is a fair origin
> for the incomplete work cancellation described in gap 3.
>
> The other parts look older. usb_kill_urb(dev->interrupt) after ->unbind()
> comes from 68972efa6570 (2011). The FLAG_AVOID_UNLINK_URBS skip in
> usbnet_stop() also predates 04e906839a05.
>
> The dev->done kick also changes behaviour for the other caller of this
> helper, usbnet_suspend():
>
> usbnet_suspend() {
> 	...
> 		netif_device_detach(dev->net);
> 		usbnet_terminate_urbs(dev);
> 		__usbnet_status_stop_force(dev);
> 	...
> }
>
> The commit message doesn't mention that.
>
> Would it make sense to split these into separate patches? Each could then
> be bisected and backported on its own, with a Fixes: tag that points at
> its actual origin. Alternatively, the message could say that 04e906839a05
> is only the backport floor because the new code uses usbnet_going_away().

Agreed.  Pending Oliver's feedback on the series layout, I plan to
unbundle this patch in v4, document the effect on shared helpers such as
usbnet_terminate_urbs() (including usbnet_suspend()), and trace the
actual historical bug-origin commit for each Fixes: tag separately from
any newer backport dependency (such as the dev->bh_work conversion).

> > @@ -1720,9 +1724,20 @@ void usbnet_disconnect(struct usb_interface *intf)
> >  		   dev->driver_info->description);
> >
> >  	net = dev->net;
> > -	unregister_netdev(net);
> >
> > +	rtnl_lock();
> > +	netif_device_detach(net);
> > +	if (!netif_running(net))
> > +		usbnet_terminate_urbs(dev);
> > +	unregister_netdevice(net);
> > +	rtnl_unlock();
>
> [Severity: Low]
> The commit message says netif_device_detach() is called here:
>
>   "(clearing __LINK_STATE_PRESENT so concurrent opens fail with -ENODEV
>   and RX refill stops)"
>
> Is that what the detach actually achieves? RTNL is held from
> netif_device_detach() through unregister_netdevice(), so no open can run
> in that window. After unregister, the device can't be opened at all.
>
> usbnet_open() also already fails once usbnet_disconnect() has set
> EVENT_UNPLUG:
>
> usbnet_open() {
> 	...
> 	if (usbnet_going_away(dev))
> 		return -ENODEV;
> 	...
> }
>
> rx_submit() and the refill branch in usbnet_bh() already check
> !usbnet_going_away(dev) too.
>
> Gap 1 in the message also says the aqc111 RX/TX URBs left active while
> down "must be terminated" on disconnect. aqc111 binds a single interface
> (aqc111_bind() -> usbnet_get_endpoints(dev, intf)) and doesn't set
> soft_unbind. So its bulk endpoints are already flushed before
> usbnet_disconnect() runs:
>
> usb_unbind_interface() {
> 	...
> 	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
> 		usb_disable_interface(udev, intf, false);
>
> 	driver->disconnect(intf);
> 	...
> }
>
> The state that seems to need handling here is different:
>
> - completions that are still pending
> - skbs stranded on dev->done after usbnet_stop() cancelled bh_work
>   (defer_bh() only queues it on the 0 to 1 qlen transition)
> - the dev->delay timer
> - bh_work, which the old disconnect path never cancelled before
>   free_netdev()
>
> The drain and cancel steps in this patch do handle those.
>
> Could the commit message describe that mechanism instead of blocking
> concurrent opens and killing in-flight URBs?

Agreed.  In v4 I plan to keep unregister_netdev(net) as-is (dropping the
custom rtnl_lock() + netif_device_detach() + unregister_netdevice()
block and avoiding an additional explicit RTNL critical section around
the drain), and to rewrite the commit log around usb_unbind_interface()
endpoint flushing versus draining stranded dev->done skbs and shutting
down dev->delay, dev->kevent, and dev->bh_work on final disconnect.

> > +
> > +	usb_kill_urb(dev->interrupt);
>
> [Severity: Low]
> Gap 2 in the commit message says:
>
>   "In two-interface CDC drivers where the status endpoint lives on the
>   control interface, unbinding the data interface first only disables
>   the data interface's endpoints in usb_unbind_interface(), so
>   dev->interrupt can still deliver ->status() callbacks concurrently
>   with ->unbind()."
>
> Can this overlap happen with the pre-patch code? Only usbnet_status_start()
> and __usbnet_status_start_force() submit dev->interrupt, and only when
> interrupt_count > 0. The only callers of usbnet_status_start() are
> usbnet_open() and sierra_net_probe().
>
> If the netdev is down, CDC drivers have interrupt_count == 0, so no status
> URB is in flight.
>
> If the netdev is up, the old unregister_netdev() -> dev_close() ->
> usbnet_stop() -> usbnet_status_stop() path already killed the URB
> synchronously before ->unbind():
>
> usbnet_status_stop() {
> 	...
> 		if (dev->interrupt_count && --dev->interrupt_count == 0)
> 			usb_kill_urb(dev->interrupt);
> 	...
> }
>
> sierra_net is the only driver that keeps interrupt_count > 0 after stop.
> It binds a single interface and doesn't set soft_unbind, so
> usb_unbind_interface() disables its interrupt endpoint before
> driver->disconnect().
>
> In addition, intr_complete() returns at entry once usbnet_disconnect() has
> called usbnet_mark_going_away():
>
> intr_complete() {
> 	...
> 	if (usbnet_going_away(dev))
> 		return;
> 	...
> }
>
> So the reordering looks like harmless hardening rather than a fix for a
> live race. Since the patch is tagged for stable, could the message say
> that?

Confirmed against the in-tree usbnet_status_start() callers.  Since I
have not identified an in-tree case that requires moving
usb_kill_urb(dev->interrupt) ahead of ->unbind() (and I am also dropping
usbnet_purge_paused_rxq() from usbnet_disconnect()), I will drop that
reordering from the stable fix in v4.

Best regards,
Yaohan Li
