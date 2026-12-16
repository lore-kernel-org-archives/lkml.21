Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447947;
	b=O+J01B1FKBwB4LFMdknjyF+WnN1jHv5OPCXq29cgFoDnKtsQPOLdYpw66NPh6Ff8nir/
	 mhNNXa39lrej0En40nCkdPgBX7FsDZH3Ew/5VYaACH4BxbzWA52sdHtzKW6P5bJsgKZ1w
	 IeDvOPRE3Vx5OSIxeWdOK5hJUxt0mekDmZkqkpYVWiasL+P1l5k8cwbuRZtNHze/3MDlg
	 jTGocAhHY8IyYFNrauC0Epm9oiYyVkLcJcd/yqDzNxO33MQQNZsSCTeVaVHUYK/T4ydaK
	 ov13/AcxL3OanqMuIpmJ9U92RzBah6/Z71Q7hCf35eOs3Q1qGwq4zD5d5VY6SQG5igw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
	b=nGjhtwxWOySEIQujnmThxlBnhl+JVCQDaqQj2QydKQWwTEgPZwJIPUGeP05B35nrPD1/
	 74kAy1L4YOPmV6G0/qPYcCmEnTzXCRSnOOls2w6ZbzY4NaeJCE3X3P38UeEKlKPeKIKSN
	 fouQii+XK7tqsUT4hA5TIr1mwtN/JX2uJFqy4+j+exO0rJbCg31yVmMxxhVeE9KtGPMQY
	 dB5Heddk/O4YPUl53BkfVJ3uicBe7lpvT8Aod5VBuZzYj11SsLa5TvMOz6RNl29/lWAFs
	 tcZkjDiKdRtRXAlMmlW5AhblGGvVpXVzOLtMqlud3ho/Rmh26p0byXfcyA44yZL2ZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vGz8hYtC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A01A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A01A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vGz8hYtC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1845169f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447945; x=1798052745; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=vGz8hYtCL2/nxSXXFB0qKdvV1YjjNDYewK0pKuzNqr/QXPdQ2FDwxCl3eyz8eqT9Xa
         Eb0SC+FJC0PTBI09Z/wfvA7OZUJ3PYUZ6M+dKG5P1+5svlljrItIwMT9UJre5zUnk7iP
         IvBLnZFI8H1pilCRC+d+sZckusoR+x0TYwaoc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447945; x=1798052745;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=RN07bYhPFvD4hGyTBc/MP66WYsUwXbleLjfKvNEKRu+GieWJbeCN5VY4CoGN3al0ZX
         pqb4RamM1uL3nzah+aQR3ZUS749gxllpu15aE9a+Quf1e3I3r24SPoVzPJGTZU1Xc/Al
         aRdIxxg7uQc+svcpuQC7ATlEpVaoRXAL7Zxw6RDuA0ZB3Z+63wSEd2nMpNvfixtcE83c
         fsr8O5SwuSgUaKe1p9dfwIfjpEQ6B9S+YItiVAddaP4XoVg0l3NMVlOfT+2ZheOF7uo6
         o8kHNviktnw8q5mw5wdwX1LL+tA/S/qbFdyIkoZIsyAlfMYFGAYAHN6+MiEvhCvwMiVq
         fBuQ==
X-Forwarded-Encrypted: i=1; AL+hErFXKMCDE00HQOK01yqDUauaFUXiJS+7wiAMmIqzbVL2TuMVuuXhAoyc46KYQCXoSaYCp6Kh7KgY89wYVOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqSRZIPv+YWT2RdoLpn6y24SbiFkIApMUqsMPm++jOz7k1bsdq
	lCvrOxP7RbwadM9fplOkK+Pxs5Dvn/uvQagM/bDpo9NAkZbdssosmBoXETNBtoZmbUA=
X-Gm-Gg: AZFdTZfD0Zm1XpSWxslGHiKxnX0ERY2pQ/FxsMHMWoBiPKPetLUrzBnj5l1bAWzSM47
	r7MQlqNO86aGFsyX/pHtOFLxDzah6RkSz6FOJUuQHYugp0yLZSEtf8WL1BudFXkeAn/zQRcX8L8
	I8QhAbr6az4MLb9dOXkwCYr9DG2vd72t8ZxKPzgkakGLxl1NbtnlElo4OKV7zSt8TNdFUAgWPnN
	ZiZrlJFFX0z08ZLmnLlZjdIYib3a52M3J37RbCr5sQbtrHvPjU8aaKEtIxu762kVuPGKaN5ijxV
	Ue4YozIhRGjN0AYgcOTypy8o9Ljl6mnBuTR6j9wqA4Cr0MIfcNGUBJrVs4IdZY8aFNSbUePegIg
	JYAmd+5qrSLfvjKk7dCg14gtBO68blFttjeu5fo4vm+vx/UOx/1f9skVLwDjzzxmdaLOcmVn9jF
	FrhcavM1v6EnFdYULvjQ+V2NcdL5L7YWSBhGnwtN/bSIPk1THZY2WXMyGtWq1asd8SxnzLGWD6i
	PLSAQs3Rfewlu8WHMa/tbDynXFuL6LvAJaw2q+ncumxFuJ3+FDky5VWRrDmV+kZ1hhfSXQa1x+y
	/Ehuv+FHEbOHqDYE65qDrLdNkVhlD/aSnNsamU8CPnv6u8shN+872ogx9GZIXDly7JMJ4PDrCK4
	uwBjoPDWYAdXPMaoPM9lFPDw/A4jcpSHLfy51QWRIF6pqM8epEbiC2gmA9Cimga1tD8RShYvpVy
	UdSbq9k26cJbn5vspQM6SB1dQKJUdY69vSnk1GB1mjiJrZ+4zIGlOzdgJGPVms/iOgO44oIITrR
	HKBALeGun0FsywBcOlY6kAq+AJd6OKaMFZapNpmedriyGCc
X-Received: by 2002:a05:6000:2289:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4ea807b34a5mr7031979f8f.53.1797447945379;
        Wed, 16 Dec 2026 11:05:45 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm8612604f8f.19.2026.12.16.11.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:05:44 -0800 (PST)
Date: Wed, 16 Dec 2026 19:05:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
 stefanha@redhat.com, eperezma@redhat.com, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
In-Reply-To: <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Message-ID: <ayLhBzc-b5uZvNlj@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Jiaming,

Thanks for the review!

Jiaming Fan writes:
>> Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
>> the link to the hiprio dispatch worker.
>So if there is a worker, why not defer all FORGET requests to the worker instead of maintaining two paths?

Fair enough, I did this in this patch to make it easier for stable. I also
wanted it to leave the case that works today alone rather than poking the
bear, but yes, that may be reasonable :-)

The allocation only fails once memory has really run out, so in practice
FORGETs still go out straight from the caller as they do now. The worker
only sees the ones where the old code would have looped in the allocator.

This also is what virtio_fs_send_req() has done on -ENOMEM since
bf1dd4fbe5b9 ("virtiofs: retry request submission from the worker on
-ENOMEM").

That said, sending every FORGET from the worker would keep the allocation
out of eviction altogether, and there would be no fallback that only runs
once memory is gone (which is hard to test). So if you'd still prefer that,
I'll switch to it for v2, just let me know.

Thanks!

Chris
