Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865722;
	b=1QsqQrpMtELfrrA5MDIiPZPRyhI+UOFM3wLzXU8j4mpD0m9LDPA/D89rGER+ARRC8Cbp
	 5OCfjZ4zXy6qgXuxGzqEYxFQ9kTqcyITUJpTRW+5Fd3ltBIQ2zz0Vau7GOfvZ+aVNWo7R
	 m58ndOmW09ltxGam9XQq7FU/NPJG207JniBcNFbwqnzqzfj4Lst1Uk+xuRQIbD+PL7bzC
	 ex+3Iaa8M9jNitaup1Ceoa1zpsLFEFqovXdgloOyTVmH4WzrAb3Hj8RG6moStAuANO6KX
	 INzNryv3wzRw4ddu78SSDtovZQTGGwK8wa1o3AavbUainU2h6WKfjnRMIp+lk1y9Lfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
	b=oe0jan+ytsmgIjix8RouBZCSfBD7onF7+KqjMcLVDNA/+b2rEur82ooYdvIh+1nllZiF
	 yNAONxJRzls8XZFdoHGk6gNWDWwX2/y3e128CegtLLHuY0AF36pXSqFOmYR9vt0Whp69i
	 V+LUYAkymPy3hu+MgQgkEI6W3e+KdhFDqQxvfZ11qQhQjX/v9/m6URM680L17Z/hSt2T1
	 X7Z/3Tf3JSe+atD62Aj+/AcWbW5/GbvMCk6khs2ds/nJMJIpEZz9c7kqHN5PsTDHjXjTK
	 roYpR/bd8b7o5zjenaCsewFSaVJQQz1FrJcgqGgoza/rnS3i6hFXL/a2T2iNMF9ro+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c99GX2Q1;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8F9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c99GX2Q1
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ccca948203aso1912766a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865721; x=1798470521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=c99GX2Q1Ni14mpVSwcg42/i2Ky18RVP5i+dlHB7qSppaCyzig71sB1MGTL+my772Xa
         WTT+T2NZtBMl3Qb8FKvsaYYaxgSkT6nxgazhwn+G84QioX0u3eZrEsKAnrR/XBzcNyPu
         w5oeBiUKYotWl8tklTrx3ydUL3DkvG8L7smUpWtl9oYr8JX1hofviEkbuTcfHJfu0NHZ
         /rSgADer66DnxG0N2Wsjg/l/79oHO2cw9h4a5fCw+ktQ8oAx/KpUdSzFMNBxfJUFJJv/
         rlldmC7H5XNLCi7b9AKqv/DoKi8W3XWhIMNXcX9cbUukfFnfe0xhlXEY2I3OPGzAvm3L
         p2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865721; x=1798470521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=vhAPckpYqw5HwKPtZfwIFJ0KMbLDaz3H3uY+VrVH1ZmLrjEcszRruthvyvqXkmNARI
         EYmL4whH4ATyo5yuw0zRtD7cGYbioKjGkxzioVXz8vYovUY67zl5GKbN/DEbVKMxgVxh
         lKqXREcNT79GdPLzB3zyFSIDVci5/Ja+2anpiOUEo8lLyWX9CkJvTzwFyRo7mqnJ7PCh
         KQj5VWiToFbqDichk+qzLTdP+PxPbcagX6jlFeaBgr0htREPxUFTwV31IkhAPMV6kcKD
         ioZd/3iO73hE+kparJBaRHFOfWItuMpsT+k9qKNZa+iD7zZFfF2ABuSAPOUmR4Ibgz6v
         jeog==
X-Forwarded-Encrypted: i=1; AL+hErGizBJEh/jdvjc40i7BCiduquFD+AvkGDl7iGQ2dFu1g3pHqcBrJ1HgVf9IdVmc5l1lbJrIRIA4VJ7hX+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEzvqnMWYrNZtao1cOvEqOF5p1GpRFEOtBINODrIVgx0F4VTZc
	BkhUDnFPMNelwVke+X4BnHMIdr9ivqNvZib32Abj0XHoG7W4xhl9c1Tg
X-Gm-Gg: AZFdTZcaZKK/AjAJ2N2nwOx1EisEGRWXa54TXc3f46dZwB3EIWbwRA59Sk6dVcWocoQ
	7ihxpLuzkqTnM/3faTuLL95BBZlV8qsDv1cRPCnZZGte/6Fv0gFC3FUR18V8LGLYBkcGkpEJcWA
	8JZVTlvvL5cCXLKyG8yCE8jRIlAaYnRF0ZNW+HAP81ficzzIAIskXyXKTsIF5B+dWeBhmqurDqL
	hPqSxJCPWzLkfI9SSblPLDtx3dtLbOQ4wdsMGQ57i+hfx/Jlxep9ivRZq2Pf+B/m/xIAPrsifbg
	zyhX7h7P+7Ct6W4Xk16+yQ5HMK92IusfsYcr294+bxv78DY7tzG1ytqbxgk2cd44Wr7+fkjW+/R
	MEwVqyOUwf+WWyukBoCtpreQuCp5hQFtBlS7iZLPK354n3y3jKIJdlB82XGqJUYYJLgkGBpgbi2
	y8EuDtC5FI9OUCrzCYM4RfteBrFXu25uW2DmiH1P2vZbBeaHMvv6wmJUmL9OSn2D3idRQhxOgxA
	2rFk3q84FJF0tnWdaJtEs+5HfBiYmyEeuLi0DHzDmLlsxXwMJkvE3adTNNznRk1QEMNnLhmzL69
	Fb8X85AcKObruMI1nPWLRp9A83vq8/cCaVI4k9s6sLtOrbH7b/dK/jSlbEVNfB4QSNlOm89FB8t
	rxaE=
X-Received: by 2002:a17:90b:390b:b0:3bb:75cb:c5e7 with SMTP id 98e67ed59e1d1-3bb75cbc6aamr3102537a91.44.1797865720936;
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm8504691a91.2.2026.12.21.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Yixun Lan <dlan@kernel.org>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Mon, 21 Dec 2026 23:08:33 +0800
Message-ID: <20261221150835.1678794-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:

> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
> 
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> 
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> 
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
> 
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
> 
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
> 
>   Platform IPI Device         : aia-imsic
> 
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.

Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
marking it as reserved?

> 
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---
> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> 
> The MSWI part is not tested on my boards: they run the vendor firmware,
> which has its own device tree. It relies on Junhui's test [4].
> 
> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> ---
> Changes in v2:
> - Drop the RFC tag.
> - Use status = "reserved" and add a comment (Yixun).
> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> - Commit message: updated to state that the node order decides which
>   device provides the IPIs. In v1 I mentioned an access fault with
>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>   is gone since v4.0.7 (Junhui).
> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8cc..93e10c15a6cba 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> +			/* Not used: the M-mode IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  
>  		aclint_mtimer: timer@f1814000 {
> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> +			/* Not used: the IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  	};
>  };
> 
> ---
> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> 
> Best regards,
> --  
> Guodong Xu <guodong.xu@oss.qualcomm.com>
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
