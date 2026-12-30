Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654691;
	b=b9E3gKRVAe2Fl5psQt529jmqkn1Zyzwto3w0+/9ZHu0tPfbipeio2uySB9ps0bRrMJWW
	 y1TS/Mpu6Q7kHQWCyLJizIR4PKrbFogJvblfQthtvUbOyYypmQagLRZBntKVrxf+uWdrp
	 uOo7QbAgZIzczg70Xx19hLbsRZ/hCVO4DGfwqdlKlM0ADlDnx7zyR/AYwzMh9oi5RTwb6
	 oD/LsIq5mUJ8/ljAJJSp8CSo4JwI99S+bt340l8KJxEF6w1p16rqKPn1zdrOXIrIjyPGk
	 JkCfaofrPEVUh/LmNX2zPrkt3Im1EK3VCmTQ2QtEgBpFzA2jJdlOmQz6ySBOND1ejxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654691;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tBcnx84jIXf4sImc/cbd9pv5sMsxNoylQJFqbrT8NNY=;
	b=hUCp4O+0at8a2yDxCwFXnyDycNfZ9vVSA3NiKZFjWq5vwbX8xEuoZIN+mTHnn+dvWgmw
	 rTeMkQozASOKdW3282ZUTS5oK9ZRtx7glIXhB7aBeIdKwLKSHIuQp8DNXLD7/xJDQwk6/
	 rtB8pelcneGjp6CyKokYO92tNAlCfX6gNoG4+omElY9cM/GwmdfG1uJ6+175ydjTsLK3W
	 FlEYzfvCI0QFU2lZ9fueB32JEj3bxbAwSeyA4hGMBFXcxg23HaXyjf5UYLewP6xQOVu5n
	 0FLjDz8a41UN1xVVn2PLoaF+uVCaxCkDC5tr2qyilzuhZlVV9PgD1U9pH9/L/WokQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jefan19N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E355A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jefan19N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0711F1F000C2;
	Wed, 30 Dec 2026 18:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654690;
	bh=tBcnx84jIXf4sImc/cbd9pv5sMsxNoylQJFqbrT8NNY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jefan19NL9jyD/PUAmCnDBDyY6y3Y4LMNp5ornB+bKdpSPdx+8kxjaKbWw3ynRdWr
	 6wyc6NcUP2QYtdxjGSNzfWGWbUSAqnGXPYT3OIfvilMharI6WwFnQt0peO5o02oO3L
	 RjzP6rMFY8IEfz2opYe4tzoU19s8Ix/Idwa2sB2wg9/7S+xqMsLI1ip1ZBx9ewBNjU
	 AaooNZ063mdLdzAvUr5CdVmIHI9lfScolYwk4dVIjEU+B2llwPD2aQIx5wRSZF8IM8
	 lMjE+Gg6hYjDJdYyynq/Nzort6orOaLJ35xyRFzFSvJNRUieUdNWEJUfs331NCpnki
	 SLCHkap9vlZlw==
Date: Wed, 30 Dec 2026 20:18:06 +0200
Message-ID: <4356b212cba146af922151ce0c48288f@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs/gaudi2: free the event queue IRQ with the right dev_id
In-Reply-To: <20261126141100.44391-2-fourier.thomas@gmail.com>
References: <20261126141100.44391-2-fourier.thomas@gmail.com>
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

Hi Thomas,

On Thu, Nov 26, 2026 at 15:10:53 +0100, Thomas Fourier wrote:
> +	free_irq(irq, &hdev->event_queue);

This looks good to me. The error path now uses the same
dev_id as request_irq() and the normal teardown path.

I also checked the error paths under QEMU/KASAN with
mocked PCI and IRQ operations. All tests passed.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
