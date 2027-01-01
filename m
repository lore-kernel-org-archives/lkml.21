Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821630;
	b=DitAqgg1B2eTw+Gg6Sb3G/AuvFLv/g2FPZzg6/a+uI0YTfR17a3fAApYanHO6VxbQ4FJ
	 5gcr0aak331lrJ1S2sYWlSUxTcOkMuvXXRIb37SBpI0tEPKeHbfO9s16z8awFxXQhw9hQ
	 i/loaO7AMyHRkFH4jF+UrzIfxk9o49MeX8CiEd1Umqc6EuEqdXWmQz14d0kkhrGxFDNKz
	 tcO8qf93kdOFyu53EEOa067Vx0Spm4Wy+Xa+AbahoglKcAm7/OSzr/Xa5qUA855+NFMY0
	 kmNvMOIa/JCetlmcV0aoncsIvtdMNSYx1eIjmfhcMFEQjPUzO8ulqN+j/WSPYEKC8Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=wD1mEVezn7cRH0Js+neNgYBsmo2DB2GZn+1mTC0qdYE=;
	b=Dtv5QWMmTs/ExdxZoURiaqvLcC0qwLFpggL8nSV6ItU6s3opaI4GoYkTima3DRe5U13a
	 X4i+r2JWoXiPTY2TqPL8ODHY1Ck8xTBmlLfhV1BtoURicxgPME12ZBiTVffyYDxowR5GP
	 tk3UwGYmBNJ9dYBVcnocnnQ7w60JkeV2MSCx2dEWLyFq3f3QO1nY/55ggWKjWXChtAo3M
	 bQw6UxM/SLaf6NVrlcZ01+02M+6Bh7lJytIW5odTo5PAwtXqF5gfMlLA9eBccQv0eubFw
	 UlaCPZJGxAu+ndXIr5mWJSV8SLPz6y9WqWuk/gfn9hUxO1NLgUvuV2VAoMuMBxMosFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYsaPPXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C935B606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C935B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYsaPPXS
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681f81f3580so6095962d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:40:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798821629; cv=none;
        d=google.com; s=arc-20260327;
        b=OQJvO9FYDBfqtWPa8f1cC0tCLr6ztBwpQLYgp9p9L8/jbdj9Udq72broirJ1kUS9pv
         KW0PSNbI/oeBdOxClHEZ/A/QKsyvLAWLOFV8Su/0nu9Czcv9rIzPQqjvzc1wHx3Fdojw
         QjxDdDggbzROZWWg3U/7jyujQxKvLASLQl3UovXiTOJNQom6UyEQ4G2kUzOCP2hC/bj6
         pJ02/kahn5aBcdIYOGxTDT3wjc457VqrYtr0lYDlgbTJwNRom3mNBiAl2uYK/2t6vmo/
         FltjSPK33/ShdewR6fHqHkbh1OomMr2Cpl4EbMaAWjVeDGbo7z4o1LzL508WeCvQAQXr
         oXww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wD1mEVezn7cRH0Js+neNgYBsmo2DB2GZn+1mTC0qdYE=;
        fh=Wqt4u592Vc0Ekdwkaff3R7fCAv5OiPLKw9u+HiUQN2w=;
        b=ajvawiBiornaSgqW27z31oJ/4PNnfrB99Se4XooQFe+fkeStnsG3lroSLrfFfUE9Ft
         MDst6c7jDZCR6NzD+KtOO47vcvcXclwYzG/RvYnBptIEbmYmALqJrVK/iZ1W6MeERaGE
         3RSqhRCeZBdos1Ol1n7LP3W9/Dr7ROIUaOpzeXhTxcny73E5Jpc67MZh6p70NGRyqP8g
         OTuxi7G8zTanXaWQbwYIoE+BMOjL8+XnDHLztbq0EAZUoS9cI71hc/FkKbyFttFode8G
         vjHnKX1FkdC35zvhTc3TL+oq6EVnG1MxeVafUxdBoWB2QsP1uJ2dKmMRFnSJjvTrF54C
         1uWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821629; x=1799426429; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wD1mEVezn7cRH0Js+neNgYBsmo2DB2GZn+1mTC0qdYE=;
        b=KYsaPPXSs+v12VT6aIif7u6c7nHxNhivShCanblUmOMScRw+G5hOnfZhu+Aj9DRyY7
         d9N06UPj35uHBRBeTpwjj2xPmDcab8eCf8hL7fnIpO5Olni61Xo3rTY4qGJTogn1Fu25
         qTH1chYLOAbZGCk2fU3/N8oybxhDVCM7R8NlPCe2d8iOK7C6qLv8zBI9ijjAAY4wHr0r
         AOCgBikV0wFbcxLFQgJmuxwLUsZW7fc7nWy8b0g0nM18MXamNmY089oacY0hpwz5A6Ac
         CjI6tu51Tx7YyvM/pQ+PBCAZZmjuobCltNpRx3MVCyDkYtVhLfVHex2xbXBpPqaJksMq
         zBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821629; x=1799426429;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wD1mEVezn7cRH0Js+neNgYBsmo2DB2GZn+1mTC0qdYE=;
        b=pbi+PTyH+hLvPyH1mw3zMjYfrU5/P7ffmxjuO8XPxEp4NtQNBdTYXMjHV5WqV2UPOd
         DEffMLRpS799e3GjQ/cQXlt+MVqtDR9TRB9PxtiNasmYuryti0xpZHDycVRkE834Skqa
         zkbJHUnata4hHgULga2p43Q20Fqsrx0sBWO9/8dDnksS+yG0hLZURvMGgIwDpn2n3p6B
         VXcgDOorYwBJMkRb5VzDJNqo2yaqvOfuXl3gRkjXPkcfO+ie6BUUaNLYqiGYkwgd6yAl
         hJevyo3TbpaT7TZLmXhe3lkAQXb1KQ2xIxC0d2jRoc8z/ALyWWf5OQZ0O3WaumLDyp++
         pjpg==
X-Gm-Message-State: AB4q+uFILkDnzFJR4YtxrD9jRuAZ5vKnQ6YMc6tknsv8mCILFz3fEIXX
	OIioKriHCChpzYEbwXIEhlkLdZfijJQuJ8kvmiw5OWennOnnRqefoKvF6pJftE/ASeT6yrAyCVC
	Zi2yG9mrRzCcbiWCxswhUG8WiDBEL3N/SVOpl1Wo=
X-Gm-Gg: AZFdTZdBeJeDbbBSdSr6NuCcBOzJjacFNZ82EMgVfpNNH0CkBF+BedkIh4eOOXVvzYM
	mHrBuEfsYd+OLFT5pZUayjcK1p9+Ip33yqfRB4Lmnyy+7Gwpp58+/509DriVEJ3Llo9OrMaai+i
	Ya/v/4ZWkg7Wihp36A5cHg4NxseQ69xPBqqa8UEo/HqPrfawRtYmWVsTRtitOVKJm7OzreOvpNy
	BKK5WgTn8X7NCq/gj3bftvcaLi5UzdPIDERj2Ssyhjj+jGs4Z9KJT7uQxdysq4DXo+m9aTFaWqW
	iZb9IcSoBFdPLi+cUR9qADO26hga/2EFthMKGJaY+Tb6tldW8SKZPO9Lq0pvN2B6BlU1MH3IbsG
	INVMwGCUK3FHheh1MHPe0KdSmiB6DOR18sYpYgVOMg5e6pqC9ou24bjizvKIq6dX4RwLgCljKgM
	7hsv32DpErKP7citg96GUhydl9ZG8o180mflzU7DXkhslVkRjnbtk3p+g9WHKDZFJuDaTscptgR
	8rSnRbdnvPScpPLqzLVeGJ2WFYXaHMDL7Vl
X-Received: by 2002:a05:690e:4887:10b0:682:1db1:b862 with SMTP id
 956f58d0204a3-6821db1be0amr5283342d50.1.1798821628718; Fri, 01 Jan 2027
 08:40:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Fri, 1 Jan 2027 19:40:17 +0300
X-Gm-Features: Aa3M54qpjNQh0Zk_Ng-e2gxiJMxQmyurWWhy4HPJZgpY0JziIq0EcMCq5-DU2Zw
Message-ID: <CAK77STC5u7xKOa-VtmVs2qiYqLnO6GhwypVZXKaRjK_Ym7_UOQ@mail.gmail.com>
Subject: Question about upstream Intel Thread Director task-classification support
To: linux-kernel@vger.kernel.org
Cc: peterz@infradead.org, mingo@redhat.com
Content-Type: text/plain; charset="UTF-8"

Hello,
I would like to ask about the current status and future direction of
Intel Thread Director (ITD) task-classification support in the
upstream Linux scheduler.
I use an Intel Core i7-12650H (Alder Lake-H), which has 6
Performance-cores and 4 Efficient-cores.
As far as I understand, Linux already supports hybrid CPU scheduling
and Intel's Hardware Feedback Interface (HFI). However, HFI's per-CPU
performance and energy-efficiency feedback is distinct from Intel
Thread Director's per-thread instruction classification, which could
provide additional information to guide scheduler task placement.
I came across Ricardo Neri's June 2023 patch series:
"[PATCH v4 0/24] sched: Introduce classes of tasks for load balance"

The series proposed introducing IPC classes and using Intel Thread
Director's classification to update the class of individual tasks.
However, I could not find this scheduler-side integration in the
current mainline kernel.
I would be grateful if someone could clarify a few points:
Is Intel Thread Director's per-thread classification still being
considered for upstream Linux?
Was the scheduler-side part of Ricardo Neri's proposal dropped after
review, or is there another approach being considered?
Are there any known technical or design issues preventing this
functionality from being integrated?
Is there any ongoing development or expectation that this support
could become available in a future kernel release?
I am looking at this from the perspective of an Alder Lake laptop user
running Linux 7.4. I understand that an exact delivery date may not be
available. My main question is whether this functionality is still
considered a worthwhile direction for the Linux scheduler, or whether
there are currently no plans to pursue it.
Thank you for your time and for your work on the Linux kernel.
