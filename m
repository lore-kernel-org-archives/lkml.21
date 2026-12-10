Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928450;
	b=dDyQQeGpxYj/Lu0N2jK+q3cv1osA7cmnqINdDwrmS0wJZtzk+e8zckhIiL93QmMyYn7y
	 XnmU1Hhnz2kIfbJEGfDTKmJ4fT4a3y504UVcNSkYSmDcFBvCAGjB2AYdgYMJ6/jDkZJHk
	 kez3WJxJeYcHUr3C1pwCepuv8yYToGF1ESbPTkdm0oVc2UXdYdnhJCCVwJq6+AZiwjbQy
	 z3+qR7LK+LheucQS+JHginwSKo5Yn2ikLNxTHTZpe112hzlQkULHiqXbYBnXZd0CnTCmC
	 S4xsuoDJclGI5AGov+33fGYpKOYeWvXlOCFMyh+yM1zCcLy/NTiThYE50J9qclyfmvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
	b=uu+Zm0cTjL/WR1Pwi2UJKtBysfy3rLjVoBIhVFWsikDCgkEYllRxDJvCNBSM5XrXA9aF
	 nONGX+c9/mjHE7kEZE/4bcFvn1iEvjIrUO0W/4tpTa3yqc1/fqwlvW4f6jaiQD3s3aeFP
	 101A+/LBhkWaWTyK+0M5ikyH0beIL4LTxkx5sCqeKf98hucVKUlSJXUsqguqKo8YfyRSX
	 PNqylotYKrRH1kxDwg4NhzLwXuRu7hvU8HCemw5EDA4LLDNWQDel7PHR69HcnXyuhSGj3
	 VXifK3W24MZIR7rv+SvCYgGF0vHkdhh3jBWa1rDredIpZvlJ1IdIhNn/vNoAxQDx25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F309606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F309606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b2e1885cso298816a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928449; x=1797533249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=CV5ITIvDPnZNi1PnExME7CA3cIqZo90xKaw48ar1MfzeMSrEAGIyhFCwf+F3hGzs1L
         hwVzInTHaMLquHnOk8y5EwdNj7nt5ExulnpdLK2HDFDHTSMO7VUUdA7lqpyaatfH6qTF
         jmoctHRKTNkfE+lSYedEOXoDyxRqGYKYkwEORO+QhFmbwWaJ+XsRobZxwDM/QMarRWcd
         h2kSTLF+g1zTZOZliP1LoQXLiLYlGOjA/oD8tm1C8aR7JXhPuFEWeHSccHjH/HOFsizb
         UonD5NYez2yoPC3ePN6uFdul5tOi2s6BJjiYCUls4+Ej8fMN3T2c5ggsHNBSP5jcbtRt
         /6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928449; x=1797533249;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=HsFTdkzb8xBZ/5qDYyu9y3ySyli3kdZUErHwwfNFZ66IjP5arsFTI/ZYu+JfAytMMm
         yfdCuDhIeggtaQPBHvyIKaeE9+9rP0MlXFweRjFKBuxxSOv1FrPslEI1pwHts8SWdon+
         J56KPLsXfjh0H8tS0CzD0IYylReJXTExvS4e3rw7BIgFAxLOrcIgmbesKxBRrBYh984v
         NIyx/tGzft28VEOcOtFdRcQ1w+JQ9wafy2gSj6n0pAW2ySVh6hyrYG4eywkB6cgQ/s0D
         uAHzI1LwE6H86Zo7a4FYLF544XJmX/cVaGs7P7DN6q1nQG776HY3zCJKezkQeNbhEJLh
         8+jA==
X-Forwarded-Encrypted: i=1; AL+hErHG2Ev28H4VgRsGVlM19nob1p2DriP+rYpLKFOadsjxb0/+YG/eKNYbCfq4ooKXZZZe6MFvyJTD2S3GQww=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8GxEBBPYSkWOxJe68mGP3CzJcVtta4/yUEmsYundtT0iNW8y4
	Y1rHvavSNWUB6YCWQg2YspWoJ8jOMLhJN8cSZ0fOltxh5Ij/VjP9OmtBJxDJ7lwpEt9mdEkGhsD
	/3UauSw==
X-Received: from iljf19.prod.google.com ([2002:a05:6e02:c73:b0:54e:93f1:313b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6904:b0:4f5:4eb5:1cd3
 with SMTP id 5614622812f47-57fc635146emr208431b6e.61.1796928449049; Thu, 10
 Dec 2026 10:47:29 -0800 (PST)
Date: Thu, 10 Dec 2026 10:47:27 -0800
In-Reply-To: <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
 <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal> <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
Message-ID: <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > > every single vCPU being destroyed. I thought about it for a bit, and
> > > naturally made the decision that you wouldn't agree with (as usual).
> > >
> > > It is an optimization, but it fixes a "regression" introduced by this
> > > patch, which is why I didn't add it separately. Previously
> > > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] o=
n
> > > all pCPUs.
> >
> > > Now, it's called on every vCPU destruction
> >
> > Why?  I don't understand why the fix isn't:
>=20
> I think there's a window where the VMCB is freed but sev_vmcbs[]
> didn't clear the pointer yet, and if the freed page is re-allocated as
> a VMCB it can miss an ASID flush in the meantime. This can only happen
> if the ASID is the same, so potentially with mirroring or something
> like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
> VM#2 is being mirrored again? I don't understand SEV enough to know
> what is possible. I do it on vCPU freed because that's when the VMCB
> is freed and can be reused.
>=20
> New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
> and new migrations should be handled by the new call in
> sev_migrate_from(). So maybe it's safe to just do it once in
> sev_vm_destroy().

Oh.  I see.  The issue is that mirror VMs don't own the ASID and so the ASI=
D
(owned by the VM  being mirrored) can outlive vCPUs.  The flaw with hooking
.vm_destroy() is that it runs after vCPUs are destroyed.

Hook .vm_pre_destroy() and nuke the ASID there, problem solved.
