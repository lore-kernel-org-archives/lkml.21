Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715161;
	b=iWHgNLvl8cBzhJ/qsVGiRxgW5i1P8HQ6akcr844Enln7weEW2HqxUMVzjITD1Pxr6AUp
	 H//WlF1RaHPCeR3ZdxQKKAqDSEx+Zx9Cy1QhMtYDYiZvfM2XhTbWgYUIoN++SECefmlkH
	 BPnsgieK0eY1llcjkewLDy/EpjANdSr0sRqCwCks8fnXVwif3oSl4vDdNUbnEmVBz+9sR
	 2ZoLu44c5ZBJLFkga0Y5Yqjbn4+BC3SA6Y4FXQ57KvQsrC3Bvtw9giZ7+Xo9j8oQyNaEd
	 k0D4x07TJNEjfIYSAugwjq9wxqFOz1YHP9aviBl9wuPr+Vl36yKlccL0T8CpNusnYbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=dVoiYRuMK20rI24w2hrysjNjSGJnOKCRC/QD9MSE4Us=;
	b=OkKbbz1X1ywBVhx440gDhgeKIYAcAp93+fAqEmKI1UOSt8DhSHBXdUV1UdjjkTwOAN8h
	 /UnDHnEy1A2sU0HNsmzo6OujAI9iqWOysIFSxdA1R1AxBQmaXRHU8NRPKjVYKuXbcWlxo
	 qx/Exu2gQvOnQ9H/A2kbO41ETiplihZ5ETPxlEZG4Ao/nwVarVHNnBwNlVML22U8hQJQ0
	 cMrjNqkmPPS5061wVEvvQd2nVgb7ksrSKmQb3l+TGh2sW9AnnXkWV/1icGKENkU0DvLdg
	 fOLGsUg5s4AFSEHS+W8vQNkocHpROfsZpZxKkMEPQiN1rJkDsC07MKyVbzIOSZpKx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeyRWT+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEA3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeyRWT+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7901F00A13;
	Tue,  8 Dec 2026 07:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715161;
	bh=dVoiYRuMK20rI24w2hrysjNjSGJnOKCRC/QD9MSE4Us=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CeyRWT+UqoSsOLDb5Yk3CZMS0WJeRq+nesrbdkzrMut2jA1aZm+H2N1Ay70Yinu7r
	 pCSAOF6bP78/XQC/wzii/3MtF7AExKIl1BZRhhk1N40gtZNUvuKrqOtT+C7PjUnPET
	 Hsv7D6AsVwGrUGcsZ53kx2AnhomQcdMYNtaKfkIf2SFtEb+R5DFZOmtynzbnlEzgUO
	 TwS3OvzMb9qnCecZEWDITLzR6tkS7v5XNY3XjTHopmwWSj8Bq1Z6/2CJnEw2nizUQx
	 nKk4TP5Aiq/cmEKsCGQJttvWfxWZzgxnRKjep/IX4TvyJZzKiBoxlB9kC5bfw599p4
	 H1Xt2v1aSd20A==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>,
 Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
In-Reply-To: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
Date: Tue, 08 Dec 2026 08:32:37 +0100
Message-ID: <877bhkjkh6.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
> This series fixes issues in the GICv5 host IRS and ITS drivers.
>
> The ITS invalidation serialisation fix addresses Sashiko's report of a
> race between event and device invalidation commands [1]. The other
> patches fix IRS allocation and routing, ITS table selection and cache
> maintenance, ACPI coherency handling, and resource cleanup. The IRS
> synchronisation change prepares for upcoming KVM callers.
>
> Since v2, Fuad reported missing cache maintenance and L1 invalidation
> when allocating an L2 device table, as well as unsafe table cleanup
> after a hardware timeout [2]. This revision includes his L2
> device-table cache-clean patch and fixes for L1 invalidation and the
> host ITS timeout paths. The L2 IST timeout patch is deferred at
> Lorenzo's request while he reworks the approach.

I wanted to pick this pile up, but stumbled over the following:

    1) All but patch 3 have a Fixes tag

    2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..

That's confusing at best and I have no idea what's the plan here.

Thanks,

        tglx
