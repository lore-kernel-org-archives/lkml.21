Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797336613;
	b=uEz0iiiiXtOhnzm0K42MAtQsnLSB/e+TAKcK5/LLCqOJnSefgIAmeGtxKO+VwmufWYfm
	 NAs+AE6OShkN4TrqynHn6DgcZbo2yKeSIIWAjPKeW9ywTi3SI0PVGpvnouQifd+emOcYV
	 4yEVyT3iXpz/6YhicLihXMVSFXyUtEPK5qAKLr97vORqOlKcvh7L0n4CHkvnc7kUlIOr3
	 zQqQK1ZsmTOYjH9BQI4ksufWqIfS292cYF5gN5QWbRaSr/FbRhbfTjzLATzlUfyzsimdY
	 UnYCDssHFMnTBxJMOq5gmj178EQrJs/446WqddNeGStueTDx0t/gqcxj1UOXpatCIkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uGUMrXMLvCW0BNEvLggvcwvHq0hFbPX31lhOn9xwF34=;
	b=H6/tDTs/jChBpYQpkKGS9VDYKaWZXtqBksDIhiOsujCvi5d9IwAUG08oKmy0k+25+4+z
	 Sr/vLUMzv7nUWgQDrcGM+aJJBWiOA9v+pM34hSLHK8XrG8vyOywbOJzAEbKYuhyZO7T4q
	 MuzC7dn0XKBPX00hgbskJAnCq00nuPWhbHE4o9FIccT91iZtzgwPTn4x+/q4uNbO2C/Ha
	 O4omHhGfY7meBWWYMywgu+7BEFkYcTyafDaTWUs4aSXhf1AdVvSdrcy1NzATk5F80CIHK
	 eL+6sZhZioujBTJNubcsWgnIhhdFBNCYrDI9Nom8ztS3LNIXawCH4rDfEeKcaeO/1sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="f/bCdmGA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCF8606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FCF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=f/bCdmGA
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6e560e00a86so359746eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797336612; cv=none;
        d=google.com; s=arc-20260327;
        b=pZGeBvKp/Y0KKepT7fpBqTv8MyygjHxPCvAGh8ypLmy1JXEHSgd7kLJW6vEXV8GVzN
         c+P6dEd+fSsnax1cdSl1+p04mWq5gcyU7Vf0sZHqhBX+QSVsuaP5S6308NmNXoPPLrGs
         YLxzdgCual957/8D/5ClPHEYM5L38J2ENgZsOJxU1QMTx/6ErBnhwdELLR3ECe/hyCH7
         4nrYAjDZ2Z+RQL5PrPRZEreoG8eRrgLn1tgfXMH/hqmolJxkiP3XdgEimhvK+z5M149J
         PyOmii1kHkUVIaShzgxQ37uyHhZtQZU+TuONlchHoUbW8q6u0pPvLGnawuQ91yMaT+/m
         OljA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uGUMrXMLvCW0BNEvLggvcwvHq0hFbPX31lhOn9xwF34=;
        fh=bvitP63AJ3ujpKAkcL66eml7m2ov5Nzn8TzAlYtgXSA=;
        b=FEAm0HSO9Q9yCFfTLH7Ocz0wPoPg9yx+Fr8OmU3wnjafv49lx6vSoTV0yCtPLpR6jw
         3Q1MfOypzvRL25GouVV8Bs+0M6SB4LSrb4/4jeHSon8IJl87J6iC2uAKtNCsWLNlKLlG
         a4AouKScQEzjWwNZ9POJPzc2lkf+xeqDCpTORqlxwvvMjlhgeXFaGAFWAnc6jWR9Mn+G
         0fVQFzOi6YaNsZQaAE+CWqzvxinAieZr6lOZwGo2cltPSaSDoWzp84OoDCNue+wtq4dj
         u8a/+FibpPEiRrNC4XqI3c0w89eOj/+rScWQCCcwx7GSLC+SomEVvytFbq7g6PmCLuu3
         NMUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797336612; x=1797941412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uGUMrXMLvCW0BNEvLggvcwvHq0hFbPX31lhOn9xwF34=;
        b=f/bCdmGAhryg8iyCDKZ1INRjc7/ptzN6wPt+ibKTiZBBiKZiihZrnS11b/ClQSzRa7
         krCEm1hTIfR/ft6WVBqSBlV+fTU9mFbDhzIa3r48X+VAfe5gE3iJR/0POGISyGlQp3KO
         vcgIqK9RaUUTe8NGHTOHhx3QH6qne13P5ioYuzUIzIroQl+P8ao1wyas5FZtD1bWZedR
         QpRRiNQ2e3tawQxCt2kD/PNuLFU2EQCk8gaF24bh4KFa4+EboNyUkIBP5aLcXe+nLtZ2
         owfZf4Lv/qwe0Y7u8roDceWvIkT7UQGKT0r4tGKGDXlwTpNV65gz7GdANTpIViTQqcQG
         fRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336612; x=1797941412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGUMrXMLvCW0BNEvLggvcwvHq0hFbPX31lhOn9xwF34=;
        b=DyF0zbhUArQmRNw/zzROcIw1/oeUtRjrUnH2O387bs8Fdn2WrkO6eDrQ+AForGeqrr
         IRTfB7rQfYGsNrRIIG5XZ5HOpTnd72X/lR9yctMRY6uQg1mRdTDCZDINYYgoGsF/OF+V
         rlEshVSMTDGY4DSvjZ0o2yz7gIaHdX5nsFEzc4v3W+XEClDFlGIiifX7ENrPevJIL3Uu
         BQIsFIVclUunh4WhAfUUqHKvfa01aZN2A2NgQx9niWf30llAE69kFwFXhbEvuA7EZY1I
         PhnR3iGvZg/Us9piaU0zcP6rrcpz3Q6+88yrVRj/ZFhmavUnMuTB142/gE3TRkUmCmNy
         YlwA==
X-Forwarded-Encrypted: i=1; AL+hErHKSoehv2fm2g+UjVMY9YLSYWGUfxTkl3xQFWR/UaTOW8OIxcgFmTA7OL6srwfTUFzQZcW4GR3X7k+rluk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FSm+YnHLP3ULkXTWeFodX568I4L4W5nhsI9dq0mTfvX6sjI0A
	23YjO00VP8a2vb+vtN3zQL8IIiDxbUfBQXGfPNOhS+NvCyT844cbzNoXe9T2Dm3vQS9Msdm16cP
	08a+/UwFz/vFtOVvTB2+T8zDlV9xw+6CNnCsEMgWrnw==
X-Gm-Gg: AZFdTZfNsgrnIzbI48iErx/0xlP12MjsH4gIiabredaw79WOb7IyDI1oEwnvylV+/vS
	n00LJbJ8EL3isS/y1d3Z288SMkfv3ISwBLRR8E/MCvzsy4JYRlm8wtPakC16TEOX9Jy5xrDS/fW
	FWwsYqVcKadJHBLCNBW6t1ttyhKbmYJAmtp2UYlQBT4e4/TjUn83sRwGuPR80Q7YwAeDpZdYMJ+
	Qny/LysM8v7IIodvfuGy4oWZDenwNxLE8lwQjHyvJnGCrhnNKW/bpzquJ12yKVuYcNdsG1efyw9
	8hfNs0AF80q1fejNu+Ih0aZP5WwbwrSoy9DxuwFZSzCkd+xyZVGxMFKv8G3G+CJV1y7Lt57FGy4
	OuCZ/hsHz7rIYwKuWekMm7YXYyxNjtXPmwaemWrQZR0A=
X-Received: by 2002:a05:6820:3090:b0:71c:5dc6:e36f with SMTP id
 006d021491bc7-71dfa16681emr1387938eaf.36.1797336612196; Tue, 15 Dec 2026
 04:10:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev> <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev> <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev> <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
 <CAEEQ3wmAWvd4Tk8SneS8UGoCpSdWrnyD0Nud5gfnyCGC4P03eA@mail.gmail.com> <7b299558-29e9-4f44-9870-28677efa54a3@intel.com>
In-Reply-To: <7b299558-29e9-4f44-9870-28677efa54a3@intel.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 15 Dec 2026 20:10:01 +0800
X-Gm-Features: Aa3M54qENpxos7YCL2xSmjVrT94usLVQjxhdhrAWu6Z7inOVWCih87jpr1ab6sY
Message-ID: <CAEEQ3wnDP6HR-WW=pm30w7YYcEiBjHvNgNdHhH_t5ZQdA59A_A@mail.gmail.com>
Subject: Re: [External] Re: [RFC v3] arm,x86,fs/resctrl: Generic schema
 description Proof of Concept
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Tony Luck <tony.luck@intel.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>, 
	Drew Fustini <fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>, 
	Thomas Gleixner <tglx@linutronix.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Peter Newman <peternewman@google.com>, 
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Reinette,

On Tue, Dec 15, 2026 at 3:16=E2=80=AFAM Reinette Chatre
<reinette.chatre@intel.com> wrote:
>
> Hi Yunhui,
>
> On 12/13/26 11:49 PM, yunhui cui wrote:
> ...
> >
> > control_mode can currently be switched at any time, including after the
> > resource is already in use: the default group holds tasks and CPUs, its
> > schemata may already be configured, and non-default groups may exist.
> > Since control values may be reset on a mode switch, switching on a live
> > system can change the effective controls, not just the interface the us=
er
> > sees.
> >
> > Is a switch on an already-configured resource intended to be allowed, a=
nd
> > if so, what should happen to its existing control values?
> User space can switch the control mode at any time after resctrl mount. F=
or
> controls that have 1:1 relationship between legacy and backing control th=
e
> control mode switch is expected to not impact existing resource allocatio=
ns.
> When a single legacy control needs to be backed by multiple controls then
> the architecture may be forced to adjust or reset existing resource alloc=
ations.
>
> For example, if MB is backed by MB_L3_MAX as it could on MPAM then switch=
ing
> control mode back and forth should not result in control value change and=
 thus no
> hardware reconfiguration.
> Alternatively, if MB is backed by multiple controls (as with Intel's regi=
on-aware MBA)
> then there may not be a clear way to translate control values back and fo=
rth and
> the control values may need to be reset.  Please do keep in mind such res=
et is only
> expected when user space switches control mode, modifies the control valu=
es of some of
> a legacy control's backing controls, and then switches control mode back =
to "legacy".
> A user familiar with all available controls is not expected to do so as p=
art of
> regular use.

Control mode switching is not part of regular use. Could we use a mount
option instead of a per-resource writable control_mode file, following the
mba_MBps precedent?

A runtime switch adds the mode-change path and reverse translation/reset
semantics, and as you noted, control values may need to be reset. That seem=
s
like a lot of machinery for an operation users are not expected to perform.
With a mount option we could default to legacy, select native at mount time=
,
fall back to legacy (or fail) when unsupported, and report the effective
mode through show_options; the tradeoff is unmount/remount to change mode.

What do you think?

Thanks,
Yunhui

>
> Reinette
>
>
>
