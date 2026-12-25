Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238054;
	b=Pj4PvT2n1c1MH+0LewtKM/0WIe+tCb4Bm8mvy8Pu+zr0JIsj4c0msy0Yv4waCKy8wS/l
	 DMNuGyTN4HobAYtRyKepbUVMbDKBvr11TEc1NAbrVlbt36P5m7gqvXz7VGQwHALzxsS+A
	 tQ+U0M7pLjGNcX/29GloIyDaBwrUAGW3u6W+HxHnKHqiF2AHDUpWVFTxQvsRtOZcgqNQe
	 XFrdOO5bV9orE8FcJFsSdjnecpPQKmwVz+E+xwoub3b8i592yHO5NmdtYDPMTmHUSkfoM
	 TXqlLR8ps6BgsQFHnkst9mEKOrQQOZmA2VsCyoe1rlblKCxIMHQE+QoFJzpeezuRDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MqM/plrl6Q4oT2tvWgckVjhQvEaiLOUKNt6SfVvyO6Q=;
	b=y2Hx4BJPAw6ld19jcIRCE+0aBC5HYWG1fqjYdw1p6MwOL1pZQcTgfmForklQx/RdZvVD
	 88jsdGs6xyzk0KoI98xtrOn7c57dJwIRr0bLyyduYzBklF1SOgfkdIufaPoIemdpjCE2D
	 +9pXxk2K2DaWu2d2S6yFdfpqH/ABto2Gxv6skHYpuiWN+9THhLxgircXuc3X23rfvGg6D
	 aF82HrHoMEWL8tpocr302FLGQ8oqTOQgK3JZRdNyVtAPhVvBz0GX5EUMqQKCHNoX/Sug8
	 C7e8tzVDvNhMZ+q8gzN7ZkTWvb8w1oPyyghFYooaJGeoYhCs9QyuBR8s2viKxUIqCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muj2Yw3i;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D09606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muj2Yw3i
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95284f2cf2aso369602285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238053; x=1798842853; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MqM/plrl6Q4oT2tvWgckVjhQvEaiLOUKNt6SfVvyO6Q=;
        b=muj2Yw3ikjeh6Nw6xN8zwzj405qm27ShfeiYyx5ocE3x+WEOKzWXsoBM5rqpudpx4i
         Ryk4COsVmugvyKaRwUvFbqjbIst+WmN4DxAOgY0eFEVam76kndMtLsrFUa3MgQxAAuKs
         AxoXFnbeukpkLZV52AAqZR/FnhJ7lncjPWZNdV7uFjh5bWzRGMNbAv2ftHjlGav82vOI
         eIW9RbTRzIeJ5HO1NSklSLELuDh2sZqv627LOrw56L42OuWfZjslKyYNyW2Xk7T2sbVQ
         dofs3SuaBw5SSu5+/tCU884o6UJPxSH7fbtpHxeL3mpKkqmByxWG87Ngaw0IEYwR6clm
         bPQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238053; x=1798842853;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MqM/plrl6Q4oT2tvWgckVjhQvEaiLOUKNt6SfVvyO6Q=;
        b=rzuLXo7u4FxrLdSIM7wjJ/9HU7vkDu98kbJBX3gA2IW5C91qJCqUWY5FkNkSNNiPSK
         FGPcheTvB9ThTlVJfTpH5rrtGN3jCzWpakILO7/vZF2k8PsulUddrvAalH2Fij0Kocqr
         wW3nHwvUas1fDWbDE8tFIrJIllp064JQ6AF2oO9YKRv+9XDhN+FCvVroArnGElk9AIax
         IvsRgn+EDzINd40sdnPGTT/JpccddeoHu1w5ZlU5U8U2qc9VmB9cEWMe2OdVZjTCs1YP
         IcFKX3l9XYHOoupV+zJPwtfY6mD0j2954xNE0uBm+Kj6dTL4qn1LS+Ur8/sSeqqsHldX
         GyUQ==
X-Forwarded-Encrypted: i=1; AL+hErE6JCOfh8UGrh5DTrQisZ6hdunehXKOLnoRa/pZBl4vecLrIk4tO5g68D5zBXMolO1OBu7Pb6plYt+1SnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxkwUN5wBIhQiL9tSKBcLEgtPmDSslQIYQYjH87YjZsE1rRvjm
	olz1BAx4duqGfnjUWSTmOmdxVFaCzpZ3UMlUKpzkxjqyanxGHqCeDQcS
X-Gm-Gg: AZFdTZdHfQ4APW9PuSx527UjKpHUC+NyxYXBsM0Nhvd2dhN/XxvH3EglccGrKUX9tmD
	LHsw/OmL3hvnPuMoaE454ECVLWIdYw0m0I3VKGMEErFy5W3IkXKAmgeeM/lnsrHDd6yigwWDSeC
	5uYlKN6ChOIJm335oe8Khj9AmsQQq95QmmjMUe+j4H16YkdNY2XjEvbdCWSein0nQFGme+MkrKz
	j5TCF91y/sRIVkA3qNvMfhxZXdHkGGXX5OQBgJpOFzS+Mgu7o272aMy3CbwX5XJd6IF9mqRm0Nf
	iqAu27KvBJjDmkRllgMylRnKMbtSPFYyVKeGmAedah3mhYrOWALPuIXDarlWNQsVb8pLFVlhwjw
	5OSHuVm0KmNeQ5/7/ICbx6eNx0JJ5Xnwpdk9C2dyjUcuR2eL+n3TT1OlnuZpC5Wj82BBX150H/H
	Z84NwDi4L8An56UusmQoYZyyf7e13UxgbIFTZm+AGtbUsClp10jHUKbVD7WWsl7i4Jo21lle5O/
	Inqx8M0FIUsdQVCqCmEN8FLDQO6dyHndS/hfApiSPgoZtZpihw2pkHBQBVBf9I07siaNjS+FGjq
	3uD6wTnZfmKNH8C1rYQV057ZohzGJF0qhgBV1dyb+APx5l/VAzFliFnLP6BSqlfgRYMRksLgkoW
	9p0E=
X-Received: by 2002:a05:620a:f02:b0:953:de73:4554 with SMTP id af79cd13be357-9562c9bdd42mr2032221085a.60.1798238052937;
        Fri, 25 Dec 2026 14:34:12 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm1251759385a.11.2026.12.25.14.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:34:11 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Subject: [PATCH v2 0/2] kfifo: extend KUnit coverage
Date: Fri, 25 Dec 2026 17:33:32 -0500
Message-Id: <20261225-kfifo-kunit-tests-v2-0-19920b4aee61@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf8XM2jG0ggFX/odh0ccURoSathAN4
 d8F3Ls8ybnnzhApMEW4HmYINHFkP6wgjwcwrRoaQrYrg8zkRchMYOfYeezGgRMmiilipa3S8qy
 LqjSw7l6BHL/35r3+cRz1g0zaQpvRckw+fPbTSWzev/4kMMPSSpU7lxfK5remV/w8Gd9DvSzLF
 xwDyg/EAAAA
X-Change-ID: 20261201-kfifo-kunit-tests-9bdab23b598c
To: Andrew Morton <akpm@linux-foundation.org>, 
 Stefani Seibold <stefani@seibold.net>
Cc: kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798238049; l=983;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=v0un/NbXvc2844oxJSSfJhiXVW3zyRjGFxelbTEKPFo=;
 b=RRs2AfU+Uxq5jMCISWl37BzTR0jlrhLhthMJ4kJGpR6UChLcEoPgiN1VRuynCqVS/X2A67Jnq
 LCVGAgU26rsAs/dYL/cUIiT4CWyiAkcPifg21LVFG/1gdtc5lD15alv
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

The first patch cleans up the existing kfifo KUnit tests without
changing their behavior.

The second patch checks that kfifo_avail() reports the expected free
space before and after a write and after a reset. It also checks that
a full FIFO rejects a write and accepts one after an element is read.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Changes in v2:
- Apply the same cleanup to the in/out multiple-elements tests (Sashiko)
- Link to v1: https://patch.msgid.link/20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com

---
Felix Huang (2):
      kfifo: clean up KUnit test style
      kfifo: add tests for kfifo_avail and full-FIFO behavior

 lib/tests/kfifo_kunit.c | 114 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 86 insertions(+), 28 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261201-kfifo-kunit-tests-9bdab23b598c

Best regards,
--  
Felix Huang <akafelixab@gmail.com>

