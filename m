Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934154;
	b=cycGGGfCuBcnpzWG8rRjLvqZeghqF9wOrQvD4RJRbreRlZKP3gRCwq7hG8ALYvvbKyx2
	 czdoltj6O6Q5SkPjWFjNmJOCDtaHBbt4tBV3CukmxfOT0vHSlNQLxgXvKnMiI8Gjz4mw1
	 93JZxHMeM7EKAUxL5ITBJ/lL9lx8BSHMB+cIWNG+RSWY8h4fcpTb5KGcQubgwVil2JifG
	 k8pUbaKebWlsxCQLqsfbbW6B463GtYf/yqRR3yMI1bcs7pL1fA2Rq6tskAZUe6LqjHf5m
	 OeOqlz2vCBCiWlyjoUvpogXdGiHZnSCKSW0jMFOLKd7Hhnv+p9Eoki6mzUekQ6sUwXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
	b=kGTJLhsYjR8P2GJvOh6WlrktoRqPsPap0nJijxrCqgOxq8Iu8PAcqylwP7lcwnQFfz+l
	 zJyWfvoBG/Cpg7aLg3F+ejs3rpVY2bpsXlbMppGv8wMGjYJQ32GCknmw+KT3qIXkawYG7
	 386t54n3OdPNbPmAm0WVhmdOTmPOGdSHaIAHqSKUQHxIxm0YTunl7XrDf4AH9iOl493qI
	 XaoTVN0SA6igev/wWgsPFl441fhzbvmF2pCop4ID4AeyzrD9z/alri7XJ4QDoYNSNJOG8
	 bsMVqT96pfOGrdo0TrnEIsmxYh/HIsJQ+VrqXT6KqVPidFUOs46WjHnn3+m1kwVmoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS85hYUm;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F26606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F26606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS85hYUm
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso427716b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934154; x=1798538954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=KS85hYUmV6AnucMGx2vWdXD0zNGuEL4UrH5Jsi0odFftlIoMszUojGTpui78gLCC71
         hSd6aDtYzyOIK8nPJZEL5P5LHx5u9IP/wPyvn2qeIzVzKx+0tO3W9xJzzSXZuCkXrGuv
         kiTedYXDASrvYx9yO/jssYpU0MDmXQDH+S/GWwfuvXgTprjAnFB9INHWWnOK5Zqw/Ltc
         s6JqFzE2dH0yWRmmQ0utOtw0mMPGWG/7i68CPSDTOtSYXcbDJxEp3licw+5vbCbMeulw
         3FfreQFVkxNI0fzlJPhHBDA6sasA3RfuVW1deLTV4VicEATYlY3eIsZaYS4KSpnyTLKY
         csgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934154; x=1798538954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=VEIXCYX+XaW+PQZjtlGjpyehzhRfkVh0a5oS6AXTS7rGrOMx0hwzIV+nzi8k8bQGB5
         QyCQyTm0Hi4E5oAFb9/MXY5zUBHpsA/XfWETAS9VzpoESWAiKVn08ZPK/zY56irhDMOE
         xBqlRxU+uLIfRCtJfETZA8vevWDsntxBtUfZXUQEJZg+8n/17A+c+QsZQqeAzCHeYW0u
         9Wuhl9X7A2oBUHSLXcJ+mjUtfriKynipkufrUG+OlTsF/HkXk6Tc3mFdCkLamSulvaGz
         Ys18bIpV78/t3Qa4mjiFVQ5tMa5pSx0nGkbjr/bWtvJS6ZQITH/lJuqvKOlKGF0TyEf6
         J80A==
X-Forwarded-Encrypted: i=1; AL+hErGlAfOimaFBfxqw1R8oO1GtOnglJTQ1fv599lE2Ilq85lw9CJdvQo/RMuIA995LU5N2ZnKtVboSPh9Ccb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+u1PwlbIZvyAitCZq7mBQ2k3mHtfmxUSQVa51JvsEY9kYN/OE
	BnIA5lbQifWQ1pdo984719VXaUlXAsYBNE0INFIeWySsjHlYZMxI0kwr
X-Gm-Gg: AZFdTZfxcjT4NOCx6Xi7ofmvddAFKPIYJ1r4V8vXlIMxed89mv04brN4m98UGiJOUHU
	9cc+tfq1vKWn6V8MJ2cz7veKGxGOkiMcI3IMhEwpUWl4DQ7Ks1gUYmm+3aEJCfOsk9ZjWM60yst
	LzSgc/l6bK0ACcLckAoL9Y4CNx4Y45YzQVvdzT9Wb5IxTqfDlGGwsaF3owkzJUFuh9yvdkIV6qi
	WS/NY8LflYt50Iu9LO2x9vZGuk8WRGvzLkclypYJNyMkVMcb2tDmIflnSo2t/d4AUilQ/PMMsA5
	ilOm1bRGX8ImXIHTIfVOrUkpt7mVvGR5kMA0pWek4Pgu02gqCcdEeoSn5t4t5fWhNMvaUCTGWSN
	fwN8NFCDPuhpoWqjSavFqR1zHn+SwTefYDND5Ll1yF+vurSuL1IijEcirHUpxWnesLNleSQfnZE
	LSxA7/cMp7CA57GS7i7lfNYRPuDJBYt11c957D6Sbr4KhDJxgT3pVYB9xQz+uMnDjlUN4GIsF9s
	iTzSNM7f5w+GDPmq1d9hj08bMu3/S1d7jLeIkKgQNzPlnztdFBShgJeFc7u/W9HuF4+0u/G8VCy
	KQrOF5nODEiPYn7Qe8qSvU5bLYAT+FfAwVvXYwiUxIo48aS6udDE1uqflrZapmJ/pB8FcxBGasY
	80HQ=
X-Received: by 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr1607705b3a.32.1797934153320;
        Tue, 22 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm7951244b3a.31.2026.12.22.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:09:12 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Han Gao <rabenda.cn@gmail.com>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>,
	"Guodong Xu" <guodong.xu@oss.qualcomm.com>,
	"Yixun Lan" <dlan@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Paul Walmsley" <pjw@kernel.org>,
	"Palmer Dabbelt" <palmer@dabbelt.com>,
	"Albert Ou" <aou@eecs.berkeley.edu>,
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
	"Alexandre Ghiti" <alex@ghiti.fr>,
	"Anup Patel" <anup@brainfault.org>,
	"Inochi Amaoto" <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	"Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Tue, 22 Dec 2026 18:09:05 +0800
Message-ID: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222100347.4022361-1-rabenda.cn@gmail.com>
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

On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:

> Hi, Junhui
> 
> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> 
> > Hi Han,
> > 
> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> > >
> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> > >> the ACLINT SSWI or MSWI [1].
> > >> 
> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> > >> Today that is the IMSIC, and with the SSWI driver built in
> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> > >> 
> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> > >> 
> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> > >> the devices behind it get no interrupt.
> > >> 
> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> > >> ACLINT SSWI specification was never ratified [2].
> > >> 
> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> > >> MSWI enabled OpenSBI reports [4]:
> > >> 
> > >>   Platform IPI Device         : aia-imsic
> > >> 
> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> > >> device in both modes. The MTIMER node is not changed.
> > >
> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > > marking it as reserved?
> > 
> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> > may provide a separate FDT for the kernel rather than reuse the one passed
> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> 
> When this DT is passed to OpenSBI, what action should OpenSBI take?
> Should it simply ignore the "reserved" ?

My point is that OpenSBI should be the one to decide this, as whether it is
accessible to S-mode can only be determined by OpenSBI at runtime.

> 
> Thanks,
> Han
> 
> > 
> > Best regards,
> > Junhui Liu
> > 
> > >
> > >> 
> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> ---
> > >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> > >> 
> > >> The MSWI part is not tested on my boards: they run the vendor firmware,
> > >> which has its own device tree. It relies on Junhui's test [4].
> > >> 
> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> > >> ---
> > >> Changes in v2:
> > >> - Drop the RFC tag.
> > >> - Use status = "reserved" and add a comment (Yixun).
> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> > >> - Commit message: updated to state that the node order decides which
> > >>   device provides the IPIs. In v1 I mentioned an access fault with
> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> > >>   is gone since v4.0.7 (Junhui).
> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> > >> ---
> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> > >>  1 file changed, 4 insertions(+)
> > >> 
> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  
> > >>  		aclint_mtimer: timer@f1814000 {
> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> > >> +			/* Not used: the IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  	};
> > >>  };
> > >> 
> > >> ---
> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> > >> 
> > >> Best regards,
> > >> --  
> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> 
> > >> 
> > >> _______________________________________________
> > >> linux-riscv mailing list
> > >> linux-riscv@lists.infradead.org
> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> > >> 
> > >
> > > Sent using hkml (https://github.com/sjp38/hackermail)
> > 
> > 
> > _______________________________________________
> > linux-riscv mailing list
> > linux-riscv@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-riscv
> > 
> 
> Sent using hkml (https://github.com/sjp38/hackermail)
> 

Sent using hkml (https://github.com/sjp38/hackermail)
