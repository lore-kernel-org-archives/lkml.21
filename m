Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029567;
	b=ErmR8fhigmVMeVbZm6tJbU80gmCpiP98m6A5Lukfu9mkSKm+ay0pCCJ4FjJzh062fHXK
	 /tMsbaYp8WKj0R5QCbFKVjXrudT9ublW8BlUx1+Aj/n4zLOgf/sYSauD8JmG/dAorTRON
	 SKubgAk0Vw+E32x/njhvnD168sRP3YLMWMNzpl6nZcolfGY+Ft5Iznd48nrPdmln8zBMt
	 Rc7dt1V6uAIfu95Wc+I4Da4IzFqAm5xOtDc6zeataLYw0Oi+KlNOzq2OUnD9VCq8iHSOR
	 5aOoFzNJmr5jlqGzfq03icmEM/8ZfZv0XH05D7kV+XCDW1irZOJfrZD8ZaESjvlK7Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
	b=AhF3ZHvTndKsFe0Zr+s/BTIC3wcmocGlz8T3G54HGic9f7PS4BhbvL7CRhFE1J/CJelD
	 t5su8AQNbfb9DhJrLZwRz7i8ARCbljoN4Lhcq0JeutAL/A/GWO2qPE60iJtckLj29s+5Y
	 F7zSIHUluEQMHGnJtFm+v/E5w1mTM9qszEsrIFr+zZNMlgTWVSb/v951yb1H9g3ENXhYR
	 zPzwSDPEXKYOX2Qv7VNoKgTr2RGIWNDlPz71La5U9dDDi+T9hpVxId3jtI8l3OvNApFNx
	 +fH5A9Ptlto5ApAu/srxamVZqhzodvxc2sKNjKRITgXi9dsDPNHPxP9zTc0+nKW9pCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HP6f3srY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CC0606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CC0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HP6f3srY
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso8165e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029565; cv=none;
        d=google.com; s=arc-20260327;
        b=eJE2XBv45pUnbiEKEktPIN9BQIHVrQqXREK1oxVClrQnc+JgdaJ3iKTh5OM9VBY0cC
         BVtI+e5e+6pjg2auq5D1GeSaMjjEeyhlNhEUEjXYXKDFjyqXlAatIPOzuu0HOwa9KHiC
         rrrdnKAtkkTe+hZ/CkJo7011mRciX+XeDqx5nNMtFxbHzGHnLQqPMPn7UcW5j7MSs82m
         FvTLg5hsFZ57HpPuA7lb9yPMMLXbAIgEKJzJx7c/wDHQb2aj5u15vzjqQ9Jpgwu8hQsB
         bsPeFS6yNZGnGYcpRCBX696EyIRnYDpAmuCk3JyRC+8oO9BOCK7qbVGrfxzq7zV8/CUy
         IvoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        fh=Zc0rKrarQ/rwZDDy/VHKCSnUBQlTPTEWQtCrW0XPmzg=;
        b=hlcLUizsfYPd4m2ocJuv/S1+X5hJG0YVAb8yVIeDeCFTRvmz2xvixuGsMKHNReNjGO
         ri2IRqgZlv4V6pWk/bPGb+Al5zCG2vd3u1K4JvhXQSRpkpP4EfwCPyA93WtztZsFoCQh
         nZfpTOJxHfstZNchaZ8J8WZuZh8id59jehixmcw9mIjkNw70gmq31QOUQvpMV6ydIL//
         TBzEfXaCKDGmg6H1HM3/hepaAafS8eZ4aJz0O0DE+LyS1YJNiVICODdLxZLvbwKSYUuD
         fy42g5Uz43zlNd/LHyOX2m+RctKwGvhNLL8NrBu7U4Qk1ar0RWspbEAfs7Ptv1CoS432
         BtQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029565; x=1796634365; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=HP6f3srY2I4HBemFxtrV9jOIYjI2AWLas+brLvV+/4sAG4H9DI0BTjYUVSezqHKt6/
         1xONQv50N8/VoB+0CYFAumQT442zbq/3ljUaqKOq4AV8lRwSmgY86owOuYyw1JJ6ARhl
         svHN+TxfSyey26kc6X+Gm0Yiiy09Iod7Lbz18J/40IClxh8RnrtTV+SD2n+wNdhWHDZv
         Sp/B8AdAWVXKJhyvPr7fmkBTfNikTgZ2EKT9AGt3f15JwNiNxohFIvlXHQ+0qN1g7/xR
         Bx+1FSNqrtQ1NWgv1nFXCkteZZ3DMArbAyVeJPVL5iXoEIvK7Q2V2Awkjpfh7rT1eAJV
         wdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029565; x=1796634365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=XUgtKvCl3tyGQmWXfuTSgtS4sXxySWcFZb6C01MrmZ7CNRoE6YGsYRMDPUAFVX/SH6
         6z17Be4w/EoEm01Ny9szzE7NLh3XQ2pwj8IJ02XXh5gHuY3PupZkrzKiZVzZJQE5Tq6t
         CvFOvFJFvxXrmaLTrpX4U3cNlW/gW48tWRaKnFzemZSsRCmycdKvAWZHvxHPobKHJGdV
         6Ozi9ggINZC8zSJMPGL54XohyJyLQwZfldsgsfHmq4XJcleYl9znCBNcG3bSXcNG9fWK
         PEL9P0dwADaUTMmU5L/1j9GzDQSaYhbFDDdR88/V4j6zRaPHb/qwm9QA6Fgc6Y8X26I6
         zsvA==
X-Forwarded-Encrypted: i=1; AL+hErEX/o+ANjgAR0uFr0vpraF2wZsvi4b0R10tD0fsbqP2UZMpoeBkU52ukox42ptWT5nUQor7hJdoIOpneHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QMwL+2poAwOghzKuxf8lLOf8bGmXUIdJFnnn/pRerz9BGpPys
	134X2V4HbOnlUvasG8RTRU35MDrU7Kgy2y6vgdTL8SjL0x+t7fmXqZqqM3Oz5BM2z7ABPLr9jVw
	YvGsjoJSoXgYK9QC2h/Ehs4u69kYbiNM/Tc2aNsrz
X-Gm-Gg: AZFdTZcgpokZHpfgQESGQdo3Wn8XrsgtodevwDbJ4vUxmZpjUOkRQHiaNyAXPEcrfMd
	djtig3F9wBMn3Bf9ZG4UqT26DaGeXNPReIDVxmO+shFyubhdxOZe0Fj6V/YYOyoaKHCiA6KkbG9
	w4jVfA6ptoNogtrvoQSeMIEwhTaOV0ZwRJZgh0CFWWB5OjxjcBEzOARLRewLlIhekFRQtfojQ9n
	vkW5sG40qfOvDzv13Y0OBAtkgzlB2AnXxrhd2451vvt476aSW9RVstTE3xz0MXOAwNu7ovzUhJS
	HeXlPpG8w3YMshfF1uhbQEhbxhO/PijMhvWkerHfgth16LGN3V6CcINMNQpGEHLEWsLFSClX9uz
	dj/i8I5t/QWuudt9Nl5V7MZN6b+dr2dxgfXeWIBxMnXsHpUtfuzh/VXUCmgbSDxA2R5BOfN2L4n
	VZO7A7ESGoJ5xOFuQ9EygjM7FOSQ==
X-Received: by 2002:a05:6512:3ca7:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c21a26fab2mr922211e87.12.1796029564703; Mon, 30 Nov 2026
 01:06:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-9-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-9-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 09:05:00 +0000
X-Gm-Features: Aa3M54qUB40ZHe_xbI62ZChc_Uagnw9CCD0nyRdW-bTVp1qSTG-2TNI8cKgQNfU
Message-ID: <CA+EHjTz54b-0pNe6qQ_=BCiRLmPEVpcjN4SNSfy3xPK_M6JsMw@mail.gmail.com>
Subject: Re: [PATCH v4 08/11] KVM: Allow architectures to reject memslot
 changes before invalidation
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:28 +0000, Steven Price <steven.price@arm.com> wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The next patch needs to reject changes to a realm guest_memfd memslot
> before invalidation. KVM currently invalidates the slot and calls
[...]
> Move arm64's existing pVM checks into the new hook as part of early
> validation. pVM invalidation uses no_stage2_unmap_range(), so the realm
> case motivates this hook. Keep resource preparation after invalidation,

With the Realm memslot restrictions in patch 9 being dropped in the
next version, is this hook still needed? pVM invalidation doesn't
touch stage-2, so the pVM checks could stay in
kvm_arch_prepare_memory_region().

Cheers,
/fuad
