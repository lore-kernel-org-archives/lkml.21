Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575117;
	b=3urqEM326AH39NKVwtCDDCvhjf/lpNnPNC1v4R3dpVGwGvx/R0rHTNzS0Q+lYmkS2qRI
	 +hjUHmBaY9TZW18YTfaD82+gYpVYzxzIGVgRA20ajvUSJRRmFt7smHdMtW8mmiwP4aSvn
	 Tuk9Xc/4+XEeInNXYyUejOqMQTmh5to5nTnA2IZt/NCm/BCk4ndGYV9eQUXDxeEkKq95o
	 XEjivMQaV/ycJcZEgvJfG+7F84BbxYOBTEnD0ZbOlD4OjV7cDwg7e5RCn6mKR2x++rUjZ
	 dBkYB/7Ju+/zG4GInCCyDb5mtttsLilaJGFqq3/TRVX/pwYbDdimIdoBIPMHUe614Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575117;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x1/7J7xbr2zHiHtzAXcEhJlROY0d+/JRkLz9hTzPBw4=;
	b=M+JINS57OTQajPsNuvMagytsj2YBqP82jwCOQ3lsJasAwDYG+1QvtsZbA0+jvmlLJQPi
	 6aSZnmlVpC2DNuFGsqI5ojVmQV6tsV/ja2oeBMelmoefaxL4ke3jiVLHbFszYsPyNgAB9
	 IrQXVhV+sZmtCTI3GMhG5AYZKnCu+AJwyDDzLA6deJhnidUuVSG6NUmGwVrCHHjYmzNH3
	 Q7v1XQO41iv8hNUdEv9QTi59kasQc/ox7ysLDz/sPuRKl2MEYnXepOan+pkP942F29+fG
	 U8PTe3VYE/r3WMHAF2Hy6OT0WgMam/44iFIE9RTtjMC/DfdymO9V+zA+Jbr3eR9cSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YlOP4eFL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EyQEK9Vr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF493606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YlOP4eFL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EyQEK9Vr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797575115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=x1/7J7xbr2zHiHtzAXcEhJlROY0d+/JRkLz9hTzPBw4=;
	b=YlOP4eFLIFV6ZlG/yYo5f06EZuNMh5CZTfX+l4wepFU5MOuqK454xl56MInEO69qVa5Bwr
	nPbfHM3jyT/0uLtjEVrDLP67LZzJI6+h6TSQCnDVR7+uNePdKpVJVvCLCphfQLPG761Yxn
	YvRi9aGKzXC9J3TTDQLuLLmn11trByU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-348-d2ft6BokNCuZrr0MGxhMPA-1; Fri, 18 Dec 2026 06:25:13 +0000
X-MC-Unique: d2ft6BokNCuZrr0MGxhMPA-1
X-Mimecast-MFC-AGG-ID: d2ft6BokNCuZrr0MGxhMPA_1797575112
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so14206605e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797575112; x=1798179912; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x1/7J7xbr2zHiHtzAXcEhJlROY0d+/JRkLz9hTzPBw4=;
        b=EyQEK9Vrd9oSCqTzWtADs9IiRFclfzTDvflID0FfSVPRgaCYK7OvL3XtyhMCySEm7I
         jr8sUcm+q/gcRkUmmn8Danzo2afsCsNdRR/X5pze1R8T1Opy5HV1D5r7uUmxZChTF/Ui
         n7V8JJwrnmWEusQfJ+005f0P7pDLk8fwMXF8ZtWR6DbKos7ebKkgqGcBw3vsCM1DE/ym
         0qkBTNxn0m4yMH17Rjyhdp9yUS2Oi4vvlRvPCzyrq7Gf99Dgt/wngil9IbWCm+YvH7KZ
         nhrx8zoLYo3PQDSOh2V1mdY2iOOvmufsyz0TtZRVIpVas1J+NhOAwWuDKayR9Ba9eRzz
         Mz3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575112; x=1798179912;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1/7J7xbr2zHiHtzAXcEhJlROY0d+/JRkLz9hTzPBw4=;
        b=2QvbpBTTfOL9smV40Yil38jSMtgOYTN+F4mWVwJn/smqrLGuD2oQ/d/ijnCeqbbzKE
         E6K6FVbCN3AmT0yws0UIHxh4vVILH0DZiGMMmJMBAPyUtzYtNcX/ynrglKW0r/minUoO
         SZb1O0tKdKGANCgh4Myf6Nwy9Gszb1UZ2/VxGXm2cdlPrLVRjDKeLpU5Pd132y2zqaOe
         3r37YzyjNCUjhsxn/lCYczy0oUAYlY1hYWt8X9tht0005CmVWXUmPGYlKGmk3Ei9/Kvr
         ZQL/Cp7fOY2rzSxHU6RpRdm8nmNgYaAWDNjZU9RsdtAly6pVVBiKzMYQdZN6s2PGA2WM
         xTcg==
X-Forwarded-Encrypted: i=1; AL+hErHDMZl5h31uqkTD3W8XoJiXJJmkSEu+mZ/QCA2EsyCM70zpGczgMU/9tRfur4nao+qZExtZJZLi+scCf/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh0DaQhvWFmzW8iBQChLGK/wD+dhw51QStTwqMHa5zXbHFC871
	5nLVIitcJqhK+EpW0+TA7whItP6WGJAY23kqFNcxhnKV1Q3vyQp8lkMZAmoWrkfgzRKGtIhFExs
	aaIQ99qtn1QKoOpPIpKTiBT0YRrAGw85qqezpH2f1NsrstYO/kJNrYhtI2necPtRQBg==
X-Gm-Gg: AZFdTZcPZE1YufpxCZr1MrNA+drcVL1KCEGscIY9QD+CrsTa+AqwME8DQnlp6AvKSa/
	7CVGWuyz8haP/aMLIrCDd8BqN8zKlO47wTA2qKQe0TtGAysD+rXGbeW/Rm8NMLu5qHiMTvvOtbR
	OSpo/HCVnyncB0xXQmBoNy8toehZAP773DKzSOcky6OrAzmvrOqfO40vbXc5DtXflJiM2Mk6TVk
	u0649tYeaO3doFpT8jvCjOad7ln5J1hdN7WxBj3rrXeS8AQQJxB/kVo90lxBsbHxAFkG4YUof0p
	xaaap0E/IBEQykVOUVMp3FXUjqv6g3sZmj1PpAqJ9aFMjHlBnUv2qgm4R9wjKKdr2SYl3CtLGPU
	dmMVMQm4WnYUmoQaGbIDFoIlOzozbZnFQJa9JA9csFd5lx701GKQKaBHi42wMFpQmOLAn6egnbB
	y30JfV+hddhVGKWQ==
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr67051185e9.29.1797575112410;
        Thu, 17 Dec 2026 22:25:12 -0800 (PST)
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr67050845e9.29.1797575112058;
        Thu, 17 Dec 2026 22:25:12 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm25459265e9.5.2026.12.17.22.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:25:11 -0800 (PST)
Date: Fri, 18 Dec 2026 07:25:09 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
Message-ID: <ayTRxQtyNg0HFpAF@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
 <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
 <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>
 <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
 <40751fc0-95c6-4951-b16c-bdeea2a60791@efficios.com>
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
In-Reply-To: <40751fc0-95c6-4951-b16c-bdeea2a60791@efficios.com>

On 17/12/26 22:30, Mathieu Desnoyers wrote:

...

> On PREEMPT_RT, the test hangs the machine. hotplug_dl_isolated never
> returns when the kernel is booted with isolcpus=domain,2. It hung in
> 2 of 2 runs in an 8-CPU guest. Without PREEMPT_RT, it does not hang.

...

> Could you update the commit in [1]? Or I can fold this change into
> it, with a note in the message, if you prefer.

I updated the commit in [1] with your change: SCHED_RR at priority 1,
fifo_on() renamed rr_on(), and the comment of hotplug_starved(), the
message and the changelog now say why the priority is 1. The
rd->online tests on top did not need changes. Please take the new
version of the commit instead of the one you have.

Thanks,
Juri

1 - https://github.com/jlelli/linux/commits/tests/dl-offline
