Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630248;
	b=HGYCmjTh/Yofdai/bj8JC0cnC5rcfc8k/m/8umViWWBhArSekRAurkYUBD4cIQtWj3fE
	 oP+xG3QEW9kZO0CDGf7pbMwl5tMOx90jJYxxrTWXjYw4d8dhZG0+Wms+QRypdZeLGgxlX
	 0xmmE9RldJUMZ8b/YimSjHxMdbnpQCBuwEYI78FsI9Zdz46MFCOyqVsP+mP2lqosncKzq
	 Acat6T8b6XVRayvnfFou2n0qp9CT0qAHe2IKOoUOTgpD5Fqeke40aXytaxXMSlIXT8Agl
	 lA4VqeauOa0wtB+uOLQBN0TypyPCbfRVx9bTFYegONtHsms9C1QZZcYPk+QXR9S0mGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630248;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=TUZI4l/KNSNz2YRAVRMe++N43tpcXxm2Po8GMuOMHqE=;
	b=lE4pxRqbO4sMBGnylrkrqTtdXF/QXmbNWqSE4h0gIBfO8B65K2M1r+2i9Etn+NKroeQl
	 lYPqJyfKGBSqsnabhdLED7qaDyMo+2YJkSakR1uA9bQGNkC9de5lvd5r8UrKhL5T3JK+1
	 gBBMZC/25Iqx1uBFfcPTeSwhp+pdGtatOL/Z/VP/OAon0m2uC/axI1AiO+0lJNFnu6Z2g
	 McAugT4xD/tUeKx72Ez9EzZ43PMlbsUP/EEFc4yYKgc5SOprPOSvXkiEo/Fs/Wz45jDg1
	 pHteOUa+p5SgVUfmLFOSolVhAk70UPXlB3EnrWOm3Ka3gyIx+ytbl5aLz7u2S2OLrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VokC1pry;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166B0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VokC1pry
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798630247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TUZI4l/KNSNz2YRAVRMe++N43tpcXxm2Po8GMuOMHqE=;
	b=VokC1pry+SlXzHj3Y5PH4Q9KA8qsAO/dw++JmHBF8NKCOAZNtIWs6PceTfKBOQ/RI+q7YT
	Faj6o25t+f8hPvPqGdaJJ+2qxzpWpCKI/ceISrlbGEAMlHJrpuId2xpSPABU4BdW2+bWBT
	hvtRW69x+5RtuV/uixYSGx4MW1kpCmo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-97-IR6oq-D2PsqDlaNmIh1grA-1; Wed,
 30 Dec 2026 11:30:41 +0000
X-MC-Unique: IR6oq-D2PsqDlaNmIh1grA-1
X-Mimecast-MFC-AGG-ID: IR6oq-D2PsqDlaNmIh1grA_1798630240
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4DC9B19560B5;
	Wed, 30 Dec 2026 11:30:40 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id CA569588;
	Wed, 30 Dec 2026 11:30:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed, 30 Dec 2026 12:30:39 +0100 (CET)
Date: Wed, 30 Dec 2026 12:30:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH] signal: make sigtimedwait() sleep again after a spurious
 wakeup
Message-ID: <azTrXNsVX-ZTukaI@redhat.com>
References: <azO-Q4U-QYK2XtZa@redhat.com>
 <20261229184043.15571-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229184043.15571-1-eyupcanakman@gmail.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/29, Eyüp Can Akman wrote:
>
> On 12/29, Oleg Nesterov wrote:
>
> > How come? That comment didn't change this behaviour.
>
> The general behaviour is older, so the tag is wrong. The reporter's case,
> one signal and two waiters, does come from that commit.
> __set_task_blocked() now runs before the dequeue and wakes the second
> waiter for the same signal.

Yes, I only meant the general behaviour (without retry).

> > signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
> > do_sigtimedwait() will spin "forever" in a busy wait loop.
>
> The loop ends when signal_pending() is true, so it doesn't spin.

Ooops I misread your patch, thanks for correcting me ;)

> > IMO this isn't worth the trouble.
>
> Then I'll drop the retry. Dequeueing before the mask is restored is
> enough for the reporter's case.

Agreed. I personally do not really care about the reporter's case
(perhaps I am wrong), but this change makes sense regardless; just to
avoid the unnecessary signal_wake_up() to another thread, no matter
what that thread does, sigtimedwait() or anything else.

As for sigtimedwait() in particular, the historical problem is that
it can't handle the spurious wakeups, that is all. I still think
we don't really care (and perhaps I am wrong again), but feel free
to send V2 on top of the change above, I won't really argue. But in
this case I think the patch should also handle the race with
__set_notify_signal(), and this needs ERESTART_RESTARTBLOCK as we
discussed.

Thanks!

Oleg.

