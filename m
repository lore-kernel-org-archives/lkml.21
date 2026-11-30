Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049007;
	b=yRfST1ufF591Mmutkp4sjQfN9ERX86sUNC3oorcmXpeR3trsfcIf1KOPnc7rjxb0YD91
	 ZABXDOhHdMuJ0hj8qjn2NykCwi3bhZ3PJFLy3Kwps2F4m436ze89DsFi0Xgy3lUJgeQg/
	 aLkZSHAAp9Ut2zSMF2bwvAm0RrmrIrgVNVbSQQ0ATaOpoxX0Xm0GLDjV1gV4P0FNnrGOs
	 VpX9QuQXqQ1LjD708y3sqkLU4Rv4WLLe1doQJxIqjne2PzPkUdBlCmgiKQJNqSfLXBLuE
	 a9/u3lZKgD8Rt1TJG436GAJW3v1x9tsMjKEO/eaIbdGVzg58KYFuSE3fxcMBB6L5ExQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049007;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
	b=fP4qorq6gEqnF7hv1NK046HDv/lffFpkMz6eOMwB2oG4ycrU+E6Fylw+NWL0KhS+iV66
	 wMsDWN1/yLFsee/zRgFWyuy9wTUduA5sRgu3DUjPrdO5dyeIJncWvm2dARLirI+uT72Fe
	 UFFI1UL9UJ2tHCvYcvORc94kcsg+MRoSXq+KqDICzMYPIXJDUK/vu7Pdfa8RJjhXx4pwC
	 M9Hln3fbVW1MOlkOiyjYFWQDcKXsNpakCkewLe9IYMkUpixHjdQNy46ERVPkpf2m9upSL
	 aCsNMUhQ0cntEuV8U4tMQMC/hyAUbwl6J7iSyuU1KRnBr8mdtHOzmxYCkFrigGJnP/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XWrYtrHs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJ6R5enp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC972606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC972606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XWrYtrHs;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJ6R5enp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
	b=XWrYtrHsYUTwFYOkQEIy+uRDpzPV3oHSn47r7sJ4xYax2mb3457Jp//6+iXpB8X/d6Ab2W
	mE89yhMGB74Fledf48XIJBY4hdTYFudZQGJ3ZBSqskS8MAfi/ZE1d6KMkiqwoMBh2/fZIP
	RChxDdX6MgxTnJtTBTxg8Djkm2YDUCM=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-9-Ft4M5angPO6bCOr6xDGZHg-1; Mon, 30 Nov 2026 14:30:03 +0000
X-MC-Unique: Ft4M5angPO6bCOr6xDGZHg-1
X-Mimecast-MFC-AGG-ID: Ft4M5angPO6bCOr6xDGZHg_1796049002
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso6042571a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049002; cv=none;
        d=google.com; s=arc-20260327;
        b=CUzO51zfih/TkdqIbXi25CX4mhOpA/EWSa/8wCWQxJXZjWI97EGmfeBiUaNge8d6vq
         dlbpOQmyvnFwaInBmR/7TU5ircbEYagcUN3p7q7VOSfMepznOw2FRi/BysM0l1kDxqPD
         BNLdyGbIp/rEz9wdASZ6kvjoE4IDP6ylkLfy3mrvtANRKDho4cT2LB/ydRIKML+MAIRl
         fcaV/cn0jhwphg5kTZFvF7bAtwRQ7UK4NyO/IO6FljL+G3jf788QdB0cVMOV84JIPgxG
         pI9lXI8ZHDUyuoyxGqFwW1KGr48vEL4U17dlRqSRpG1B9whNxs99bq04joXVcxB/zRR2
         FExQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
        fh=7FDceBhq8IGvalqMbC9kkDK3czxwOvKkdYY22zqd5ok=;
        b=JhEO8Yp4QusJsv/uzW4ZVC1YS5LGIVr8D4HM+agcm2fQ/xXxDoC+Ui6ZW5sAvrknT8
         /zrek37FxtLwy0zUciaxcNW0mJ3jMQCddbBEYYIZCJNEjwpYyTgi8dxTVU8g0VwDdhLv
         toTMvZW0E9UE0uZyNRp++Y9T4LPrhePqWiLbEZm4yWxwrG6vwd+3Cx2trDl0JlqyTuIy
         d93mV/VB4xZH0XZh7sNDzTXKZI5CLJpKAZtWXDEXW5BHhRzcCTXxpZt+mBTVnyxVrUm6
         81l2qt/srZnF4L+jPQWzEGyDia5c5mojsByBpkN+UcC82VMl7VN5bPi8wAcEhNuDaWrm
         gWow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796049002; x=1796653802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
        b=VJ6R5enpWBZoJ2XXX4bgOU9HniLV1D2amV1cpMM738/Qh9v36bsBlg+10A8U7pe2+7
         78rif89IpzpCmuCTwYSM+WAgS9TwUiZB+15Xcrnt/WPNg2/N0KuRtYr20lxghoxp9hl6
         DvfIDNos5IAmcDU74Iffa7NGleLl7N+tpnVF+aGq+aeBunUZf5LRzgPGfGHH9A+usXqm
         UhLujC4vUqpmWp32u0wszUg+LtxEwMzp3vgpeeiS7+mhMdd0cJ3SrKo6T5uTzCYx9egP
         SJonMbuJZMg/3NCsx2xldiF8SWK54AspdnY6WtfUiNz7Y4OSlWZY/qO56g+3+2+168Ud
         wxgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049002; x=1796653802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
        b=rW6f5/YWj7Q5VS9eLpudlM2gaTWWChHAYjGqvu0A8ELU33ADv+P32kAjKcunMTF42g
         c/rG5KZTT0RToP7XFX2ufxaVg8nipqn4g2QybeD5is2Q7roqn058eBjBY8Nyy0/oIsh0
         FIHlhtZSjtWs/cuSiKHia5fEBtdWDHnBxoaOrC/muy9o96GTW0ERC7YaV+MCKKDzjiJq
         UCiLWQbY/HD8jzJA3ezJ9TGPMP0ZzqB2oGZMtm87hIKHFBfNjcW+MVHOoc9oTAq/D1FF
         bKI8k0G2wijOHeAaLmqTXmVWZfAteq8glNiIAtUHZYLf9B9AXgBPXuMXaiZoMAB+S25w
         qAxA==
X-Forwarded-Encrypted: i=1; AL+hErFiOXoeNETwLZJicBZNtpF6J4qTjCM9fDvmfp4LN502TQ27LGmIH6n5284rP71gOsTJZCd+1qE5jpUZeas=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UuyQsfJ+b+92ieA53tb8Bg8f92YWdgzS4KIcJT+U3QBntcEnL
	A/CHG++ZdGfp52v+TqBZ6VvbyZiB2p4REXtCT/QPjlDmyEMSO2IQqtYhX925zhkwwXSq+YhZn9B
	nCKGooA7X7qXlE3HiolyaF0mQF8yFNiuU6gbWlGFqJojdbWltRBYF0s1abt7iTj1XmtKWYu77Mo
	vwupruLRkTx03G8eoYNzj8omm3fhOyQIVCI8zJMYYJ
X-Gm-Gg: AZFdTZccVGyIvU/2J98QszJZv9FcKF2yATNMR9pLdjWSi2yrqgBKiO3bFVr923qzI3e
	4oaP61oKgBjVcy4qZce6NcNeuwV4cIjNMsknH5z9R2/0k2sGEG0xgENwf0EkUJ8vHmnY52RrgQ7
	NejlmqGOq+AVBZMUZ7C1LanM4wKzI3C+1ssufo39EBoZFbCE90ElVHDwdX
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id adf61e73a8af0-4014db57950mr39594538637.29.1796049001746;
        Mon, 30 Nov 2026 06:30:01 -0800 (PST)
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id
 adf61e73a8af0-4014db57950mr39594492637.29.1796049001255; Mon, 30 Nov 2026
 06:30:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com>
 <328ecfadb98649f317985124b6b49bae2d356bcf.1795262546.git.chaosheng.qu.linux@gmail.com>
 <CAP4=nvSFE95SAvysnn2ay880DgFUrqQgUY1A3pTcSTXagdiDNg@mail.gmail.com> <1795844918.22303.278378463762271@163.com>
In-Reply-To: <1795844918.22303.278378463762271@163.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Mon, 30 Nov 2026 15:29:41 +0100
X-Gm-Features: Aa3M54rNnDLEDkPC4Qhe2Wi0Uy0g-cPphWi9u7H6eenxGJDZHAVxEzQ0C7Y7tMk
Message-ID: <CAP4=nvRGiK1Riz3uhcROOrnnkfqqdqzsTsVBbi_2gQ5oPicmRw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rtla: handle SIGTERM during a run
To: Chaosheng Qu <quchaosheng000406@163.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:49=E2=80=AFAM Chaosheng Qu <quchaosheng000406@163=
.com> wrote:
>
> That matches what the tree does now.  osnoise_enable() starts the trace
> instances first and calls osn_set_stop() afterwards (osnoise.c; timerlat.=
c
> does the same before its own osn_set_stop()), so a stop_tracing_us left
> behind by an earlier run is already in effect when tracing starts.  The n=
ew
> value is written too late to protect the run, which is the reset-on-start
> regression you described.
>
> So I agree on both counts: the SIGTERM part is not the fix for that, and =
the
> Fixes: tag goes.  I would rather not send a v5 for a tag alone -- drop it
> when you apply the patch, or say the word and I will send v5 with the tag
> removed and the changelog pointing at c219d4ee1d6.
>

No problem, I will pick your patch just with the tag dropped :)

Note: for future patches, rtla should also use the tracing subsystem
convention of starting with an uppercase letter in the commit ("rtla:
Handle SIGTERM during a run"). I'll correct that for the current
patches as well.

> 2/2 is independent of that and can land on its own.  If you want, I can a=
dd
> a case to it later that presets stop_tracing_us before the run and checks
> that rtla overrides it -- but that test only makes sense once your reset =
fix
> is in, so it would come after it.
>

I think it makes sense for me to include testing the stop_tracing_us
reset in the same patchset as the fix.

Regarding 2/2, I still need to review that properly. I'm thinking
about how to simplify the patch. I have in mind two things: for the
option cleanup, the existing helper reset_osnoise() might be reusable.
For the SIGTERM sending, the existing check() function might be
usable, with no duration and a timeout of e.g. 5 seconds, then
re-check (for dangling instances and restored options) afterward.

> Thanks,
> Chaosheng
>

Tomas
