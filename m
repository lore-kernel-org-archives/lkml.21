Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900810;
	b=NlIj8paJGsTOg3udQtEJKrn+KEVUDCuHv9TQvyyBoGIzDIbdcxd+EjE0Ok40ma6cvWIl
	 UR7d5Vlup8DfWLFdRP78kS0hZldkXLSqAhYUHx8m9RdkUwOCVGXAzrZSwBwoE67BwU/Wh
	 WPr6fd8GfFn5o/LFTFeWmOTEx1DwEIJ+uodUPFwM+iBvOMWa2nEkybbjH+cMj5juN/+GU
	 x4CJrnRObpzayt6wozuPXzx76li6fWFQL9+MSCZxgcQe6nXXbOkKx1F3juac61FEEK6h/
	 Uc1BjcUiX6uLiOEKW10OhrHvE8R3TmRv0X6Agsjl3ce412lLz+7PLu9+YvgqVlAdR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900810;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=;
	b=TD9zwBquNFVIciXFCXUrG27fvTjTO0B9x4iIjMAK54xw5h7nmUW54QF1A/9f9HN1E7f7
	 nZI2ISJngrCmb5GmxhpL6F24T79eFhlHGMzgyFO1gFK1VG6DYL5t3HyMTyfmMajt7o4cK
	 75/2S0eSqm1SQ5n/paJGxls2uZyHVJz5NRVrvT5MwlgSL2DbUcmCs+WvGD6d2KAMu4ec/
	 UHdAw6cEYP4U2uAdi/ZIo1MYIlzI3MmuP1C9D+ENL4mIJqO/s0AdLu3QlM88nz1S6158/
	 /T0ese6793Ei5SaCnMclzyzsIGDXDh3yBVVclFA00G4y2DEkk2yaes+CX4OKlSW4sWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hfbQfAwP;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7050B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7050B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hfbQfAwP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796900807; v=1; x=1797505607;
 b=hfbQfAwPQh7UMM/IGCsWr14CPnpF++uCWIDD21+KLi9jbyDh676+z9I54Ix/D/vCRQE9rCAH
 OEk+xHOkmJJPDf0QQFWxKeuJ5T6UfqUqvZbZatoFBacxUoNCSkPOfOcX3aha1iObdEEgrS2rlnD
 HZ7mgSLZIjBGtMizvxBy13DQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68fb83497ca17ba9;
	Thu, 10 Dec 2026 11:06:47 +0000
X-Mizu-Trace-ID: 68fb83497ca17ba9
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c390766295so3988e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:06:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHxLnPQbCBfbBwDfTQ0vzd0xNwdnK/6l+LabVo7Gjs+YqDMWEog6Ke2NHlmOiQkOSUo0BvZ6dZZjKw5tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdqAI/cQHYbLO0OnKjJSuGfCFKt67rsKO/tNgPgHjyAX3PALrA
	DVFMi9z2wCA7/9lPQm4A7JvjgdLmZq0TpHN6Tr0GEKPPbHJjsavVdBb0cWDuUMr+6jSebC8W5p+
	eU6AZ13seTK8ztTLFzkZf1AIFEEQM4ia8EAG6K3Tc
X-Received: by 2002:a05:6512:4013:b0:5bf:b994:6598 with SMTP id
 2adb3069b0e04-5c472a5997dmr84798e87.6.1796900806388; Thu, 10 Dec 2026
 03:06:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
In-Reply-To: <axpsPsUK67f2h7HA@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 11:06:10 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
X-Gm-Features: Aa3M54orRxZZcwpWAKYggTbVFHtW6yg7-PIKxWMwU1X-3VeoHpMc6L5uuqhMbeE
Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> It feels like we might as well take the write lock directly? The hypervisor
> abort path is serialized anyway.

Will do in v2.

> Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> solution either?

Returning to the guest fixes the race between vCPUs. However, GUP
returns the same -ENOMEM when something other than a vCPU holds the
reference and doesn't drop it, e.g. a page vmspliced into a pipe that
isn't read. KVM_RUN fails there, with or without this patch. If KVM
returned to the guest instead, the vCPU would keep taking the fault.

Cheers,
/fuad
