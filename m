Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797567999;
	b=QMkqUb8uPRH2RYhWeYHlNvDb/2kAmHHTbz63b3/mlnAS4ssPa1I2WQ1smSA9fWdWBf01
	 eRmLKkKCwF0ZVvPIGeNCbqzO6EfWVLUQYHN6CuyVeTAwM3Y7ZbdzpRRb0nEkoKBB9He/X
	 0i3NJbULNDHS0hpWlADE7Bo94cumIbsvF60FMoG4UU6r7YJL70602s0czXbnpbzeZpvKS
	 n/P4l8OzFC+lneGbws6qASu9ublMz8Ipa1AbS1Zq12JIIFdtMfw9fWK3R/P29ZLVtK0CU
	 NKROXzyyrTAx1NT0hsvZU4xPoIIzLkcQbCreyiO7xZztKc0kCS4NGGcsaz0WiqRWotw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
	b=DbFTEhJdFvhPpGwyMUJYQMWiZu/nJQJ/n32IU+PSYbQ0Op/SzT6x9OOCFLYVbVZs7YMI
	 IAuRt4eI/5DZb0agxFzEsxTcDK5sp5qaM8dNA7dlBx/iMl67+xdCFslgWrr8/DbXLZgeC
	 YHtmy8h2zY83x+1YPjc7E57+InrRs2EuuKUqK1kTU9g4nSSNNS6VLyDWpExVYpOvy9MJU
	 xGTemPziDwux3L9ovLlpmKOGE34dX5rLNgrxpTCFXzCuiiBuDsCE+amqH76Uq18tv11d0
	 N/v/LzQP6f3GIln857mvKQX2knWujrqAoF3U9nOH+PVwFJiVqYadwoappzv32+PY42g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0BA606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4e4a4d77e5bso157643b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:26:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567998; cv=none;
        d=google.com; s=arc-20260327;
        b=SjWfqUrqg/cOBOanRAxkVCHOQ/QfsIgRWkSFUFRur2eawhDtcsODBVTfNXwn/d8QaY
         bY5RMKD54ExaPnXxCMDMQvNV5K+9b8Q/IAmovFY62ZKerTuQzWpflfaAq9JaHZ7dnZRK
         RILjcaxq4jXHb09vyJNg/okS5MEKHMJyEqqJ7OylatIo5L8pOPIGPJViSnA5jcxDY55h
         MjOGAcwkxlt/IWPce1yTmU+1IgkGjEpNCPMOkt2ERBrrn5v6/+Uw6qDtaxQj/1aSGEUd
         yKMihscLhlvO8atZzdQ2jTZep1e6fhAbfiQ4GTspurf58ZkzSVYc6nMpsJH92FSTwMlL
         eGcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        fh=jcgjXD5NsEYxStLiBTDLeDZKzuEgv+VtoN2bzFViWG0=;
        b=VqPHA9ASH3ejN68Z+saEBJnU1puB1plmqcV3MdVYntcGTiILtWAcUXr4QRs4YPC49k
         Fa4SyuwIGuEckyp8K/eUFHnfFlSklcBHN4RLNH6zHRTSF078UjhCEyQme9yeeXm0wT+1
         ApUlmBg29rL3AKYKjnIStX402FytZR1EQLIxx3OeccjmUxAWO/ZmQtVvSx4g6wOOjxzh
         /LeEcVxWPxsRkeEhssrkORagzxES57aNKfSD1oCRHgRgHhqhMF2WkPgvgmXAQY38dB54
         YKuQV8aVGs0lQP5TVcU4kn7YeySJzEQ8CnTNngTyGA84YTVRUY96xd+4XpIcWSmOdt96
         NX4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567998; x=1798172798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=Gz7QCIRMIINim48oJZ+vzvlsOVO7WsYhktSqwmHKF+VV5/JBygAIwqr9u4v3YBAHU9
         0/uYUVP/UspeB7Y6S2+tcS/rpT49oE1NSDDoWz0/FED+bopSF+J9xEls/BarMgFcUbqj
         9vF1D95VxjAIS2tUyefqlHO+ZYwGIK1pE4rZyBgnh/eM2HNMOHwkD+3voW9bKTqPDlfo
         b+Xy76WJOTV+X6pqXxqqFVdmdQ8l9pnYIIYmmNiulbRZsOC2ShOfLt0NsU+4mJH4QmsP
         /+bauXEOkvgEJWdAieYmzEZqSGt5lm6kshMxBg3nWwiJPeI0/w4NNeubHee7An0RezKI
         AoZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567998; x=1798172798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=TKs94PiFZfbxhn3NreMaJgvB7CXfQXDPG7GDgTNR1xZQ8FF3YZpRYlLvAKSQAxj6D2
         8Lt0NcJlwdlOa2itfer3FOgLlA3aEQKg+hyrD5AOV9DBw+BWIjAAC6qtqwC4NuSbyVZl
         zop+mNlycgrbo9cF1UpRWANFcZbcEUyCU1SR0IPSODT+TRtIs6RO/i/7XMQwLv4DGiQ7
         AYmOv1fgFyv2mqLxlogwbzUiN3sPjc44uxjHzXsbCUJZ3AAK15OJEEcEMvGDV17iB9lr
         ztBvkPqhonUZERuZgkGxJWVPdnLubG/xnZfPOjqBpj4fWXcifT5jZi821lrDSShQ8t6g
         rqug==
X-Forwarded-Encrypted: i=1; AL+hErFo8mshjVNh7wo8wwQKkn2DmlvpLuI0yOIMWaiBIOS8wxF528ho18qhEMqg+9wl3sOHx0qcac4E1VlmC+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMpCfOcYWFBIt/5irAqGLKUDr58C9rusnXSdmuOzQIOAGhmuhV
	1TWDb4GTqhNLlXiVaoNyGIII7RLfN2lKIvMLyjl0VdKCS11IkuBpNsQ6qMifRiv66Obn0GA8Cdq
	Cp1p/gJf8nvGjsQLF91fMuvPy9zeu9VM=
X-Gm-Gg: AZFdTZd741qhldBB+9qOB0lcbUOyzTWEYXbZpl3yfmnEERGMNghzPj4ACC42roIrn7q
	F9b22I+n9ZVoyIloToLWAPWO56CvC5vjrHAgkECjh4iHVUlzg2lbuNINp+x1E08OCR/B1T7qyGp
	5zFS+D80WL6pip6KXIBwEszBnBC5ZmLnCz3AIAsTc4+BHuFUg6Zo+TxQ5hZQ8Xx+b0CV7EZK6I1
	AV013SCKOr5c0lYHy3BKuHP/ZUX1+2rBLZS5WusS4CtL/vPlMSs8ZGRWfAV1FBqCUycha4iEyiO
	1RgALqgjwsIBXFvXKeXIPWIsn4kMDje9Ws5hLncgHYXlkPU9KOeOfvlZmdatJ/CIRYI1/1pnDFc
	HFkiyLIE26SXYNrz4QYRBrU/ZHMXp7BcmCF7QbImEBP0xpPr5y2ObnAx+39GEJvGye2/lSiOPCy
	oGa0ihcBMWQ9gxgvjgIrE1ZN8AauK+Z49pYMI+pbPeep3FrVCT/eifltg5Esch43nD2dqjik7In
	uH5UzJ9yUgZs8KYrz6GM4Qa
X-Received: by 2002:a05:6808:bc7:b0:568:195a:3bb0 with SMTP id
 5614622812f47-582536dbb13mr3328536b6e.23.1797567997784; Thu, 17 Dec 2026
 20:26:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
 <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn> <ayKTzIMKpln-n-dD@fedora-laptop>
 <1797484374.ab37f673ca09@bacik.io>
In-Reply-To: <1797484374.ab37f673ca09@bacik.io>
From: Ming Lei <tom.leiming@gmail.com>
Date: Fri, 18 Dec 2026 05:26:26 +0100
X-Gm-Features: Aa3M54oVUa1Dbs8rL45ZqVYk7p_9U0smxL6TwA3dVZzFbg10U-DfXpWeejxqCuM
Message-ID: <CACVXFVP5B-ynxnjZX6D5hKWHQRJVOSH59m+FB=PJP78sYD+Q=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ublk: cancel commands left pending during recovery
To: Josef Bacik <josef@bacik.io>
Cc: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Josef,

On Thu, Dec 17, 2026 at 5:51=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Wed, Dec 16, 2026 at 02:36:12PM +0100, Ming Lei wrote:
> > But they have one cause, the same as the late COMMIT fixed by
> > b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
> > ublk_wait_for_idle_io() should prevent that, and it never waits:
> > blk_mq_tagset_busy_iter() only walks started requests, and
> > ublk_count_busy_req() only counts the ones which are not started.
> >
> > So I'd rather fix the wait, instead of manipulating io->flags in
> > ->queue_rq() code path, which is too fragile to go.
>
> Ming, everything after this paragraph is from my agent. I wanted to get t=
his to you in case it changes things, I've only read through it to make sur=
e it was coherent.
>
> I tried it, and there are three things it doesn't cover yet.
>
> 1. FUA writes, if the device has a volatile cache but no FUA, like kublk'=
s
> loop target.  Without a scheduler the write keeps its tag after we've end=
ed
> it, and it's still started until the post-flush is done.  But that can't =
be
> dispatched while the queue is quiesced, so QUIESCE_DEV times out.
>
> STOP_DEV has the same problem on a recoverable device, also without your
> patch, and that one hangs for good.

Confirmed. Your reproducer hangs STOP_DEV on master too, and
QUIESCE_DEV returns -EBUSY in most runs.

> ublk_wait_tagset_rqs_idle() waits for
> the same write, without a timeout and with ub->mutex held:
>
>     kublk add -t loop -r 1 img
>     echo none > /sys/block/ublkb0/queue/scheduler
>     fio --name=3Dw --filename=3D/dev/ublkb0 --rw=3Drandwrite --bs=3D4k \
>         --direct=3D1 --ioengine=3Dio_uring --iodepth=3D8 --sync=3Ddsync \
>         --time_based --runtime=3D60 &
>     kublk stop -n 0
>
> It has to be async, because a sync write doesn't use FUA if the device
> doesn't have it.  Calling blk_mq_set_request_complete() before we end the
> request, and only waiting for requests that are MQ_RQ_IN_FLIGHT, fixes bo=
th
> for me.

Agreed. The next version does it in two or merged one patch:

- ublk marks a request complete before ending it, as
  blk_mq_complete_request() does for other drivers. This also keeps
  the timeout handler off the parked write.

- STOP_DEV and QUIESCE_DEV wait only for MQ_RQ_IN_FLIGHT requests.

With them your reproducer passes 10/10 for both STOP_DEV and
QUIESCE_DEV. I'll add your Suggested-by and Reported-by.


>
> > +     if (!ret) {
> > +             /* make a command stored before its request went idle vis=
ible */
> > +             if (file)
> > +                     synchronize_rcu();
> > +             ublk_cancel_dev(ub, !!file);
> > +     }
>
> 2. This still cancels if the device isn't live.  If the server died and a
> new one is fetching its commands for recovery, they're taken away from it=
.
> The device still goes live, and then an I/O on one of those tags oopses i=
n
> ublk_queue_rq(), because io->cmd is NULL.  It should only cancel if there=
's
> a file.

Agreed. It is a standalone fix in the next version: pin ublk char
device under ub->mutex and cancel only with it held, as
ublk_stop_dev() does.

>
> 3. Nothing changes with UBLK_F_BATCH_IO.  If you quiesce a recoverable
> device there while it's doing I/O, the I/O fails with -EIO, because
> ublk_batch_cancel_queue() sets ->force_abort.

Right, it is an existing issue and this series doesn't touch the batch
path.

>
> I can send patches for these on top of yours if you want.

Thanks! 1 and 2 will be in the next version. A patch for 3 on top
would be welcome.


Thanks,
Ming
