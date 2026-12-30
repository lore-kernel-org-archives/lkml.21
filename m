Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650969;
	b=XKYBfTztbn/emCtfdUyTFROaiXAnKGmYpiM9I/zsKCOE6ehVShFp3v+rbbb3S+n4afdQ
	 ElyHKXrHyaBShBg7ng8vYKg7Cwx7c07IkUbjk/rrX3PD/0kqoaqCcG3oP4o5g/7Nj60PR
	 X9HwL2NxkkQWFaf3wkwZ3omiy85LN26Ttn0ioNUOw1n31x12Hf4Pae1Jn6QPPKEfwQWIp
	 X8J+5g/hBmMcbX362oL0VqRpRe96Mxor9qCmPbj1tsD6nXK6smgFJ2QC5ZGUVsmV/r04m
	 2t++MVG4wilnuIh9WY1I3FJ50b1ryTWhdnUMSWqm+Mc2kCw9uzk8FMeEk6Jjgu42xAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650969;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PqYIwmlEnqZuh1Wsdf8yq4e+vdVHyt57ra+iDTqfPy8=;
	b=II3WQaHE7E4bi0/H8AE0qOvpOK54JzgoSCUalxzzpki4WOareD8gHHc7/PtJTHrTaHux
	 NlZZ9jcr+zvM7k/jFe1l8J21cmvGuzAOiQFMEJ7Zx8cFgDgMN8J7pdiM69FSm8TqsLekC
	 hrta1rOa6x7GYiLiq+fn4pBVwZeBJ4uml6+NJXTYQQpFd8ATPnMFLl3ETdJKeR2oPfRnD
	 SWA/mgSfiAgjzD/+kcTbVJXiRBpG/Jtpp5L84a3WjZCDJ1WyTchk8qvI6cZNSN9VzZkVh
	 wxH7ZHpyPG+4C7eT4+/jib8wZT0maXwYEnHkZPfbDD5Y5Qj3ePcALKE/eMK6ymyc1WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cby6eqwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDAF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cby6eqwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF481F000CE;
	Wed, 30 Dec 2026 17:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650969;
	bh=PqYIwmlEnqZuh1Wsdf8yq4e+vdVHyt57ra+iDTqfPy8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Cby6eqwexA5M7+zcP3PM29DHcfM6C9fBxELDRuEgHz3Gn1zrf92F1Stj04MACRIO7
	 i0MraLLVKRnRYuubSWXh8hXz/GEZq7vPXhI7w5DorEF91qvHYi8DBT+6JwS/IPI+3v
	 39RdLjZ7QzQL587UjARjXB1ZWqh/K2H1kjS+2AtBfbI37bPo3a+E2qZ8KkzzaAdgu9
	 lXNpMMoz8D8VlckvkMK26NGqbEXJwwYteQMUiaDyJjBmAW1vVJG2uHS0KtuAlNHOBv
	 24Z4MrM1BFvcJU2x5JA7QX6ehSZ6eY3nufFhD/bE8vDeNMIVJDOipjN3IH3r3h5QS9
	 B8rzPAjuLj4cw==
Date: Wed, 30 Dec 2026 19:16:05 +0200
Message-ID: <d04a4fee28108b9e6f96ac36f9bbce0c@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: check for NULL block_device before dereferencing
In-Reply-To: <20261128-b4-hldio-null-bdev-v1-1-ee65516c9f1f@gmail.com>
References: <20261128-b4-hldio-null-bdev-v1-1-ee65516c9f1f@gmail.com>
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

Hi Mitsuhiro,

> +	if (!bd || !bd->bd_disk) {

This looks good to me. The sparse file check doesn't need
the disk, and the error path still drops the file reference.

I also checked the tmpfs case under QEMU/KASAN with a
synthetic context. The patched function returned -ENODEV
and the file reference count was back to one before close.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
