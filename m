Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094861;
	b=qV4b8b6lT4+jsc3TtGPzzIBgtNHTiWmFtExDgERoSZgCboXoB0DckINBTrCNOR34Kz+h
	 JYQTXwfA7EsOujuVxdvbSdO6LKLftxgoyJsrbU3qeA03e2S5Lm+OCRMxmYs5HdPo1SpHT
	 ipPts8kcPhRZig/K6fgfXBBKSaSJIzhMB54oIJYjEhHGZVnTGsJBaj9omOLJpEkkedxAl
	 OgQu8fmGnQmU0il4DqMaZa1jqS5eb5Yk0TIADUw0I21g+DbG26E0YjRMmOVBu3zizhkp+
	 ltjMAPeQ8keiT4r3I4yJGPzRpc3S7zzTdnzWkIwYmz0s0i7fxs25VRHg+Ns092zj6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
	b=Ztua7wiaUtUqVF3sbvNrtDWSPFnOUx+Mic4Fv+X+kXnbKdTOKsIZhWY3PDNFppYaHNK8
	 dWw2pzB1ai3CC3WMUogf3C8RHTo+bSO54lZbVRkPd8CyJ1t3WH/kV/2wTm56Wh72sDX4I
	 lPfi1ZKwCjG0a83EN13rgbTIgn8+xik4kjRyzf9uhix0PmkxnwaBziWl78mElYYUnZ9ME
	 D8LZQ3Ig1ZO6WgoPiNRgfKZjN0NPnzMm/j3TMXvf+EF0eYBqayLAMxpET1b/UkoUergx2
	 D74ksnb+DX/umwCvHiaq2+37mGlIkLpittgQrpsujwOZOvM/zvKFTGTjqEHJblZyuLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7TWx0KG;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAFF606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAFF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7TWx0KG
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0aa5aba4aso9927715ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094860; x=1796699660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
        b=r7TWx0KGykuWBibs5zvC7KmTFZngxSV8cQ1XGByj4/8L//4k/qtPKA48gdnZSco7vx
         bHg2vC2hn3U4hoq1lWdqGdwq+lDseEvNqQPv6zemOeqy6+VTuSy0dG0jzq67/f1fgEST
         yi4XpGs4qH31f6d/mV1/Guqh/DRMH4RBbIN/+bGf6bOrVvZi9x509p0o8DXApu8f27+W
         rNfvM354Tf9Oqfk2wZaIgL7CdUcwju9ADcSdRLkWJzZJzBZqNsDEAdAWDfv2dK4vS5ac
         FvnyxgmCQn5Y3GbwqodLGnr9P0jKb0pC/RUMQh66nWvfvO70Q7NT4w8L2D//Hv7Vwvzp
         X9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094860; x=1796699660;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
        b=i6wMqolfjP1LDSRxPojH7GR7/bs365ddwQPiqWcPgwCEIRa5+r2zkaJVkjh42+vtmA
         dGCq39ylg1BwV6KeR47rOJtQwUP4l7s8byHHxcjoN9GqmNmFRVFuhBcDUX7gddRhXOvZ
         Og+xqb7Een8lJFABO+Xzon5IcPU14UoYiqknibAV/r4dCU35J/6gcJyMpny1a8ffDXpm
         UzFFRtErdrS1okClOA7dJqx0hsz1KdPAOEQOp+SWXcu0FNl9xs4BNDQtKaA486qC/aNs
         F88J209cL/OuCRq/jDu4dHJmYQ+N/7eOCe6ygxoNVjFgUlfztqBvZQJDQlFsddN7tI+1
         Hyuw==
X-Forwarded-Encrypted: i=1; AL+hErE9jNJZPUJZSvrsY/1CFWyl/x7E/ZqRnCaS67hkP5DEsQjn3EHrWN1IMDh533rBafz9fyGoPtHNM0R5PYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R9s099QwheEidNXlPtKw4p2cJWTjimJ6fXxqk9U31EtGIsRE6
	w9yhyQfT1nAtep9YDClISp5bjIVchke8PMQeVpZh8YNGKji4taxnuyAeP0SzuqsOqBbeeg==
X-Gm-Gg: AZFdTZe4bi/oB1PXFvOF57D65TBnG5VYQ4oJlNiW/0ZyRDNHlOnCaBGsRWWmgf/sfwS
	/nh//6FA0v9t+OGMfC98stprk/uGWLACqpFcGinf4uEQ9MVfoi4I+NYqF+BeX4/x2O2kQ+Pwcb4
	foxqTwuZ5ejCJMK03JKudHB8Rdyz2oy1GIVP33SyyQps+e5b6b/LJ0icMchlQhHUlFUW77bWbVC
	xOYFn/Iw3QMowQ14UcxLox+iY1p579iEieH1XurnRhyPx+g+bBE3o/0foBwGGikUVbK6MmEEip2
	eT0xtZnSFNXxXz7UIj6HbTZGFSOFIfV72ICskmVx7KDbgdC68DgJg9b8x79GkWGpV5/VTkYzJZL
	7nxQRD10ffWVKHOIxZAWHobZZPzAhnXp/pcmUe4lF6FkSBKp3ksGYa/sjaP/s2NyowX5GgKJICk
	8/YAbpZElfE6xoy4eKyNeNyq6ZWtYeuk/zhXdXJ1I6hGJjW+LMXDwQXSyJhy1k9uYpt2G01frPk
	aJOa/tG3mJvSZxsMxSvDdedAMqvx7ACv7u1P9z9SgUQzcUUWELUIzUAbmlQ3k1JHDUg+QDbpzbp
	HVnaP4zTSecgLgzuJkhzpc4bL5X+0qtM9s/ewc0GHoU37QzC/g==
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr587044435ad.1.1796094859977;
        Mon, 30 Nov 2026 19:14:19 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm177594405ad.12.2026.11.30.19.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:14:19 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] espintcp: slab UAF in espintcp_tx_work after espintcp_close
Date: Tue,  1 Dec 2026 03:14:15 +0000
Message-ID: <20261201031415.194-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

I am reporting a slab use-after-free in espintcp_tx_work(). A TCP socket
with the "espintcp" ULP can be closed while an ACK still schedules
ctx->work after cancel_work_sync() in espintcp_close(), and
espintcp_destruct() frees the context before the worker runs.

Summary
=======

espintcp_write_space() calls schedule_work(&ctx->work). espintcp_close()
waits with cancel_work_sync() and then tcp_close() frees the context from
espintcp_destruct(). cancel_work_sync() does not block later schedule_work()
calls.

On 6.6, a write-space callback from tcp_check_space() (for example while
ksoftirqd processes an inbound segment right after cancel_work_sync()
returns) can queue espintcp_tx_work() again. The worker then reads
ctx->tx_running at espintcp.c:415 on freed kmalloc memory.

Affected
========

- Originally observed: Linux 6.6.158 KASAN
- Still vulnerable in source: 6.6.163, 6.1.193, 5.15.226
  (cancel_work_sync in espintcp_close; no disable_work_sync)
- Fixed in mainline: e1512c1db9e8 "espintcp: Fix race condition in
  espintcp_close()" (disable_work_sync); present on 7.4-rc5, 6.18.65,
  6.12.119
- Config: CONFIG_INET_ESPINTCP=y, CONFIG_KASAN=y
- Files: net/xfrm/espintcp.c

Crash excerpt (campaign, Linux 6.6.158)
=======================================

BUG: KASAN: slab-use-after-free in espintcp_tx_work+0x9f/0xb0
Read of size 1 by task kworker/1:1
Workqueue: events espintcp_tx_work
Allocated: espintcp_init_sk via tcp_set_ulp
Freed: espintcp_destruct during tcp_close / do_exit
Last work creation: espintcp_write_space from tcp_check_space in
tcp_rcv_established on ksoftirqd

A self-contained Docker/QEMU PoC attaches TCP_ULP "espintcp" on loopback,
keeps the peer sending while the client closes, and stresses the race. I can
send the package or test a backport of e1512c1db9e8.

Thanks,
Yu Junzhe
FuzzAnything <fuzzanything@gmail.com>
