Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150397;
	b=rlXq4heXtKsTUDwO7adKgCLmlmoMeER/DICG6eUI8/lj7uJmOglSfG6/SbiPMukJWFgA
	 JYPmdNvpu8CBYlsHnyg6Cej3W35S6NU8OZWt3KXXXToxeIkh0bS1xNg3OHLRDHZYq88ol
	 3D+03dp8aGgnQUV7KaX30Qkpcn24Gzt8YjJvDepvws4e4TukI5J/S/YNgkT2rHdCdJHe6
	 hX/K4MseP3gfk19OqM02dFMzW37/lwAVJT6aQCMQE+NMQbUhXgr4vJjYrSoCJrWSX9kmU
	 Ro1Ge5RI49YWD55hnwt83Oy4UXtPR5DVjUEDHFgHnHT0TV5I+gvOSYi+q+BwFqKhyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150397;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
	b=SRfI7vW7Nuekpvd8ZwwZZh0X+nVse4/NR5ND8Nszxc6hWEV2vmDBts1joaeBI6WAvGQl
	 ZM+U5SFIbwPRpHSm+CYAlYWgrgVjz3zbVCvmTJ8TH1n3c2S8OQktqwDBc7UbF9sxve3K5
	 vkY8MsZx4I2PNZ+tu2OxuY9Cz0STWN6Wp9r8yTI4b8FDwc7kP60KesjuKatSnNROxS0jk
	 4yTHBKX70BUUHk/0XvgkR1VFVt0Mupvg3ScyXq92W8CwTSQKcztqNgoG0dh3yh4f0RzoD
	 v1Eg1djIGYLqbnsISbp7u60iVqjqmEk+lneRBtAvEMqC7d+aUpFv53fEDFgnBgpzkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUXo0CF1;
	arc=none smtp.remote-ip=95.215.58.68
Received: from mta1.migadu.com (out-68.mta1.migadu.com [95.215.58.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01887606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01887606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUXo0CF1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796150395; v=1; x=1796755195;
 b=vUXo0CF1rzJIcUVLZz6sGER+PELofXD291mfMiVQy8dZ3MQf0fPw29Y57rLnfw9urhER5Ft0
 4/1j4lSxKxKa6PtwiHM1RQ2ZJdj4/bCZvX0YzYEHgakJPc2trzwtLz0J1X2ZtnOnpljpHJT7vdM
 ScgvNPa4jDHTOrivPh0XeRp4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id baac57a84a5be2d5;
	Tue, 01 Dec 2026 18:39:54 +0000
X-Mizu-Trace-ID: baac57a84a5be2d5
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso106e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:39:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3odA7FGciJOcNZbaByn+rclYu7Ll3kamlCRneaYEdutJgbpGblPWIbOaYzMiSHKikyIr/rVgL/+3fIG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lo6/R1j7bkqtY50ecM9M8z/y3e7pyxxpNBpf74ggjkrGJqvR1
	t92s2RTW51k49lCG+e/m/gjeE5+Q0rI/ZrP/+yEEDsDBRuCuoOphytNfhQQKCGn5aGh2ubrE4ph
	RNAKHntM0U9+lYYbNSJg+hKXSd94p2Cz/j/G/Wnup
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1353275e87.5.1796150389585; Tue, 01 Dec 2026
 10:39:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-9-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-9-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 18:39:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
X-Gm-Features: Aa3M54re0fhl46CHOrOPVvDfgEa2OEcUR4gLQBQfgYNywCGxgB2Q_ODgskSF9wk
Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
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

On Mon, 30 Nov 2026 at 14:26, Steven Price <steven.price@arm.com> wrote:
>
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
>
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
