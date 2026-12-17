Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511527;
	b=s1ONw4W0RUSDO/mMjYU+4BVzc6OyEmcPI2jFwwRPK20nZGws8CNFJRLLhSa78EsE7pv9
	 WMQDXVQzHx0Q1ir7hyLMUMxbdog8ntF639rjTJrorpi9NSI8t4IMj4AfUfk9XTCOTZl/1
	 QQCbcqPkxvxXG+TkXUpqV2plQuk6qWCrAwT2vxbEvSveU41kPOnar1caeZ7rgOIik/kCI
	 +IifXOGfwoW/OtiQDhWcW1oXtYjYJ9e+FQBBHpkqEoOjij2/L5+pl076djEHF57B25uco
	 SSuJlXe+652qbgv3nXmN2PdiPKe2Sylt8fhcrSuv90CmGs2FQXK1Zua9w6PX47/zVIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
	b=HjEHS3OFjm/v93CVXPVV3ssGgMvlq1OkoNKQesDebUtK56vzk1mR49lU8HQ6DOa8z56x
	 Cdu8xVfc3EEdf5dB9Rn8nYh8U6+tfPGsbekYJKAt51O4dcc9NwQ1JsF5Q2BiGzVimx3Vy
	 q55lJX3j+EI/h5WukAUxDiyHGfFLBuMrX+/4s1bmsvpFtfGL8vuXlHegBVxt5oKU7KcoG
	 i8V8RUmhijPx4BbxO0Mg0El5Qnmcp0rC4FnXnvfwT/YeUm9RW46HHHeQraTVqItnn3rEj
	 xJbzN8K0NYEqM8uvCMkmqZJS6TnNhjjiiz1ZDsXmGfxQ19Uo6qyQCsvDcb4Mbxb92fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09773606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09773606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so369655f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:45:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511525; cv=none;
        d=google.com; s=arc-20260327;
        b=ROzeChXvPmV/iN1xopa9s3DvTTyfFEheMOr5tNvObW/JptPygtWN7rlhflI7Eo8bGr
         GxX82Zm//Ya/iGG6+wTmwPXo22qrnHh+7z3nNCbSmkDJ+jAnIvj8XsutD2GZqHy4897V
         JN+pAlQuzLIuBL3bKq8uwHVN7XFpwMlqdGLxvKhbnisvC2PUqeXcmfMTvhGecWv+oUOu
         x/gUtna/iyZY9mm8rEFBBKq9zGhU4gVWxnoNALQYfRnySe6UaCnaUDoE9P/Ift0xHa7X
         SmVxDH2xxDzRREl+vtbGrSvm1LOQnVl0lCiV67y3IVTrJRMZm4DfmJFoGziO0QupYqjH
         wMMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        fh=JhwRtglI1LQsjnhVRUYjQ15toUivip4vxPD51FUWArU=;
        b=ETqtItRH2WP7cAIV1OGkvXrV6I9jG/QvbwimkadkQAkal8LePgqlaLvp9kA7EJWVGP
         kA+YCGLb3380Dudx2EFoHZAtftvBUJPXjdVNNdYljZFg0JlRSoAekDddEjjhU11f3Def
         g1xTk6JCeJRCDCMdFO4118wIsrzcDPtbMgQuHyrRTYYegPIBbgUSw7P4QVeu8zj1M0c/
         Uy6LQS6rIVwJWmx6tSXHs4mlHBmja/So9CVWzzggjX/d/2pbej1JL7goYNsn5gwB6V7j
         V5VusBwinpU+YwnjWtfricfSsTmz2f6pYVbJZC7eslyQ2FfSGc8nbN+5vboAWWBtfF8S
         riHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511525; x=1798116325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=g+QFghQ2kLBTTY0F9SB1HTiITqt+KWQdD0IDbSFz+YPjz3bMa/EWB/z3JYiFDWbiCF
         JPPaVDn5x06Pr5qfNVfofcecc6161zKnNjvJlYcrXfmcDhFd4w1PE7lKEFI34GnDSrDK
         xQZEZWl9K7EAyq6inC+UjcV/E5p4j0S6fDAHGDRE24vFvdGMuE06dKt5fAlKjs3Pp1sC
         ALAyMceZcNU+7+DSgkJKXJseNuAaeKc4aIEuxULZbAGaPTe4VK5Xhs1yYNgCSJpKY+ZE
         kIGFrdf561TCmAWk/zKpdz218MBR+80nwfOmjR1LrUgQ69cjmykxkauYU7oMG/2cUU49
         XbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511525; x=1798116325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=nvQyk5d//F15Aw0WTmT0vvR2VHOA+AO0EBjnUjOKD75PzFxIzAy14y/ji+538Fum3x
         NBfru+GK2BqkjYe2fjx8zd5if+b0nkVqqe3n6V1KsjYRMutCAKPHRevz3qGbrz2rHwEu
         Iu0DpEj4+XKMxDgCNnfDcBri7HztIafRPPcagC1/Jdihix/7jq//Q7aqaUDIb+wdtnfn
         Q7WbYeAZ4+afnum7rHSbysJ1Jvq3XQfipAZmdDE0HUC0w4oU6bTNIUpT2SrHCYpItFgT
         un132gwN8V6KsPCCLjYwgFmiwrwgVJF5E8wVueatnlYhN3ANhexvHEWZweEQvZxoulXU
         6/RA==
X-Forwarded-Encrypted: i=1; AL+hErFjAIasoQvQRjlo71T0uiJ/WVF8CCDgNI37QqBMcum7+laxvVLbeys0q9foZv+upWXxatSCCl44R7ixkDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkbtqpD4zdrk9ipQ0rQdZhqNzOtvIu2lhmfjr1MY3t56kTj4/t
	v1w3LHSc801Ed4h3e0p1sRCkEuxdexCHQSaz9t3ndRZavnBn/2fttyCW15muav8VKAWuLKUbQh8
	6xzxmX8SnIKsMk61SjUCd4r3EWBVTQoc=
X-Gm-Gg: AZFdTZfqPKWV61Zk/YqE9/MHQTKoYjHZLlMV5vTNbQi0xguJCb5lIqfEnsL80MjV+MC
	7T9unepUeyXd0U/ZCTDKpMiGzgcjmOAKMSHvkkgkg2puThX/h9IptCS99SqRXtJcDnktl5fpDer
	nIMzhvKFo1hKpGl9KD/SCXyRuS9HMrUdHNGGIr4wPLebcRRgfSUee8yT6M3O8gGP+JZrn0u4DHs
	7AzMNo9kUmLcuKS8T45Z5koBvSpjmJzns3yaGcaS95a7bzwu81+GA/CvNDody6EG5HiuYmmPHwo
	/5ebGdguDcJDpnt8uB8aadOLGm9UVbdpOQucO+mey1R1ZQyKlthG9nubZHqpKlu2fLSDN3wet0j
	HVPeItLUOouO3Uaivh5/J7ZWRJuu0PbHAcN8rmYF/2P7MzmJTmSgYfs6KGMWAyhEWrjT0Trsh0V
	1slcvuHgnyFJ32YW3ru5sHHdUieKhR/AdLi7ZQ
X-Received: by 2002:a5d:5e8d:0:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ec1f1aad83mr3596331f8f.43.1797511524973; Thu, 17 Dec 2026
 04:45:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com> <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
 <87bj6l9tr1.fsf@bootlin.com>
In-Reply-To: <87bj6l9tr1.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 20:45:10 +0800
X-Gm-Features: Aa3M54oiNMgpAKNffXq1FEEhYMKKLrVVncOd4g5XUplAO6DJevkkXDZB3pmZFwE
Message-ID: <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, alex.aring@gmail.com, 
	linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
	michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
	kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Miqu=C3=A8l,

  Thanks for the reviews.

  On 3/3, I looked at waiting for the worker in the cleanup, but I don't
  see how to do it there.

  mac802154_scan_cleanup_locked() is reached from
  mac802154_abort_scan_locked(), and both callers of that, the
  nl802154 abort_scan op and mac802154_slave_close(), already hold the
  RTNL when they get there. So the cleanup cannot wait for the worker
  before the RTNL is taken. Waiting with the RTNL held, for example with
  cancel_delayed_work_sync(), would deadlock, because the worker takes
  the RTNL itself to set the channel and to start the device again. It
  already did that before this patch.

  The worker also calls mac802154_scan_cleanup_locked() itself when the
  scan ends, so a wait in there would have to skip that case.

  The patch does not hold the RTNL over the whole worker. It takes it
  before drv_stop() and drops it after drv_start(), so it only covers
  the stop, set_channel and start sequence, where the worker already
  took it twice before. Sending the beacon request and waiting for the
  next channel still run without it.

  Did I miss a way to do the wait there?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
16=E6=97=A5=E5=91=A8=E4=B8=89 22:37=E5=86=99=E9=81=93=EF=BC=9A
>
> On 14/12/2026 at 17:26:03 GMT, Suyuan Wang via B4 Relay <devnull+shyckles=
s.gmail.com@kernel.org> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > mac802154_scan_worker() stops the device without the RTNL, and then
> > takes the RTNL separately to set the channel and to start the device.
> > Aborting a scan runs mac802154_scan_cleanup_locked() under the RTNL.
> > That function does not wait for a running worker, and it also stops and
> > starts the device. The two can mix in several ways:
>
> Should we wait for all workers to be stopped there before acquiring the
> RTNL? I don't like much the idea of covering this whole worker using the
> rtnl. What I mean is in the cleanup:
> - wait all workers to finish
> - acquire rtnl
> - make sure all workers are done
>
> Thanks,
> Miqu=C3=A8l
