Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506592;
	b=2/A4YXrX/p3k8JwygLRRbSMiD8LG/aGmgZ2b3Oz+RortkVVpG37wJmb+BdeCynAFDxcY
	 FOLHfnWykhnHG6x7AmJgUpgN9phIZtdNsjMix8NuLk/Gpc6pxZa8UIT2spfUK6WOwp+v0
	 djpyy+bOEBEPbQwBhUqg4Y3wu5D+AS+GsZRpHS9n5gEx4+I//0sx8/vFFak5f6rk9jeld
	 vSVVpknvVt5jFGGI/PTEMCzIQNWfvBy6rdtlg2B3/s8gVMsJQM9LcpuW6fzRYfk23uYFG
	 u3Ye9vAXPXh5GaOBqSN1wUwdbRTJ/F6QLml4IF1OHGWq4EvMqGbYD9yyq8uOtu5sCyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
	b=2tvAeXuH6dDYQ2aHwA2wQwfS/jbjDC/2rvHrwof6841g72rH8BifzlmSvBwRwUkRPZNy
	 u4GvcWCUy9OzktcjVoDNB8f0YNB80aqNTh1am4oKkc2ep5udf7EJ5OWZ448MEBINXck2x
	 boUTPw2npx3baa9ByEFxKG+VzzQErjm2sfG+OgaYFHM55oqpn9FpXK7d7t5oRJsy9z1kV
	 Lkbvl4p2iFrL8gZ9BHVUo03CWvgJ+orJIgxTpB8HZMZiOyD7WpBu/W82fJ77LfOlAC86u
	 ywLKkBvzOQ0ewss/smlOtJhz3vb9bH08i4B4iKxShyzUpWtpi94sPwM2NbemEugavzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiWXjd+N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839F3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiWXjd+N
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so636587a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:23:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506591; cv=none;
        d=google.com; s=arc-20260327;
        b=JOY2k2/N06Il5XNpQZG42EQNLyg2G2395052jafwmba++kI/5BzPC0ZXy4IZ7W4P+B
         kGbgON/2DPFV32tXYylmBm/HuZIjM3ebQQwS5Z3OozVH66xVWji+JUdEPq/gigp9w3dK
         rjGf4IIo+I/OuTchV719s9TqYK4a6GvQq0+EtWjeW6BJkJbDWbXHNI20EjwKVBwbHVP6
         IeIVpBpqR9xwxpfbZi1S08QvzldcMinTosx70zK12d5GVxaL09ahGnSOvbyHcX5TO1YM
         JkcB4PKexQokVCXS8GQ5vl0iIqevkxRefSkS0fVfuCu9PE0H/jI5EU3uNEw/a96nCNYa
         MZTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        fh=jXd2zUJmb5bCvXhiJZKAvpDoK4UrDHEB6eo/VILjibY=;
        b=luQR3eyU+zzQHhukLTwHcavBLAXEHPk7mdb7OdsacwIg3CSEYxeVkqCNWFlDOU3IOo
         IGG3dG9WyFc+Q2AX43VzEdY+zGR8wC7MOwIKyKiVR1mm8/kyhW6CuXkzRQsllBEEHg7b
         L4O9LsCqK6IYL3DcWHGkG8tVGJE6OrW5owkBMQHkog9JmPL1bYA0qIyfz4nMMdSmVRIo
         RsLwBYkurXzrv922/2jz74j0x4ddFAHLAf4NNbkJDoaDuTHgDxSg1ZVlI+OveLlf0KQ8
         /KimdwrhLVG2TpL4KX3Uex3D4GXNkQZ46acbX9rWNZalaCXoomgfIhL3AePfPKnPvsvA
         Eoiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506591; x=1798111391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=eiWXjd+NeRLcmxAmcinX30q2AFSDRdImB4eg91W8keh5Ltc/HVDCgR/G8nlXWieHXR
         z4wXTaXHRruBEUPCqtPBf5F+aM2HRI+JIVYZMnCyRvQokbjMNEW4Z9nIbZo6JIXwJqRA
         RhRqWRPssgxLhzRlkQwOjaQGNbesnX4+QREqr4qHEzmM8ttrCjQGr1gewD5y2Oij36Jl
         3WiecLSpFNpM3f3WhvK3qYfQJd0ilhz+HNXwlI+r9knjFbxMXOtGFDW20wCT9Jyh+Hmw
         z9o0AeP4UmT6x2qbyMj8Y1kMGivNrfAbMmPmFgoeTyWNsEKvj8hapZuYuUyOPbT4esv3
         oUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506591; x=1798111391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=B57SfqtsVQ9zq5ZW6IhM3V/hEQmGDvlPD84fdxnbHakWyiCb/1RHGbuUoUQNt5m6gZ
         RGnItnX+2cGtIGvEla0sUV6BeNVFgQzE8VSfR05b4q3bqk4J9xF2x+uYblJZ/iuDiiry
         F+57ohfFSWBOL0xdXbDmKNAJk/C/ASpCvDvTrTyFA7RsYuqu85eDw/xDRcQyg+5p7JOV
         wasKn9QxSl7OwuzYu8JuXlrUZuz8fi2JkxbWW3mV0yaRavrGr6kEhzSVShMKIfDLWXTm
         aCbzAmEyDbHJHgdX03lb9F7iXEuoVCKQFc5+6H5iWlKAg/Hdg8B/XJ3UHUxjjJSCjLng
         eLjA==
X-Forwarded-Encrypted: i=1; AL+hErGVp/PbYVeLDdlhLMwqdRW9i/psbebJx1rrjqqCOLCqejOSSSKflPW+OhJLrC+maM80fOjmaqqcMkIk2vI=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTI2+u4iNFg8cIRXerI4sivN9sUwpqSA5Uql3ogGQPl/XXSpg
	R+WcsWpcyCkIiq9L6KdloC9qJv4VYF26UIDJj8DiRUJHUmOcu955Wlz2yZyCLjynFBuAKRPxtEN
	v0IftaOzdglvMlE9jcr2o4VFYJa8BX3Q=
X-Gm-Gg: AZFdTZcpySia3nkA8c3R/J0fEciB/dBJzTwkN+a/xFtB1W8Fw/ZjakBdi6iTphFnHy7
	/g0VuuYdTFOFulnRFJ8AFtIyfNlP+w2Jeen3iUAssxkcd/USeE/Gn5KJzudHYyx5CyUS9E+w0BW
	gnpdiGO3Rj5Gi03iRI+PL+sFyjITQOZKKTp31cIfio+xrjdDdi4Sa7IvrQuxdS5AUZMJoBb4dLw
	c3QN2S7cd8vzJdtEABz+M315Zyjm5Yyy1K0KcOPkfLC0DWZT/x6WTQmBrxTkca3RujFT1HpbcMW
	Xn6UdlnszkOUJyMZMHVVlrO1zendUWcOgNmkKH5Tver89xg1QHJkT6AT87L5txABcMIUhLnOWl1
	/WKul40G4O8gi54pNsa83ZBSkX5+ewEXiziOyTRu3EK6xtan3jiLxdakgsXU=
X-Received: by 2002:a05:6402:2347:b0:6bd:2ed4:d103 with SMTP id
 4fb4d7f45d1cf-6cb3595d52emr981208a12.33.1797506590664; Thu, 17 Dec 2026
 03:23:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
In-Reply-To: <20261217050948.160703-1-sj@kernel.org>
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 19:22:59 +0800
X-Gm-Features: Aa3M54ob8qk061WhlzMdiFRdAxLEcRKwKkXS_dDrbgpip83FlyXV5PjH3W-yyGc
Message-ID: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: SJ Park <sj@kernel.org>
Cc: david@kernel.org, peterz@infradead.org, mgorman@suse.de, 
	ying.huang@linux.alibaba.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  Hi SJ,

  Yes, that's my understanding as well.

  The issue may affect other migration paths that bypass.
should_numa_migrate_memory(), including move_pages().
  The key point is that folio_migrate_flags() only resets the cpupid
on cross-tier migrations when memory tiering  is enabled. A stale
access timestamp could therefore be carried over to a top-    tier
folio after memory tiering has been disabled.

  Thanks for the suggestion. I'll try to reproduce this using
move_pages() on an unmodified upstream kernel and report back with the
results.

  Best regards,
  Samera Liu

On Thu, Dec 17, 2026 at 1:10=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Thu, 17 Dec 2026 11:15:52 +0800 samera liu <liusamera@gmail.com> wrote=
:
>
> > Hi,
> >
> > We hit a general protection fault in task_numa_group() on an x86-64 KVM
> > host running a vendor kernel based on Linux 6.6. We had changed
> > kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
> > targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
> > kernel includes a downstream implementation of DAMOS migration.
> [...]
> >   - DAMOS can call migrate_pages() independently of
> >     should_numa_migrate_memory(). A slow-tier folio could therefore mov=
e
> >     before normal NUMA balancing replaces its timestamp.
>
> I'm not sure how the downstream implementation of DAMOS migration is made=
.
> But, it sounds like according to the theory, the issue can happen with no=
t only
> DAMOS but also any should_numa_migrate_memory()-independent migrate_pages=
()
> callers.  For example, move_pages() syscall.  Am I correctly understandin=
g the
> theory?
>
> [...]
> > We have no per-folio trace linking the faulting page to DAMOS and have
> > not confirmed mem_node at the fault. The migration sequence above is a
> > hypothesis. We have not reproduced the crash on an unmodified upstream
> > kernel or tested an upstream fix.
>
> If my above guess is not incorrect, I think trying to reproduce the issue=
 with
> otheer migrate_pages() callers such as move_pages() syscall could help pr=
oving
> the theory.
>
>
> Thanks,
> SJ
>
> [...]
