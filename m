Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552699;
	b=UHaE1ChsBMfU0GgBlR55bxQDBUEe/hY7dWAcq6htIOhdjsBzLCYf6hVTaj0fnPOydq6r
	 xW38q9KAZ3AsdGbm7zltYxCy7TbVJcE1KFWm073AFGdgYyZCSwMQC3Jt8n77y6qK4FtSB
	 jk/yma1Crd0VrtJoeVypFHjiDBXJ3zqJI5rNaG2blotdLF8PmgrxPV+SX4o998KhzUQAf
	 2riW2H1IWgYJmOvzFRrumxZdNrfX2NfziAlkfpRuRC7XCj+GP46IabxnPIVcMOwpfVU4r
	 lLXLJFOzs8PxtczhXMJU2g1nN2E85sTTWOXEDmxI7cc2nldVXqwP3aC17RQkiPhQvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552699;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0qQSWGtAiJPCy0Ut7WVagMRsM2d33LHZNQhVddw8Irk=;
	b=RGnFWbE/UefH/gJF/assuMBvUOWcualHp4SCJ1KnlQ2n4Be0x21d9ntWj+ZEuQgXV9Rb
	 1HZQsJOqj9ohFy6Pt5S+n25ATgZsee1ksSwNU7RMmwvcmg8caIRtPop97ki+dm9QSXl6e
	 dO38a1wU8qn7Yp51omhaWSx2+KzjvEFKBA2ffYKEsmQHWMtKes8l4bq5WQlMX5u4A6cTH
	 SSJB2rqHP6MpTVMAw5H+4hDYnGX/jExXzCRxjaWI0gpnnopU/YramlDEQgYhNi0tA+6K8
	 DqCp3Ip03nNvVYMgPvVpIZpr3TGFFAqoJgXXkhMeI1kxQoRwqxaYSpWLTHnJukCELdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=AAvktffV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gN1rS9GC;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25958606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25958606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=AAvktffV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gN1rS9GC
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 52CA21D0005B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:11:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Thu, 17 Dec 2026 19:11:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797552697; x=
	1797639097; bh=0qQSWGtAiJPCy0Ut7WVagMRsM2d33LHZNQhVddw8Irk=; b=A
	AvktffVftVaTKEisl0S7PBcJVCzlDf7T7uQUF7sH4KG+KTpKopXilZSx3kIKG7fv
	CBrOrbEBvciOv9RC6RA8/xj7xbDQbYL48lTwVGpYxZuFLZrF46+JarDt5QS5qpre
	unUGR+YiRewt44hoz5CzYVGq0CVboMpTcOJSvZA+bcX22sGipBrQ/8vFj2E2bNup
	69MV/if7N7U+o/g0f3sEyCsgzfKz+KFm5J2Tvsz+mutas6NNOBHhacaGyEyLz3y3
	rRqCcZfYIl6OKLIzPWG+S/2VqDDmL9eCcwAAC3RVY+bBU0wfUpzMk7yXNc/snd0I
	ZQsvJU0oV9Km03nOdXDvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797552697; x=1797639097; bh=0qQSWGtAiJPCy0Ut7WVagMRsM2d33LHZNQh
	Vddw8Irk=; b=gN1rS9GCiUE3IWYWLDCqWBcYmBb60+v+b58Ef7ZggxjP7oj19Fo
	liLc42phHf300XYq23qFynorWw9VzG8SzxoNbSEXNa1Js5smt8VCT4ic5Hr+E+6q
	ox4JESuGHs3fVNi8nqAR0oCbYWS2slGpo3pBIh+0jjTnw64L2Pr1IEXMt8tDUBZy
	02658P45zNTrvY+B0T1P9IykIf764jti1h2m+scWbPC8yvREG2ZBf6RS6pX3Vz1w
	dAshx5Rl1yhO1FcSuW3k2AbCLhZMufzcly9/HWHrab7EWzaxPRhZXiqjWyI6z9py
	2rTfebMXQajHOn8/fwiiwG/Q4CC7+CYe1sA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797552697; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Qz8xjq4HABkWHKbhkllZ0nCB5Ztgpar21l+xpb1LiDxZ3NE
	lqasRO5z2VjW0wTifIQnPI4/RcWBniNVxIA1FaePhiCur+bMKosS9XUVyvTro3wg
	ZhlMmK+WNK7uYIq59rU8kwTHjAQHXqvmMg3UyF63p/m6HJ4bn+YQ1/e5epethRhH
	vBVnfr6R1lg8vnrND/5aYAZ/r62tOwzWZa0Ev8osGhm0qicc0ZpzSfqp92G8JUqs
	d7y7cUzl6uOwghb95VKW6INyQHkq3+Xd8eKhR4zbHepyMi0i8ojolsQLEmwDQnNq
	6SXpHYzYwxDN04S2HayH5ZKzQ3Pmbhoe+mZ7RQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:3t8CY1iSU9JeVuLjVSFMqc/ytohLuAFQFr0sfckcr3s=:GZSGeBVXhBqM3QlvHHFolMSO17KYm7bMlYzb2OI89Mg=;
X-ME-Sender: <xms:OXoka5aUFrt4Iu--6JvL22UPvt_TJFHhrJerQf2WO55LVgNapv2OIQ>
    <xme:OXoka-MVhNnxpixGavhx1ny7Hg5iT9GHnvajaiFU9HdW9Dnw3tVpX-bueIeZGzvse
    VRIaYnNgeFn0KdzJQ2Vz2oPJqIfrl79oM_hvPIqbCwkewumoGkWx5MI>
X-ME-Received: <xmr:OXoka2Z5bP28YZ3-9J0vhZjj7Sjauu9AEBZ0PDTdnIfznNkJ_ZGsX6Jp4JPcsRmO86Ub3keYQ9roAzSxO7lQJvYJU5Nk>
X-ME-Proxy-Cause: dmFkZTF6XN4WAs886xHMgxIVUxsnNAZKi94w7Z+z9l02Qa9eqTOplkQct2OURUkGL+dth7
    OA98NDn2og6gJ7Wkee18s6tzMSqIZRutOQv+byLJ6q6e0tO/KqJyCrbCBkWDKdZrxxhTBO
    l4p8Cb82qX3pJxVUa3z0JSSjRoZswVbYcV6+ao7ES3Z7FoTi86wr4QvvVinTcujxpnr1kg
    DyAsm7nDh28QXqghzdriGIsuXjI1mGqtBWGowdrpsa99hXtLHARs7vtYGBHlDeAb9kAUCc
    ClTWKIPlHqjeGrz0q0jJfUiGyYc6AOJEFF2E4SRf39hzZHL7JyXTl/O4HLL1Ep+ZKHHOkL
    HzOD+jcEKMWEoeHX/UTvS0idBALqfPtHiTBdaKKvXEUcWOFf85XWpOnvJ73zYWY/4L/gZI
    MOtASGNBy9m+XJyr8jeEIWmTOtbMKwDw/l4N78swBGf7HMg0EXDm4GBzSRMue0D942uZ0i
    d+eA1VSRFPm9KAn5ItyMsI6yJW/f374paDzTCSVjtpncdcyCFExmxmoklvP4VG3Qs4HtNX
    TQ8Od4P0yeNkHxKLl4cIM/N6/C9zVjsJxIoRH6Mvk20jzGNpks85OhXwOO3jNC/cxDfD9R
    ujjakisbDH/0y4nnm0ZcvHwZ3c1EUa/pBud5EVXed8St+uwvpLfFCpufnpzg
X-ME-Proxy: <xmx:OXoka02i3wi8smEgVWzZx3kp_YlbQKkcvLsKHj98g9h56gkBw7Se9w>
    <xmx:OXoka0dc8J_HFqjf0RNJAF1kkWPGIgjzDROwQj84NKmlF1X7BMuoNA>
    <xmx:OXoka9H638rRScmQA4MjsCWks8tvnUU55x8qwP5_pBm7c5p5lIdOlA>
    <xmx:OXoka90jdLZTeTWcJULGLjYtWh7YOuSjXplG-heC79qmyvmX7dEs4Q>
    <xmx:OXoka3lDtwbI184rQ-P5eoJoo6lpK_cFCh7SpHr8GUwvfnYJLr5Ed79X>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 19:11:36 -0500 (EST)
Date: Fri, 18 Dec 2026 09:11:33 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Daniel von Mitschke <hello@danielvonmitschke.com>
Cc: Takashi Sakamoto <takaswie@kernel.org>,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firewire: sbp2: use coherent DMA for the management ORB
 login response
Message-ID: <20261218001133.GA184862@sakamocchi.jp>
Mail-Followup-To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	Takashi Sakamoto <takaswie@kernel.org>,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
References: <aad455ac-69aa-4077-a9cf-fc069cb73f71@app.fastmail.com>
 <20261208080949.10515-1-hello@danielvonmitschke.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208080949.10515-1-hello@danielvonmitschke.com>

Hi Daniel,

On Tue, Dec 08, 2026 at 09:09:49AM +0100, Daniel von Mitschke wrote:
> On Tue, Dec 8, 2026, at 13:56, Takashi Sakamoto wrote:
> > The GFP_NOIO flag is not strictly required in this function, since the
> > call is made from kernel threads without holding any spinlock.
> >
> > sbp2_send_management_orb()
> > <-sbp2_login()
> >   <-workqueue
> > <-sbp2_reconnect()
> >   <-workqueue
> > <-sbp2_remove()
> >   = fw_driver.remove()
> >
> > Could I ask you to investigate and test whether the flag is appropriate
> > here?
> 
> Thanks for the review.
> 
> I kept GFP_NOIO to match the existing kzalloc() of the ORB in the same
> function. It was introduced by commit c13ccfcf66b2 ("firewire: sbp2:
> replace a GFP_ATOMIC allocation"), whose message says:
> 
>   Login and remove could allocate with GFP_KERNEL but reconnect needs
>   GFP_NOIO to ensure progress in low memory situations.
> 
> As I understand it, the concern is not atomic context but reclaim
> recursion: during reconnect after a bus reset, I/O to the SBP-2 device
> is stalled, so an allocation that enters reclaim and issues writeback
> to that same device could deadlock. fw_workqueue is WQ_MEM_RECLAIM for
> the same reason.

I completely overlooked the reclaim situation. Indeed, we need to take
extra care of it.

> One caveat I found while checking: on arm64 with non-coherent DMA,
> dma_alloc_coherent() remaps the buffer through vmap(), and
> get_vm_area_caller() allocates with GFP_KERNEL internally, so GFP_NOIO
> is not fully honoured on that path. If you prefer, v2 could wrap the
> allocation in memalloc_noio_save()/memalloc_noio_restore() instead,
> which covers the nested allocation as well. Alternatively the response
> buffer could be allocated once per logical unit at probe time, which
> removes the allocation from the reconnect path entirely.

I think it better to use the modern way instead of GFP flags. Would you
please revise the patch according to it, including the kzalloc_obj() call
as well?

For the memory reclaim case, I realize the need to change transaction
core code, since firewire-sbp2 driver seems to need handling the response
from the target device to finish the ORB management transaction:

```
(drivers/firewire/ohci.c)
a workqueue with WQ_MEM_RECLAIM scheduled by hardIRQ
(drivers/firewire/core-transaction.c)
->fw_core_handle_request()
  ->allocate_request()
    ->kzalloc_flex() <<<need care>>>
  ->handle_exclusive_region_request()
    ->struct fw_address_handler.address_callback()
    (drivers/firewire/sbp2.c)
    = sbp2_status_write()
      ->struct sbp2_orb.callback()
      (drivers/firewire/sbp2.c)
      = complete_management_orb()
        ->complete()
```

For the above callgraph, I will make and post a patch today.

> I tested this on a Raspberry Pi 5 with an Imacon Flextight X1 (SBP-2
> scanner), once with GFP_NOIO and once with GFP_KERNEL: three bus resets
> (short/long/short) to exercise sbp2_reconnect(), then module unload and
> reload to exercise logout (sbp2_remove) and login. Both variants behave
> identically, and INQUIRY works after every step. The low-memory case
> itself is not something I can realistically reproduce.
> 
> (Side note: this device never answers the reconnect ORB, with or without
> the patch; the driver then falls back to a fresh login, which works.)
> 
> No rush, safe travels.
> 
> Daniel


Thanks. However, the v7.4 release is imminent and we need to wrap this up
soon. Please prioritize this.


Takashi Sakamoto
