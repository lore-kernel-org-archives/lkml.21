Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579985;
	b=dgPz1Ntvl6UB27jxqjMCBJpK9+h/Fc97Nu9g2V5onjrVSD6tLCwnjfgXI0cqy4P5VSKr
	 K/wu9EbdkhO5X5nNPi7dlojV76N2kshPcBtBbZ+o5jRNH2cinnYqpLLa5ZXdNiWqWL1Jh
	 9AZGjecopxdWtm/ET3vrSOlsqsOJGZjeeVt/Db1sdLGGsRJX/5VtcSjeAqzklt4VIqetO
	 IZFCrIRz7c3iRHp/yj5ntLAoqrIKVGWJKQv91HdygKhIWteCuwuV1bhI+BDsTU6gPB4CQ
	 ljOdSUoCR5wu4Fp170wlw5y6Xogr5w0spcbDst3U7zrkKupiIK8oZpLoT5H4MTqodbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OiSnXwzeroLpk1c4UMiQqEq5fmb4vvqrjs4OcI6oTmk=;
	b=d1jPOCtFseLnnVyEwiBhhSyIXdVB31sDXfu8KEbm1AiOn+yUwYLXT/CocKA2sAws7a0B
	 7XDkPmq/dQRSnaW4t25oChlX/CZyVE4O1T+1/NwJYG9C5OUu+lbCc58Zxsnr9R8LVn9ol
	 qPPhikXDqyffN1LVMGSd66IQVG6oh31flLqcBv9TqbKuZSAZUkjiBoHYiB2OerP4c9xbC
	 vHyYPhV66xQMMIeZMhp3FX7DVYJtRFuX0lbNAdTfV9yCX20UXUGoY+915fVxrAUCOV/bT
	 ZmVf9X5VUa/Mn0XhJ3/N6WcFx8PoIqxzMAH6FDXEDh8GLXKMpN5HZyL5x64wJpRUC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvkW6GzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F41F606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvkW6GzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44BDC1F000D9;
	Tue, 29 Dec 2026 21:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579984;
	bh=OiSnXwzeroLpk1c4UMiQqEq5fmb4vvqrjs4OcI6oTmk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gvkW6GzX4XykEeQsOiB/Lh8sAHyvHtiCcLQqVHY4oIteZDLd1mhecfv9b0RZhkGo3
	 s44k+x7F62q7PARFsZ6/MaSlNEPaRTlF9cS8vEZECN8mjgqKAjs7wOvZXWzsLh1Ppx
	 B+yJZmEDtnbXk8bOGYI+S6bxplDIlLcLg5Tum9cS28HAM3ouic/+u4NHzQdzVaIq2i
	 qVhSx2p6kLabLoENobViJWKp6n8tgWDetampT61IyLc9rrlEkxObFnkZrgA3riD3ek
	 CSo50IgB/RGRvB2ysepx6rO6Ktshr0r88MgliamcJfLLvuScDA4C32r83brQwJbkkY
	 WHnLL8vAfvyKQ==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] accel/habanalabs: reject oversized VMA in hl_hw_block_mmap()
In-Reply-To: <179790636614.778303.15463189621623802180@gmail.com>
References: <20261211152921.3704854-1-wirsbf@gmail.com>
 <179790636614.778303.15463189621623802180@gmail.com>
Date: Tue, 29 Dec 2026 23:33:00 +0200
Message-ID: <179857998076.1500166.8182460778093451444@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Li,

Thanks for the ping.

> Gentle ping on this patch. Happy to send a v2 if any adjustments
> are needed (including tightening the HL_MMAP_OFFSET_VALUE_MASK
> wording in the commit message).

I checked drm-next (d38fec6627e2). With 4K pages,
HL_MMAP_OFFSET_VALUE_MASK leaves 33 bits, so the commit
message is correct.

The mask in habanalabs-next (770ad12e9ec0) leaves only
32 bits, which explains the discrepancy.

No need for a v2.

Checking both values before truncating them to u32 looks
right to me.

I also exercised hl_hw_block_mmap() under QEMU with
KASAN enabled, using a stub for the ASIC-specific
hw_block_mmap callback. Both bounds checks behaved
as expected.

No new warnings from sparse or smatch.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
