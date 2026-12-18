Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585541;
	b=tIpAFEaTIwSkIQDct8rm8gICMPe8w1F05WUPd6m3aHFZgJ6JTVA6EE7J5sYoEug1B+iy
	 LhTFQAoujMELn6FJbVdjsrT3xYObUUAeC7ZK4qMwMqE5BkPleMmnrJXmEO0jCPIhhqCwV
	 UAY3vLyYx57wXqBmWA0dhgzxAGtC1jYrOfKNJEtRcNmn3wLo8OfBJ++PwSVWTdq6XuW7w
	 igBoF3vcFFAefM5yv3FwXjkkvuX7T4VL6S/O3GGKg+nlpL9py+BxhjQdEcl9xz36ZaIDY
	 BBMfzFqaDGxqsf1KsEiwPt6TSXPMs9rxx07s9JDsjdDhsHEq8RYrXu+0TRI1M2vwMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585541;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Date:
	 Content-Type:Content-Transfer-Encoding;
	bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
	b=koGJYA+UOUM3Zn80ZU2WlM7eyr4iiXGMLJ/5Est8MEEfvwRfX02VYODcGzOZBKe+ru+7
	 9FEY+D/EIL0bi5O846IB4ftDVQQAV8vq3q/Va0ZDhfuL1LsJKhRXXSQ2yb67dlPe1ebfi
	 GCzpakt/KtvzOCXABXFJMLsVW8d6IDe/2ZQw0Tf5NBuJR5f4xzEKCPE69pixH5LvYngSx
	 94XtLeW0xYFASZQAmPGNY8xvcVF7jKWOXxentytRw3lf8GCy01TQ7zGWtGLqGjltoKneo
	 MnrWMg8qHXzEH09pK3nntBtFjEQ/yjIzKY/evdnfci2NJt9CCXsId55H7blekCZQgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cu3I8sFV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dbnsarEH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4311606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4311606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cu3I8sFV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dbnsarEH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
	b=cu3I8sFVroEb+ObTqSnJv5XhEI0AWPRpflk7gArten3/7zJt9t2XLTgT/CROQ7UNzmLPnj
	jdxHf1KP3gURNlwKZFbpULZAU3X/eauyxN0Afbw+tf8ab1GRxj7ZMBDi+MjyA2qw3P01wC
	630rGYWupmVEDsL8EA72+5MK8kU4ZDo=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-68--hbjtGrGNgaWcaB5ff1f3A-1; Fri, 18 Dec 2026 09:18:57 +0000
X-MC-Unique: -hbjtGrGNgaWcaB5ff1f3A-1
X-Mimecast-MFC-AGG-ID: -hbjtGrGNgaWcaB5ff1f3A_1797585536
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so11300265e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585536; x=1798190336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
        b=dbnsarEHWr/Q4teYfAX+lSZzm50nDUPJmMTWN+KdUW9jI0IUKM78RnT6s3TI8dN7aB
         5+DG3SHcgVg363izhmd91Mzetby8vGKVd2HyzOxgSAzr8PhH9L3h3uauxG7NwcvpBeHN
         tY+wEBQdFqr7S0fQKLSoiz2zI5KHwjnzg+ewjgjMTLXU0UGOfZ61X54pGp1mYPOriuLc
         Zsy8sKp7YKd1z8kuJmV23PbyzzlHMQm0YnMbRPKG0GFJjYRY3IkVW+kwtOOp/RHpRwj8
         t/3JHrfbyXginY+pxvlW9Fs4Tb8uEOzE/NYQgNo69hDD6US/nEv7/YZ2KhJfahJeEUqn
         HvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585536; x=1798190336;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HVQZMamfjApdUQ2TNfQfuIVRazakXNMMlRSZs6mRzYU=;
        b=u6SaYKRALJB1tx2IdkCMjsveEJ7vQJgfRulbBsIBB+AOnO7gktHBEdENsMC1dDEBeF
         Jm9+GmbX4l1zhKo6QO2ITHfT2g11dvxDN0uJzoIta60Aw7n85iy1+JUx9BsFPBzz0dMk
         yuMGyFojrt3GGw6iPNaBYjO7PI8QLJo2CjqiJBw147fW9hKDPaKhd+KYgBYSxXp7B1hJ
         vEFY1926EJhxx7yu2NBcqoc9Zoy5BeDPP2hayMz7RgAQwILmOODtBjP6WRyVF5+8sTuM
         iBDvDefDC7L1qlf4bcmZ53S6EhfxRsoy2wYpT2LjRnduSV7tbGBXkbSxmRfvqMiT3Kcq
         X0wg==
X-Gm-Message-State: AB4q+uHfNR4GmLwB+7fgRnJeIvxL+FO+bRZOMKecYNs2OC6s2bUeDE3Z
	tKkdAiffBIZDaxDg5xcYF+hR6C5HB+RwPr35+AMy+aI7ibFp83ezg8+7xnCoIHTJxzmhglVTwac
	3P1QWvqJT4E+zzYBzY/MtmW9r2+6pBXCs9Wz1WZHMOGWNBRuGiqQW7JSZNawgCA5UuT53Nsaa5Q
	==
X-Gm-Gg: AZFdTZcMdjurhn1LCdrOg1ZxmnWjo48fo1gEKHFMZpchlgNBXFCK6d3HPikbdUXSzWo
	Ac11Dn95Aw0vpM9c/mb8ubAVJCSk19qX1nd9ZKB1XOwBSS9Cwz6lOr9Jt5g2OVHq89X/EK0MVbj
	KgnCOUv+U1RN5hk9CZKMFKfHeFpnE4wI/9+0rrVtFV3HecxdQTGLyerFXNH9Uh/YeUu0ottLUuF
	CPyIKaCA5O7bx8ajOD1iyimscp5RdgNdxlCEhAYJfUKYLLAVJOqIbfbBbXzsQkOUN/SujuFKaxF
	FFJL0nABl3kGGkgedDP8ZkKeIHfAd5Cno3tuPIw25MXu5OMkRcWPqJpVZ0c6Cx4yrWClXfWDlYw
	QXeX0YRiuE8QpgpgwzGSxHfdIudT6qV8Rsa7fnk33TnhghJMeKQrtoUFdNg==
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr76261605e9.1.1797585536257;
        Fri, 18 Dec 2026 01:18:56 -0800 (PST)
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr76261205e9.1.1797585535851;
        Fri, 18 Dec 2026 01:18:55 -0800 (PST)
Received: from [127.0.0.1] ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm17478115f8f.27.2026.12.18.01.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:18:55 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: namcao@linutronix.de
Cc: linux-kernel@vger.kernel.org, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, kmehltretter@gmail.com, wen.yang@linux.dev
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
Message-ID: <hylki-zuAogQgDO5R6Bvxmyk@redhat.com>
In-Reply-To: <87cxrek5t2.fsf@yellow.woof>
References: <20261201073453.56226-2-gmonaco@redhat.com>
 <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
 <87cxrek5t2.fsf@yellow.woof>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:18:54 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 6 Dec 2026 at 12:27, Nam Cao wrote:

> Gabriele Monaco <gmonaco@redhat.com> writes:
>> This approach is yet again opening a can of worms..
>
> Agree. I feel these three flags will create a maze to maintain. And
> likely they are introducing new issues.

I'm afraid we cannot avoid the maze.
Essentially the /easy/ way to do this is to attach a newtask handler=20
and keep on initialising old tasks with a scan holding the tasklist=20
read lock.

Problem is, the tracepoint handler is fired without such lock. so:
  * timer initialisation could race and corrupt things
  * timer reset on destruction could run before the task initialised

So essentially we'd need locks/flags for both initialisation=20
reservation (some cmpxghg) and completed. Back at square one.

Initialise in the rv_task_fork() hook would probably avoid that, but=20
requires a heavy redesign, it's kernel-only, and would essentially=20
allow some arbitrary code to run in the scheduler hot path. I don't=20
quite like that.

Note that this race is possible also for LTL, though in the worst case=20
you get a corrupted but valid monitor state, and you don't even need a=20
cleanup hook.

Also, these races can happen, but are obviously rare.

I'm kinda running out of ideas and am again leaning towards the lazy=20
initialisation with flags introduced in this patch.

What do you guys think?
Gabriele
