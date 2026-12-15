Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797298349;
	b=AgRzfGoIr7PIIEAVSLl4uE9OWakJZRUqde46awKUmQPMeT76ZQTPCpY5KevNtjWsQtyS
	 V48KxGX/kE2lLIHsfiH6GOswn+7/XqH3h59RDhITme3hVrwz2eVZ1975Q3kXNPF0pztC6
	 Y3+iMYqVKHeXHulbUU3i5n/OqzH6TtmL3653IZEbfGCGTV2CxZWuF/PkWOrS2TG7o9oKx
	 H9GemMDmIocazHS7ufgHZjq8MJqeZdaeOnBNJdnOtS9ch/fQESjsuJMr8A5faRuyBFIDP
	 Gub9scc51F2Vrr4G5ZQ56LgwFSAsIfaVQxJ9VxGdatpb9uKgfCpeoZiOttEO7q1vxfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
	b=F9UcFveYfs3RsVdovypfOacOTyitOaF+sEJZslEibLZWrteVxdyPe9pkv296dCT6Ijfc
	 50aJ190PG6JnKNQxnOrhwDiPUVJUqVs22IuqfiAqNwdZwtkqVWK9Emro5uHbbQrQ5uxt8
	 nUd0UFAU0FAzP1iUocNcGtjPjw65Ij3av5j5MXINnzyxo2rf+FpPKQnppqnuZCToIFNkO
	 UV+sUlyBcJujC1YJ8awX9UWfMtsvKsPGEb4UcLrcIhl756O7vjf9ZNPhlcPpSqNymjnLe
	 5mzBmUk+57XM9xajB21iDzWxduQ4KcNtXXwP2lcL1tW+xXuA/LjFZtjqBwYSZ1aKiMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR;
	arc=fail smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B08606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B08606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56020306a65so134271cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298348; cv=none;
        d=google.com; s=arc-20260327;
        b=ba/oMXwhdB4G4FWo7QrLXnGGkYhJR2fQPOp+oFtvRiHIVU3r/Wgh/psP9SUQfHpdBC
         EmHxnzpmNhM9LH7XOdz2NKgg1tUm585nlkwmzzeBUyde1wrOhuzGZM53fYZyNkgLDoez
         mOrQ+z/iuLL3OdhZwIy9vn9zjAQWKJ+xIfOxg2OYgC3L37Jt6ZP6B56efPWqG7/g5IjP
         gsWaBGABdjq3ct+JGNQ/9m5snV0m6hI7i8ttNsx0LEhbwRWzwNo2m2cYgOn9LciO1u1z
         g2ajX+4s8+nR4W3XMf3I+0V0olbhE59akWYIjWeVY3miCeWpbTOeLxof2pDMuQvjnLbd
         lWUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        fh=KULxXxhdzejhVbTQVr2WRFe6nSf/otmubmGa0CJ2Y6g=;
        b=W+iDIK7u1iTKWNEX4wS0xosn20CKPO6M+62kqQ5UYjheqTqGUt9VSWkt8e0nI1WirU
         F+Q1ZIfjZJvmiyk3Y2byfV4ET8C5Q5Km7Djm8AkSSwMR5YAq8c+6FiSrLFvjnAXDhC3C
         I7IV5Ovdq1htul4wRhDB3tldHSBwHN81aLaQ40Ebhj+WvfZyVfTRoKZP9VPsCgGWe+2q
         3mNCw/ymmY0mih9C2XiP7uic1CMpfLhMxVen1n+13EBJV3T6+3+t8t/kZqpLw4vfUPax
         PsYfsuZP3tNrhYF3lE5Pi+nW0K8tZxJQ6+J8gBY0CbfhWV/1M4NeJgFiGHuybQJCeFGE
         KHUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298348; x=1797903148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=MfaHXfVRHF6VfYVSOrgWHRqhMuNsT8K33xWN+XaLmGuvDJxfuxPu7Iq27D3KtmoKXi
         yVawx2AZba2m3qc5NYFBKuDYrPwNK6DYP3/gRJpH23D11MdRd8qWbH0qAjMsRCXhiyZT
         GhM5xwZvQvzrJVEtzqOihCGRSPfKhXKSNAf3eYjIAZBLkrv7nvA2nylsJdaWm/qhCXCn
         TW/pH5egQKgN8Lw6e/QPueLfUYWPbVz+VBepka8MiQ8Tzx1r5d2+xvBSc3ldMatvmrjr
         iA8m3fE2J5f2xI25UeQeAp5V/ZkRB9HBsYSGpUHTGT9Nvk1qt7O/sIpyd33u2bDFKzIB
         Xkdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298348; x=1797903148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=Be50wRLZ/mvmitp5/9Tz3MowKdhhm+LDGXWp/u+QmmF4HovgNpP4CC8yVVmlOSTtnC
         0uUIRyNbs6ORRUmpxcmlX74G7oWtJMSld3sSUhNTMjEo9pGEURAWGkGPbz1C7BbTa/mW
         kNlzq68cHsAiiVdx8HQ1vqJVd1K9uO7vEgvECR7ZAx7KUsxfPW8vd1EN3GIiJXzn4GpZ
         Jq5nhHGFNDmB2OjrA1KoVLacWoA3lgrKTVCKeNfJNh0/fpAFPqAHebcA5PK9AeBYzwDx
         FG8eVVkS8ZxVst9S96YQKGaPmsL7exo1rSVsgb3BNb0LZY7ylGgu/ke1mhgqhmFwIKXm
         2AeQ==
X-Forwarded-Encrypted: i=1; AL+hErGpuqJ90beTxXd+2acVKw3nlDdAHVESUeFCrMSRIKK9AGMLKCKZ7jTQI4FXoa/VTQiPlbY6Wx32WVChdaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fapBaobxb3MqZWvZVY+n0CvziCoX7nGq8g2quoYh8GYUpiITG
	o86//huPiT4Q+1alPJyIPgj6M4YLEvI676dTO62sPPIaOT29k3CLfp28WdHAQmpduDL73kyBF7J
	xcd6i3mp913ciZULZbmWcLHmfyNs+6/c2iHItdPfm
X-Gm-Gg: AZFdTZe0HenervvXtXQO+sH1O2zWa3pOyhznPWpriAAm4eub3WtLdAYL6lc+EHhIQQK
	f/Fb0I1ZmMAS/SRVhOJGO0khF2m1kykMHGkrm0vQdlz14VRmuXm0z3dpmhIajNymz/+qTkkbx+2
	xU32t/rr1Htw1pFuEgLV0+3RHQ4RREFocPn4vur8NAG+XKsxLfPZ6/+GRFSAxJOPx9bJqEOpAlW
	vfaGlXYwunJBOeQMLBDCGoYKPgdNpKQwvwuV8YNX38YaGJRB339anRJD/6mR3JCkhaSu9i4tlqf
	TRUkksrxrddmDa0v3X2BcW7H2lmJ640VXGjFxqUPnEVdnjnrBzCNW6B3aB1zUkzcQ5wLctD121H
	Q5+4lBH0Fl0y4Z/6sSjpXQUUKOH5kBuaqxGYF6jHjPerUWqbHVllVH+RQXhIAck8bSlD4zarwFE
	8+RFcgYKXF3kAP2/lM
X-Received: by 2002:a05:622a:4c0b:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5602f38dba3mr5045531cf.14.1797298347137; Mon, 14 Dec 2026
 17:32:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org>
In-Reply-To: <20261215004057.765865-1-sashal@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 17:32:16 -0800
X-Gm-Features: Aa3M54owWwUY_H20yRnPXcBhqUKqum_F4-CONu37fFIs7mlnCjK3v3tf27owHtE
Message-ID: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Abhishek Bapat <abhishekbapat@google.com>, Hao Ge <hao.ge@linux.dev>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:41=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> > + static const struct proc_ioctl_arg allocinfo_ioctl_args[] =3D {
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> > + };
>
> ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
> tracing test in tools/testing/selftests/alloc_tag still fails on
> next-20261214 without it. I sent a patch for this yesterday, it applies
> to today's tree as is:
>
> https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

Thanks for the fixes, folks. From a quick look the code is correct but
I'll do some testing to confirm.

One point of confusion to clarify: Mark's email says that the
conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
when reporting allocation profiling"). I don't think that patch is
involved in this coflict, instead I think it's the "alloc_tag:
Introduce IOCTLs to toggle allocation tracepoints". Please correct me
if I missed something.

>
> --
> Thanks,
> Sasha
