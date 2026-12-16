Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450056;
	b=NI9I3ioNNH/MXK8vw2m2Fp9havm44gx67gEDJBHX5HKBwzI1nmocfF+dPUvbpw5BMpoi
	 09u/zPGePpRySag51JesTrdE5SMGx70h1t29bBW2geET5o5JsWmOd8daFGVgKLPTUTIGK
	 44VZP7nVPoeZP5fggud4I00b2KpKKBo2MC7suY6iNN45En7w9ZE6I6TFMpGWZM25R9UO9
	 5BlxWRQyosa9j5YZh2sxKDjxhG/aaS+87g/+TvvDDNCRIYc2zzAOV8rMKfEbkuEqVODwK
	 ASgfoDzNErr/MP8FvW+cv73ub4tp7n7kAHrq+Hvr272mkV/vKDiWZu9UTiETLyCR8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
	b=XGSMYi9IKXwo8nwBLgzmwYmW0UzVLqs56Irc+4IuJS2jJ9TTijWXBNlwH1Ic+LoowddY
	 L3tRldScnj2h9AaPH/f24uWydSxtk9jH+W/0cXYk41U8qhsRyJ6sxk/n+vSOSGQwrVhGd
	 hkIUHtGSw/0xd16paf43RqRN9fgQ7Lc0d3mR9ByQbOGO3p9xW2fBGjyrFF/SaXWeun9TB
	 HTSsSDMpSufu+LQmESfpSgG+/ecUrQbYCBeBSrJANocgT+GNWwf607NehJa4pUw5TPtG1
	 eKVUiVFD+CogLo06q+fhlkU6SQWglXpvXp93k5pXrbXDz/tAIo0vIkK8wVrsuBEaxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68006606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68006606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so23493605ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=nXX+nyjw9poOzwEiBlTDc4lU+/W/dN5h9v267FvtEk9Iut4bKNbCA2duVGBefolgYs
         zN7+LmzoBsV4GWp23HPVMwXHBDhU19G8++YAeGdsI8Ud9inwbMeimYqOkapn+N66MIM2
         ENr1k0maGafsDrObiky8VmRRDiAB1rNy2CfVcNxk29UmprlQCt+3FYs08y7yRvmzA2GW
         OZPRwaB1TDHnEkB2h+xiHOqh64b20J5VEXrOmyzpELkGu1gHZEvr98XFBk3Wa7u0iNXc
         1EkJCp9sisBElLg5TEBeFpSORcPBV99uvICAHqiJZM1McFBAbCBY2LpSih0666qGMhC7
         wujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=sPCU8GyLq0Mga8+SodbXk6VTQHTunkDWUZXnGQ5TihXardqgP0syso75Ekc0rp273P
         1D6pYcsxXlluWkaw8mHgHv17hGmS8fUjwyWI5XkV+YC8MOdakdwQnAG7RejOVpaxo8Me
         Z9ybLpWQnSvmvymF2w2ZbdmNBmJlGpBhbMKAMFDvsL2zsCEcM9J49fcL+huCzovo38gG
         InR6tpOP07j60g8EnFcQG6LB7m/BAlNNzURx/LjXhX1adxh3jYc1zl5fFpMB4VKZobON
         r1F6Rb1d2LaOMGiCvOmgD/U2STeqRjCxEsBYzeTogTh8ylK4DjFhHJq1nu/Lga06ucR9
         U03Q==
X-Forwarded-Encrypted: i=1; AL+hErEwOLtvtVHMFBq9sW+DIr/kSbF+ADmMV05n3Mu/Q4GJMHXWcGcEIrFNKh0r1vqkGx8kbkaR5fuz5lTs4Ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFCL0hWY0vzLPjBLx9Ex/lnxhRmVdgtAeN2gRkrjYJoSf5zrx+
	7rh955egeZxlwSTQngrKUPVisiMjYX6XLBUCap6S1UO5jtbxmrx4YYMm5c546yexTtB/DwbulsF
	5oF0pAw==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.
