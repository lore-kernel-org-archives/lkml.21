Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162812;
	b=XE44mw594QbcI94WtYHry0hyJlHRYK9JvLz3SbCrkN83XLzKmF5GGSWyG0YV6XS4Ip2q
	 100OBX/i0c0BnKfVBXKM0O3bUxHxaYoa+ZrF1iIKbRKDBTd+vlRehxjWxx9F38e8oqSWG
	 dOo0xBmbmQb7zlPithck4TYimVVBOvgASg+mULIfLDo3Khe8EkNXEkCmmrqPCZy7LSqPy
	 YdaADuPaCBJ8oJehTVG+k6RDNXaQL6pqwME+H0BF0561TqXrQhmpZZ2lFxu+9gqpJzJAo
	 ZziYqI2K4Rg4SQD09XqPDlEZSqe5hvhnqGe/Gvo+8UiId2Dkqq0ogUmIpbJhCLbaTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162812;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=+Khhqmm/NWbhfxV6lF9cLcfP4+gRnGclZDmUldAgG8k=;
	b=xX+IMJ6U5x6Kf4QxMiwYl5mbgLEYJshufiIMkpuxk7J8w67DelBKZWxdAIMXd9BDc/pM
	 odaKn4Fl2Bt4pVZEjNWMimBAnXqHSRSMM8KM7pBCOe8rax9b3jRzjYt/kY7Kq5D3Mn0co
	 CJeaiBaDK9OJsodWWt2+btTA4myS3IimeB54NZ2hl/wOaCPKh77Iv3ocySIsQwQVty+1F
	 ANHcIbxU03mptdjk/m9QINm/FF1b25sHfnocIAGoFzJdXu7gYSG7XfaEVQJ8z5RPXNYDS
	 MTU4mTrbUk32jn/v7okmK3bdICr4bEv/30TzM/006u4NOnxHgG/q4qsD5qhddGAPHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj+24tK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4714B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj+24tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983CD1F0089C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796162811;
	bh=+Khhqmm/NWbhfxV6lF9cLcfP4+gRnGclZDmUldAgG8k=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MJj+24tKHgklFkif4LyigSJLzpiKNAV0VdTW1ubIvWdiXJJbSyqAy90xTfhlebmxC
	 NW6F9qCtFynDeIqbq+Crsqt9R4zw2TyS6hJtPDQiShv5tbU2G7aO+P3rzA+Ws8lGKq
	 fjzwBLavoRWgjai1OTkbb3bYqRH5kuFUEtlJkIRuNKzLkGdJc70l3yV3Q8UTWs5iQb
	 8a7ZyF3Ei2KT9yheXZJt/KayFDXLIy1cBsuSUhUo3hRJ6CGVvg7hriaACNT0RAR9A+
	 KnP2YUs+yGPZgoW9SvF3d0+YIxPCylsT61EcLTR4NccrczvK5Xc9D4UkwLd409yo74
	 Krlmp8xiauxhA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id E6B83198003A;
	Tue,  1 Dec 2026 17:06:49 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 17:06:49 -0500
X-ME-Sender: <xms:-EQPa2RB9ixOVLY2BPdJFIWkXIY3abobRYqdGOAQO8iP6Hokg3n9gQ>
    <xme:-EQPa2mDWD9uMRGZvY3PFkvb_b2oKwHo0TRAWkvIJ2AJI8-kjZIHrSaMITMuwHzeN
    BrlhthN1W_TII6zS93_ETTjblgy27txcEDhHvvtKkG3SSH8DJ3ipnyelA>
X-ME-Proxy-Cause: dmFkZTEFWvt0x90dLUdvbIBLQX1WjZyjML7xmlU36S0dasGmAfRnVTUOQ4ND4ylhbtiBV7
    0SuqfJDvpbS2vpkTnTgDp/kBXWUgu8z4liKCTZrWjT0ADIJcLbPteoGxebZKHQbm1X2w1B
    UzfxJ6RDVN/GKxuG2aXBq0im++GI70wP1/gict8vpN8gNNbnZzMQQQVQrHVJb6JJT24M28
    DUPvS7i+UEzBGencgi9OvY9/r9ICOBdgCSZSlRfU89TxYqN9CnH31dlYf10c1G74NflBtI
    pRDBTBahTC8HB8J9P2tgNSV/iOnxnWg4PZCfUZN2z1Ae4QhHukGyr/2MWo7dze9gBIHQBK
    EeEp5EtAajMdOeAN4ubuf52iq6uCrsrUqtgYEN89ZxCzYBiQ5zm+CXIajkwU9wCs3OLIY1
    /GAkVBHuwixm8eSwaMqizuTx3sDrAvyumtG8OfCXs0bt3LNftv0E46JfRMel0814Jheggr
    etD5ORREkB6qhk3EGr9WiJQP2ZMTQbVT55vTed0NjNDZWhAy97sX67emisK61oJudFeXSH
    mW17vVslmYR2ryXSLaS3CSNTSIUJLAIy00X7z1m5F3KiQOoh2U1hi83HpSTS6v5Y3M9U/7
    IOEaOWjS6EagZXpqoSGkWS0CH/o5SXvkAfbtkvQv5siYMoCgxA42l0nUtnfg
X-ME-Proxy: <xmx:-UQPa5AlRZ-fH3kasap_6EBz040rgYxHCcm1nWVREVwz53vNgs94eg>
    <xmx:-UQPa6E-pKNz-RISY6yHT6tcAIRyu87W5cG-gSJTcnwYmpDaK9J4kw>
    <xmx:-UQPa4MlvR79McCj6eU0vQc5r8CUSpRiYwGKbb0DovPnW7LVHhuZUw>
    <xmx:-UQPaz5gjULVECboBsGLIoqDj3Big9HHv4vfe8cmu75lcy2ADxLxNw>
    <xmx:-UQPazjeUVkLJFqXIVxiyvG_rGOx3F3lawPB6wFtB-QplXqRKxFxdzVi>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0F9DCF80096; Tue,  1 Dec 2026 17:06:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:06:27 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Florian Fainelli" <florian.fainelli@broadcom.com>,
 linux-arm-kernel@lists.infradead.org
Cc: "Broadcom Kernel List" <bcm-kernel-feedback-list@broadcom.com>,
 "Farhad Hussain" <farhad.hussain@broadcom.com>,
 "Russell King" <linux@armlinux.org.uk>,
 "Karl Mehltretter" <kmehltretter@gmail.com>,
 "Sasha Levin" <sashal@kernel.org>, "open list" <linux-kernel@vger.kernel.org>
Message-Id: <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
In-Reply-To: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
Subject: Re: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in head.S
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Florian,

On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
> From: Farhad Hussain <farhad.hussain@broadcom.com>
>
> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
> rotated immediate encoding. Platforms that need to run the kernel
> from a start address above the default (e.g. to avoid colliding with
> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
> that no longer fits, breaking the build. Load it into a register with
> ldr =TEXT_OFFSET instead, which works unconditionally and has no
> effect on normal configurations where the immediate already fit.
>
> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
> [florian: commit message, forward porting]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
>  arch/arm/boot/compressed/head.S | 3 ++-
>  arch/arm/kernel/head.S          | 6 ++++--
>  2 files changed, 6 insertions(+), 3 deletions(-)
>

We currently have

arch/arm/Makefile:textofs-y     := 0x00008000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000

none of which appear to need this. So which value of TEXT_OFFSET
are you using, and is this platform supported upstream?


> diff --git a/arch/arm/boot/compressed/head.S b/arch/arm/boot/compressed/head.S
> index 9f406e9c0ea6..8b54af9b5140 100644
> --- a/arch/arm/boot/compressed/head.S
> +++ b/arch/arm/boot/compressed/head.S
> @@ -309,7 +309,8 @@ not_angel:
>  1:
>  #endif /* CONFIG_USE_OF */
>  		/* Determine final kernel image address. */
> -		add	r4, r0, #TEXT_OFFSET
> +		ldr	r3, =TEXT_OFFSET
> +		add	r4, r0, r3

Would the following work as well?

add	r4, r0, #TEXT_OFFSET & 0x7fffff
.if   TEXT_OFFSET > 0x7fffff
add     r4, r4, #TEXT_OFFSET & 0xff800000
.endif


>  #else
>  		ldr	r4, =zreladdr
>  #endif
> diff --git a/arch/arm/kernel/head.S b/arch/arm/kernel/head.S
> index a22403a629ef..71c15c1f9b52 100644
> --- a/arch/arm/kernel/head.S
> +++ b/arch/arm/kernel/head.S
> @@ -65,7 +65,8 @@ kernel_sec_end:
>  	.popsection
> 
>  	.macro	pgtbl, rd, phys
> -	add	\rd, \phys, #TEXT_OFFSET
> +	ldr	r3, =TEXT_OFFSET
> +	add	\rd, \phys, r3

Please don't use R3 like that - it might happen to work but it's
fragile.

>  	sub	\rd, \rd, #PG_DIR_SIZE
>  	.endm
> 
> @@ -120,7 +121,8 @@ ENTRY(stext)
> 
>  #ifndef CONFIG_XIP_KERNEL
>  	adr_l	r8, _text			@ __pa(_text)
> -	sub	r8, r8, #TEXT_OFFSET		@ PHYS_OFFSET
> +	ldr	r3, =TEXT_OFFSET
> +	sub	r8, r8, r3			@ PHYS_OFFSET

Same as above but with sub

>  #else
>  	ldr	r8, =PLAT_PHYS_OFFSET		@ always constant in this case
>  #endif
> -- 
> 2.34.1
