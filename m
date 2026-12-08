Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770549;
	b=PNGNcBvKM2zEs0hfAkYMRJdxU+iN3VPsQFBwGgsuN/KICb2F3ymMuyutDi3hesuJ+YDN
	 nzX2fAyo6WSJO4wNw4ZTK4ZYRBcLZFuGYmFOn3vbLBXY5CoaJVHGaRsAanHa3IM+VT1q0
	 DwwSSVwy3s/oHcrC5czo1oep/VyB/eZ0WMdYkdkHOsEMHuxtSX0w5Iw8BS/RGiRIFrkMx
	 oBv0HtTriwTbEF8GK0hBISUavza/D8gAgoe/5ZUtin8ZWFErONz2R1i9Cx7mOAjm79stm
	 VfYwpO18io0dCx3qvPTrblXW4eQ9a6M9QUc8avw3NWbj9iEMpLW4PiCaN+Ci9vJH0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
	b=amQARnP2F4ySNLpvpa1r4SSTcCbmLCSFfapicIJE0+R+CJw8OG0t3Z9+OvaTt1HCkN9r
	 kQhhZlvypAHYQO8Kth5Twp9L2ul+Fq8xy9C+OSeRp90RE9FDdJvhohm5OiezrOiIXgA62
	 9e170OWKnu3u+zjITNjSmvl4T58Y1sgbi2x6ZoYfamThx/T0yPTR8Ld2ipznOaK2Kms84
	 TOZ6SUJ6Eo/ckLC1ESzNS9k5wmsXA2n1Kvqp96FJOyL/50/1uxFL4jYF+CQc3FItO3QWX
	 EKhQu4Iv0audwOyqnB4gE7cz/1k9hxN1rme/l/VVJFc/zTFholQE9q5E+uE7o9ryqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSVcTUp;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DF1606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSVcTUp
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eb946e261so251162b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796770548; x=1797375348; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=PFSVcTUpQGFqT6TTz2N/3KuCP91BuEYjrY4gVqXQWR4sA7mODci5PjALVjtSGHsbHm
         /xFgjSX3ybpRx9qRGhkYleN09k5gNubggEAqggIBtMb7zAi/gJzJCzYcWPOEamtw3zbz
         vtUfIRpzHkcPBHtxc/hE01IUPinPxWnlfV7t5XZvoMzghaAUrhJsuXxlE+Fnu1nA6HY2
         6LVA4UcquPGS6oz0broPBNU11d022diKvwPF6YqZE59dv6oAtd0P4Z/JsteALMQYak3Q
         z8dU50OPOozq2aOIuEfhdDOxf0Wg6k3mUfiCdXNHLsFkzK2GWQsqruEvmC1uXKG24j+0
         1rlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770548; x=1797375348;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=LLv4pw2yPwPggW6Hbj97aNn9ocmuIqcgaPlskLy8R7NV810LnGIOyGUtEP7SOmI+1c
         yNIlOycVfPqWaVpAkHbK/y/A3K1j9Q8wHDj0AY9k8Unh0tPNTxIg66T1TQSevvd5qB40
         y6meV5Iu1uYvsjbnH6oGnmXPOf7HnRWdo/n0J7Dis+Atko9epVJ5PItz8JutevvWHMtJ
         VKxd9z/cu4xe02iVsu5LQ6oNrAu43XgtgHBdeLRy4GKi1o+JHoMMWSLQDmYF7mPpQMmv
         k1/3VXhVyYppaDTHGmWIID3K2wfhI0mw6ZNhrkcBtYVgl2XIz9MQwn34ydPnynLhjVK9
         I11g==
X-Forwarded-Encrypted: i=1; AL+hErEK3sVVTjMFVV38o2Ac0b9Cj+JF1A4UGHDbPoCKp+MKI1HdbHdXHodXUkgwObAyEOkhP1jvaZBaiHja42s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U4s1zWYiOH3lW9noJZi8CCHntcje25zcUkB2HV3FRDlhFb56t
	cJQGWq75wJt5F3xqxjI7CJM1Y8MMdsK1gDOI0oVk73ginjIL63m2Ge43BmUqPbyTtpvb0OxVwFB
	OXb8Vhr/EY6knhj7YVnsOZ6vRmw==
X-Received: from iloo12-n2.prod.google.com ([2002:a05:6e02:610c:20b0:54e:9044:5802])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d2:b0:4f5:6c14:7978 with SMTP id 5614622812f47-57f93d9dce7mr705209b6e.24.1796770548100;
 Tue, 08 Dec 2026 14:55:48 -0800 (PST)
Date: Tue,  8 Dec 2026 22:55:47 +0000
In-Reply-To: <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com> <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208225547.981407-1-coltonlewis@google.com>
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:12:04AM +0000, Wei-Lin Chang wrote:
> A local AI review spotted we can query just the starting point to avoid
> ranges that have a different start. So:
>
> > +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> > +					     mapping->nested.start,
> > +					     mapping->nested.last);
>
> 					     mapping->nested.start here
>
> > +	     node;
> > +	     node = interval_tree_iter_next(node, mapping->nested.start,
> > +					    mapping->nested.last)) {
>
> 					    mapping->nested.start here
>
> I think it is correct.

Yes, mapping->nested.start <= mapping->nested.last even with the MMU
index tag bits, so querying just the start still hits every exact
duplicate while skipping entries that start later. I will update both
iterator calls in v4.
