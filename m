Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210745;
	b=koKzcOqdGEZpihvZBU6uV4ipqvJnqf1ZmUn/XCRrf2ptbal4Mjf8XpBXbhgnwKjIDmle
	 0pgCzzHRTK29we3lIBpzrO4nHKkoW8aExnydb/7vxehboF3DA6+mdtSEWP3Hs10JDHkoU
	 wzUeOMPeXgrEifgpPz90Xdv9vMawobGwRTs7Lk1NXSbsz1KCKF2pt2s2SYmX5Bb6loUNd
	 9V3J0p0bnWXAuteVz91A+1f2+vI9aANQ1SoFksgPS+HokayGKzAEhB45SiQyiKE0eCYuL
	 0ABlVuP/HiJqks7utNxTaawsEBIlbHz3ZejIgvSyBUOwZJxU8cCOF9RB94etmXF4bbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Ga8cPQzg75wLJ4b2+ez3xeh5cIL/uniuiHEcDJ8WpAQ=;
	b=PQL3v9llPfaAhlhWhWroS5+9pbx7mlsKzrUlzIuf8IYDJgJvbR4hxWrVUbFqYF9MrUF/
	 gIvDBj02UX1+i0R14UCASH2RfQuqSr2Em3rTWHBN1kFISPIzY0T3E5MF9EILyOYfQPL0o
	 3dZFeZvk2ngQw3LIfYHef8CrnPAgwxGvFlQFGHr/NC/16X4bT/kGIPUhsGpLWXHzU8ZyM
	 6v0ytCbdYEUQ65E2xX1HaDnAjeNSVIwWOufOlU6vt+ewvMzrywjSpcI8hK3DK7kNAZKco
	 cilGiaLG1FxUJt+m8ROP/qNl4IOa7D3UFUAPyMjCVFEJ8WkLoXvGpRYqf3V3LSTv/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rq9BjGd5;
	arc=none smtp.remote-ip=95.215.58.165
Received: from mta1.migadu.com (out-165.mta1.migadu.com [95.215.58.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27E5606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rq9BjGd5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ga8cPQzg75wLJ4b2+ez3xeh5cIL/uniuiHEcDJ8WpAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796210743; v=1; x=1796815543;
 b=Rq9BjGd5U+9l3gRikFMv8dVjv2bDXgi1w6/mEkKOW9a1dwvbIWaNvEwt3qBFS0z9D5STwlna
 YWMbMiGtFxe307jYocPFHtr2KVUp4b3vB3/kaETLsV1fJvPOQW7VNHxgOgIip5emmDQh04z0rSr
 W3Hlud0mOHYphXAzs3VfzHrQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7c15b335b1ec5a9e;
	Wed, 02 Dec 2026 11:25:42 +0000
X-Mizu-Trace-ID: 7c15b335b1ec5a9e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c35549daeaso4818e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:25:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxuomg5MYqCaU0PVgxT320kotra/fvRhFK4zD1mp0h0k3fATop9Pst1aa+ZzWSfztmEsltSdaxmck+VZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++G2sc/lCAVRe2Ru8ObEwJf9MGj2awprr0RWVAEg2qyCFXod7i
	LxFEdrm/01SuozXXxuxdpWmcW0xWPQhn1Y5Hs9qTJ0r+wSvdCZMtbwdCtbgWraJ0i5vcbx+csYw
	pkeldbdv7AKxwQgfWTvMQ+ywm57H33lDm5xJ0whNT
X-Received: by 2002:a05:6512:3e11:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c36ed1bb94mr95297e87.8.1796210741054; Wed, 02 Dec 2026
 03:25:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-4-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-4-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:25:04 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy4K4szhmVegcpeY2P=udAvUW5e4E_oR1+1Fa6k7MAzcQ@mail.gmail.com>
X-Gm-Features: Aa3M54r_SRCC37Bi_l8UlKTcUuSpXn82WGnYquL365t37I8a21mVqSRKX89BO98
Message-ID: <CA+EHjTy4K4szhmVegcpeY2P=udAvUW5e4E_oR1+1Fa6k7MAzcQ@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] irqchip/gic-v5: Serialise ITS invalidation commands
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Sascha,

On Wed, 25 Nov 2026 14:40:26 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> The ITS uses the shared DIDR and EIDR registers to select the DeviceID
> and EventID to invalidate. Event invalidations for different IRQs can
> overlap, as can an event invalidation and a device invalidation. The
> per-IRQ descriptor lock does not serialise these commands, so
> concurrent writes can cause an invalidation to use the DeviceID or
> EventID set by another concurrent invalidation.
>
> Serialise the command register writes and STATUSR.IDLE polls for both
> invalidation paths with a per-ITS raw spinlock. Use atomic polling
> while holding the lock.
>
> Fixes: 57d72196dfc8 ("irqchip/gic-v5: Add GICv5 ITS support")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
