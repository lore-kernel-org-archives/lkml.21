Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390526;
	b=Q0Grj0xl0DtPMpoLKbzfxZriwS/t9cgWsmQd9sE6vppjXbo1jkdksnZ6zyRoQCXGYWIZ
	 A51IgSSkciu9PdhTyfbXQGhxtF7l7aU4nOysXTCgNhfvmzQLjzLl2fIPuEQDhsmFPLpyX
	 TWdKlYN040Wtk5xk0h49rZiaBwelZd//DOnY0zOPYv5bacu1tS5NOSXXnOvoF5ejczuTt
	 TL3EFs/fnKYxLxjFG7xyy2VZfV098bBKiL4EDEJpHuqH6RJuJQ17+kQ81O8UXr3OWxmEU
	 xjWrsyoEjvClBVHnxjUkq3U6PRu7ZSo4kDWoOUb5GY6jyBgtQcfuDAknWnPq+cDOKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
	b=2285UG2x/pwKWSX0Pi5iPgZWrJR08VV434GdHRtg+XMf9GDeI4IUmbQPUehB80b0xbkx
	 eCvfCwErfbtp6iAyL0H+x3cWyTLh95LysXZB1B1vY1v/oWZL/pIgoM5jbvv/l9RodkvVr
	 gshoymrWXc/wYZvNAe+esp5wZRLy1rREaGCnYo0fJH9FZRhAztXMDeK+o6TQSAONx6pp2
	 ceSZkKDHgRHwfeBUfkZ3BZd1fJl06mxwsY9Y/V0uzV0rT1m6gNqoqqx65MkCKcfe7JTcQ
	 JzXagH0s/nC73hhkTlgyiVdmCLv1CfkmgY8cOR1uEC0D8RgC95+ZHL24NxsiVCd70ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="qQC/J9IY";
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFF7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qQC/J9IY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390523; v=1; x=1796995323;
 b=qQC/J9IYLiRaKH4uPnEWeeDECir8pV1axzuucaER5nQLErfz321vw2zA6Z9ywCxDSjBRM1Y7
 tJ3nIbCpQQ460aJRsFOG3aRKhvJqogy3g7pi04qRX0UtNWylIjw9L3xAwHVZSoUrvIRiNRC8Ier
 NGWVjcBvWl94BtBAva5Oc/R8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ad766ea22320c42;
	Fri, 04 Dec 2026 13:22:03 +0000
X-Mizu-Trace-ID: 7ad766ea22320c42
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so6193e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:22:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEEdC7sLz7Wi+IanG41blTvxWkt9WarSq42wboT7teZt5scFNP5ay53Hd9TmPxiDbgcJRFznkGgn2bWxzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OTqXw0HGAF65OF3sLoYg5OjYXGjjvdf6ln1cv6t8+cDjDVb8C
	mrcItPyxM6pveEKMKiGj/TQvRt1bPf8+qOwnF7WwYjguaMyaTOYHx1uM7Zmao4MZXE/gCNjXs+c
	NwKRLZ+Ecn5bVd1WtKX3pqg/JTZqbwHy81nz/2mg9
X-Received: by 2002:a05:6512:39d4:b0:5c3:6c15:d7b3 with SMTP id
 2adb3069b0e04-5c38536ac5dmr46010e87.7.1796390522128; Fri, 04 Dec 2026
 05:22:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204115725.45272-1-steven.price@arm.com> <20261204115725.45272-10-steven.price@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:21:25 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
X-Gm-Features: Aa3M54oH8VtvBwKQZcvEzvgndMYxUCYPMNjP6GMoYf7GuRTt2RujEIOe_OfRxpA
Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 11:58, Steven Price <steven.price@arm.com> wrote:
>
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
>
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
