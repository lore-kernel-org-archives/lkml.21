Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612177;
	b=3QboBLM4KfNmJIcLemXsQbcK5rP4RS0CV4S9mRMTcQcMFUQ2QW/E+UlnCzx+pEFidRia
	 FyDLeGrC2R/lVHNr1B71+Oms3bY5lU/r/KvBbZ2eD/SBNwGtlViKWoxC9hl4vKo4nbXfU
	 JeGeDgxcPCL7YhCGJ+DVrpwCGewMuND3evo7iq8Hwv26L/vG2d1Mpfl1N6E8VzqdLCmf5
	 cB7zASnv1vpU3szeG1HXWLwBxUs6uwWcrDr/FfqNsMMQNhNVPW0rWFZplCi+deXn/REN/
	 Quk4BSErJf8fFj+eHv8KUKccTDn7yuKY5jeVT2kKMImu6Iu/TQSCTiSBI1+n1k94ayQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=NGLQG7LTGAQyZemjFKpZaeBRgpM54/k//CNokiMQREFdhiwauXvzuZgexDsOEeoyfPaO
	 ZYbtSf/00ikPnAGgHLrIS6uhD4WJk+cy0LCiDmq5xPSTmJTkT/IfTi1caDwmf/7Fm/gT6
	 mBWm5fxCMdCGjyezZm8UqT5/+gVpHpKu4BZPFSaU9PycN5OrScnjJ5yq9pYXjxuUNP+v8
	 QoHIYtxQZO2Vzru4EBRi8uugbw6gdL+maFJa9YtsGqa1kNYVyon9HBpWgdQZN2lprzklK
	 zagNk0WvObKXDSqnCvl246xxoJW/aPKIsfKTRNyJaVwRDTPJtUpZZ23eSMQkoXqcT8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AUn6K+oi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E35606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E35606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AUn6K+oi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=KexKn5Znd48bdchDaOG60wtacwEPXADXfG3+0SY+AqC2pHK5T8hhheb3fNQ4k8mltFAEzd
	7glDadzkZPtwvh/81XwrhkXgFpWzJQbmnJXb2leex+1yzFL+JpN/9MprWfFxlxvR5z8XMY
	QZjf7uCgnMBj4Txk8UVeXF2i1ujTJ3Y=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-20-WyaHU8H6NEWeje7nuXn6-A-1; Fri, 18 Dec 2026 16:42:53 +0000
X-MC-Unique: WyaHU8H6NEWeje7nuXn6-A-1
X-Mimecast-MFC-AGG-ID: WyaHU8H6NEWeje7nuXn6-A_1797612172
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so3142827a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612172; cv=none;
        d=google.com; s=arc-20260327;
        b=rxy3WsDnbnUSJvOnlI7XegGZCMjCXmXJ2ugWdbN5EHmzYCBazGroR3LEUM/zbHwHff
         Vmi6pvSO1PMPXuAhtMjOOUR3x24Zk8bmlpDxdJ2eQDwYs1tiotPOmb1TAbYjw09aUIBw
         xZZhGA02RRzuvJPIsW6GbMBi0kJFAK+ciDfGmMBTdIicRz5ueBja0H3xc3RXguum71fN
         Cw2eAmm/hFCAjAwAHdbWeqzvcVjuVuzkn8irmIe4v7EbZnDAkRAa+RDLsGxO2HL8ls58
         P5J1vSntk/cstCCjSlPh46/uhABV1FxiMis1WWhH8RaY24h7RzOep/0rZABIcfGmpXKR
         wWiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        fh=bgBmZjqYtzu/I1NisXhTyOcjsonrrDcvLxK5zLTW3lM=;
        b=YwKbKkuAl1lPyBoi9SX5DCn6Fa4jf5IxV6CHCwy/OQGGtBqZ4pWAjVlN3UZyfFjDPf
         yeQ59VEz2Psk49hGbs3YEU+ZFQGBYozwnZutwRdXi6T8JdxwNC1ogCetqqmGAN5aXn8X
         SzNWgqqhT97AY4owkYzSkqRw92Ih0d8MR9Khm0u0W7Vdssb8ZHQM9hSn6LAF+J/I572O
         6GOFIb7QJyLFxLpt5NDo7DCpenCSgiI849l732v06wAgIItr1wQwwozibxF7sqxt39Gr
         EfqwcEtBkolkjahdMQGODfAQ+RzXlBEvS4c2V2hOwvGxu5UJ48G14H0aKgNQXhjJseZK
         iUsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612172; x=1798216972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        b=AUn6K+oidiYBvB7V32en2r2TBBbJjltXA5oxmR0/h3dZrb0hrf1mWM3+eVs+j4sFFi
         VAJigXyRJJYDFj/wgRAWKrX09pJCJpztoJyCO7BmfdvW3BvOTGtfqsoqZl+L9qeQTV/L
         J4eBDolR7Sc32DGGvrrdEtklsswkPL4Sho0dmyfN9jQ7gOEQcZPHlvx+6opPfsOxkBg6
         RoBt2m1iWBwiW/LY8Qu4Ay4MTEIvzjhbVWA6/job6eb+MnmZyn42Tt/pTQqv6iy61gPs
         AOunC4iEQHtFxxj1v72m5UXazIk8d98etOtEmF7XuYRL+O98dSZEnnU/lIRP+a1ppIgM
         Rmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612172; x=1798216972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        b=U/Yeb/CoAl7Wf2ZtE3mXQO+pKbiPiBuqa+mktCzfLiWPkmG4jO9VxULQHKWGB4dTGk
         dCIZWEeeQSvvu6pfnpGZN74a9wlThKWk2hQu8nnBWAxr6hjzMUzFnCpgiTgWKtImEnjz
         LxfyYQOSoHv4AY8UzL77I0Mhenw83uz3+/+0YZ6wLRpN6GRvl9BjPh/LuCLlb7Pi7i4o
         HEQDNfeCUHSPAEGpUizGbjmYdXvPkVQY5o9WLazGX3JObcXU8/4dm44xlvJqi3/nWNZd
         FpvWj6eaNT0vMpy4wYroaJ2N+lctBZ7BeCqMsplyNP7c6Oc5bbKeUC/v0h+flnJnDrAq
         veWg==
X-Forwarded-Encrypted: i=1; AL+hErFiQmezbycP7/axD+VdkT10BesMeVL9pp0Zf/sdgjrVFHC8KeLHKPC5Vgzw7S/mknm0rjFTDXjx2puNi2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG39XL1+AnRonVmqQQeNKPdMAwdFESGMTpcHURfcuvPtGBoqW8E
	FNb+/ejPqzkJ3pzqDfPH40PnhQpotG++U1djxOuYp25fBu7WeTpEWVIwyEE5FVWBxTzGZM9hpZ8
	zWr+cK+2JNC6T7Y/EePTWX8Q08AFPfgJ9akentMbZoK6b2g5MW4zAc9n23zWfuUAqVNVdoJryAx
	j9oynEwd23fK0UBpP3ljz0wBQ1Rs5KhwC0BVRjBHqJ
X-Gm-Gg: AZFdTZdwUOcLTXuM01zANTeK0Vd13Pu7mxqy9Aij4IjlqP9Cs3EJJ6yq1Y/D/lkehc+
	KJWPjXHwMniKF+Fu6NHSzkx5h2jbajM7utq+uy5dKIq2VAttA+cx69vezIPV0oc0PKfTfq0L4nK
	C/4sbA7JosuB43UmBNbN60vXinzaobVXfkT6xrSpejIIkcJi4gQz55lAyNy+fuHuEzWXYKUmACu
	xWScdfmLro6ujEGtlgaK4k/FDRYnYubS9652Cg/Qh9KNv2y5rTSRBPLjm9Xvq3JW3aXPiuEgFVa
	U88BMWAjSCMrKssZ61uyhvdz53u/o5s=
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b96f55ada2mr5300216a91.9.1797612171827;
        Fri, 18 Dec 2026 08:42:51 -0800 (PST)
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id
 98e67ed59e1d1-3b96f55ada2mr5300187a91.9.1797612171344; Fri, 18 Dec 2026
 08:42:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayLeVEx03Kp3adBG@kernel.org>
In-Reply-To: <ayLeVEx03Kp3adBG@kernel.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:42:38 +0100
X-Gm-Features: Aa3M54omvLqbct12Iv6ysQzQF_kXT0QgPb5FPpidlvLtCwovhmiW_5s49jk8R3k
Message-ID: <CABgObfa-9nxdcbA+JqnY3e2dmv3_f_DPAc57eeqU9YPhqGRknA@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/arm64 updates for 7.5
To: Oliver Upton <oupton@kernel.org>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:54=E2=80=AFPM Oliver Upton <oupton@kernel.org> wr=
ote:
>
> Hi Paolo,
>
> Here's the bulk of the KVM/arm64 changes for 7.5. Well, if you could call
> it that. The deluge of fixes continues which mixed poorly with bandwidth
> limitations, leading to this release being quite thin.
>
> The biggest update we have here is the sysreg infrastructure is now share=
d
> with S390. Included here is the arm64 patch prefix which is on a topic
> branch appearing in both ours and the KVM/s390 pull [1]. Besides that, we=
've
> picked a bunch of new architectural features for protected VMs and variou=
s
> minor fixes and improvements throughout the shop.
>
> I do not see the fix volume decreasing, so please anticipate several pull
> requests coming your way this release cycle. Also, I notice you haven't
> pulled Marc's final batch of fixes yet [2]. Ideally that goes into 7.4,
> if you want me to pull the fixes and re-tag then please let me know.

Pulled, thanks. There was a conflict, which was easy to solve, with
commit fb92b5981ae3 ("KVM: arm64: Fix THP block mapping when the PMD
level is folded", 2026-11-23).

Paolo
