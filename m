Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419421;
	b=C2DIlBx94Nzh99Hd8kjFnLgbNMHcvMxEAA0BUPM39oMKhFCbwmCP7NOxcVuFoUAxheYq
	 0Tt99ixliY3OWRJQtws0FEC3ycGbwJEIMqfAAnl2YC3mNrOMULXHUU8nanMS0pdisBFn8
	 MyI2hRLaFkc/SOrVubO8bMuVrnhzMVbt/s7TlSgnip8OR0KGGZ81y3Rg5rCuCFwCQh2ve
	 1NTc8f67FVGJNwtantXHYCULCoSETkLWEMIwxAaeg0cV6l3lvYZHWNY970ysXuedJ93qZ
	 3Nnf5WagxmythWkbofIW4buOlHQArCPoaX9M//eWV2/7pS5g0om8DRh0vl6A5K/6vAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
	b=pc54OazTWGUdvouHDTfRcpFy6x2dQCyjDJkcSGfD9UZ47cKRpRu/5+cSm8mi5stKSs+l
	 NU3ZckuwIG3Bw9aCMt2w0k4lfRMGOpaFFVgJGVULMT52RLZg1+FZOYTkwbEhQcsOxyAmX
	 78jdGC3Sn6NbIYP/yzNnZcUVC7gdt2RSBvGE+WxSuP7pR14P6+kwdR4t4M26oo96KI7nO
	 1To0UeEyYsvMvFbVqYBztgVyZeevcoSfQWfLOWyPk1CP9ulWnBJ12fTIncklE2n5xVXrm
	 PimaLlLFF+Q8DOns7HNhr47djlY1/kaig4ZD89q/SwUiiezCqkZFuk4hinsKcFxYPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkIuqRJa;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31742606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31742606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkIuqRJa
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5d8de9619so1105002b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419420; x=1797024220; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
        b=gkIuqRJaQLCnW9T9uvZVRz5s1O4SEPWKOHtOjyuw+NnOkUtxv3TASguZtfl1sxMfDF
         G/wsy9riuKzls5y10V5Typ1k0i0DT8y2Ps/g0sZV+WMt97kedCBVN/d/LjTp/K2d5rG5
         ivYB11SlaDwUSuKaS27kYG/1dVwG5ySnmRrKIlVIjCAiF3wuHbfhVUMx6mKAwjxV6885
         aASVXkbF7QdEOYbMHlL9yz8etsO7EP5tSETcYf+Eq22B1RxjjbpfUxXvFKejVjOMMnJd
         L8smXQoEcsUa3xyebVqw45EZ/5RaA87qVUMXlHqUvPTNZxRn+8QsGnIlibV4GQ8bMDr0
         GbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419420; x=1797024220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
        b=T7zAzE8gwsCSaBEwUqLThmH3F/pM7cV4M+xs2bMzdN8wx9M523T0wP+HIZSLmze9U/
         xg7zddHJGfkMBjC5BBIqf7v9Zfp8Q4Ijs2oyvKGDQ+Aulpt8zI6BBEd99yUJks/RzY9l
         QE7b1EoN/bvNGWx47LBDwwARAXXUKz2H7uR4mKUc1I5kDwPP1p1TNK5P0+78vr7L4o9H
         NXeoeTbGT09nR4z8vyQ6TyqnTH73s1OwTHFUxdBdsA7mSSpggFNkJN4BCT1HLKcQSRmv
         MJP5YT4wgPvQ3Sg1arYdrPcDvMnRQPzDVtCMHiXxU2bdoEOTcy6jQXuu+thNO82GxkSv
         iXNA==
X-Gm-Message-State: APuU4Z9QmT65pRPnQZ+p1fqWnjQ0uYeSUFp03hgGgIN5mgqGcvFuCHex
	PCs9q/UuDkO//871uxYJIrq6Y9uXhWIptdfjdo/H5zDmJAZiHrddmCX1tN9LWYjus+AzSEqAm/M
	j2ipw+Q==
X-Received: from pfuj2.prod.google.com ([2002:a05:6a00:1302:b0:89e:d261:98c6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:9a4:b0:8b1:af8c:73f4
 with SMTP id d2e1a72fcca58-8de2c860163mr2956618b3a.16.1796419420144; Fri, 04
 Dec 2026 13:23:40 -0800 (PST)
Date: Fri, 4 Dec 2026 13:23:39 -0800
In-Reply-To: <axK3uIq17KpkKyQU@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <axK3uIq17KpkKyQU@sirena.org.uk>
Message-ID: <axMvW7Ag-AMwMNYN@seanjc-mac.roam.internal>
Subject: Re: Missing signoff in the kvm-x86 tree
From: Sean Christopherson <seanjc@google.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 04, 2026, Mark Brown wrote:
> Commit
> 
>   f2579e5bc64c8 ("KVM: selftests: Make the x86 SSE register helpers volatile")
> 
> is missing a Signed-off-by from its committer

Fixed, no idea what went wrong in my workflow.
