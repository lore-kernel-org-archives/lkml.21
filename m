Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820728;
	b=07CxixhvtwTO7IGJFRRTCXwi6dJ1u1wy1t/UJUpcz1oHyvXV659ONjRRHs21lC5Aozay
	 dwOaAQqznqnp2dFIVBxnzB6/OH/bvPcPcY193PyIAyPtvPi45+lEhf4mZ1hgq6PDxgHBv
	 uh3L3mubTY3WG80lSQOgKe6KX0T4Mc5Vkw7Rt6C5GZb4L+HQPSsKoP49EvQgNLYcVZtbc
	 vZCz5+61sATin8fW7GUqcL9rKLAyn9ogGv4bdPTK5tGwHwWgIYDETzaJ2YFpWp4oESrTo
	 9YKDO2wl9rP7DZNKXX9qPGPNZqgdgCE/KLYANsxA+LEWwkQlAvq63Pr9LzgahTSJpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
	b=xAbwLIwMcOPHF0ug1KQMhvCjHQV+bhyG6VviaIfF19Zm7BmANUOjXc71fvS1H+6r4YEe
	 AK7d8thsnjhB8SpolbeLNclZuIa7qoeVzVFaoOzij+JniKqhcjz2YxUgtktQ2cGsWZHL9
	 V/TwNbH49onX3N4bdetXP80Gjv+g6k5nIwBo9UaobAii3Zbxq7/9Vgw4iuKE9StBmch5P
	 3Lk8JrOewKUriQ1TNM3WYQhG6b3VyTScT0uivzWMMOMcXUaj8TP4sQJChdis0erQGKi/x
	 ZFqSbCOK61K/EULzejSL9CnuSLuEonWCKyYsMMhjEq7oI96C/BhR7Fc5WYBrkWBQFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CD6606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CD6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso2158608eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797820728; x=1798425528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=Uarz8GBRgLbQDJObhybk3kk3GP5U+QgZrrqLbKkglm9EhgXwUX4vQkdLFQgXcD3kSI
         vCR4k/yJ8da8zVW6nk8cG5umFcQpsNUFq2FefL0fJeDBJ2YszopsCc/UWVnOxCQnW4Xz
         vpaDeB8EY/bCKr3Wv3BWwWLKCKkzrO7RwAGfWDzZ/bDIoHaoJEttM41vaWDP42GA3EJ6
         XD7iltbqOVOlmbVLddPseyzvucesKAYqjJ/x60cKx5soAUq4nbVFWigKqzHzlzqO3Ry3
         hjFiA73tO0qp0LbamzoNCVGPOdr512NWvdXWFSaeuV6J+4pwuMIP4OLQkKxzxAh4Xfc0
         SmFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820728; x=1798425528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=jIDuh1p4f+RgmIeZxHS89gqoXUZ69e+dGPz4lBW3Jwae8yC4dNuAmFCQjvb7gfPrF+
         5mlvfWAckGyl6l7SBVbSeNIEh/AB6+kAXJt4zG+2gULTnONsRxeGhjH3RQf+PvZLLa2H
         qibngVe1gA/ZXPP0BJh0UyjqttUYqIDnXLK9C57MvqNtvVYZpiIkPSB/u4ZyJCLzYjmu
         idVB7yU2ta6+3mIwkYSCswDSnk1QcRtDBoxPngshd3IB7EiGLd7pt14pcciA7KE3Km+P
         3Qc/tLMU5LGO9lSVjBIPoB0ee+x5VFaI4tK/V7gxOKBmuzyRsWUq1Sx1KP4GMHLZ5045
         jblQ==
X-Forwarded-Encrypted: i=1; AL+hErGIcsPkx+J0dZqQjf3sleKNjpSFwPVTEilT5brRBKGc8AeiO6TxmRuJQwkbRSLyp4Bcb9TJDVfvfbQcgc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDHNYfMssHxXZOMWb4kP7YaGi1ScLaYuhyTCbjMYGj1PuPdZib
	/TCJca1OJ0f/uxCAJRZjXppFBk0Qg0J4mZvfnz3ngkV2FW8PnmSHmf01
X-Gm-Gg: AZFdTZfYjOO5VK1XCS1FLA48OT5gGv+5yeFFPMboYiU+t0LGvmbdsIPlOT7P4F9fVcq
	0cTKYarz1QhkYdmFgT2YZ4xV0Caha8CnteFW8Q0y7XrvSGDZCTyn/eqAXA0KQy60K+eS6NxNPOi
	ZVPE9tp4JS3Na+ESu06Caj/IGAuOnU6YbbHRx8OIXit/5xcLU7aOP1toJz8/BLuxxbuHlI4/l1n
	C5DAkwuQoEoksknG8U9+ltpjUnihRwTXWxn3IUFLXQpWTtD5CQEmNGUdhz1qwXIqNvung/CHFgw
	/enny3NYjhnF9syPk4ldPXARhObWqryHqZzlgVGuGzToot3/FNmcTWAeaSkM4pTdAPeAB9Ani9X
	UKIGYHkG49rx46L63kb/ZTSNuIftHdNa7kGveBLhQFBFybFuuv4XcdkZcjuL9QpCdh0bQe+3wAK
	4KNq2QFzhdDAdnuZDxLtWJd9PrLs/LWx7jk8vgfjE4pcMCHNr1Pa46HecAffIfJSaCLOOR7iy3L
	XyjG0Yvi9NaacKIxA2RUQLkywYEMxMI1E+cTo9s/FPPDcqxkSFijTy5z1gPPY/xShzrb5vg4ag7
	Vy8ty0YEEClgzh7IWMoVQKVSEwlVw7KelwslMXvR4PfBkMI/wYkffiuAJ5UB39/YEMRDn9uO
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr8083699eec.30.1797820727427;
        Sun, 20 Dec 2026 18:38:47 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm19270780eec.0.2026.12.20.18.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:38:46 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: vim2m: allocate platform_device dynamically to fix module-unload panic
Date: Mon, 21 Dec 2026 02:38:39 +0000
Message-ID: <20261221023839.12403-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212040210.44352-1-zihengw03@163.com>
References: <20261212040210.44352-1-zihengw03@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 12:02:10PM +0800, Ziheng Wei wrote:
> Allocate vim2m_pdev dynamically with platform_device_register_simple() so
> the device object and its built-in platform_device_release() callback
> outlive module unload cleanly.

Hi Ziheng,

I ran into this panic in media-ci on an unrelated dvb patch of mine
(virtme64, job 119693825), so I tried your patch. It fixes the
platform_device part, but vim2m still panics for me with it applied.

Setup: v7.4 + your patch, DEBUG_KOBJECT_RELEASE=y, virtme-ng, looping
modprobe vim2m / rmmod vim2m. It died on the third round:

  kobject: 'video0' (...): kobject_release, parent 0000000000000000 (delayed 4000)
  kobject: '(null)' (...): kobject_release, parent 0000000000000000 (delayed 3000)
  Oops: int3: 0000 [#1] SMP NOPTI
  Workqueue: events kobject_delayed_cleanup
  RIP: 0010:0xffffffffc080fd21
  RBX: ff41f0398280d130 ... RDI: ff41f0398280d078
   ? device_release+0x46/0xa0
  Modules linked in: ... [last unloaded: vim2m]

This time it's the video_device. Its release is still pending when rmmod
frees the module, so v4l2_device_release() ends up calling
vim2m_device_release() in freed memory. (RBX - RDI = 0xb8, which is
where dev sits in struct video_device. The media-ci log has the same
0xb8.)

I'm not sure this can be fixed in vim2m alone, since any driver with
its release callback in the module has the same window. vicodec and
vivid might too, but I haven't checked. Is there a preferred way to
handle this?

I used an AI assistant to help track down the root cause. The repro
script and full log are there if anyone wants them.

Thanks,
Prapti
