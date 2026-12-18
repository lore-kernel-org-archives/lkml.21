Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560736;
	b=GYASWI6DlAzQH4eVWQaHz2h4hRBcwC4CdKMHvCoZ+tHJwKy21rM29wJH565EpY0wYurT
	 dzbBTpw+Awd9HnLwmRi1jvcU1jO069AR0z2lAJ/ainj3wm04mTKG116QvRumCg9wAVpdW
	 Bew2exjlKPUvlIo4QxtKt4NrHRXdWHOM3w8Ga2lfX6II06fDbuyjTc+ZTT3cME9CRxp1t
	 S5Wu3KuDb2Xufu177q9DNxbmiafHFOF80SogSBNmaaE4W9SByc00I/ozio8VJoCZN8oYZ
	 QDy8wLBrOPVZ5KD7UWxMtcy83JxramBTjje8vzIn07wepHhUw/UBmdpMR/+EL/NsJnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
	b=VEB1yZPANzyvWr9SlIJ8uK/gve3ay4zViVVxwX8KwHdVq+uNT0DUCLxAlkghayUaqQky
	 B7vk1ZpO/Q0zkyep1iV14d0mxqjMtat4F/RyAHjvcZta0XGa0GJtXSn6whXcRexKmGgHS
	 w7eIY8MrevI36+olBGxwb6vpMnJb64pMlUDFCXz0fRrddqUYLqAvNHEd9wEP8O8pxHuCc
	 n8MUAKKgIm15UguCmkuPbTbhxPNLL4AXyH3UxnK1L11CQgvEBdw9i29QoVm6MiQ7q9dWe
	 7v1NxwR7jDFtFxz4bbUOcuTl4dzUaQwsmMZFCld7uQJgiNoxA4653/QAbwwpN+zLDSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lQoKS/ng";
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C95606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQoKS/ng
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso265650a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560735; x=1798165535; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=lQoKS/ngan1Tb0dBwl51s7vbvrSWPHCmqktZ3oj5uy/vXd5soK89B8Y8aXvWI4tSug
         l8gGFRi0Y55wQubZ2DzlIzKimRWM3ufCmKLFgdw4sTfNGtgke66oE/NLM8SGyxstW8RW
         2MtXgWZ1G0xgZdymJXEFYcPJNN7U/5daRzmvlQfYn6LsMhqiQBjXuh45cdSYt551i6d4
         7cNNErWeRRhWlch+oBeSmUS4jyQ2tCaRjLqSWswij/rtSX+dPottOfphD+e4Kzvm1bPD
         HoBIWEi+DFtTk5aX7u7lj/+G76Dw1R8PVIHW1yWlJhEIjE/UH2qf4eEBh3mRqfSV4NKP
         8DVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560735; x=1798165535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=patQyG3JJ6jmoYHk5IyFQsJaVK7IZbDFSi+0JXNUaXg=;
        b=KTx88N3XuZUm8P4oMfcj/1fbHrZU0Z6tZjprJjxs04EXYWC2se3vP5LM2nTMdfD6a7
         nv2sd8iBWMsHk91yNrPYDDcxSIz1blYG/z3BVyRPKq+F7LIPoGlMCE10EMWBNLs78fLe
         iNDAQ0a4EX8ryZt+QufFxUprH19QfHI/w3ixQHkzqA3AhGdkydlwmgEnyLRrzYb5IEBR
         w3WK1h3ZETAbr9uFafM0yE0sP8qFbFEmVtERe+/oQ/CwBpddBN2IsSY35vc+z3Rkh9C7
         cu7QSZKmzjpH56MxZelcoMHtwDSGY3C2qbvXcEHiBiCnublQEjpaT/8T13vu3gVdlTZJ
         W6zQ==
X-Forwarded-Encrypted: i=1; AL+hErEplKOjLtMzEVdgCSCCnf7vzObi+CodiC75Uo1Q6BaTp9aWhMjvWkCphAoaR+snVaPB06Q8vK9gRxrJZg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaNkSjumE9freRgGTfA1aOOlyipqTf8rNz/dNV5KQkV6ITtO3D
	zBE9i0h1y1FDckNQMx3Mxp73GAbEwDx1GMvTo89SEco2AFAYEw+bK8M1
X-Gm-Gg: AZFdTZeOgT2J0OK93DztMU0v/Mbo94YfGM+zZXT4esrkk0aTx2TYXCLlkIDT6T3kENU
	Cp6sbnHwHKoZ1qYwzR/aKn+5hHFfNWFZGttedutys+G01/b4c0wnDgGsaOjgkLK9mQwbCXWKh9F
	wzXeqD9HygKrw7AmeTQqYgJno+Ql8ho21e3N/o8O2sUgh5dKN47GF5Ylk9lJVeMFkFqW81s8eSi
	UvsD99Rny5aN5BivVZS4Uhtn6MMg8lN3boiitncnF6dhv/kcWWnKECHFjOTRWouJmapEsKAPe2t
	NL68rbGRoWsf1XHDMi11g2afEnwJDSsEKK0ivEP4fxF+3UhgntXSGVSxwo9rRUo2p8VUr7UuCkz
	UAzCpztXm/++vO1L/gUX9q9dOKw1/GS0WVutS22Z0eZnQMMSZGaSTSDMxW4Iwu+f+zqoJpLxj/Q
	QtESfxz/eKmW1lmT4Ta7+Fj+P7a0hTNGX9eL8dVhGv3EbSqLxZReqw6E4mXXZBXrPs9PjXJZl09
	9zdlGb9qFXG9+Zwk1QfIDdDF98c0V4Pec00H7epOVLTJk1pjosJqfdg5F5l7uc9rPZkO2rMmXHb
	W93tHFbPJ82Je2+PQKrZ7o+mXrpOGcF5cTBKN8s/5CarNf2VnQ==
X-Received: by 2002:a05:6a00:1d8d:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8f211fcb847mr2719073b3a.44.1797560735215;
        Thu, 17 Dec 2026 18:25:35 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm9913876b3a.50.2026.12.17.18.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:25:34 -0800 (PST)
Date: Fri, 18 Dec 2026 10:25:19 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySY0jrZGreL6wat@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <ayPyoqXi8Z_zhnge@gremlin>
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
In-Reply-To: <ayPyoqXi8Z_zhnge@gremlin>

On Thu, Dec 17, 2026 at 02:33:43PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> > Why is this so complicated? For try_to_unmap() we already have we already have
> > TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> > restore a missed mlock while at it).
> >
> > Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> > migration entry when walking the VMAs+page tables?
> 
> Agreed, but I think the more pertinent question is - why should we bother
> looking at this if the author ignores feedback? :)

I have no problem with you disagreeing with my design or even
rejecting my patches. But I don't think the sarcasm are necessary.

Can we please stick to the technical discussion?

Happy holidays :)

Thanks,
Wandun

> 
> --
> Cheers, Lorenzo
