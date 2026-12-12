Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048040;
	b=ns6YA75m9vBX2UsiB7E3MxSlQmmVg6KbyGHr21PEuHzmt9h73EII8a4nvPwDst+YRUmC
	 DXi0UFD6BryCA5U64gn9J9AQ/n5oWDMDxrnCjFUwk8GftXVUKCmBo8oAKpF2kEFFxGuuK
	 Gsveay9oHm+uFGNxsVXpGczmrw2v33b4tRATuww491Y5fUd7/9ryeVrrjMOihOfI3+v9R
	 wBkokzptKx3v+7EezgLJLWxb5PnX1pLf74DytRXKwcbYcdeOPezP5i95bsaPK47N2Xpe3
	 FHNOLaiVGw4hO1mwlwRyWe7fWKiOj+KJZjsMN8w79Dztq8Tt6FX/k1JawIjZfv5hv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
	b=TImL8likQAYrlrs74s4ODh5+ITw3IbVbMPdfwP93E20bej4DUzhcGCTcifkS3Z0QAbjh
	 YRBCX+rgRf915TVoo4x70TPxhaWlU8BX20DuWd/RUZuJDAfTyPExO6eZHrSRH1HLlupOy
	 rFUCeELaQdleYpumeHOVlX5KSXUP+LZY3xa9+MF3uLuaqzhMZNFQdxQenlhRnPN98vn8i
	 9HKdfppyCNhOruNpXy8gB0DlmeUNyqEeAuMOa9sXPz9bBYfBRA8WLAZrm7uN3Si6AuUy/
	 /9XzzP72jSiU4YZfITNcmE0Gq48dZchsLwLk3K0En3PG6sCIVnaPh9KgEEL/f3zS6zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2LDMwCK;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4765606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4765606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2LDMwCK
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2228746a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797048039; x=1797652839; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=b2LDMwCKmR01nPCqBmOn15tRFnWIlFPK0oTt+kv+ZJwYhExPnw2GoSmuapCmc+93TB
         jh/S9qSSKKFLgdWH/3js+cEHwv6AUaFHeiY13tCsKA44qPcoBp2X+rOhOsnuZnctMxdo
         Y+PvzMRV+oT0MTbdAKG2d9fIcE6iksYdRi6tV72j3goMu5EZmvSPLJ8yXrCZkFost/kH
         AZxmjL3GgsyizQMriHDZGB1nRAUqlf8M/kNqEwiP+CDWzbb/qw5fQHL1JDp7HTC2YHIk
         nVA1sredUbLa7meWnPLahgwqM5OpEB4xXJqh3ikMHDUnw1bTyjwDWzahyigpKpdCJk40
         pyvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797048039; x=1797652839;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=ZtAX9+BCCQHrgPJbRJFc5Bq1qhwtWyJHiOCI8z3gICszDVBi0AKLKcOk3Btp5lpY7R
         fh7Fc40AiMnuu99aBj3tLuYeI2vrgaCGAz5qDGsvBJ4m20aqscOtvBOZ1vnNot+N6Cxy
         ZOw1aSHF8ITA1nY7TAAkyxQmhzTl9jWaKkNyRy00hWgyOfio0+D0t2qQubVAtdWdVB3D
         XWD/X36BUHFx+GcQCRbQrn1RBwjX4Z3203LkF45AkbcWqi967uHJzfvwm2XbZ2hAt9HI
         TXxV4gqxAhx+5Dr3V/zBjIaDSBjaJ0C66vk+WLBFLTi0p+kSVppcm7YTkSdx2NBVtJ4V
         29KQ==
X-Forwarded-Encrypted: i=1; AL+hErHZoIv4LPtmHod6a8C5F9rpB6Yx1GoSJJYhmiq/kh2ku7zigASv7yGhUkrvRlRvUP9QIdC3uPDWEiP7ab8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuloGpaPBLkj4KMWALXLVOncm5xrU73FDhEWB391jjnLiId7Ox
	vFwkLk156dGRMHSL6oizzmMHbKfs+nxDQ8TVEGQ6TZ8NdNL0h3rIEqsIGhrtnGYAYIxahxOfzPq
	AdhGwzmKGHGTO77gMzui0jA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pjyt4.prod.google.com ([2002:a17:90a:e504:b0:3b4:3d61:7517])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1646:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b8ba7e28a7mr4245052a91.48.1797048038853;
 Fri, 11 Dec 2026 20:00:38 -0800 (PST)
In-Reply-To: <sashiko-outbox-264408@kernel.org>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <sashiko-outbox-264408@kernel.org>
Message-ID: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Date: Sat, 12 Dec 2026 04:00:38 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>, 
	James Clark <james.clark@linaro.org>, Mike Leach <mike.leach@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
> ETS device twice during kexec?
>
> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
> kexec, device_shutdown() runs before machine_shutdown() offlines
> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>
> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
> csdev->mode were already CS_MODE_DISABLED.  The second
> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
> claim tag") in coresight_disclaim_device_unlocked().
>
> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
> the hardware disable in tmc_disable_ets_sink() when already disabled
> would avoid the double disclaim.

Hi Suzuki, Leo, James,

I verified this Sashiko report and it is a real issue during arm64
kexec: device_shutdown() -> tmc_shutdown() runs before
machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().

Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
tmc_shutdown() (skipping the second hardware disable in
tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
concurrent enables on still-online CPUs cannot re-enable the sink after
tmc_shutdown().

While auditing this path, I noticed ETR appears to have the same
pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
mode) after tmc_etr_disable_hw() has already disclaimed the device and
cleared drvdata->etr_buf.

Would you prefer that I:
1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
   for ETS) and send a separate fix patch for ETR, or
2. Include the ETR shutdown fix as a preceding patch in v2?

Thanks,
Eric
