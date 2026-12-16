Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440500;
	b=rPRHqBYLLiU37ZtpQIoa0/fRvm4DTBq9ayFbXpSEK+IvuwzcnrGZ2OcMoRP89/KegoCt
	 lTjhfSFG4R0PBZsrCAzR9lAamkUsp1musIukra58lLwdsoJO7Ds2AcDEEAt5z04PQtS7L
	 UdeAXawIXX+x2HA92/NHzOt+xv6GSHsc4oUQdKZT6yHW2rnYLenPnhol4yCGXRZCp4rkn
	 77/Vex/SXcz88fHLHoG9cCjvO8X2MyGWkzhMJm1+FFcdG/cfR5NhC0/iBUEsTCo4mkCcJ
	 GIGJv1jrWHz9YWImtm5xKtdzPsyUNswteOqea5+bavajsZMCAWL88XRCGholmdtNuwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
	b=hrwe05aSo9bLcDRkSA0dkCmw63MuSXa5PmOE1mV6wUdu7hI84kdm/fTPx5ZWJj/Zt8zb
	 Q7IOJzlIgVJGCBu27z0adZvfT7Fci7/lcTGN0IsGzuhO2Hqkx2fWflWxYwDKOPzxXkvaZ
	 B4dG+VwUxpNYAVDelyV9iUnxjJMqrcudI/lL9RVS04gE6JW+pCGZnhGKbNY8MyMp17jrC
	 Dvc6/l2E4qj41sBNqLAtF4QErGYb4KzwWXsmRlYCF9oNeZy91uCzm4R9m8zPkD3l0egHK
	 ZnxCxqQkZstdzj/dYUQWYHLYWXdzk8F7eIquHOdvQxb0I9+2/jKzgMPwsP+6r7OqD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5873606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5873606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1228272b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440499; x=1798045299; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=JZvl1z8kW2V2bOD4se95DIgiX7PtCEaE2ShKg/PNFQY7EzKCavvtvrRolwE6uqEDIs
         3ekD0ono+4sS6TdHvca3jj7ztHb31puWFM5xrc75Vz3kcQQtjysmhvjn5JDFUBlhcaTL
         XIc8yY7PBLBJSxv1hYPybNNDlDlT5QY3LOLF61HoV6ey2EWC/YPZ6aLnLVQuLqIwWkQ4
         8/FiE1ozbvRMkdnW0YR/743amhe0P1hD/Sl74pQFo/Wu+L7QRgGWQifpvSt0yKTIMggU
         ZDyf8uTIKQvHwpxkalqd1iLleH3W+8GHzxhLnPGg+oN5tTf4uu300yLvljo43cagMdOW
         xKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440499; x=1798045299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=eqbcmwM7NfAJo6cx+ohLpoPno/oUuOBmyf13kzpSkjMgrPI7IXnOVaHa2Fn8sRJgOR
         BLP6bdEF5BTzt2rq5SxVtgdqWymalK/IetSAXWm0caa/sysiYqjIRC8iMAvBTjSyYODH
         Fak3JFbi7gG0n6wtcoV2PV8sO8i/BAOG8yRqPY7JydAkq9PE20MHx5Cw06zj4yQX8Gx8
         Xcp053Wj8FKIh3rK+Ek19UfUK3+eLuKuMyAn91x8vlDiSuYreD28yH00A9yKzYyd0Hq3
         HrTEJsILpaxDqc4IqnQh6e57HuVNfbW8mJdlPS+CfL2feQmLR+SBIotX9VtvVZ9qKjOE
         IkRQ==
X-Forwarded-Encrypted: i=1; AL+hErHHcZ5vDDpMC+etKRMrt/2lUolqZcVerMifgyeBinmaZE16rsdi7DCB+uz/UX8Xl4+7Ii3Zhme6RA9v6Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOvrLaIGvg1/GwrbjJa9L/sRDs72KUd87VdtFwMEjBKGwshOHo
	NPwJfMOmi8mKncxyU+PL1rEAHXvqmsn2XH2gDsA0XKd++YZNELu6di/8
X-Gm-Gg: AZFdTZe5TjzIxZh0n+8iRAUXTFS4ThuV00Yq9Tdl884sjavL0ldoLqyNFv7HRr/W4gx
	E15IABkyzWfJNKwU2q+ie6Y/ZDXcbTozR8Cz4auCEM6uMSNKlYR4vNbIZFPmeBuja/sSH2khbZ4
	twPoRAAfDoYbMthQdRK6NgvQS+mAWQ0Yn/PnEu+z/xwhQpTS/Z1jFDOiAfKEgFYv0dDNyXibNs+
	1s8ry62vwbaLdMtoTv7LvQi+l2e995WAj7G6SbGA0al7SqJ76XEX4iJP7G94QkH+4BoH3gRNap7
	7iaPwsIz2U1Lv8t9YZe09osq7UnvmFP0IYQHEAQkX/dGN8D862x924xqFQWCdBM2qGf0OtKaVQx
	Bq36NLbLJ2icvv2l4ck36vWUyqhyIA/hC6uMpwyHB0SrHi4tkpenZYPdRnSc5TX9CrbUk3Prt13
	72I6rHV3hwIJ6UzzNPWFue70ThT2VNq51/Yb5/BW6WDWgNA3ae+ogOWVIPgsRvtgXfM1M/AESLr
	HiZz85L25JsFFSeU1kl3EYCMmhCOm6r/3to8tORyuo+ZtAZ0BQZM8YdUugOotEGKhXc9LVvLLGc
	3ExbklrN1rjNo+MhEmI47XuCPqTEKfoykpR27XFWUlXmrcA=
X-Received: by 2002:a17:90b:2252:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b94c958c4cmr2430184a91.15.1797440497489;
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm11263364a91.14.2026.12.16.09.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:01:17 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, me@ziyao.cc, 
	linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, 
	dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, 
	linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, 
	troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Message-ID: <7ingpfz6ervv3feiyuegkvnnsshkc6ralcmsnhll26nxgxvutn@cjirstucn4re>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
 <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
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
Content-Disposition: inline
In-Reply-To: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:50:08PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - interrupts
> > +  - resets
> > +  - nvmem-cells
> > +  - nvmem-cell-names
> > +  - "#thermal-sensor-cells"
> 
> There is a bit of a mismatch across the series regarding interrupt
> handling: the binding marks "interrupts" as required and the dtsi wires
> up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
> text explicitly notes that threshold interrupts are not supported.
> 
> Could you clarify the intended approach here? If hardware threshold
> interrupts are only planned for the future (or not going to be used),
> "interrupts" should probably be dropped from the required list or left
> as an optional property if the hardware line is genuinely present and
> you want to describe the hardware completely in the DT.

This series uses polling only, so the driver doesn't request an IRQ.
The DT binding guidelines recommend describing the interrupt even
in that case [1].

Since TSEN is wired to APLIC input 61 on K3 [2], I'd prefer to keep
"interrupts" required for this compatible.

[1] https://docs.kernel.org/devicetree/bindings/writing-bindings.html#overall-design
[2] https://github.com/spacemit-com/docs-chip/blob/3ea42a6af47f2595428e2870122829dc5e8fc856/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md#L82

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
