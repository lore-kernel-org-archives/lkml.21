Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644956;
	b=zaykvr/QjhoL1qEoLmSArqGqw/OLISYXXYXlM6PgnRrOrXyr0WEt1zNjaYphMRvC1dLs
	 kV7I485/DLrclqsTgkerQq0Mcdld6+GuwGsP3ux/T00RPyM17ob6LdU1fGQhFDYN+SVYD
	 rnFLyEock2EyldQjunpLFPxBURE8VPHv6MRFt0HkNIRpdD3HvAmGPfLgZlbolPykTlb2y
	 BhLxztTgZRlnZ/0vYVNQL+hz67/Nqx+IIP7olmc7R9ZI+eCx0oRCWuE3dipgiuqNfz4Zb
	 +xg+Tkx0S9aBVhKO9zL8rGbDYPKKYLrf+IUDp+69FWat8misSm+jyt8wS8ANsr/9y1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644956;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OhFJnxoZ7dY704MjrCm4xPNHW5OWOIg7DBFu0zddgX8=;
	b=pQTFQ9EHMEmfVxfnw9eMR9NAlqppauKqBwPLPSpNyl334yJ45P728iCUGy31VgeRBNRP
	 0+hDzaJ+iDWA29MEc5e9aTyVHxFg+B0g4UuDIJR6eSe/R3QCJrNfRwYkgnj3t9LnDBU/V
	 sG071q0Hec7UNcw7y4y1EbczHB9zZzkP48tDt9z4Ka4PagwcR46MFBbIEtXiIAhf0W2tb
	 IdyDZ7DB8PuR+IR+bjHxNb9PEm3ABAyzVD1cBj8nJFmGqTfLwufmnGqfknRjAEzTY6XQp
	 wjlhFwklqV98MI3H0RxR6R6BVqTb6usR1VQFhYb22a/UClWENOmPOYX/MwwiGLxTIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1fu0zwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D62606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1fu0zwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E641F000DB;
	Wed, 30 Dec 2026 15:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644955;
	bh=OhFJnxoZ7dY704MjrCm4xPNHW5OWOIg7DBFu0zddgX8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=W1fu0zwlB72Ou3w45HDkcI7wzC7543MP7WLElkkb/p2dDU4OJRlKU0vAthf0LINIP
	 Q/j0HTFrf5p8zxXDHZIr/Lr/h7/BxC97VA1IvtdR/LPAl5ckh2UtfASzBY93meNPEK
	 nQ0/kpc48M+ADoRooYour5yrkccjP/4YjrbEosdnCLk9fcGR0FsDLdFA1jIuD/cUpA
	 1VDBCtcLysbPgU2cOYJxPS+GYeLb+dNb1z9dkfoaOT4QXDyv7Te27srcHVQ9OBanmj
	 teOwS0Q394NVDym6ZKAnSB/3479T2phMIn2dg9AQsW96AQwoLozTYiLCy8WpuSUBO8
	 Hd6H60rJ9MCQQ==
Date: Wed, 30 Dec 2026 17:35:52 +0200
Message-ID: <179864495242.1742954.8193109975681154902@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS offset validation
In-Reply-To: <179790636982.778303.16046698881374453185@gmail.com>
References: <20261211154449.3721432-1-wirsbf@gmail.com>
    <179790636982.778303.16046698881374453185@gmail.com>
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

Hi Li,

Thanks for the ping.

The changes look good to me overall.

> -					struct hl_cb *cq_cb, u32 cq_offset, u32 target_value)
> +					struct hl_cb *cq_cb, u64 cq_offset, u32 target_value)

A valid cq_offset already fits in u32 after the new bounds
check, but keeping it u64 throughout makes sense to me.

> +	u64 max_ts_offset = ts_buff->kernel_buff_size /
> +				sizeof(struct hl_user_pending_interrupt);

Nit: How about num_ts_records? That's what we're actually
calculating here.

> +		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(%llu)\n",
> +			ts_offset, max_ts_offset);

I tested this under QEMU/KASAN with mocked buffers and got:

    Ts offset(4) exceeds max CB offset(4)

I know this comes from the original code, but while you're
at it, could you also fix the message? Something like:

    TS index %llu out of range for %llu records

The comment above the check can go as well.

Could you send a v2 with these changes?

Thanks,
Konstantin
