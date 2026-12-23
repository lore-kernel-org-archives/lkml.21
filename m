Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039691;
	b=suYUX+N+ZD5voH00QawdqKNLv1uXuUB1b5Uv+2LbTcBnx/cwhAk1jQ6aziIbLyo8El/Z
	 gtqtUEDrQIzUlAk5NteD8MNbJMM+8RMuZw/o5kv45Rdi3FioJNh1DT2JqD4XeQev2hafZ
	 RJQN1rdc1ufl57+o4mz91Nc4PZcqkv5A0PshlKxmgF+17JIUeU8aIqN9ED8IQej1WPzJR
	 4e4i43oEybNTaElKpUmXkOxXrdBHdkV59O8+rk5GtxeCAV9YepOw+A3uUeC3lmcUKWloM
	 Xmys+slJ4+61SfcqN+iCEirIMX4nyBhN86N8g3El+EOwNd97ctWaS5sBaLMVRvyrQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ZYGbI1ru530yw2gyw0+KTt9pKgIkHYFT+8nTQei9Irw=;
	b=Qc3c6nyo//VqF3/T1oaW+I28obgmCZyiMyDOIXgUi6cw8KdnYTW+rK9BB/gTd6XNsbKA
	 cd2R94jV8Oz+zTBO68NlniVVMXygNh2GN6kMNchSVVViuKeo5Qzwmn6CaRRNp7hd/4THc
	 s9rueT8txYFruL76RomY/drzfA0nCHViVYDncWd3um8UoeEkoYWWbljx6/TaHzsm22251
	 XdPkUIUDVZJykWn2N2rDY1aUlOrNPX76aUVYt48tH74poHPlEeMzawISsepDcOOWFSU5J
	 M9gcy4m9wJmGOsgJ+FQbnWJamAcKpUyz8DF375kCPk2BspW0ib/Xeu/zqo7mfFtKrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huwNJy8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF190606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huwNJy8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED771F000D9;
	Wed, 23 Dec 2026 15:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039691;
	bh=ZYGbI1ru530yw2gyw0+KTt9pKgIkHYFT+8nTQei9Irw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=huwNJy8B0wGUJP7hrrrJLYxHXWRIG9Tj+cN8T1SdwZ+gebC3RQd11ER/ICmYqzBLU
	 xVDPx5U2j1PIV6nHElYx17CezcKXeQnWxPW4hYf73Cgkq4ditPS/DtjoBEL2Y0Y2TV
	 /VNBqatftaLSsTK/g7udm0pujAMe/ktyMoaf8CxPquhtgBnIvZXaj64rNXwXO00a0i
	 A8w/KJgLngokpwbwCnuqW33LBOpvmgJkRb03V+Hno6yMIMcW3ZF2XRuqziQFUnCoY6
	 /2rOMzhpVP4JqHlbXTYGc0Vv5Whqdpp+4+/qsv3/qKMGYcXImmqG5fYRL4AsyebtX0
	 uL+EtyiFoYt1g==
From: William Breathitt Gray <wbg@kernel.org>
To: garciaj.uk@gmail.com
Cc: William Breathitt Gray <wbg@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] isa: Fix kernel-doc parameter name in max_num_isa_dev()
Date: Wed, 23 Dec 2026 10:28:04 -0500
Message-ID: <20261223152805.905395-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220-isa-kdoc-param-v1-1-42b96267353d@gmail.com>
References: <20261220-isa-kdoc-param-v1-1-42b96267353d@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1582; i=wbg@kernel.org; h=from:subject; bh=X5OWJaQaRvNjnsB45SNHAbdhI2ZN7PxqlN971rhMVRE=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnaLzL51Q3jlkhftDp6NmnysQ+bYl6onUjwE1My3xO54 ejlRcJ5HaUsDGJcDLJiiiy95mfvPrikqvHjxfxtMHNYmUCGMHBxCsBE1OYz/A++qnV7TY84s+o3 AfXN+3K4W3/k3/8VcWhD+c/7DhuLP1xg+B/9j2eNV1OQ3DcvDuGPezq4vi+YUapVsaHn1Hr/l8r 8+3gA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 02:07:22PM +0000, Jeronimo Garcia via B4 Relay wrote:
> From: Jeronimo Garcia <garciaj.uk@gmail.com>
> 
> The kernel-doc for max_num_isa_dev() names its parameter
> @__ida_dev_ext, but the macro argument is __isa_dev_ext. That makes
> scripts/kernel-doc -Wall complain about a missing description and an
> excess one. Just fix the name in the comment.
> 
> Fixes: d9a9c6172d1c ("isa: Implement the max_num_isa_dev macro")
> Signed-off-by: Jeronimo Garcia <garciaj.uk@gmail.com>
> ---
>  include/linux/isa.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/isa.h b/include/linux/isa.h
> index 4fbbf5e36e08..47770815353f 100644
> --- a/include/linux/isa.h
> +++ b/include/linux/isa.h
> @@ -93,7 +93,7 @@ module_isa_driver_exit(__isa_driver)
> 
>  /**
>   * max_num_isa_dev() - Maximum possible number registered of an ISA device
> - * @__ida_dev_ext: ISA device address extent
> + * @__isa_dev_ext: ISA device address extent
>   *
>   * The highest base address possible for an ISA device is 0x3FF; this results in
>   * 1024 possible base addresses. Dividing the number of possible base addresses
> 
> ---
> base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
> change-id: 20261220-isa-kdoc-param-b009e8bd7a0c
> 
> Best regards,
> --
> Jeronimo Garcia <garciaj.uk@gmail.com>

I don't believe this warrants a Fixes tag because it's a kernel-doc
issue rather than an actual kernel bug. Regardless, here's my Ack for
the change.

Acked-by: William Breathitt Gray <wbg@kernel.org>
