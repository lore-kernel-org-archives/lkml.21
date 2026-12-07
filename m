Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647060;
	b=WgA6EeIKVKjS53PFFh6Hskn/iGIP6h7RVJBrc3h8eHtX80/3LWzrfpfl4NS8XVn6KOX1
	 xhFNr4ovpqv5Iw8nO10/wmmRdRR/sgI9VQeTKlPTfZKRKISP29EYehTY73/GcN0paJxaL
	 Xzpx1v+QqWkzbNKZNIy2v/FBC26ImoXDkPPlExwOe/bvoi59D3SEqE/BM/ba3dVzwS38z
	 uzkCOAjwhkgx8Oz6jmWJmDeChGrx6SEDFzkIvidlQJphsNvr2oGxvXsLJlnU1lR7kHwZ5
	 3odIja7Hn3xNv1m5ohU+NaiWtRtXBFJLxgccRu0JtPpobcADRiZJEe1srLmUz1epejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
	b=E8Xgb2fNBF32QmYmyzkOQUKmTEzlL+PtaOMhCnU/3YZdrSQPvKrODDaBVYYctUUGVU6I
	 M8jaP5z4u+MTguC75th7g/FfKU2VYjdDfpkRC/Lh4iI3980eGW5x6aBOu/lHVCR4EAyLE
	 70ub+d6CBnrxl1CwHWrDtOSpmqPMzZLxXV4Cn2hKUd2LfrOG4QrJxtbyGJbrLUZ9RppeW
	 lG+ekz3eviOMR2XT/Q2AlMpZ9idTQN4kVneMg+AGM0+2FVh3BElV0XiZsn4AEB+ddq06i
	 nDhQEjqWktD9uaAg7xXkoKvAR/zJchKG4EdR6wim+C1ouobDWVAGLiyJLiTGbzgcmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KyYoo/U1";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5830606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5830606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyYoo/U1
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f052ae3c86so19920735ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647059; x=1797251859; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
        b=KyYoo/U10A+w2N8cANdx+fIWigjCNK7VXQBRxWhpSDm7mK75Mh5Jc0NsgiBG02Xb7F
         8uf64WzLMZvxJA1zWVLh9qfQvx8KaDPh3z8wiA6L8sMoBnLz2zXbcMsmoj2QScQsof4a
         WYo8fY6mvgSqrotHslFLRM2MPca1TQzTAXLwHkR8rkOnRQ2QC4wGYNtkmWqtasFI8p4n
         pt7blDtLEqD9K4dCsJwVeFtmRDOUjeGTtv57S/fqFntrRZsLHDg6BSa20ZaX143ZbLBM
         Z+LWtiF76cQWvBV+A/6kZ2goz+F6u5vyt0UZ/QalYAqTnsXF36Uq71uG00OuZgrim0dz
         wcgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647059; x=1797251859;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
        b=hhDVAIClBqnSxL35qGl+CjPmM4CtuKUjmL0WiA8ovDb0BpN7EBQtcK5xDubdwcE9HH
         LCaHpxlZCVRr8p/hixDJ5e9GnRWs0w2h5lKSmzXwoNJ+DyWHoSTbl3F8RepYWSftoZKN
         VjSsEzCYv3lprVTtsuGDHH5f/C8zIyEKUXoiDzjlLgP5q3kqsT3jZ2WqNfhyeDB2Fwjm
         epIu1UEVrLjOujwOb6Qtvh8LaVFcqAw2I1AnpCQQfkAdFdMveXRktEIsOvYKvmfFWaSe
         mSp44Xgh0LUyrC+3sY43UkjvVwC8VTwwKrnqcdzhUyzmZWKWSWMouRcfJuuq+nL4eqkW
         pLHQ==
X-Forwarded-Encrypted: i=1; AL+hErFOL2tS1PFLh4q7UHF3ExlzfB/dSp/LFSxETwHegq7yE8msOOImE+ybbR6tDC6qTMYRcuLZGrRRu0KoZTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uENQWLB1I81im3oM/Z42l2gg91lEr4XHJkZ4wXW1NHY7XI1cv6J
	z7XG98+fmO8JKFDTuHFj3CMBPASoymFVVtKXGEvob9vLZb/HyemzMOrMmJyNPLBz
X-Gm-Gg: AZFdTZceI7eYgzWOL92SPzHN82qEWJi7mIzf8pKBAcFBqPZGydZBj+AddN4xBacaa9A
	VeMijrVup/IqEP3zhrYJO5w/7T5iiPxBzfp67g+Hm7KsGR1wqSYqEshT1OK7IN9CFTYoK4rgoow
	O4r2xb8gQeHhhQBYi3HRpRHLbCuZbfVFA0mXD6zvCnpRmIUymhpB9mov9oULJp0oQ8h5kvP0nEn
	pAD1rGrZGhAcZ6Xa5ss4sirV7OvTh6GuN44uKit9rdtF6dsGAeMfvv+Y22Qa/hJZRStRDoqL8S6
	7wB0G78JI+PANLS3XRHZuwpTmwoLONhupq07qTCD4+u/vqiguOU1KJxyXznH86cTncnRDW+MI0A
	p8C/dkls7f+gzDYPwE40w99raAKJLVi9E7W9+ReeFIY6lgrRpBoGLqKwVIeHHkJiw+F60+Vbgiq
	hMCwZ/MT31b3iKF6n/611TDc3g/SpCN/WCCrYB0Zmx4nE5Xh411RBO5+Wj9wVcX6IMJmlW99UZ4
	lac/qOi9jLa3bDFEFRodr9Zhorcp4WnQMyIVVhwkQrG1L2pG/hKThsFh8aOPpzAEhOWg/nvw3aq
	NPKzsH75+tvTwTCJc9C3dO1BhX95LcjckwZd002O6k8RObLq
X-Received: by 2002:a17:903:1aae:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f1ba24f41emr122540085ad.56.1796647059103;
        Mon, 07 Dec 2026 04:37:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941759sm50136705ad.51.2026.12.07.04.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:37:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>, sourabhjain@linux.ibm.com, maddy@linux.ibm.com
Cc: oohall@gmail.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/1] powerpc/eeh: Fix NULL pointer dereference during EEH event handling
In-Reply-To: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
Date: Mon, 07 Dec 2026 18:05:28 +0530
Message-ID: <wlpluv3j.ritesh.list@gmail.com>
References: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Narayana Murty N <nnmlinux@linux.ibm.com> writes:

> During EEH event handling, eeh_pe_report_edev() may be invoked
> with a NULL result pointer when the caller does not expect a
> PCI error recovery result.
>
> If the associated PCI device is no longer available, the error
> path unconditionally dereferences the result pointer to set
> PCI_ERS_RESULT_DISCONNECT. This results in a NULL pointer
> dereference, causing the kernel to crash during EEH recovery.
>
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>  arch/powerpc/kernel/eeh_driver.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

LGTM. However I think we should get fixes tag added too.

Fixes: 1010b4c012b0d ("powerpc/eeh: Make EEH driver device hotplug safe")

With that, please feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

