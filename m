Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852212;
	b=FMZeVecv7d3+oezuD5e1KnEMTIrRTyr7wdyOF/zUDKVtNbj7lV2UMr+dSmdCG8YeiIan
	 Eb/iAezuBzzqe9lfkcvaTSdl7HsjjinN84iA193ZKaDT0SlLwWq0U8kBp6tByZsWVRwp/
	 BhforyqhhGc39D4bBRW8B+x5Ak8LD/hXyEig8GzdUx85cJOmgkmw5xG3wlUuscIcgZeyH
	 RWTUIn1axgdcc6/vTiu9JtDt+cCZgr4S+kCWVyrjChBcafbEoZguf4tVOO94P2zjOORaT
	 TtsJYWHDC1GtHw4U+uutLNxsKuce9O2Odt6fThwjRzJ6OkDE+jjfH0frtTjnppsWBvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852212;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=o8OQkU4ebVvSzlpxwWe1baJo4oktaBJ8RpdVwNstl7LjT0Vumap/WnKq86E5gIhFmkvg
	 iS8Ms14uqqAPB1+fZ5oKCN2g6EjbuRjueacqZ6va6Q6TulO17RyvSZq6l29IZiW66aHOd
	 eH9p9jzeXwMglGZKWxRKoncQKN91SRi0HQGH6oGYD5IZeVSq+WbhgpcNVEc8esfd6XUpy
	 ayl3rYDn1ndz6+oDmUaVn8LyvQMHV7Bi7g6aMX/Zd/e3bwaetxrCI6nfkfNdijKLMqmaJ
	 Ua+5SiyNud8/kDNRj0lpZIl3A12CvDjQOK8L7AXh52czlplaTuLv50vcXGRurmutqlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HysbmJzv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PTOthHx8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55297606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55297606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HysbmJzv;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PTOthHx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797852211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=HysbmJzvrOB4nKw+oxwv7IkbOlPPDJu2CvaWdmFDbs/K8ptgUjiV7p6LbLbMrlj3JyJskl
	1mJGXQRTeXtnh6s/vErwQ42pGB3tMiWs9MDFgJGE6xXz5WRATjb5xzO37NZgoskii5Cm4X
	Rn72ThMGhuAGiIMjJ8KdyBk+0fkm4tE=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-615-hyoyxNXZOLG2iOBWLsCTZw-1; Mon, 21 Dec 2026 11:23:29 +0000
X-MC-Unique: hyoyxNXZOLG2iOBWLsCTZw-1
X-Mimecast-MFC-AGG-ID: hyoyxNXZOLG2iOBWLsCTZw_1797852209
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dabc0cceso1880707e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:23:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852209; cv=none;
        d=google.com; s=arc-20260327;
        b=Gl46CSxXy0RWJkZw6pK7xWhrB/7w6cCPzZKpf0JK3LsM7XyFYY/KcdaewCsQLwXMIx
         dKfaIddYy9mc6ZV3z+JD3tL2NX8aXsrDNUZbTAoap3Jm86YeoFjWeRQ9rMDCt4VsSyz8
         ByFSktVaFu/7qitzU2zyzikJig9lKwgYPBGUZs9GDKZC12+2Htdxmf+f6WVmKpUcRLMA
         +NXHA/xKpkBAn3MCT05PuqC6O6zieU2rACYBav8i30eMzJ19eltLC38tckHkkR8w1e7k
         gJG7/9Me2UhQiEknSipnLwlyI/5tfDUeuu3xwiqSP4YXLuBuioT4fSUIfxHCnbPRJGDd
         T7MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
        fh=A1Du3bmnozG22D7zF6Nz1Fcw9joWzDQ3EKnfGm1xuxw=;
        b=OOmn20/MF6RTAzzxciBMgBMlFYUeODrrheTFikUKWT0qDN/Cz0dckpMZCN1vz+wjIG
         a5sV57WuVZOMz2xqJ8bdNIoQeMSMavGWg8MmgsYzcfvolNYA4RUJZD7g5IrwZ7oelmJm
         tlVSx7+mAESvwzFMK4fVkFOEeOMYo2wABgNQV8xrMjFxCD80rKhrCO/SronUlZXu6Jcm
         tXxEizlTgEVi+gXDJl3+eLWEi21n7/vhxhfjElMBDQF7L1/CFi63Fyxu6OyuXRQDZt20
         EYI8YZtvl+Ukaeoi903HRitVQh32p+VtJ7uCprmnjugJPKXXj8/+rqaiMjQ0MaQCYXIT
         5Bsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797852209; x=1798457009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
        b=PTOthHx873E244keOok4tUPRol2BJyqK09GHLlrckp3sli41QDEwt499aFC84WtddQ
         yVICiZedAfTDGKyAPdzzhYgtNee/qzDnKASRNPB73OdBJpTn4i/74u4xnG5ByuENdSih
         a1xGV+vyQFwjrOIUa1VnKgyTCLq4Qz8Z6DQA7E+2xTt9SAAUHG6AquALXU0PSL4d2FUM
         nOnYpHemDXzwWVXaTcsDY6cCmptVHXpmbaqnXswCISQCONa852q62T9URtpn88lG9Ve5
         hoo77T9gawZACr0/jLW5fQNUrs3oidOPZ/g/LtrtK/aoDc+u/7fmL/LAwp3PNPJglLbH
         gwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852209; x=1798457009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
        b=teQhkyWXMU6Hxetu90ibxdwYdR+kFBMAZl7EFA0Yz7AlxGzmwFiS3fkA8TOxNssVRi
         IdcTO5bBPHEJ7cgKFHMSyFnBWY7AHeTI8JdFMDq13t0pSOU3OKaF9t3WEEvlNGkG16UH
         8yhMovabFrffJ8xhSP82gJOtQGE7Bbgh/rUo3/pLHSMQFk2vQQMnSqTgkFBftcnFuNpl
         VTDn88s0kdb9apjwcDgXKAWvJScDFeBvMPv9+a64zC8RWIRxuuLUrJC2CVnni5xHtDDH
         xEv9+Oyqc9B/ahq58JdOm8q+gH3rBG4iAGlDdwjpukHl1wKZ7j+1YbN95rCW1SaAb+IB
         Ugtw==
X-Forwarded-Encrypted: i=1; AL+hErEX/ytnKmkNBL1B4aSUT0fsZMb0V9Hl/Hkft3fYtQrFwoydbMn8Laml3dVY4z50d/WenIjeouStSMuzokE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp0OVBxCsqq7ZCaElGVwo5zDTmBunO+vEwMassOiA7+6SRiIYr
	Xem2WpAWU7oWdXA/klW0C/grcHg+ci4hGIz+miccahp4jMupw3tbXh4MN8VnjvSxEZE167x6ZRq
	iQwvkxYKLRA00u6zmwuFniim1Y6KFpu6gcsAW+og1T+b/gtqUG8CcRsZb6lq9/tDyFw5TcRUbZs
	q/FrJcMGfMh2+ySx1DLjPHNGS37hGjKSOPEiaJPbxV
X-Gm-Gg: AZFdTZeXVOKvfbq1dkOyQyGcUhCZRhSOyc+8DeY6uQs/4sW+7B9FhDSMaqjy3UP9RV4
	2TY4Ujs8lgZ/ChUb3XLrexE6k7Ms6R/Q5sYATvTgRpkmrKF/51Tx5W/GvXQdlj549dubC/yt6AH
	QkGu/U/31i6sFz4PgDPnpf4o+HOaVCducsgv7CJcxgTgnhv45kqJpV+8ujZ9cJOnyN6ug=
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id 71dfb90a1353d-5f1d896c7admr2124281e0c.17.1797852209046;
        Mon, 21 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id
 71dfb90a1353d-5f1d896c7admr2124258e0c.17.1797852208634; Mon, 21 Dec 2026
 03:23:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com> <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
In-Reply-To: <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 21 Dec 2026 12:23:16 +0100
X-Gm-Features: Aa3M54pGc-VP-iCsphSubGy7M3oDp0TEttSlFe7hcsthRGpwTeulmJpRxNNQepo
Message-ID: <CAE4VaGDCkEzvQP5FqUcRjDt+fbJtgVe6SKZD5OR83ZO4gEN3Kg@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shrikanth,

On Mon, Dec 21, 2026 at 5:58=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> It could skiboot missing the corresponding entry or it is absent HW wise.
>
> will look into it post the series.
A data point for when you get to it: on the IC922 the device tree has
no line or block size for L2 and L3. The cache nodes
(l2-cache@20000000, l3-cache@30000000) carry only cache-unified,
d/i-cache-size (512 KiB and 10 MiB) and d/i-cache-sets (8), while the
CPU node has d-cache-block-size =3D 128 for L1. So the associativity
cannot be derived for L2/L3: the old powerpc code did not create the
file in that case, the generic code shows 0.

Collected with skiboot v6.5.3-35-g1851b2a06-p6584b0f on two identical
IC922s: the device tree and the generic-cacheinfo sysfs on a RHEL 9
kernel (5.14.0-774) with your v4 series backported, the old sysfs on a
stock RHEL 9 kernel (5.14.0-780.el9).

Happy holidays!

Jirka
