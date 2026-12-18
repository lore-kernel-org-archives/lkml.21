Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638028;
	b=iCdP9O2fwC5MwB/WUdZT33KOpmjGSaMzqTSrj+xiU5jaLCkehmpq5juL0x1V9nYJ1c4W
	 RL/2ml4RdXc+Jb//BkQV0o/eVWQEetfYuS7HG162nSgQQ6Hyo4ICoZJ4IPMvxgxbxcVsy
	 HYAJ4KeKTG/krd4Oj6qTOjjwXTvssCDIh35+kZOin1GR66NlIxijxT87JnPzxglWefyKR
	 lGfwBhtgaRGNTmzyP+WWQ6Fw04R322YfbKgARdt0CshuHkgJMpmIG1OWcjRcQiG53PRA6
	 872oDimXI/eT0FJKdVpai7eAJvanUT6sBie/QmyFbBEOelr2xZ/ufkYGaMyyV4cH0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
	b=vzTeFur0FonzCBfgcS6XnqAtBrFFiHBY5KSlbzYmL78ezTwy0hK1HFoavWzVKM8QMyjM
	 1w4Wz2Fzw03/5fQFiRTTsmIWW7DDF/jDotqm3dfcrE09FdhnOpL/NYZjw+fThlI0clsKq
	 RTAecUoZuypgzhgVvNqsnqMNfuz9E/WnANx7Vd/JZAxMO/XC+Cjb4Ardt7/oeGfFlad+D
	 XYN6i1HIKZ/OJbBxnE/xmJHqPmVkKwirx0zHzh43RBJNxKb4VgX+QoXf3lB33Q9QYPRmZ
	 yJLELABhmaqUAplTYafityXfR4o3vpeAeuqYk1GkXU24Uv6V7TzQ4T74jsbS4zZhvBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhsDNvIc;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF882606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF882606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhsDNvIc
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so3629880a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638027; x=1798242827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
        b=IhsDNvIcJj0YJ3guTCoEboxLQrXCw0rQuOhNET6XimrEfliJN6+RGrJQ75MoSrrcWi
         +IozleQ8xakt/BmtzSlWoA+JrCKBnxvO/rR0/cLfSVkIRzF1eZtZN80GhNaWKxWG7sXR
         /npsg43t5TNgrmuoxggaemMxNRNFCI6f722BGMgbOp4hgvrqR6FGeopOxfABCyACBOs+
         vT08V1T8UsL3dQoiDZxzq3VmCkPb3GcZ0w3XGfS+4DL0sVPwcBD3kWxIZZXg9tv6mSkM
         Y9UFexMw/7Z6lNJP3T6vNw8Kr7CMSUeL5S9p70+HUTZt1GN9Eugw1HCMXMieWT/GKYJm
         4IeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638027; x=1798242827;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
        b=z/PdjDl+hqQVwM9xe5X0jvLtgBkO9hOeA06ztxELJQI6nSn5maSqt2lfBs9PMDZ7ln
         4wEZ+SnLAsKAbPrci/rsQFu/agtpq2B9tqbjOHGnhYsLVWbg9Vv9vQ5/jGXknbKrMcnr
         rwYldaaS+TCancK3wq5yph3mnpg0HZyUiytOIVmOZujy03HdOreN706KF+q7+ZHTX+Xv
         RtD7E7Raei0dgSPNCwqbFamq3bR7yw0v07ltbeuqUoBWrNe91DqmjRJepCI5wswP+Ndf
         wdpW7NbZWRo1E2/DMtRwRM559W9aIzDTfUHNzvHItMtRjzMDozrksLIci0NtYzyMBYrH
         W6yA==
X-Forwarded-Encrypted: i=1; AL+hErF5yyhCYvZl/jxo7wF47sfXIzM2Z4hB9G+15NgtEhQoF6V67+uoOmi46YMdjDgLHEQz4Z/sX+oD0pYGXtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtZKfGk9ECZUCqEjISCy6CZJNNMyKhIJXyabJ4Bn4miZYc1wjE
	tNQg9U/98q1PsAoWFJb/249rGgEbok7fLq/lYVv6E2s5jtfmHy5k676+ow1j+DCAuyvBaMfpDpf
	chOhWHw==
X-Received: from pjhu60.prod.google.com ([2002:a17:90a:51c2:b0:3b8:cf9:88fd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1d46:b0:3b5:35eb:5e86
 with SMTP id 98e67ed59e1d1-3b9b3d4c021mr118951a91.59.1797638026739; Fri, 18
 Dec 2026 15:53:46 -0800 (PST)
Date: Fri, 18 Dec 2026 15:53:45 -0800
In-Reply-To: <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
Message-ID: <ayXHiTV9nchEJ9ZS@seanjc-mac.roam.internal>
Subject: Re: [GIT PULL] KVM: x86: Pull requests for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Maxim Levitsky <mlevitsk@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026, Paolo Bonzini wrote:
> On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > Nothing too notable this cycle, just lots and lots of fixes.  There are=
 a few
> > conflicts, but nothing major.  Details in each pull request.
>=20
> Pulled all now, thanks.

Woot, thanks!
=20
> The only thing that I'd like to have on top is the async page fault
> fix; Sashiko reported an ominous-sounding issue on AMD, which is
> certainly worth seeing if it can be fixed, but VMX has always done the
> same thing. It requires an asynchronous page fault vmexit, tracing
> enabled, and a page fault while perf gathers the userspace stack; and
> considering it's not 100% a regression, I'd rather do it in the new
> year.
>=20
> There is also Maxim's APICv fix which is -rc material. Again, Sashiko
> could not keep its mouth shut about something that sounded bad, but it
> can only cause a killable spin in vcpu_block() for
> KVM_MP_STATE_INIT_RECEIVED; the VM works correctly, it just doesn't go
> to sleep, and the same spin can already happen anyway in other ways.
> I'll rebase the series, fix a couple minimal bisection issues, and
> send it out; l don't know if next week or when - I'll be out until Jan 6.

No rush, I'm more or less going to be out until Jan 4th.  I'm going to chec=
k
email M-W next week, but unless something is almost literally on fire, I'm
not going to do any real work.

Enjoy the break!
