Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519455;
	b=gg1daVfxVn5WySX7faEurvZg96YC09Wz35YZFe7r8WCXVqh8bqQzeP6NuuNUAGvo1hSy
	 LGCaVsoiqasulRQflc5ix2kgYUkA6jVxtfJYdERl/ChurX/Dw+/5q5KURpzIwozRRZPat
	 3mEEqoQ8CmbWiAdqqVc90MFMTf8NHAVI0VyzD2XJfm65+M+DHLf0Q10s3vWiuL4ilAbSP
	 VeG9V46NpNLjc572/FJR1db6TpZ4i0aoICETTChctDoVYL3SK+O/qLRcHr/E/YhueVFFt
	 Gxck/NgT5UxFa/ScrWUNuHWzhzKKKn7I4DRxrX+3fc8dJPA5cOngBWAJZ2K4LjivasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
	b=l+k0/PEp3KVyhxEsi2tx8PM6q0aS121+2ITqdIegsmI2CWVbvzMj4i1oCJXkZFilA853
	 dcUKhI6PCS46KgM5xOsr9GqT7a6/q+5LM77VsXc+glKDzJZIIdevj0Pn8vZR/+UNJCr8S
	 JCwMULvdy3cdDJPXJdb+jA2PwNoniDT6pldQ6g4ltX8LiKWL0I6KT9yPiCOIuaVn5zFz9
	 jGBFVqfG7+Pj4flxZzu4rry7LoG7NLV6Aj0u+/Gjsg2NYNAWOCBJaQ3OLBdKWPfdUL+Ce
	 GjDUKIbPc56p1QB6Aknhl6cc9dinfl7cS9TuMlu7f5/J3dOot8P9+ulqA3vytXOXNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwVE1Ry6;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D93606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D93606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwVE1Ry6
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso8428925ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797519454; x=1798124254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=WwVE1Ry6wwodl8Vx6tDCqx/5XTTpHf8cQZv9/CqQiqt+eAKJgfM0z3GAAXP4i7Z/zm
         bskGj8Ir8IhY2+80ig4G0X8v+2iUg6Tv6g+pZivM78Dg3lGpFgCyx78MvwDenFKhEXP8
         fQiWY8BlWCANBwlWgrdM3Eax1TViUBjugyvB8xuGRunLvd3bAFkk3LTuAVuw+CM1N6im
         qldAKddB0KCuy8511Lvd5Wd16jUMXO8a3l9+l7aNBQ0Ti0AudGvt2aDv4NHOkQuR45Lq
         Mf/iAeGFkB0uKi+7Ifd0/5ldPgB5lEugLvQdPE+Rnx1FAgCazNQ0NPXVXDFKQJgdR++f
         Hyew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519454; x=1798124254;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=msOkjLwDZ/8UQI6qjpYYtfJJJnS+Db48035i9nLrlGIMqWN33WfDhO0HXYhGF2iFNh
         kOKiquTJnfQGTFa22U4eQ6K+dYhyZVuQLj7Z2/egN8bcVMx3xQzlL7+evtoYVG71+H/Q
         yptDLbinDljQolIdpm7F14JnBKyy7Wg9eX8K9t8zCWeQlLovZ2S1g5KzYiBBrs4auxv7
         vx923dujcdcvUWyGd/RmDI3XWv1wAOJfio9ndCb9mZoj7iUaQqfsF6TJTxqqbkZ9jN8O
         eW00QplWVstCJ2YsqF41ixm7RAGQmVa0HrWsNOwRGObvDnPb4icI8euBGPIDl4IQIL9e
         KvMQ==
X-Forwarded-Encrypted: i=1; AL+hErHPEwi6LFdxMFLnLbKASHzBcY1gTjS0NQIcvpGnVzg12YU29igH1zd+0w8Oi24kmcDtm0CrHFfKYQuarvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdu5MLNcLfoio7GZc/Z4TEYBc8slAPnld6PTBZcNpFnKI9e4bJ
	eQ2Xk1gZwLQpxV0zRsfcOvt4L2WTo6tDhrajOagi8WNb4X9d6iayXAh/ecwzqjA2E/whomfgsHs
	A3PJlhg==
X-Received: from pjua17.prod.google.com ([2002:a17:90a:cb91:b0:3b9:5ddf:638f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c4d:b0:3b9:5cdf:685c
 with SMTP id 98e67ed59e1d1-3b970216292mr1630618a91.66.1797519453657; Thu, 17
 Dec 2026 06:57:33 -0800 (PST)
Date: Thu, 17 Dec 2026 06:57:32 -0800
In-Reply-To: <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-11-seanjc@google.com>
 <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com> <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
Message-ID: <ayP4XF2qiXDj3C1d@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
From: Sean Christopherson <seanjc@google.com>
To: Rick P Edgecombe <rick.p.edgecombe@intel.com>
Cc: "tglx@kernel.org" <tglx@kernel.org>, "longli@microsoft.com" <longli@microsoft.com>, 
	"luto@kernel.org" <luto@kernel.org>, 
	"alexey.makhalov@broadcom.com" <alexey.makhalov@broadcom.com>, Dave Hansen <dave.hansen@intel.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, 
	"ajay.kaher@broadcom.com" <ajay.kaher@broadcom.com>, "jstultz@google.com" <jstultz@google.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, "haiyangz@microsoft.com" <haiyangz@microsoft.com>, 
	"kas@kernel.org" <kas@kernel.org>, "pbonzini@redhat.com" <pbonzini@redhat.com>, 
	"kys@microsoft.com" <kys@microsoft.com>, Dexuan Cui <decui@microsoft.com>, 
	"peterz@infradead.org" <peterz@infradead.org>, "wei.liu@kernel.org" <wei.liu@kernel.org>, 
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>, "jgross@suse.com" <jgross@suse.com>, 
	"mlichvar@redhat.com" <mlichvar@redhat.com>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	"mhklinux@outlook.com" <mhklinux@outlook.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"thomas.lendacky@amd.com" <thomas.lendacky@amd.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"bcm-kernel-feedback-list@broadcom.com" <bcm-kernel-feedback-list@broadcom.com>, 
	"dwmw@amazon.co.uk" <dwmw@amazon.co.uk>, "tglx@linutronix.de" <tglx@linutronix.de>, 
	"dwmw2@infradead.org" <dwmw2@infradead.org>, "nikunj@amd.com" <nikunj@amd.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>, "vkuznets@redhat.com" <vkuznets@redhat.com>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, "sboyd@kernel.org" <sboyd@kernel.org>, 
	"x86@kernel.org" <x86@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026, Rick P Edgecombe wrote:
> On Wed, 2026-12-16 at 11:08 -0800, Dave Hansen wrote:
> > I'll also freely admit I'm resorting to bikeshedding because I don't
> > deeply understand the claims in the changelog here. I need to spend som=
e
> > more quality time with it.
>=20
> Limiting to the first 10 patches, it seems the gap being addressed for TD=
X is
> that when no-kvmclock is *not* set, the host can make the guest's clock=
=C2=A0run at a
> constant wrong rate. If the guest is relying on kvmclock, then there are =
of
> course lots of ways to mess with the clock. But if the guest has kvmclock
> configured, they should usually still be using a different clock. In whic=
h case,
> the host could theoretically lengthen timeouts on a constant basis for th=
e whole
> boot, etc for this other clock.

Or make time go backwards or jump forwards.  I'm guessing AI can come up wi=
th a
way to exploit that to compromise the guest.

> There are a few hardening guides that suggest setting no-kvmclock for TDX
> guests. So, this patch wouldn't change anything under that scenario.=20

Expecting users to rely on hardening guidelines to workaround a blatant ker=
nel
flaw is all kinds of ridiculous.

Disabling kvmclock also forces the guest to fall back to an emulated RTC fo=
r wall
time, which is fine since kvmclock's wall time is obviously coming from the=
 same
source, but it's still gross.

> Sean, can you share anything more about what problems you have seen in pr=
actice
> with TDX guests? I'm imagining you would have encountered an issue from t=
he KVM side.

I haven't seen problems in practice with TDX, because we don't run a malici=
ous
hypervisor that mucks with kvmclock.
=20
The problems I *have* seen in practice, and others have seen and reported[1=
][2][3],
are that it's impossible to get Linux-as-a-guest to use TSC for all its clo=
cks,
with the right frequency, when running under KVM.

The biggest issue is that even if the TSC is enumerated as constant and non=
stop,
the kernel still treats it as potentially unreliable, and so sets up a watc=
hdog
on the TSC.  That backfires spectacularly because the watchdog is orders of
magnitude *less* reliable than the TSC, and so the kernel ends up marking t=
he
TSC as unreliable and uses a less reliable clocksource.

That causes problems to various degrees, and can even be fatal for all inte=
nts
and purposes.  E.g. falling back to a poor clocksource can break TrueTime[4=
] and
render the VM useless.

That's addressed by:

  x86/kvm: Mark TSC as reliable when it's constant and nonstop
 =20
  Mark the TSC as reliable if the hypervisor (KVM) has enumerated the TSC
  as constant and nonstop.  Like most (all?) virtualization setups, any
  secondary clocksource that's used as a watchdog is guaranteed to be less
  reliable than a constant, nonstop TSC, as all clocksources the kernel use=
s
  as a watchdog are all but guaranteed to be emulated when running as a KVM
  guest.  I.e. any observed discrepancies between the TSC and watchdog will
  be due to jitter in the watchdog.
 =20
  This is especially true for KVM, as the watchdog clocksource is usually
  emulated in host userspace, i.e. reading the clock incurs a roundtrip
  cost of thousands of cycles.
 =20
  Marking the TSC reliable addresses a flaw where the TSC will occasionally
  be marked unstable if the host is under moderate/heavy load.

As for explicit problems with kvmclock, if kvmclock is enabled, the guest u=
ses
it for sched_clock with no way to force a switch to TSC.

Running with no-kvmclock to try to force using TSC for sched_clock ends up =
being
a net *negative* because then the kernel stops using kvm_get_tsc_khz() to g=
et
the TSC frequency, which runs smack dab into the same problem as the watchd=
og.
The kernel ends up using a timekeeping source that is significantly less ac=
curate
than the TSC to try and guess the frequency of the TSC.

Even worse, if the VM is a PV/micro VM (or maybe even just a modern VM?), a=
nd
the VMM advertised HW_REDUCED_ACPI, then the VM won't have an HPET or PIT, =
and
so has to fall back to the ACPI PM timer to guesstimate the TSC frequency.

But wait, there's more.  If calibration fails (because the ACPI PM timer is=
 a
terrible source of "truth"),

  [    0.000000] tsc: Unable to calibrate against PIT
  [    0.000000] tsc: HPET/PMTIMER calibration failed
  [    0.000000] tsc: Marking TSC unstable due to could not calculate TSC k=
hz

then the guest won't even boot because calibrate_delay_converge() ends up
spinning forever on jiffies with no legacy timer tick.

And even when the stars align and the kernel manages to calibrate the TSC
from the PM timer, the calibration is often poor and again breaks TrueTime.

[1] https://lore.kernel.org/all/al_J8wAVEpZlns2X@google.com
[2] https://lore.kernel.org/all/asTzx4qJ0QbPfbdy@google.com
[3] https://lore.kernel.org/all/axrJ1cqPON3l743y@seanjc-mac.roam.internal
[4] https://docs.cloud.google.com/spanner/docs/true-time-external-consisten=
cy
