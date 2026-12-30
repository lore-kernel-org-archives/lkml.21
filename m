Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625375;
	b=Q3TXM18D0+LLaZX0R9u5uDA+VVUGKfZhgEDIIuGn0ZBjZbsf5NKKdDw5OiETluHl8L2K
	 HHvbtkVNpjBXT+WYGiiOaY3EKCcRGAH5zfLdv1rBu46+zHzgU19Wz0cvKmE57pvzwYPoj
	 qpohNtj7Udbubc6BQERI5u/TLcFup4GNUVC1NBnFDCAxz+/5uYtoF708T9HlpPdT02hri
	 XH4DFyfc3QKlAP53MfRCFLt4FG/76TSdaw26+4Toz4yfLLGyDcOiADGIZsOkpk2tuUrtW
	 XvUH1ZaMJbqSQePbQ7YKNLC7fVyRvGgEC90mHeie3LaxqkWilpFaCpn16lo88RAmh/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
	b=t1N77ZqFjK8+/IZM8Rd/85/LmYmPH4QqXdXD2UHBOnCWDWyXAdnJbUQexVNDk3sLRorl
	 b367k1EvOOMy0Sfw/sCUhlJM9k2bermPOweyicY9EkYcWiaV1AYU9KQ+EtE6I2CAKHNTv
	 pYH+8l49cstLKWBnPV7NluSOvCGvW6efrIpDDuGFDOkVPumH1LSzkWgQOyb+v4UhfB0Ti
	 QPW7uqxAzGx2cVHka0GjR3OPefnmF5l2GZKhN+QzFQ1TWx+8jTYsnKZgkIuDS0/yQBeiU
	 dkW+d9JFfgCeVH0fSXzb3K98RWgCe47g6iln8ckgUZ51GlrqCyBibB3XDFvjMCFN6eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vm4z2j5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139AE606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vm4z2j5b
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso8186825e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:09:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625373; cv=none;
        d=google.com; s=arc-20260327;
        b=RVEqSb9/imO38lzDpDelfdcUIFMit9gRVaxoxZsamqlUKun404jF4R0ZnoAjz2rs+i
         aUYM5Hfkq5AM/Vf/DWbyeh4kvd4ohAyBeB95S8AVkOjUGFFSxlHELAGYClWoihHr7mNi
         w/vFxq85E+QcLGqi02xiWJUj/3/2azrGZshbsQiWFp9mwhvqk8tpJugqaratNY/2FJGz
         dPC30Q73qKL5hkDWUkz2mE+ThS5lWd7cJJP1/vaAJFQ1WAGnNtGXWFZ4Kk6vLZGrIwZQ
         X5CXYspb/lX6zpkCB+G5o7fVh6dcuWpwoPKiG4cnZPgKjhobhAkrDkdOwiMGCK5iJSy8
         S1mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        fh=7l4bYnPB7xGTOmy6yOBqjljoZ3kgSD755QA+7hJYzDw=;
        b=jo6PC8T4+RTUcI4LjNvNl8tL522N+YeuUU3l6Lo1Q6omztD+71//nPPkHTfUNEu2lk
         x108My0O9F77JXTFRHVunDT3wujWBRsFOecBdjONiAycDgjbPf59xLYobVT179wc1NYB
         P+lhKyWFjCOzcgAFxtClMcL/lpkA5kVra/8r5wMkz1OFCPHwrNFRlfs7Os1weJP4/W5L
         cN+cCsO/n9W9HHiPLvg0sqars9cpq4VY15QLZ1z/Uw/Nr9N/KR0llsbSGtfLUBDJn2jr
         8i1N3S/QxhAhpY61JXTFn4bhKBf8WZRxjPfHZSv5eR86DEzZPusUZGJrzWzN+NiTYN4P
         qKIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625373; x=1799230173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        b=Vm4z2j5bv9TjI6yVrvvAKH2gODN0M0FTUBlcUjCwAzOCwZiN7Qj8/XnYC2aAdlu3IC
         Q+Y9Ts7qCCbzFgvVOxh2mpYSmWxXIXU+6KaM/xvhcpFsNlg4l+/NQvMWa7gk6Ryn0I4D
         0HQszMlxskag5/FrVkpesvSKKQcu/yB/Ux9Gi8VZ+Joee+x5qlCtGsiZK3Jgm1Uluy5D
         rQMTnySbAo900jrtLift3J5XUKF3OgxiRQmcGkwUIjwxk611u7ji16OfIsvrt9nGLdXh
         HSKcvKu1W3sFoN4QZ4Bkp+YVZ0raK2ksyTg44KIPzMYlaAIpEZCR5uJwAYpTLxwju9O0
         LqhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625373; x=1799230173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        b=I0LNCobXvhyWhWLE1rbyKth4QSCC90wDLofO/5oeLPwjr+w+btddhumdArcSQ0pgH3
         kS96mE/zPnMZcgTlqDYe+0R6hyeMsn5sKHV+nTBUgGGP3KIxfnW+Lz41XQ6iiXTJLLcg
         RVC8z/nKUk8FXB2kkCpNHNGUS/ki4raHA+QNov74icQVs7+qlZqiqkY6sXCg5P+tfBqh
         gXGXtP17C2NhcB3ciN90EVD0uzZaMZVsLe3o2/mcF9OWBoK7mgMrQRIkRG6lztSoZUIN
         2wfBf8XstHntsNdASBWhWJ/f8MMP7xiy+u67Prtz9tkZPqMQRcMfzdhmHYEx0gY+DoI0
         K2Ig==
X-Forwarded-Encrypted: i=1; AL+hErGWBOd5YLduRjoVg3eepbCfqIfAwe/YBQ+9eozTA6YTUO+bwYCwPj87CLUJF9UYQjQ8YU2qHTDeX+v3DaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIHFBO8w5CDe8DFuz0F1GVhlbx2xX99CRScVBgWqancLjeVkm9
	UVoqSjsE3ecdEJaGY0oTGGZZRG1jSVDKvZv+ZtpIn1oZJiJ7ZuANMhl+RCRHDjB3w56PczBYcKo
	LM8YHYryjhTxucaQnppzpHkK7FYIOdeI=
X-Gm-Gg: AZFdTZf/05aPiN4N1T3dUUvccpAHL73mweRh/ObGN5bQi+DW2zZVgYQ/wqHB8iPVuTA
	QHb+Swf5S4CNy65lPaZP9WLqJpBfPM9TiFgcfhvOUSe4Hqkf5CSVjF3+kZOlh/+7fuTRtXgiMrU
	bcbl8xYpHRpX5LPt2cs7ueAtQI+i6iCsRlKMjvhcVtjn30qSSGPsNc1VWYkThFG5ca12DiAeCld
	tsGjED2U0R2XhOn1valzskGYDxCQGCdDVxcG7/Tw1jZFszA7aLgcoHc4REr1GW1kjjKnMQMDaWD
	ulR8M1WJV2RpjbPTBH+dSLrc4W3wLqV43tQkPLevqAxet2iJS4QNY/pXGR8DCil61KGAgzS8VA0
	/aM88YoRHC/KM+/krJSCLIQqevTv4yXhRkREGWGc/ECrtBmuzI0Ww08UnlUIH
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id
 5b1f17b1804b1-4bdcf88f4ccmr403454025e9.1.1798625373245; Wed, 30 Dec 2026
 02:09:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230083558.85512-1-ziyuzhang201@gmail.com> <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
In-Reply-To: <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Wed, 30 Dec 2026 18:09:21 +0800
X-Gm-Features: Aa3M54qPlCxcOss1ymJrynJPLm1Agl2rwGUQoMzDN05Ui97YRR8fJqdz1srG_Os
Message-ID: <CACPoYJwSDJ-aWnwbwAXukexT3Rgx7FcJk9_uFB+-OHf78Hd7jQ@mail.gmail.com>
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking reads
To: Oliver Neukum <oneukum@suse.com>
Cc: Juergen Stuber <starblue@users.sourceforge.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, legousb-devel@lists.sourceforge.net, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 17:27, Oliver Neukum <oneukum@suse.com> wrote:
>
>
>
> On 30.12.26 09:35, Ziyu Zhang wrote:
>
> > @@ -461,12 +461,12 @@ static __poll_t tower_poll(struct file *file, poll_table *wait)
> >
> >       dev = file->private_data;
> >
> > -     if (dev->disconnected)
> > -             return EPOLLERR | EPOLLHUP;
> > -
> >       poll_wait(file, &dev->read_wait, wait);
> >       poll_wait(file, &dev->write_wait, wait);
> >
> > +     if (READ_ONCE(dev->disconnected))
> > +             return EPOLLERR | EPOLLHUP;
> > +
>
> Hi,
>
> thank you for the patch, but why are shifting this check?
> Once a device is disconnected waiting for anything makes
> no sense.
> It seems to me that chacking and bailing before you do
> anything else is the sensible order.
>
>         Regards
>                 Oliver
>

Hi Oliver,

I moved the check to avoid a missed wakeup. If disconnect happens
between the check and poll_wait(), tower_disconnect() can wake the
wait queues before this poller is registered, leaving a caller
polling for POLLIN asleep without seeing the disconnect.

Since poll_wait() registers the wait queues rather than waiting
for an event itself, returning EPOLLERR | EPOLLHUP right afterwards
still avoids waiting for an event.

If you prefer, we can keep the early check and check again after
poll_wait().

Thanks,
Ziyu
