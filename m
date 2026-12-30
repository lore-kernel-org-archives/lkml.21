Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625205;
	b=m8RD2FwtDxkCN7b2cYJyqkRWkAJr68A/pXQswT7lWILNihV0OCwBwvrsdK516JPWjsfl
	 eXVCwgTTm1Hlgvf3VQcZEuszQTUXSZS0Zy9WJtmcbcVqY8vyTWxPjTJBmisA2aCalyZ7/
	 N+I7OP+vXcXCZ70o5SFoi/U2NfqQiHGu1w21coYY0l+lysDjh76iRDLxsA+Q+z8bFGou3
	 6AZIljSRq4IcTufR64DkpweM0oOztCYaVshvM9wRIORPlTdK1zFHyrz3+Lq4P+fJMiX/M
	 B7yz/gfobidi6lu3mjV9qqUdh11kCIql4xSnkzbVSnVa9ZJbv1+xoRb03G8zxFA6bWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
	b=JmGg9p0yMTDK9LdkP8mby2mQb5T9a6LVqXqF4fPkHaRP+h7AGjIpHEqGDCkYEBbHKJwq
	 eobLkmILF1OMCvd1FcjJRGbmaz+VfWjkAUNK+gYsuvadrrFrf0QyajhgKhTdGMOnl17AX
	 XpvUvNRqL/eCCbLt/Z/pbP/PO2nmiXe+4uDvW94lUEVeGvvLxdEHkLUTOv2G9flnLtM86
	 sItZ25oeBUW7gQ+kElBnO9m6abS4YLxS/E/UFHDoLZFvu9xjUULkovSDLLbFH2Bl82YAm
	 JMCsPWmtaghlme+uWFKs4kkoHsyHvkBaBJo38udqIRKcAkmgmzlSaMurAovn8o6Lprw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmTqMR5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEAA606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEAA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmTqMR5f
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso5635455e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625204; cv=none;
        d=google.com; s=arc-20260327;
        b=sAH5BOWSaQ0LOAhTyHqvrthwmBWa5BzDMVkEgmV6ewA4sFEM1PH0vdfGJR+EkVKzgR
         lSSpbGFylvFBEaFpXLrC0c3GUKVznb+HnzY9KsdVNdxZl2WIOtucXw2QC5Q67VqQ/ftU
         9/yvdOA3AJe7FpsPNLcu+6QHCXm24Xx5YdfT9i2HliYxRq3lio5+k03qB5/ZlQwUntGA
         KwvjqvDyQrt6a/ZO53hwDGTlE/GHwzmRQlA85GJFLFKoyNPsN8enDsXPNTkOs815mCza
         MkEZwnuj3YW1du2VPyjC49QENZ1rwJ9Lsvi7AFvxlG4DBSFmOtGrLGlFQQ8hJN3rX7a/
         Npbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        fh=gEbKTw2fs4NOGN0rmYA9ZkYR4nge5YuYFfOXUWLJ/r4=;
        b=dZuxXcAXkQmWV/6Rq8gLJ0dHPeDRdkWfRU8QbvYXZjS+QL7aD1BOcXTGVKZUfU51fT
         rpYgacYYwNI90m8zEpr3PLAXzMG3dDcjXAR8q84GrOUVzFICF/ZLW0mik/utyFrTCpZO
         9DbWMZByhM0cziiq/84BU9jy913soKz6q2jYwDTEevn9+BEO8Scomfi/RA/N7pvVxqBW
         aB2EiGL8A03TkN13y7NEwV/vEi5VUiegCsFuMUzx3dCdgAJZB2PLNeqt7/bl5nKJBw0A
         +mLhYjXhNetNb3hamvXokdOl3czTjxGaaw5u3M8N71qBurilxqTwuOES5F65a48HwFwf
         mqxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625204; x=1799230004; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        b=LmTqMR5fI6OqrDhrqqKeUUmA+Ui66Gf0eu9hyzAShplfY+lEFJWnzMg7155MOga1L9
         hd+2fictpwIyKsghGV2xzkKbVzZHtuL/Rx46ZyUudodc1JAI4H3ayKthlzaQF6HgLuoc
         Fqm8v/bSeA+dO16fLvZcR7mRQEhd1cjvbkn0WK7HyD4gvhopGM1xQaKMxHWhhVXmeFCw
         rHx+lS8G4HRmDaT8GZgWhnhVUvZbv74YzaFYbEbq5L3jYI3Nlx4+wzXxyiLwF7eCo6uI
         +jdihDxkvMuXRvXdzqnMJfzz10KTaZGETh8O0WKHioUjccQ2TS3o8Fw14uDBHhAePgIw
         O9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625204; x=1799230004;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        b=CdWDulnTRJVMvy1Kc3dApq5n4kGupc0MjTCApFtqJNzdncHIsupKmPCylbs2xkXifL
         Uq+TJ+Edbf56bkNULVJwI7ls0Q08Vamzg/UtxYB0dTkHU9BJdH7f1knpxx9J6IRpLc0s
         xDLEeWfZSVIZHnAu4cHE0jdD6FhGpUbferfcGlFYw2kjj27gQICvGemt6mkM39wBoT9H
         lOThAa1bf5T4aCuol+HmsZmV75nfnhcK5KZ+KvosrCdEtwABJsgCfraGHuBMbzP7D8JU
         ToOuvbEtuJoev/rwoxRKFMlK7TGVEOgegYIWrIPZS+mvSnKi+gCcIhRzEMvA0l1oa9WB
         IrKg==
X-Forwarded-Encrypted: i=1; AL+hErHrpX2kJgJ3KnUKQr5fDn7GCk8GW7zrJex37ZsNQtXg/9F6eJpdZpmJULHvC9MswhsD0ezNkpndUmv6M74=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjWYpFozk4xj71TUHqQdEmhVlyuW4KGaTpdjtQUYPT0uZhVC/S
	B6p8DFixgEMG4wfTeXKsjEDir0dQiYpjCzg3L7JtqF7MrKj7u7XExIDTlrECkaSLOwoy5+KclvJ
	zt2BSvhwMDRFymxIJzuJZU9rA5jKjGSA=
X-Gm-Gg: AZFdTZeaS2E40lnHeRpGScK8MiRTXLkiQf5EhraaiwGWRE8GsPXoiqAotUbE/mkY7Pr
	fSLQHTzzYBDIZOnaCCRUHhIy8REf6QpDXGn/fKCkaluaTVghhKcYa6+fJ0sGU+cCmW/9/fXHriT
	9viXiZ2K6NKNi7cHIaOt67+LGLrJYB0LXI8K9WbNAGhcEAqBdGLhXnZkhyWgZeH5HIjRFuDFHmi
	4wGmvkIMdT2Jzq/t7C6K4Ikdrq5IyKxiCSHCWzrVuaMC3/07BlDxzbmmZ9tDQyCceUDYsqsPxL1
	X4NDk5BWCr5sLo3L457RglutO2GCh0rfpai+5+Ihn08FyZg9+9fgsPwFQShfBCtnhsjDqmolXzG
	2RZaXiPoNWgDCaoZx00x9LbPi3ExGxK2ps6Du30ySfk7Hopet1pJhxe0J+Zc=
X-Received: by 2002:adf:e187:0:b0:4f1:497b:82f4 with SMTP id
 ffacd0b85a97d-4f1497b8513mr36186656f8f.4.1798625203603; Wed, 30 Dec 2026
 02:06:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230083558.85512-1-ziyuzhang201@gmail.com> <2026123044-nag-tactics-7240@gregkh>
In-Reply-To: <2026123044-nag-tactics-7240@gregkh>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Wed, 30 Dec 2026 18:06:32 +0800
X-Gm-Features: Aa3M54qR1IWtSjN0wq0oiDfhciUFmlbs2zQa6qT-3KObqcdPtrO514AErR8h3sY
Message-ID: <CACPoYJxR=3BbU_9FQe5quXrK99N_37Xu+tTRzvjyx6wnbh4_Aw@mail.gmail.com>
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Juergen Stuber <starblue@users.sourceforge.net>, legousb-devel@lists.sourceforge.net, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 17:04, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 30, 2026 at 04:35:58PM +0800, Ziyu Zhang wrote:
> > tower_read() holds dev->lock while looping until read_packet_length > 0.
> > On disconnect, poisoning the interrupt-in URB wakes the reader without
> > producing data, tower_check_for_read_packet() clears interrupt_in_done,
> > and tower_read() re-enters the wait while tower_disconnect() blocks on
> > dev->lock before setting dev->disconnected:
> >
> >   tower_read()                     tower_disconnect()
> >   ------------                     ------------------
> >   mutex_lock(&dev->lock)
> >   while (!read_packet_length)
> >     wait_event_interruptible_timeout(
> >       read_wait, interrupt_in_done)
> >                                    usb_poison_urb(interrupt_in_urb)
> >                                    mutex_lock(&dev->lock) /* blocks */
> >   interrupt_in_done = 0
> >   /* loops forever if read_timeout == 0 */
> >
> > Convert dev->disconnected to bool, set it with WRITE_ONCE() and wake
> > read/write waiters before taking dev->lock in tower_disconnect(), and
> > check READ_ONCE(dev->disconnected) across read, write, release, and
> > poll. Register wait queues via poll_wait() before checking disconnected
> > in tower_poll() to avoid missed wakeups, keeping the lock/unlock barrier
> > in tower_disconnect() to wait for ongoing file operations.
>
> Are you sure you need to change the type to bool?  And why not just use
> a real lock and not the WRITE/READ_ONCE stuff?

Hi Greg,

I changed it to bool only because READ_ONCE() and WRITE_ONCE() don't
work on bitfields.

Since disconnected is only set once, I thought I could avoid adding
another lock. We can't use dev->lock as is because tower_read() holds
it while waiting for data (and tower_poll() does not take dev->lock).

I'll rework this to use locking and keep the original bitfield in v2.

>
> And how was this found and tested?

I found this with a static analysis tool we are developing and checked
the relevant code paths manually. It was compile-tested only as I don't
have the hardware to test it on.

Thanks,
Ziyu

>
> thanks,
>
> greg k-h
