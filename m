Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411810;
	b=0GuSYEQbUSjwnybG1zjN1QdnLdYyUa7nfR4KlgR2F2N4pAvRht0NQWnBriT13lg1ThLv
	 tZW/zSLuYILdmExzK6qqoaS5z44/xyAptrgzuT3OOqWHKwGc9DpEWm4V0PQFefJOCpToA
	 LXajLdueFq7m2UP/r6ffk7hQdH8yMN4Fd6qfFzYQz6uyUXqu5fD0LOSzpnlKmIZgVkcWm
	 9yPieN3sraZmye9Bj9xx3pNyS2Mqvvoi6ngKzY5ufB1zkQvAceO2c0JCm4zUFxn8ogksc
	 Ng+s+S8XeLlao5Au7jLnESrF+tjW4vWodjXi0yKsRuwAFbGMNaF5KQfJnhNsf2TmGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5hj3TQEfna7dtskNUIMUv64RvipFuACoTFjyBONCXSM=;
	b=5An7blwEAltJZ94dCt7WSudJ0gHpuEeykZlUuOp90ONkH/YA9OnBUloIxCnAJKFpdadR
	 kgM4W06ZbfmQvL3UD2ubG2gOmqmnAAPN6TEiyNDO9WDwTX13X/l3Knyq9oPNL/k15JFOv
	 xNy6LsqNI+W/NYXoUYjqdZ7tgsf8tIimEUEbnzN+zIzOFEveI61A1TAj0A0vhyC8fJfHZ
	 wmyU2kh7Qss6No/AZ0b9Ue4hMqnN2XbZfSCNFhP2TOympmOzAbtgF+m9AEtVnLihQj9Mt
	 rbMxq6LGb+KKDXgJ1sVQBQZxuYPXkVphlwIKc41TZWYHIdQEDuFzLgD36dGOFT6UjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y20d1a8K;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F608606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F608606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y20d1a8K
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso12416635ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411809; x=1797016609; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5hj3TQEfna7dtskNUIMUv64RvipFuACoTFjyBONCXSM=;
        b=Y20d1a8KRGXXf26Ds/WEY9i0QCi+Rigd42ex7lC/mNFbgw+CBdz+cWi5FoUfpdGjn9
         4jmrbq6oXjUEUHFcbxutWJle1NtBIA3Eq6sZoP3xuPSxwESZOh1ymBEaiaJPrMHl1w/L
         q77NtcdTb9VWey6FLoLk6I/h9oaWh9kD7Q5TKaoMdmbChYahijO52K/IQ5ilgTr3RaFS
         iVkYo++488gbZczF8gkVrazsS2gPK5DSFjawzARIuOfASdoKZ0GQjQ2RhYz/o1SjDaQC
         XQ8PibfixNBwinve/RP7mp2BgH+E1kFrNPmExU4Z6m1APL8ux8MykCFmAAlQ+HK3XF4n
         N7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411809; x=1797016609;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hj3TQEfna7dtskNUIMUv64RvipFuACoTFjyBONCXSM=;
        b=RLDwdWg65v8xdAYLj3CJlAuDoghnQ6tkKKV6DEjHGT1Trot11mCxLLqDi/8DYRR3kb
         cP7eL+RKVRBzKkvOvhW4LSE1bcA3aLwolf7c287AufPjtIqQ+FxuBZLUVBAddrTcSkTu
         fhmL3S7Y6Z+1bPWPUEwoKk/ETn6eGZyc3qNNoFVHNMQAOo4MHgUwzYJ1WvpQmizCh9cS
         3zC85GkrfpuQ6P53A8/Dq1j5DPpeffRnQ3sXgxHBD+cAt3+qpisp2UtltNxNa6SbsqjC
         3paeRRdBsyaeA/agtBiQbrscbkpAkIsCoG9MpHtqJHi1CvM6GHkaUuaQkbNkdkvz5n4M
         b6iQ==
X-Forwarded-Encrypted: i=1; AL+hErGEA34Wx0j+rs21YyEp0uFYJ2PJnFfnspuDzkF0UZhNM/Uxg5T8K/k9evc7jOjwF+dsLYv2+8Uk2By3Nig=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YG9sVulqgRwLClfVCNqscO3W2bv/FoHFCd2jMc2/TMXP1IYTd
	P/bmHou8S6vhxZ6N8lxeAbo6aUUCs2//960K2bQ930SUCiqM6Kz/IwkVSfDvs6WAIqNI2dFDfRG
	E0r2qVQ==
X-Received: from pleu13.prod.google.com ([2002:a17:903:41cd:b0:2f0:3ff9:fe74])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:3887:b0:2f0:8c3f:b59d
 with SMTP id d9443c01a7336-2f1ba19ef96mr24904155ad.62.1796411809393; Fri, 04
 Dec 2026 11:16:49 -0800 (PST)
Date: Fri, 4 Dec 2026 11:16:48 -0800
In-Reply-To: <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <awfqJfLIZkxprFiY@yzhao56-desk> <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
 <axEeBMXp+0XsGCDr@yzhao56-desk> <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
 <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
Message-ID: <axMRoAmxGHQXQjYI@seanjc-mac.roam.internal>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
From: Sean Christopherson <seanjc@google.com>
To: Rick P Edgecombe <rick.p.edgecombe@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>, Yan Y Zhao <yan.y.zhao@intel.com>, 
	Chao Gao <chao.gao@intel.com>, Yilun Xu <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>, 
	"kas@kernel.org" <kas@kernel.org>, "ackerleytng@google.com" <ackerleytng@google.com>, "hpa@zytor.com" <hpa@zytor.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "mingo@redhat.com" <mingo@redhat.com>, 
	"x86@kernel.org" <x86@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>, 
	Vishal Annapurve <vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 04, 2026, Rick P Edgecombe wrote:
> On Fri, 2026-12-04 at 08:47 -0800, Dave Hansen wrote:
> > On 12/2/26 23:45, Yan Zhao wrote:
> > > Besides, Sean previously pointed out it would be better not to append DPAMT
> > > support at the end. https://lore.kernel.org/all/aXqSg2nUSYJMbcXT@google.com.
> > 
> > I think this is one where Sean and I disagree. He obviously owns the KVM
> > code here.
> 
> I think Yan is a little overselling what Sean said there. 
> 
> He did want us to make sure the code didn't need to be immediately churned when
> huge pages followed DPAMT. This lead to a preparatory MMU refactor series which
> is now merged. But then we split up DPAMT and huge pages again and upstreamed
> them separately. So to suggest he has made some mandate against splitting up
> seems like a misrepresentation.

Ya, I'm not saying "don't split things" up, nor am I saying "bundle everything
together".  What I was saying is "use some common sense and don't spray me with
garbage".

> Besides, that reads like a complaint about reviewability in general. The ideal
> splitting for making something reviewable takes thought. It is not something
> that comes from hard rules.

+1.  E.g. splitting the FRED series into a pile of 2-3 patch series is becoming
a nightmare for me, because now there's stuff flying by all over the place and
I've got to try and reconstitute priorities and ordering.

For me, the issue right now isn't that these series are too large, it's that I'm
massively overloaded with vulnerabilities and can't spend meaningful time on *any*
series, no matter the size.
