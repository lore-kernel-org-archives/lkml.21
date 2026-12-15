Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340944;
	b=OAFBwvtbxa/k7Ks8l7+8/ehZpeoYJQ0tk5ERJGugeMJbXtnidqGbL2xA3Flm48pIev7/
	 fDP2ifzCDbrapYXJ3pOCbXhBZ/rdYnEOlf51aHd3t04KUwPFxpw8WpzSnpDRB46ISEfpy
	 dY7ff60zxEYS91bOpUMCkIOdrY3kCPD4u36wbdvzahw89zZnd9ancUL9++CrMajJsLzQC
	 XAS7m59cUWIvDQeI8ndZkfus/We59jyK8UcY5LZmLsTveXrIAkfj7Yg4uBhDEAnKK4KUi
	 A29/SRMeK4yJnPi5iPMbHDnrT9TxnteBIfsH49sboKQABj2APoqBAVzt3m1r/eAdJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:In-Reply-To:
	 Mime-Version:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
	b=t7+dihT3ckSISvyII4EaMtpvduq0K9KvGHO8DgaVgTtybtLkjiwjwJbfiDVwbGE+4gCV
	 b4AoAofGl1Zgz3z0NdXEIUUtfdRYQNRrTe3KPg0pS5tS1G/KzWmDvz1MxTDnGxGVqN7yO
	 MH/MXwcxvSaqYJk+g+ECIDDHJMvduobJXpUD7YYkqleWK1qmfjxoMjtd+7EPuIbEUigq5
	 VVkibzp/yw9wUCQY76yKl46hPkL75oz+cQd+9xJBtNbEhimFJXXbdCCmWPBlbljB0OWlE
	 DpcwhUgvLQIu9gJ8w8MYYfpwzlrhe1FZwNuBF3Gr4ybhO2odxLDGY7rhAOQCXRJx8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PxRRgZ2s;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F07606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PxRRgZ2s
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so10872165ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340943; x=1797945743; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=PxRRgZ2snjdDyD2Bp3oLksLvq5zQHX3ocnbNUdx4ALVwR//9ZRFZI3tfSlZvXB88PB
         jZA19fEcbmfn2aAKja45NQZ8znjnipLd8M9FG2kI77axFckNwhv/iJBWGvjsLR3LpkwB
         ylQhGqB+zV1al0RQsWlWORcHOns2MO2w9ZsCgfAMK/0hrzp8WUEf0PlIH/HA7vWaHFlr
         +PYbVOY+W5HQcbsFv4Gdot19ZFDdN1gfMk0II3hmHf0/Y9czF+m7tayFl1MHMGOUjB89
         lqGLkE5p1Byn0i4W11hqzW4AiOPhWuQhgnteY8SdWbEixiiC7jjGRYHzO4vuayitzVX7
         l9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340943; x=1797945743;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=EH6a32g7VPqWRwzpYxRtKQx0aQpQu/RsLgxIIS1EXHCJ6SXNwPOvTg41tXehaiFHUJ
         VQmqQ7RLjY0qdqCrDkC3D5CeJW/yjtv0/CdTOBXGuDlUnXQNJKFpXVLHQGzXxSwUP63h
         dQio4YYDUE0yWLyS4c6HZBYkUQT3BwiY+s7hV+F9r2Wbv5LH81euhbfatmjF1QIhlZ78
         IRi/JIa576M25IgOt9OH7r7l57FtEEqWnmBCDpWjUwoze11cf/06FtnR937BdRQICjbF
         90+DNY4PGpb+V2MySQ/amFrx9lKE8RtfVQlPY2kZnxpDI/295qky5qlEMiMU6SXFjZBI
         S8Ng==
X-Forwarded-Encrypted: i=1; AL+hErHJL5Awj9XKx0eZBIGuidoVauFBAQxVBdZGdi10viPGlWqG8CJVTwI6UjgvkrK6tmtnmXvn5esfKe1g8Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmoZXSZJoH3IGh9pAsEl+2GLrrpqfDAsma6YQZn0UxPLNRAQP0
	gS6oka4EMHZFxTEi/9MP6RzQwZ4LurN7HLQbkcNmEbHhIblbx7vMjnbjQ/gB3hr5fsBPymEHFgw
	Rdt5uGZvJKV0MfNJHTwR2pQ==
X-Received: from plnx12.prod.google.com ([2002:a17:902:820c:b0:2e9:5b68:4b7d])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3c6e:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f5049ff0d7mr21749785ad.41.1797340943149;
 Tue, 15 Dec 2026 05:22:23 -0800 (PST)
In-Reply-To: <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
Message-ID: <18f17010a3ed2b9a.3137322e31362e3134372e313234.2e0add.0000sendgmr@google.com>
Date: Tue, 15 Dec 2026 13:22:23 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 11:06:36AM +0000, James Clark wrote:
> Can we extract out a function for this into tmc-core? There are 3 copies 
> now of the same thing at the end of every device's enable function.
...
> Minor nit, but you can use the new guard() thing and avoid the goto and 
> unlock.
...
> Ditto. The rest LGTM though.

Hi James,

Thanks for the review! I've addressed your feedback in v2:
- Extracted the common sink enable sequence (TMC_FFCR, TMC_TRG,
  tmc_enable_hw()) for ETB/ETR/ETS into tmc_enable_hw_sink() in
  coresight-tmc-core.c (left ETF link mode as-is since it uses a
  different FFCR and TMC_BUFWM).
- Converted tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to
  use guard()/scoped_guard(raw_spinlock_irqsave). Happy to follow up
  with a separate patch to convert the other TMC files as well if
  you'd like.

Thanks,
Eric
