Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828010;
	b=h0OQe/x66JhdeCifa1gOFkjd9J325B58ouMXUW+6AE2uldEu8vGHOx5pS8tI2MNUZF1E
	 e2wYX7475JjOM4BDBOw91JC4k5oNQy+/NMsAZFdL8fcj9p5tmMgkzmr3hme76ibA5q9Jl
	 iCkqzdpIjrFL3/a3clyoBqeViqVl5QAeku2J2fBFXA+lh75yeZP8J9l0yIppWL90m8ABZ
	 s2u/0/Laxs/1XwtiBndue83SwRwsx5OcgAICDeQ7wK2LkY63Jz7UOpoJdoE/hQL22+tkh
	 YIPsMN2zzMQ2BNeOjhnNTFi1Qt/8BNOt9c6MFoeyVvn+tMvLwCOMimIfi0O8h1v6MlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828010;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
	b=14oAceYSRuPEwN8jv2K/JjlfNzcLaY8D36ForASOhpfZ5nXiXy+NBAq4W31LjZ71yiqD
	 f4w1NYRF4DVLmbvJ9d47ZYh+iPxFV0jHVjdMoasMktnDfT4oCfIZ/aSEamxwCV2ZzC+Af
	 jTe+aIgmITdojFGmuHCoOw6P2IcyUvnyKnOs9YzRaliiGmbNiX5njPsiA9Hkw/BdwZcWH
	 qn6a/ahVXZi857EhCxyQmMtZTwNRsQx4EOp4nyqgkT3w/0qQMjvEGIA5/uepjgtSzvmLi
	 q/Xf5oOJN7R0i1/oQFhLSBfY2uXCG1lE4G06kCJcnuM+dwlp/NZU6zSeG8OaTIm8peA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv;
	arc=none smtp.remote-ip=91.218.175.94
Received: from mta0.migadu.com (unknown [91.218.175.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0603A606B529
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0603A606B529
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828007; v=1; x=1797432807;
 b=HTTDcqDvXukQIZWxU4VXq9k6kcfTv8cjpjaAgiNcpoEyaIvPWgDBTpoz6/+jYJd60QxbDkBp
 pWqolgXq5/JeDBELrwTzLKK7p6m5nIyLjhNICzRNuVTtVwtC56Qcu93cdXEsFopLDBpfD/w1vgl
 8hfQexhufhcfudqzWeWdGeIM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1759a53bf4288563;
	Wed, 09 Dec 2026 14:53:27 +0000
X-Mizu-Trace-ID: 1759a53bf4288563
X-Migadu-Flow: FLOW_OUT
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so10749a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEYoiM3EnDroSI43PHFPR9NEb1LXXeFvBZN5pF+XQwjCgLBKolOqEtYaxIBysBXA9QUVCyZtT5j1AaK3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk5arucaSHOHkDfJ/OPYaoUZaf/0NXD2x5Rn3vMFmxW/sEiWZ+
	9iD0xijQ8lrBUU/gIF3JKBIyglFqgURm8ypGJGP66RhV//mCrbMQOWSjM2BE87K427ugcB4dWJJ
	6GRV5YWjRn2kLOKvb4UtDFXKmJqZA7c8yCexJrO5Z
X-Received: by 2002:a05:6402:23c3:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6beed037b27mr45821a12.2.1796828005496; Wed, 09 Dec 2026
 06:53:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev> <axlmAlb8ILqZKDph@gremlin>
In-Reply-To: <axlmAlb8ILqZKDph@gremlin>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 9 Dec 2026 14:52:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Gm-Features: Aa3M54qgXjQcVNAtotTtPZ4YAQCe7LBzmv6_zN4oN1EoiE3llxn1LVy0z4IPU7g
Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid VTCR_EL2
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Jing Zhang <jingzhangos@google.com>, Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lorenzo,

On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
[...]
> I think Mark said he wanted you to split this up, but since this is easily
> repro, could you possibly prioritise this one and send it out separately as
> a single fixup at least to address this since it's quite easily repro?
>
> Feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> To it.

Thanks a lot for testing this and for the review. I'll send this patch
on its own soon, and the rest of the series in the next cycle.

Cheers,
/fuad
