Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653739;
	b=mqkO2Z5SBxDkjxlT8xOfmubiWcPMp//bFuK4A+5Mu+OgwJiYz0icesHiCWlBNYYPh+DW
	 G/IZCJ8IbdiKJJTD5jQdYEU/tvYvbu+Uhwvd1z8Lf4/tLwa3dXJkUCFlfZwwWMgNvCb90
	 iTqsSyuYX1eosKD6q+lKuABH38UsgMTAfoPLDvlWLaY4NuXiOKlHIpuVcBvL/MCVQAKFi
	 Yr2VrLi4vm8VIE/eBOURr1jlRA0n8GnTYIoWu0zdYfNhSTcTUCUsvyad0EP06MiPpqyCw
	 D12AAR5SNBFAX+Z/ESEAWu+xy1ZxBjue6VgbZRSTyRv3pYg2AOWcIig4mhGcMOigPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=1Bs3P4NSsQeJuM6FeqgYDT2pqCHtVTGcew4CSEbBtHY=;
	b=Ief85WOwXakLTeG54IeIKfobg0lXzCTa95l2/6bCywuzPOy4DZ9K4DSD30Cbs3tLOfcf
	 Jp6aiC3vEmDV6fW9A4KJ1ptQ2zhbFDQeKvhk/4Ag4y+/IU/72K9Gke5XnEdzOubjfTIDE
	 CTOJJxEMmn1iz7htzcod2D+0/65PbNlyz1II5qq+7U+HiV33lr4cY7/Akxtft7bM06hLR
	 nUpIxgQm9zczxoo+eHWvqGsFroIZkugNCsZ2F91P0G1WGlNrIAnGCxqhvHm0pmhbnzA+8
	 A9p0rKC/KsLAlA15G2XB6oQ+hn+Em5V/pCuv4KTx7s4E+GhScm6uIZrnmnYAnrBV+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEHD4jr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D60606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEHD4jr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431CD1F000C2;
	Wed, 30 Dec 2026 18:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653739;
	bh=1Bs3P4NSsQeJuM6FeqgYDT2pqCHtVTGcew4CSEbBtHY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jEHD4jr+Kh3v6Z5DvDALoW79OUOaj11pQTP60uPCOH267LRpu8kmuV4Y0Bv0xye5y
	 Xq8BAv4wU6XiA+Tp0KtoJyFHkV1IcxVhJxSZ6Mpuzse05SwVCOhYsOi8YRe7OTE+5X
	 w+X8AmHPTY855Fpk+bwMp7PSEZkvNN/rZkt1uWArVHsX0XBMxuZW0DnsvyCMJko/5j
	 mPqdF4bGZavvOd1jU0/uenk6eyvEZRof8D6XM3/BO3b1c0y7yOg7ceBfIm1CFevWk3
	 KaizoRji6XI6JpNbftocJDXaIvAyc+mDEYbe8FjDYqbZo8uiQcEqOlVLD8K0LTqluw
	 UHsi2xWAopJpQ==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    Ofir Bitton <obitton@habana.ai>,
    Dan Carpenter <error27@gmail.com>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs/gaudi: fix ECC indication register
 offsets
In-Reply-To: <20261216-kbug-l3165-v1-1-dc6d3506ed93@gmail.com>
References: <20261216-kbug-l3165-v1-1-dc6d3506ed93@gmail.com>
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
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 20:02:16 +0200
Message-ID: <179865373684.73936.3358905406540650750@kernel.org>

Hi Zijie,

Thanks for the fix.

> +		err_word = RREG32(err_addr + i * 4);

This matches the offsets used by gaudi_print_ecc_info_generic()
before fcc6a4e60678.

I checked both SERR and DERR in QEMU with mocked MMIO. The driver
now selects the right memory wrapper when the error bit is in
the third or fourth register.

I haven't tested this on Gaudi hardware, but given the scope of
the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
