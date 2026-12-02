Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210463;
	b=Dz22lvDqHPyqaPGLkk9+5UnCQewIKnMWgiDoxlnb8sORZsYxzqvbsMod4zCAw/M/f12q
	 NRk+yHOiaBjVvARZZK6+giR5/SaZNk6nZ313oXhNMXYFEDHMGTrLFyB0iBaOp3VWPNwHi
	 jVPcMfrqy7uF9L9t2IWxw8mA1bp46EWNvXgBOPtzQNxpNSfxbDI2Sy99b3rkvoxWG1mst
	 b/E5L/J6tYbn2y3HzU0mnhwgWfK3FSaR/e97RWnR95C+UZ7RMbC172eV9T7QXVP3KpRza
	 GI2zDiZsTa8Lq0IdIOwk0rRAeHWyQClRaqJOyB0bKl3MF1b/htQVSEzNMU2UwhwL6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210463;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JVbWMs9gSc7vbuvTQYqAIqJLFuR8IrFOrMyhjGIOmrY=;
	b=vUHeHGKn2hC3RKH+wf5OJkoZ17fHqNgCyB+lSsVTgiU9JDgYS0Km5JhTX9PMbroxNMcE
	 5qif+C7WdBvVdoQwQ/uw7onD/wOewLOTJoAe0MZfDWZOmNDZWubEWBmRiDAZm7ee5AgBK
	 OvSoM9f/FZa+l0tyQK5z1rzgigB65TGz5/0yhl9n+IdBf44ADShnQPNpv7VTgADjpwRlv
	 P+ZaJrzR7Qw2VzXn3WO+ebpz3pH0wvcts42PGgzWaCgIa2MTIwnDUElE+0i0PEiIsXDdi
	 qZLZwX8Zli2ZlqJRN0tRARxZ0KEGnCc8y+XC9AX3ok1mAd7OPaMwjPiAJ9q7pErk8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QNmyfuWR;
	arc=none smtp.remote-ip=95.215.58.9
Received: from mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6454E606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6454E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QNmyfuWR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JVbWMs9gSc7vbuvTQYqAIqJLFuR8IrFOrMyhjGIOmrY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796210460; v=1; x=1796815260;
 b=QNmyfuWRYm2+zjRr7fwrCG2a8fbR7JtTQcktmtISXzJr/6uzleS3Bcp0+0jarnw4Y2raBr71
 nLjc1v1ffYoV02TNhc9KcceX/fCkxtHeY97hJ7QkkMR/uYPW8VNgGDVhV/J9opsvVdnAPvOoyvW
 jsGdMjjIFEt9j1ztx+NX0zfE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23257f75705f2833;
	Wed, 02 Dec 2026 11:21:00 +0000
X-Mizu-Trace-ID: 23257f75705f2833
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c35549daeaso4782e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:20:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEU0pUQLcNOPV5tSu9xGEA1yb8mszv4mtvb6FU4ajj/wT6YawX8f/HRctfYf7/8iuRkb0bwos1ppIByEQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y3jNhbqdP8xzCs7pyd6gRSqMDnyg+5CwrMm38H+cDSA1D1p06
	cJA1diZ4wDPYYpAi7UD0cnZY6YUolYDrwCyXxkt7h7dVpvkjoTSnut9Ohy+E4U4W3utNY2sO7XQ
	cZz9XB10hdoIjXQ+VwgIcuqap5rAbsGuR0WpqTHng
X-Received: by 2002:a05:6512:b94:b0:5c1:a93b:13c2 with SMTP id
 2adb3069b0e04-5c36e1c3c52mr124807e87.6.1796210453979; Wed, 02 Dec 2026
 03:20:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-1-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-1-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:20:17 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyvA0z8eAb5iiN1_nxbq3d29G9_=T_HtZu3PGTUqL=N5g@mail.gmail.com>
X-Gm-Features: Aa3M54rzp-GcV-FOVp9hSfKTu4DPOMuDgvFNYSv54vfLFH_HrwlDQ-SecrXqyx4
Message-ID: <CA+EHjTyvA0z8eAb5iiN1_nxbq3d29G9_=T_HtZu3PGTUqL=N5g@mail.gmail.com>
Subject: Re: [PATCH v4 01/13] irqchip/gic-v5: Reject SPIs not backed by an IRS
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> It is possible to build a multi-IRS GICv5 system where there are gaps
> in the global SPI range that are not backed by any IRS. In the current
> incarnation, this results in dereferencing a null pointer.
>
> Reject cases where the firmware attempts to use those SPIs during IRQ
> allocation by catching the case where there is no chip_data associated
> with the irq (meaning that there is no IRS to back it). Spit out a
> warning about broken firmware when this is encountered as it shouldn't
> be using non-existent SPIs in the first place.
>
> Fixes: 5cb1b6dab2def ("irqchip/gic-v5: Add GICv5 IRS/SPI support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
