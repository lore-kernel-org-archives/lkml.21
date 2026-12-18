Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623913;
	b=YsVwunX24TDn+YbI677wGBJ1UASru51md++DPJ+zXT8iRa5DCRqPmXLJnkL9E/f0Uhit
	 uiLsa1/XESuWhDfnseThq5LHuyX+bDUYnhAO/MFn096KBuyCbEl3s67Hlni5AMSvW3QXU
	 O0OIAvjg0krmzIxL5G1KM9Wg4DaB0a5OcDHm46Pegw79U1wOqLuAx+nA9UZ3ucv+jMekH
	 fTkBmSj0gPthn2OXcGutwSY4JogiNEqjYND6kxL5Fj93cT2G81BHN9w4jxE1QCSp5/lX9
	 o/cRVzLxLgGYttIoDsMzWwZWam2RALF9uwSJW52C3AkoI9uou7nwHTGS+YV+ynwN23Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623913;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
	b=STsjhwZpEXQtMtsZ7Dsb+5f0EMh+ghx9pbvlxItoWIWrHyTaiIGBr3mhH8JBiwH8azcO
	 GPbFyPxfN3fyVCiVO8yOIfLPuwVC4RWzoI7HfmMsnbtQ6TctDwlEjsrYAoPbKLhGXVspN
	 Z2A2KWVPobCBAaLIDVibaS/Hs7WgxKFUWEatJRilTCpnTHPFzwta5MD2fQxA7p1HGu5vF
	 WDAFsUo77LzWn2savXN5l8RwvP5+zaEgaV6NbiWQuwBq1a0vXn1xF74Ar33yGvY4QTcDA
	 2xiUZr5vth6UY5KrMrCBwYy/pRb0YGzUCVNBWWxJ8t9mQHoS5Zrl492CJrWJd0fS+lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M+Uu7X1j;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qzW0q7Lm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE62606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE62606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M+Uu7X1j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qzW0q7Lm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797623912;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
	b=M+Uu7X1juL//eD9xDlU2zrBQ/sty5OqF1y8ffCeW8DBQW51GUmrCYMCB8rL9D/fNK8qQbc
	lpL3PwmYvMWn11SKeaJ/WW6XMX9Q+fnlcpa5WegM/SM6Gxq5lsfFZfIdyuZUCd37J59j/b
	vXIYNhC+5rW/5LzPpslsmT3eAlfGJmk=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-496-UgxW6tkZPQ-fQ4j0uP9U-w-1; Fri, 18 Dec 2026 19:58:29 +0000
X-MC-Unique: UgxW6tkZPQ-fQ4j0uP9U-w-1
X-Mimecast-MFC-AGG-ID: UgxW6tkZPQ-fQ4j0uP9U-w_1797623902
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040056fd0so7049285ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623902; cv=none;
        d=google.com; s=arc-20260327;
        b=fWWmAWL9HINN1+j59bspMmKW6FK9pxnVWsO2U7YV+n8nYLjdEKVPxET03hmy2ACHkn
         Ke0prBPzcnufPnA1Yr5blknD0T4AXkXKNxkWYS0LcsZLT8vwpkxgrQBlx/Se4HomYnwb
         Dy975MATo6DP8K4GTVz8y7kB0zxgWySqTOM24zU85V78D9a8izJDdXkJndwdD2du0p5X
         tWROOVBURXRJkMdqUaQAtVeLrIhr60MJxEUA0dE1HN6vXzIO6e8ISzQxQ3onJ9TY2llf
         DHuX8cnWm6m1lrMu+QBSi4IQSBR3ZcNwHnzhxIJQFDUrNy3ZV0LLxoUGn5LOMWeDu2WU
         hyug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        fh=dIuNl6qHi4MJzVis7Nx79MPSCuxCQAJfDBjkQBeXudA=;
        b=QbMPK1Lh60S2kUaSGFFOo9LgtSeKsz0acl43VRGpvw9uGtDR4tmqYIli90/7sIQewl
         HGHaQwRQ2uZnHorDse4psMIFC5HIiRU/XiW6YgqNKToD+r1zTJWlt60JR46BXjBRTTBl
         KuRJrntgNRXKrap/uR97XOy8so8kHQL5FIYLtKyszHMm3WY26RC6KYoG4in3gCvCYVUC
         KfSW8nPbgDFsc8IvMiuK3z/KQLi/07lVvIWCPZ4hbRxelFKFQG/Kins9vOfEBKJoXv0S
         1/+/C2eimtpuu7fsoydLMPIV3oOnZymGvyHI83SgML9d5APDuvr83XTj3kXT8+20CxPd
         Xl6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797623902; x=1798228702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        b=qzW0q7LmG15G0497cwWm8Pe63pLHzncDsaNoxDuHtpN1KkCA1+F5vnU5rJuOw6UN+B
         8q3xqe9SAx/waKMIDanNfW5KRVFMM621eKj8pmoZ8HceIhWRJRxDovaJHicpvxr8m4Eh
         qh8p1o/JofTB9E6WXQD9PRfx2JQqX2n19QsJx+Kp4CXhtL25+QVQJ8kSHMpvZdJcvc2o
         QPWRw2oaeS3gsm8/SjMAlJ2FeV1VR8mH1sUB15Z7G2QjrDfl/+nYflxCTQgjrvqjC1Bz
         rv0R7wGJw6vNH4ZYod7Ioc0Z4rb36Lt2p0Z18NXZlgcYfVFy4lh83IdGfHX3zzY9i34R
         w66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623902; x=1798228702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        b=vYQNj65gIE/Akx2poJfRtkU1NsqnTq8XHhg6fTB4AxLQ+OPV7hhxL6/cFWwIx8ZdgS
         44Ct18x1BLVh14PKANstk7OlcadnzurLiaDWdoo9BL21iocTDQvzfunGBspXny/9zmMN
         nkS/pwAM3QaF0T9Vl14k672kGQNEy/p13uTnn30YPID3rmjDgCqEJ7GiKhVnoeeUQ5mS
         ERY8BjaATAj7hnQZzxlNov+Dbo3jxQe/O0qBnkwqiqxlkf9XiZyWxjdFeUhTu7SV3xCt
         ehk7yx8cZpHTka+KzNBIxnzDl6DfUQBeC38/BBmXB7WOdtjIMUwqR01QHgAdxVLHZS9H
         DSGg==
X-Forwarded-Encrypted: i=1; AL+hErFZRX2xUVVnL2e4ZYwV6v4d3uT3kXtoFF4AOc0mh8XMVSj9jPH5jrtw5XE1dGfYrpXD5dt5VofJbYwXt1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwPCTNe0IvkcZjZO0bZxliQRELh+uzAX4jxVduscYpWkehaKOy
	zDaXrtz7rBnsI0fAYgFX1eLk+/c2HDBi8jnZkAxKynRyJ+CWL6aQib3A3q+GcwHWhOs2m5MN+1O
	q8MWv3+pE/AWHAlWaGliF0taCpanWJzA/FDcRUIf4jwTMZPND4dKA1nN1l611KPgIgzLUMRk9ru
	gYMqDmLUaSAzteoJMmP4DUYZN94hWRn2AdH7dBMABy
X-Gm-Gg: AZFdTZebn/oR9GpWD93o2BKelgx2lF76I8rIHGFAiaR22NgzGu+qVYj+VaMCFV7KxS6
	z8yrkMFGtjeJvV75Rsw/x40WvT8Dx/oQ84rfNpuO9vJwZZbhK58529lGDBarXGT6AKkN1b0lmjt
	6054TSPUq5lG2zveIFVP8p5NTOVOQx6++BimcQo9yiQpbmsbjzebm/ghHKkWiK0ssSPLfQh6zWf
	64LTuGDtrv4WGTbBLwEYRGfbr6RZfzT4rTfvFGy1GLORYnY0+t2CbDA2G9Hh7JkbjgnKc45ApjI
	THHrbnThQaNee2QH/UU+udxv3Tz6zGU=
X-Received: by 2002:a17:902:e74c:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f5808ac169mr6234685ad.23.1797623902187;
        Fri, 18 Dec 2026 11:58:22 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2e5:457d:6c20 with SMTP id
 d9443c01a7336-2f5808ac169mr6234555ad.23.1797623901710; Fri, 18 Dec 2026
 11:58:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 20:58:10 +0100
X-Gm-Features: Aa3M54psHhTI_Ze4R2Jdgmx2YAE04e8hOajgVLPngBIifg5Q3rbd9u4Sx7WzsFI
Message-ID: <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: Pull requests for 7.5
To: Sean Christopherson <seanjc@google.com>, Maxim Levitsky <mlevitsk@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
> Nothing too notable this cycle, just lots and lots of fixes.  There are a=
 few
> conflicts, but nothing major.  Details in each pull request.

Pulled all now, thanks.

The only thing that I'd like to have on top is the async page fault
fix; Sashiko reported an ominous-sounding issue on AMD, which is
certainly worth seeing if it can be fixed, but VMX has always done the
same thing. It requires an asynchronous page fault vmexit, tracing
enabled, and a page fault while perf gathers the userspace stack; and
considering it's not 100% a regression, I'd rather do it in the new
year.

There is also Maxim's APICv fix which is -rc material. Again, Sashiko
could not keep its mouth shut about something that sounded bad, but it
can only cause a killable spin in vcpu_block() for
KVM_MP_STATE_INIT_RECEIVED; the VM works correctly, it just doesn't go
to sleep, and the same spin can already happen anyway in other ways.
I'll rebase the series, fix a couple minimal bisection issues, and
send it out; l don't know if next week or when - I'll be out until Jan
6.

Paolo
