Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613202;
	b=R0/ppSGhqxjK4F4Ir2EUHntD9EdBWDKj4bLU1Fi/VksfJ1yd3FeZ/UqfTRRY1dD3rtcK
	 Gzx30E/fsov2WKytwXSxm93flh3YBX4m+VebQefEqPcXyIHsunV1q3sIa0lXWu5iFl/dV
	 hHKIgqPWVUejl91UbxXa/lV/yEGx5MFMpSroiZ/qE1KU1HtPHaaxMZHMbMTM470C0WOzg
	 JPnlcXcT36Wne+6OA+ObcK/mwtRFevfRnTiU6z7LZhStMHeIm1SBgyxOyCABAJrPVB9QB
	 JbftwQaRuj+BCPT+iE1PZNCJoWGErXfuM6z+kWedfqObQjD97y5/g2eOW3qslcFKX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
	b=CD+6dfnYtrOYjZ9YgktBS8tmvSw8rBXeLz/Z8B+VLUfQhRcrOfugjhAbFZdatWQFqGds
	 RSuh7uQR1M5ig0Hcs/n7nIEvOzjJaP1XAjTGMIsBj6BN6fEA62/ptz15WUR93cRq+K264
	 Y6pYULdU5S8BW4gYauLhudFsl5Qn8V/ita9HOsOMgOsD11XbgE5B8JkMHaNIK9gq7/IuO
	 fWAEtRYgp0nKGidUZmtjgcHeogH4WTZnpUySMMmLWKwIRAi9M0xjSKpxp+P8ez+Nqabmn
	 d9q05XnbDBUw68GNuYpGCXpAiekMbEt8KZakahgFr8F+hXSx9uXa9IOGQdjLm3Lylww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HSXIS7t2;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HSXIS7t2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso3169313b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798613201; x=1799218001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=HSXIS7t2gwbrURfqC43IHB0Kq1RsvcM0coJNLiwf2pyngad+jCetaJDwjg2L5BULNI
         snWDkZeCUllJOS6MpzshfJ3csBvO+dq8vmgRTojJeV3/8lI4k1T8Yp4qDn3FL9cvj1R6
         VHOywX+fbi5imdJ3X6ONFHcQxP2gpfcTfz2APmulN1iEhmYamFLqOysyPrHduaLXM0Ly
         uH8/eUljybpqatAhqgzlNT2eE4LD89MPJB2+OeduYfc9cYGuS9kdM9evHYG7ZA8qc1n+
         54bYb7+LSVb/sUZ/5Hj0Xfo4/NrQX3S1jRngELYWrYuaJsmUHSmST+c+L3IVxx5/j7mP
         dPdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613201; x=1799218001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=u0EQh7M/APb1z8fXOIHVXKJhe7i7GQgj2j0pztS4hRN62bqOEFqB1misq8UnjUdren
         bT7Dblmbjb9bQv/Uzb3fdoO95EYb6xwNZ1dXvSCPb3R2WAYVB/YxyktOo6dVMbYarTib
         Go21d7RejxWuG4EjoLdaT2trz+Sn8EQpIQhGf0csC1GPfzlpt7zKZs0x3EqMLn6ZsxxR
         PuymRMn/+lCQLaSrBx9ToGSaIKLGagIphre4GBfc6w4jHIv27PZYJZzk/Vk7AYQEbT9d
         DcfuQhTQpV0n+XBfQRL5gpK1M9UrtgmRxtZ/Fv9oj5DFnsaCAF3AAPpuAKEtWYsT9Flb
         1ulw==
X-Forwarded-Encrypted: i=1; AL+hErG/DEzgpLTHCNxx1I21vhpJm4FiT+XqshDyD2R3cQr4muUwAOpAmzeWcdTnNnz2Jm3e3GypTjdauMHwrjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHVD8H02Hlg/yFOtB+PcU70Ed80c3M6cl3zDgfmeYBGcSmXwty
	+TIKDTrRFsoaXCT+KjdpmeCV5mZQszgbw7aRii9spgyTfSzSVDf0fV90igR7SZJAqzo=
X-Gm-Gg: AZFdTZdf+Jgc1oJ57Ndl+w6cBzyzYafVheu/6RdAO571Z4i5Ioa2Jtc5zF42h1mBlsE
	MeaSmzVDvgY8iwAZe6cUJZVCD69HDq1YnexwwmG4kK/og1GnXqKoRw+mEYiZgDToOLyVZzz30Bz
	wa58ajj53KLjtcdkjW/vGIxbo0mRGU3eRzh1+2s4CMUBbC9FyfIIA159azaYfCHQdc51ha0EWtl
	Y1mYsxkiuEJq4kUFSOfdtAdyH8T5M2Ze3cZ70dtUwEkFHhq20HQWEHugwiLz/kjPyiXtgO8CRON
	AnqpSBT8ReTbJSYdi4Xa/hVoSyQaVRx4BE1It1jAyWhL2Q/aJC8nUhMUEFy+PjHpiNbn+WW7ATM
	vWl8lVoAeAQ9Uhl2iJvspBnrPmijZvQeIJ/gKtPFTMsNazr9Squ2lgLfXEn2cN11PV9vvZzfu66
	ocJ5/qhPgDAoxGMnWKadWLPQvchnsC404CScNH3n/xm/3FlBpCZ0AO1pm5qR1om4kSRQZ2KHA8L
	oC4au4uxKl2et9i8Air6W9/4gr7+weKQU4RCLqn3gV2I1mD+klh1XGBXupO37Diq3dorL5oYiGs
	J6o+2WDvdDNhlNciWtBqhcN1yy6PrMR3BzBflb96wW97HRwQm7Cfv+KOkQNkV24b45ZEoA==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr13298647a91.44.1798613201044;
        Tue, 29 Dec 2026 22:46:41 -0800 (PST)
Received: from localhost ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm41333303a91.11.2026.12.29.22.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:46:40 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	samuel.holland@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed, 30 Dec 2026 14:46:38 +0800
Message-Id: <20261230064638.4144215-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-258551@kernel.org>
References: <sashiko-outbox-258551@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Below are my responses and planned updates for v2.

> [Severity: Medium]
> Can the 0xFFFFFFFF sentinel in #access-controller-cells actually guarantee
> that no access is granted?
>
> Because wgChecker matches by address range, omitting a partition only
> denies access if an unspecified catch-all deny policy is active and no
> other partition overlaps the consumer.  Standard DT marks inaccessible
> devices with status = "disabled" or omits the node instead.

Agreed on the 0xFFFFFFFF sentinel. In v2 I will remove the sentinel and
change #access-controller-cells to 0 so all partition child nodes under a
wgChecker are active and enforced by the provider, with non-overlapping
address ranges.

I will also document the default violation reporting and lock properties
(sifive,bus-error-on, sifive,interrupt-on, sifive,lock) directly on the
wgChecker node so the catch-all policy is explicit.

> In addition, sifive,wg-region manually splits 64-bit base and size into a
> four-cell uint32-array instead of using standard DT address/size encoding
> or uint64-array, and duplicates a peripheral consumer's reg without
> defining mismatch or overlap handling.

wgChecker is not a bus container (a single memory region can sit behind
multiple wgCheckers on different ingress paths), so ranges does not apply;
and the protected address range is not a register block belonging to the
wgChecker itself, so it is kept out of reg. Keeping a 4-cell
<base_hi base_lo size_hi size_lo> uint32-array follows the usual 64-bit DT
<hi lo> cell convention without requiring /bits/ 64 in DTS, while
uniformly covering 34-bit physical addresses on RV32 and 64-bit physical
addresses on RV64.

In other words: sifive,wg-region is not a 1:1 duplication of a consumer's
reg:
- A single memory node is commonly split into multiple partitions for
  different worlds.
- Conversely, one partition may cover multiple adjacent MMIO peripherals,
  or a device with separate MMIO domains (e.g., APLIC M-mode and S-mode
  domains) may need distinct partitions with different world permissions.

> Finally, reg allows an arbitrary 32-bit partition ID while sibling
> properties configure hardware checker slots, without specifying whether
> reg maps 1:1 to a hardware slot index, how overlapping regions are
> prioritized, or how the default catch-all slot is configured.

In v2:
- Because #access-controller-cells is now 0 and there is no runtime
  partition-ID lookup, I will drop #address-cells, #size-cells, and
  partition reg altogether, using named child nodes matching
  ^partition-[a-z0-9-]+$ instead. This removes the unused numeric ID and
  avoids any ambiguity about mapping to hardware slot indices (the trusted
  agent allocates hardware slots for each partition).
- Partition address ranges within a wgChecker are required to be
  non-overlapping, so no overlap prioritization is needed.
- Default catch-all violation reporting and lock configuration are
  described on the parent wgChecker node via sifive,bus-error-on,
  sifive,interrupt-on, and sifive,lock.

> [Severity: Medium]
> Should M-mode firmware security policy and raw hardware register bitfields
> be encoded in the Devicetree binding?
>
> The partition child nodes embed software-chosen policy as raw register
> values: arbitrary DRAM splits, a 64-bit WID permission bitmap in
> sifive,slot-permissions, and hardware slot control bits (bus error,
> interrupt reporting, and slot lock) in sifive,slot-config.

Agreed on avoiding raw hardware register bitfields. In v2 I will replace
sifive,slot-permissions with semantic uint32-array properties
(sifive,read-worlds and sifive,write-worlds) and replace sifive,slot-config
with semantic properties (sifive,bus-error-on, sifive,interrupt-on, and
sifive,lock).

> Existing access-controllers provider bindings in the tree (such as
> st,stm32-etzpc.yaml, st,stm32mp25-rifsc.yaml, and fsl,imx8mp-aipstz.yaml)
> do not embed firewall policy tables, permission bitmaps, or lock register
> bits as DT child nodes.

Unlike those bindings which only describe the Linux-visible side of a
peripheral firewall, this binding is consumed by the trusted agent
(holding the trusted WID) — e.g., M-mode firmware such as OpenSBI, and
possibly other DT-based trusted S-mode OSes — to configure static
boot-time hardware partitioning on Worlds-capable platforms. Having the
partition schema here allows the complete platform DT to be validated
with dt-schema in one place.

> Indexing sifive,slot-permissions directly by numeric WID also freezes a
> WID-based DT ABI before any RISC-V Worlds or WID bindings exist under
> Documentation/devicetree/bindings/riscv/, risking an incompatible ABI
> once those bindings are defined.

World IDs 0..31 are the 5-bit numeric IDs carried on the interconnect and
matched directly by SiFive wgChecker v2 hardware. Referencing those
numeric WIDs in sifive,read-worlds and sifive,write-worlds reflects the
wgChecker hardware interface itself and does not depend on how future
RISC-V ISA DT bindings represent Worlds extensions on CPU nodes.

For the preview, the next version of wgChecker node will be:

  serial@c0000 {
      compatible = "ns16550a";
      reg = <0xc0000 0x1000>;
      interrupts = <10 4>;
      access-controllers = <&wgchecker0>;
  };

  wgchecker0: access-controller@c1000 {
      compatible = "qemu,wgchecker2", "sifive,wgchecker2";
      reg = <0xc1000 0x1000>;
      #access-controller-cells = <0>;
      interrupts = <80 4>;
      sifive,bus-error-on = "read", "write";
      sifive,interrupt-on = "read", "write";
      sifive,lock;

      partition-uart {
          sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
          sifive,read-worlds = <0 3>;
          sifive,write-worlds = <0 3>;
          sifive,bus-error-on = "read", "write";
          sifive,interrupt-on = "read", "write";
          sifive,lock;
      };
  };

Thanks,
Peter
