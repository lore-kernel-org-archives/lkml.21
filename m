Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933834;
	b=UiAwjhb6fV+EErWc2lzx8m1lAas5QDf/VLAjTujui29JmIdc0TKu+y1B7qygyjsWuogj
	 /X4rlN+zr4Lz15rFEboaQ145jvgMBAT7K8q9n8x9d5H1wlrFRwPvtcpqhC+NNc88K39++
	 Q7t7xRK4fyntVxS3Xi4yFY54V4M5XquP1ewc+5DCwgyB1MLcDBdIUowgLmRn2soWL73/y
	 i6KTPeqB5mn4g5I2vBGjwlECb3SEkHRpSiCbcMxvyqsn4RKYOyMH33UdJFtN0W7XYOi+R
	 6wXibKgovv1TyDWpt9Dkq2l1EyZGuehNKQ1Kq3EBKOOcCfwiUyzkEW6MzaPDnWvw9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
	b=VkF0EN+VXd0B8TlvTV2vzIvNopuOK7Sfa6zBTY4LU2K4dkgYt28ghMAOT0EUKO9k0Nnv
	 z6hNU304OYNRvz+j1LKMRIYJCvk9MzAMIeFtfXha/HFDn1wOXD/cLqS9q7FvscjABIiV2
	 RrEbCwmHay+plzg4SvGDmogEoJH55d0EBYLBhedRAD5K6VUg7uVqHWnk5gOOisQsSBQRw
	 B8X9abEdESiL0C6tlRcuAGP5Vivf4j6W3sJ0RcULLCf/R63GawZKQoR5rM0E4Fu8r9Z5w
	 Yjs7yjjhzpi0Ja+q1Q+6FOiiczG0JlkW5nyGNlH56HnpMWfOWAo9b6m0R1QiYF9K6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOIRmYGX;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2906606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2906606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOIRmYGX
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so299700b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933833; x=1798538633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=QOIRmYGX8qqQ+i07EZtXS8v2tSwD35ZoM0htnsdR+7B/D8DPxA/Z8yaba07ra1/4za
         KXdS37yOCGf9pJVuyQEeE2mUwWfRyeOEuaFxy3Gf8J7PBNvfnFjd5IAQwDmbdwOeWoX6
         xV5au+HXI7at66omg+1PcR2Ib65Gr1OOUicJ3JUnOE0q/R92Y3GVgjYzkbFdXacnOREU
         YyDQ7W4rMsG/GloJQ84VOL44S3kzJo0pBUfwdWPY6KzkGCAd1WSha3mTZ/5qcID5VIUZ
         C+P+yHvPNc/tTsf4NcJHuxYOui2BD2dudAjQvuaBjMkoRiCQEI/Ne1Hd6kR1Ef3hYsii
         GGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933833; x=1798538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=DIXx2PeitFEeDllMZfH+Edx/IKRVsEisUZdjHBFWPxtAV8p3U9wg5mGobzuqbaExNt
         aLtadqn037CVc9+2mRRzVxwkn8Ka7xJASBziGR1o02Ol6gIQtHVuuMRM96gPF926o2kp
         FJaXIDFUWlsqEWTu7RbU4upsKNLj+vLPOgMFvFwp92NacQ33eiq8SOdiwMgzKGYtXwxZ
         +MKU4xJHWbtmFbDxLUiFx/CpZI3KXzFT/e2j1ewr1/Wy236s0v3BmkFwCnofwzCWLNf8
         dUxa07WZjL7sVD7HHIfXMkGvaJ6WGR2GfcZ6TclKi7zuiSvrRUQ01axM1Ov2ddZV48Ev
         8ZnA==
X-Forwarded-Encrypted: i=1; AL+hErEIdUBypB0gvRgD+uiIcm53SUBNJdqsFBh27WHsykXN+HLX3XkdkRTdyTJMTSeZS6BpCo18V9OcT/MHGvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkLzZoq0yxaXfhQwktA1WkRfU5NtJxjg06CjdO0IiQLFcKLDxR
	f98OgJxTOHQiuYTPkHNkC2p6kCHSJ1dGSUv8aOjMEVjXjglJfL8EydertCXgUf7pCIWl7ryY
X-Gm-Gg: AZFdTZeaLpT8i723ogwZ/M71cfGmWxANFYvUi1YHYS7x679hB9xxNKcxgB7SwYnt37L
	LWFUs4QS0e6FXrnzqt69JWvoItaK/us0A1xSZE6p7HolLYjJA9NMmFxPd2+0OGocGGUFAmc1VEN
	SXOItLXo3n0MLELuNpamV/h0cMxi4pfhZArCDcyKIHX4o7PqBqXaftiyFMm7Aoa/Xolb4UXp2/+
	cS+HUgAUcceUvf4eMANQL5D27rqELYU2eng5U3liNQfA/M9JGqLFsAaorAr0GrbkWaecNIctOD2
	QzIFAWpRAcPt3xkdaCeHyXhd3jZiHsr+kOOjI0nwn7xDNV5lnZ7oV7kePRRlPdGL7BbyfqelfMN
	AdmKk/9iOVeytPxFn/u31mwmNHCoJv8PZD+EfaZFNbfFt2aOMiAwWBOHev9Lb7ikq5joLM6W0/4
	dAQrCYlKz68Qh4VWz2SVbBlMqdQbWVXtBQqxCGIZgMyzCQQ5SqWdHmRtAtr3zZru4pRchuUROq2
	TAP2pBcM7Z5vUAPmn4ytWtUOkQMylBS8H1ILM7xnDEbIFrnSSSZgntVi3k9VfDiunC/Yjj6vuwM
	BROMnvHWO7oAquiWavEs1yvWHGECtmphmlC3twPuUEOJMkF3GFCQTmDS3cxFH9IIP8YobYAKqqf
	mLeI=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr1216721b3a.47.1797933832570;
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm7907374b3a.20.2026.12.22.02.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: "Junhui Liu" <junhui.liu@pigmoral.tech>
Cc: Han Gao <rabenda.cn@gmail.com>,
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
Date: Tue, 22 Dec 2026 18:03:45 +0800
Message-ID: <20261222100347.4022361-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <DNR4TGXE1NZ7.WR72U65FO9I4@pigmoral.tech>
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

Hi, Junhui

On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:

> Hi Han,
> 
> On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >
> >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> the ACLINT SSWI or MSWI [1].
> >> 
> >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> Today that is the IMSIC, and with the SSWI driver built in
> >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> 
> >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> 
> >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> the devices behind it get no interrupt.
> >> 
> >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> ACLINT SSWI specification was never ratified [2].
> >> 
> >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> MSWI enabled OpenSBI reports [4]:
> >> 
> >>   Platform IPI Device         : aia-imsic
> >> 
> >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> device in both modes. The MTIMER node is not changed.
> >
> > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > marking it as reserved?
> 
> I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> may provide a separate FDT for the kernel rather than reuse the one passed
> by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.

When this DT is passed to OpenSBI, what action should OpenSBI take?
Should it simply ignore the "reserved" ?

Thanks,
Han

> 
> Best regards,
> Junhui Liu
> 
> >
> >> 
> >> Suggested-by: Yixun Lan <dlan@kernel.org>
> >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> ---
> >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> >> 
> >> The MSWI part is not tested on my boards: they run the vendor firmware,
> >> which has its own device tree. It relies on Junhui's test [4].
> >> 
> >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> >> ---
> >> Changes in v2:
> >> - Drop the RFC tag.
> >> - Use status = "reserved" and add a comment (Yixun).
> >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> >> - Commit message: updated to state that the node order decides which
> >>   device provides the IPIs. In v1 I mentioned an access fault with
> >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> >>   is gone since v4.0.7 (Junhui).
> >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> >> ---
> >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> >>  1 file changed, 4 insertions(+)
> >> 
> >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  
> >>  		aclint_mtimer: timer@f1814000 {
> >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> >> +			/* Not used: the IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  	};
> >>  };
> >> 
> >> ---
> >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> >> 
> >> Best regards,
> >> --  
> >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> 
> >> 
> >> _______________________________________________
> >> linux-riscv mailing list
> >> linux-riscv@lists.infradead.org
> >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> >> 
> >
> > Sent using hkml (https://github.com/sjp38/hackermail)
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
