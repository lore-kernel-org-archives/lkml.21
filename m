Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936587;
	b=vMaz26mTceYQR7e38Hc9yzXfsptVfWbSdLWeNdY5hrCzXPgl4YVc5DwVMXoufPIfOPeA
	 BBI1vnG//w/+wyL2fkPxqquKR6THzV6BJz4obfioaz1Vo9r0BdpWF/Q9ZbMK6TgBRQ+Zp
	 GxhYn7iqfs40gWPfzKkIDD37BiV5pShqekaaHbM3GQywcPOu+UcRPVp1xiraV/jNZB4TF
	 pQi/mMawXvli0mg0KgRUsKj5YQIcEW+cwSGhl4VhDvJadvvvCFreSGaw8kVm7zpBLM+/m
	 2FO0WfKIZAWIFqycTXRsIScRkBMlAr/BkGIe9M/qchtsX44OUBxJU/LMTfYc8l1kd5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936587;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=zse818VkMYVF8tX6jOOL/l5gBFs01DDQfwEK4dzxdaVMG9H8Mw14jKC6vQIf1SQEfW8I
	 rksSEj3hNwu7gPlgPeP+Ft0BnyDbk4rghaF5O+Kc04UkRv9ER0o9RmshNBRa7ep1okyX+
	 2ZcNvVRKQWxZv8e2PRTU1cOYFXNZlSUPqMNS4dlnGfnppLRJ6ycSah6SDcFgClSJVufU4
	 RnOZNjVv08FVAtWjnaU9kVg918OSawvZEiGc0/+36SCMzBQPZMLcpzCeHRSBhfNRw1oSq
	 c+t7kkWDY9R8w4h4tFnHpH9+1lunSy22r6YyRfXaTVq8sOVJRdgjRptKN3QrJ3PbSGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PzHlFHBU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCEC606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PzHlFHBU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797936585;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=PusKD9VfnJnBrOO4s/YEHjOB8JjTeuMntOzHolAFKyyb962F0t/kzQ+bV1fFtbOpVsVZfH
	VUvjYgdge40O6+N+mSD+YMwf1tYk2YcGo3GUXGYBqSLpxkQNhQVSCmtR6/bs1q2kujITch
	LW6mwUBrB+zgaT8q2GH5IIQ6l/3/d8U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-152-WlvhsyAePVCWX6MdHe5L8w-1; Tue, 22 Dec 2026 10:49:43 +0000
X-MC-Unique: WlvhsyAePVCWX6MdHe5L8w-1
X-Mimecast-MFC-AGG-ID: WlvhsyAePVCWX6MdHe5L8w_1797936582
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso4601835e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797936582; x=1798541382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
        b=PzHlFHBULMidZWc888NOse6sJcdAx2M9edZknfVPqEBF3iuz7DbUx43mI1Ov+LSVpl
         XI+ruPEI41jlb7SsAjuP7f/UEw330YgZKTV38xteP9KghWY1+i8r94NOMnlQywN/7Iyp
         hAqxbzj+Pz/rMuFngPrXxm0jTcKYDEyNr/g0XZD6TSMJ5gXP0ePwS64MYTmWj8zt09pd
         qjEyt7dtemXurK5yZLwdPm7GoUAOCa7zSbSLTWKE3VEV2eHPc0JKIUciFWB7mHghb0Gi
         uifTlcF4ppG4/76wCesLJXg0rTJT1r9aT+m42EZHG2ZN4ADfSfusHwgVt7KmfdiptemY
         sQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936582; x=1798541382;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
        b=ta895ylXAoUuQytNfKiATax5vTedcFmdnCf73JDYD9qklrbB7tWhGKwYjtf7x/uZen
         1CsZMDFquVLFxHMI/7eIcq03fkwPlR2bcRJ02CV4rFoMGefAhaIgo48QMVrP1CroTKvk
         dTbzYafHpohNXWUj5h3VYTL5mpt4OIGNVyOGytFwPNHfwsVEmKx4RAStHkXM/Yw+eBTv
         0q4M/8msdXcDcg3Z9zJn+zyxtOHZ3bi7+AklorJFHgTMuWcehvtGL/6UyaoNQQ5ngKPY
         bo+SUEOmn6tsXlOQYsVunj3rlVmCFIT+Ml0MOXvno5ni7GHP6TR3q5mMgVDvTTONonAm
         x9tQ==
X-Forwarded-Encrypted: i=1; AL+hErFt7Vx/+DTZcwoyb/8EGssbD5XrFqnh4K3R+sqbA9c6qZMtbQ77u5Ix28YVb1aatS4fKjgauJn1Y5RgW4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3TrCPio8MdxSD/8Yc/RUhWVj4UwpCDKfwIfZgoDzPvwQqlceZ
	DHfZWCFsKYbOqVSaA54f9dr++lq688pRJLBkIFQW9xJMQtLsfLrsPsd1sBNXP1/GCEX2J8kSwzw
	swviNG5z6wsKUMpl/Cd8w0PUBkscL5vjQqgHEhfeUO857MbALSMF6s1prYd0X+usvzS/mWPUYig
	==
X-Gm-Gg: AZFdTZftEqMm+XPh+Xc6N6N2HzGZyLWuN8qbnIQmEZoRaOgnJ8k73rzb6Mt776uapcQ
	rsYpp64UtvSDDL8Yij3xTzhY4PdJEyDG9X4nMwHzXK2dZU+wcMPrnH/aUajo7GJK9XDPv92+hb5
	pzY+ZfqD0uVrNGyFKREkT4j9oN6MVzwA0LARmWk56rUTS9T4QqxjqiSaePjqRA/Xkmi9RkvVFyL
	H+4eAcd4d3JOQfboM5nKPdqTNSWND2xYdonWTGHt1SzIt8c2tqIm9TcIMUurgjQGLLi+/lY/CLE
	MnCXgf21qgHvdZS+eayGaL5SCq0dclESdiUt0GfxXa4xYmO2++IZ9V7EW+IUJYxzG3PlXvBwVW8
	gUW1N1XpVdCBRKApCo0NYhNop+4THBtleAmpzey6c+IKj2pKOObqr8AAIxw==
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28332975e9.27.1797936582431;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28332735e9.27.1797936582088;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm68268185e9.3.2026.12.22.02.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:49:41 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: kmehltretter@gmail.com
Cc: rostedt@goodmis.org, corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, namcao@linutronix.de, peterz@infradead.org, mingo@redhat.com, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <hylki-gnLLLP5DI3g6wBuLdy@redhat.com>
In-Reply-To: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
 <ayXSX2_rWiK_St1p@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:49:40 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Karl,

On 19 Dec 2026 at 01:47, Karl Mehltretter wrote:

...
> So I would keep the v1 condition. The p =3D=3D current path in
> try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
> ("sched/core: Optimize try_to_wake_up() for local wakeups") and only
> needs preemption disabled.
>
> If you prefer to keep the stricter check on non-RT, p =3D=3D current &&
> (in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
> passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and=20
> the
> timer reproducer. It describes where such wakeups happen today rather
> than what try_to_wake_up() requires, though.
>
> Would you prefer that?

Alright, thanks for the analysis. Thinking about it, the condition p =3D=3D=
=20
current
is already tight, such local wakeup means the sleeping sequence didn't
even schedule, so in fact, there was no sleep at all.

Let's not complicate things and keep it like your V1.
The in_serving_softirq() isn't even a structural requirements, things=20
might as
well change in the future and make the model obsolete with no gain.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks,
Gabriele
