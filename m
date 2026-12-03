Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295034;
	b=fpbvXejNmSB5h59eN1Ws9En3Co22TSgvbl7H7Z9jSjkR9efjmnNWLQdFx8v9ny/XwdL2
	 XJw1qA2+mOzmMO9wr1JmNG+Uk2ClPwwg1Hx+xzdba3k69hwd+KUxAl5TvJ7wEU6pb0McX
	 veUf3/8x2z4yk6Pcn5agovLfzx+p1ic93XebevLgLjb7gLsPkmxybY5I90xkkchwV1LAq
	 KhgNk80XSrhcRuDgJsWmcMyNwhjnRn/PYP+yV1UhN4wnv6MhkF7P2rhO9IsvFGj9PTWhm
	 ltxw6/85XXUn6yURaz/VNagtOxudIc/avQx+VFcjsU4ANbthr/o4EBgvkjhC4jz4AnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
	b=MZ00eiWExxGyyiPbeJe5LwuGR5lddbjts7ofXfMdvcLZW3Ov88ow0ejFp0Q6byCcrSrw
	 acnREKooNg0Kr+jZ55QIkDdJU1MU5553em7tEBisMlHyzqLUzVgd9kzSaFR7pgRvKjHUh
	 kvq/f9hPWej/bUvPNA+gppE9PIG+8Mw9Q337LUqNLlmgIHAUfoLvFYDMDFtTHymvTVnlp
	 H47Rb2EGNmrMqsnVavgOme47/SmHge58hLdQC7l6ZsvkWSEbimOFRmzRfar4IAlcdSJRX
	 XBMMz5T61TUdUIG+Bkp10WnIjBVsMUjoqYzjiJ0uDckhPANWZ/RTq+7KIEIBWNb96fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MmTrX2PB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E06606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MmTrX2PB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59dfe466bso7861567c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:50:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295033; cv=none;
        d=google.com; s=arc-20260327;
        b=RWWC/7bwfZtsASTTNAliVZTBAT7B3BDR1egDYLSg3AOfLpeU274D0VHE+u3Qt2fPwc
         nTUvDugkLq8LpLDeJMUWyNhq3u768vYF+90kjVFnceEiw9a+yZjmM8TU2Kf2olYcW1ec
         T+PtpzoQ2Hg7DCEjqiDduDtVuCQcH5QojrCPmVLlSFq5sxAMGg5EaXs7aXSZsCAmDtel
         fz0PbHGoheHvffXenpYBxDWN14x2otHY/xtNY/g2xPdUPnq8+ROgFlp1m/UyoIJkXxsF
         tmeBJzAlXbksmDSktsaDsppOip3srwAEpiz4nr6CtkT3IbpxnGDg8m+Iel0z29wLAAZP
         KSdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        fh=SbXt8Y0QbLbbsyzrUuAlFUhu545cno6Z9ICKLPLYf2Y=;
        b=VlCc3/l3MMDBE4MzHTFc3oC2Ucp00MyrwwAXPvYrX6V0Ig9/UKz8VfsOoDK4eP+uJ0
         IG1A/M7tb2I7Kbbw/5ru0EOaJw4381QoC8qKopYNGu+E6CBuOvy2Mz6n+/eO/d6u2AMD
         7m+u5DVc/pgsHmXyiD5uMaRXNXM21UzdgFD6wV56dmi1H7eSa/XtxB+LxP+19ERuGYa7
         jXrpVws9iPGH8suwIquFEJgFBfXObHG5Qo2ZnR5cutp/OEWZV1j0wWyCKXFVwirg5mso
         WILL94rsszWv68hC6a2mELdHBiJGSHLhd3xRiTnqsaFjevjKqZblSFM19L+g0XJuySqq
         8krQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796295033; x=1796899833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        b=MmTrX2PBnKJOsMXcfUyNilKSnR3VAfkPUYs3S0x3FUcre6Pox+rPXtvH2PQef7cr3T
         D/w3Tm+FlxuIcUkHQCJDdazzKC0VoAW/GiMZfwPtwWEbABQFFfYwudRrF5S1FXgag+Z+
         bIfwv2J7q4XKYWc5Gayww15VeuLSKxDOURN4I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295033; x=1796899833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        b=E41wfwdpU7TW8mWvptMaUNrLP6EQ/ZZMOOYUt/yjtuCEBNWRZqx6oQarGKpvF5JW1Q
         L3NdReZLUG65MTdH9tJiUJX9v1qUWANSV+GA63tzhacCxlNdtLLSjGDRuhxMzFPV3wnI
         3TlABAtfGLu6UY1pnnQCttegDCqrQL0EqVCcUBI3Gw7/CDmd+Et00iSjIJsxbK1XTNHL
         44z8Mb+uLcS2cr4RJ51mX0RxUiMw6L/TAT1msP6B6rELmKsDAXd7BAIGpp4iWUR4+nBB
         qNFsSRIEMfskEjQI7MMsYPYPm4gwB16QE72fGuiMzXMpPkgQYKYqt2BNYwIqcQABkrMl
         zq0A==
X-Forwarded-Encrypted: i=1; AL+hErE/e+YhaYXpZPKgq/2wwfParZ3pWxAJNyeOJivd0dcb5lLnXijCgdGB0eo88UhgTwPU6XdBYwebTNNuIA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GTRjZA41digzgLIHxAxFimiRkMQufTKmImvch/g9bLp3eed2T
	EA13tOGqcobeCr3e7S4IYh1DsJNZ+brNDcCIrtbVLBo5B5ztxI3fCHJRxUGtBSD7UfAC2rSBIZx
	tIl8hLGCa/dnb0RlDycTG5XTkbgZccxg4jhl53SVgog==
X-Gm-Gg: AZFdTZerVpM/pjC3CE4WXCEF++8haDPkSuh6G6zyMQ9Dk9v1EcNDZnA+9mr+fkMwCCi
	bhA8kHCL9KOwjvqBsnWZ1r7EmkC5rRCyfPjMQAVgfCtl4P1lwDgds2pkKZ3R0SRjyhrf3AdAfFi
	c4GZzYZUugk7dVwD4sWZyK7TV74SZM+YcPsTNNfYCLgzhNMJtZyfZ3AohWio4Wj9MDmSICJEN/n
	t99LY6io2AlFDFU7Y9Iqc+fLtOddQxohgRcrubtxu/5cAIz0IeTKGae35K9GIHeQidfzojFnCTU
	ZUXjApf6nrYM6tNCgL4IlJp4kIeFmCav90HyE1jfJwRMZdm0RLpnQNO9CKaJuVAY8vrp0ei51Cb
	dr2Q/7GM6nlsfo27YgNXBGl8txlmCEAObXyIFULw=
X-Received: by 2002:a05:701a:cc83:10b0:1b5:94b9:2c90 with SMTP id
 a92af1059eb24-1b594b92dffmr19681746c88.27.1796295032824; Thu, 03 Dec 2026
 02:50:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105132752.1226267-1-linux-dev@morknet.de>
In-Reply-To: <20261105132752.1226267-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 19:50:21 +0900
X-Gm-Features: Aa3M54qc2WgV1pkcoEy8KPdN26b01dxWCbrz0dMr6qAIxqZFO_rTHpTPaWkaG6Y
Message-ID: <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thorsten Blum <blum@kernel.org>, 
	Denis Ahrens <denis@h3q.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steffen,

On Thu, 5 Nov 2026 at 22:30, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> With reference to the patch by Denis Ahrens for the MVME16x platform, thi=
s
> patch works in the same way for the Amiga. Currently, all DMA-capable SCS=
I
> controllers have ceased to function due to the same underlying issue. Whi=
le
> the wd33c93=3Dnodma parameter can be used as a workaround for the wd33c93
> driver on the Amiga 3000, other drivers =E2=80=94- such as the zorro_esp =
driver
> (tested on a Blizzard 2060) -=E2=80=94 fail completely once memory has be=
en
> released by free_initmem().

Can you check if the following works for you?:

  --- a/arch/m68k/mm/motorola.c
  +++ b/arch/m68k/mm/motorola.c
  @@ void __init paging_init(void)
          unsigned long max_zone_pfn[MAX_NR_ZONES] =3D { 0, };
          unsigned long min_addr, max_addr;
          unsigned long addr;
          int i;
  @@
          high_memory =3D phys_to_virt(max_addr) + 1;

  -       min_low_pfn =3D availmem >> PAGE_SHIFT;
  +       min_low_pfn =3D min_addr >> PAGE_SHIFT;
          max_pfn =3D max_low_pfn =3D (max_addr >> PAGE_SHIFT) + 1;

Cheers,

Daniel
