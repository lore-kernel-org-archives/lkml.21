Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586292;
	b=kz/rsOfKE9ikVwAbVOxmDTKB3tdIy3CTK8X+aUt8gclGPBA2pfqlO2TLrRN4WbC/E2K3
	 9e+SBO2Wu7xxF9nJLvK6RO1FK9rypOv2xOehpDZa9Bzd7IGItrbDRg3WbXbY1I+R1sril
	 It7xnRl84zbtdQB+QUNCw1v16R5UCFenmhDVGAi5QEN4HwgInfWgMzBM/C+RFc/YUD32r
	 L41r7KL8Qx9uZBCNax0kb2MmrvxV/WiqxQBuQKs6e0OOj4PcMBhF1HvNmDZS8Qu2OzccA
	 ISZlihZ9MYezj3DaaEm1gC0u/82BksJ2pnDfkxACnEC4HdevK/+qmfBR550eqVJ8INQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
	b=rkjQRAN6c3S0OydAgCMcl8cnHMfKXcZKMDwRglVTVRt1G/FZj0hkPjfLa5YROk2ukNfz
	 RPPQcqv+r4qhokbKSif71i53Da2iVVB4aEFuNfvvp7zmdW/jtlJ3y9jZM3SS89jgR5oBA
	 EjUd2LLK05Y2A4yLhiZ6mTkkeXz5t2ppUj7n07LTOyrZV2pwXjiaqzC+TuecsCvr0f3Vv
	 u5aIA3JTbxH/UENlMxQ7mu55WZYdN04zV3Pw+u9bnyzth744fXvX0Q4hAagWqKoLugdwR
	 SiRpJg5zyOP8L1xT9LZOJ69terlrzeTuGlih4D9/1Om/MZ1vgRAgr24Yxoa2flO7ogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F4D606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F4D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so13918035e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797586290; x=1798191090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=NYRc1fMrMY7GPDuTiEsFmpqOAlNjBt1aoUynY0HDCLpR06CY2qwHAEPiAXA8R3hant
         56NboLNwbX/6gc/R6Xd7vPJNyx4BlNEdE8rrmKMDkGjITeMnox+RVofflG9y6lAhfDRV
         SFAs0Qusy63gfgT2H7IhQwgTytPJz862pWBzRYMTd2k83CBHEKgikDy0X15QstZEVF7z
         MZZI+rnia3MnspsmMD09A8SYIH426gENvAJgme3rCp8nvfS2IXSX137D/zBhg/rMvUSS
         tbkLtWEyWKehxAlDbqzAiqPWL9zvlGvkcY8soaBZzg5TcW4bkcVPWDnGu9iyLxkcGqit
         BX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586290; x=1798191090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=QBNHROsGgd0CIq6UjcwN3YF8KuBKaJ6MAYVO+jEpf8yeTZ2KIO15Rf7sdBYAsb8evz
         CQIkM6pplf4g+O/WtsncA79LYbnWF4w4KUWw8bLMFfEQ1zfv5Z/P4Q6TF+4jaEYnsXH6
         j8sXqHwmxzQ0KYvAt0carwn8bCFCMeiz8mAYWs0soXdCp5zWjB5JNYPlwRKZuYyeL2Gz
         M2nr0n1ZxVIZf7zsRmKelt6J2iXblXSByeo8r/I6oANXNqXnJhccuAWfJkAf24EMynzY
         OyeTB2mOuMH67v+CrD9sBXLh0gsvx2Il0UVMejWr3tG2wbGId92sk787LjNI+4Xyej3U
         0n3Q==
X-Forwarded-Encrypted: i=1; AL+hErFFobKnw0HeSfCui1LY82uLcbfBueptpHlXXVId7DS7gcSJaRPkbQ03WiGZLEDdIM7zYE/YyP+uBYdOxqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMSTZJtaZQvlpl9uF7Q5E43XF6/8J/1u09knXybkldBRDQP7GG
	6XeqVnJKpK+7Wsmi1P0zi9CnWi+c69uDpzweebRWwWSM6EH34KrnfaFKQJIdbgxNbmM=
X-Gm-Gg: AZFdTZdHxd7aDp+lOMj8oLUSKa+zCrobhUPHXYzsHbniYGZY1t9xmYtejPDG1O5RNx1
	nY1DSMxyeKnMF8Dhtcr4bldiWoEabyDDNE/OqlrBqOuSctCMrM22Hnsu18YuJhOVgC30Cvrv6I0
	ZHAMwtcgCL3jpOAdKioDMBfSa77at5qPR+ndf4VgV6yDUTR3FWz9b0w+uMi/s4qazLXq5/sWR7t
	HaLiy4RL3zGSmLBC2UihhdhLQmyrIPop1C1vlQCWN16DhxOAp6eZFn0SsGd1X9/j2BRpMiWw5H1
	RRoOrpeVpfr+wuU3lAcSiydsB+yaS9M7MtG4/pOcew3Up3deDFATF/NqQbNahPVfVZ7ntuIB/EZ
	oL7xGF6zW1HbpulLptFW7pSzQrcWvCvVrovQsTzIAExHtce8WO8vLbgHMK+HU+eoFzQokNQyNLN
	EaDhKhBXPxFrPKKd4c9ZAQrb9dsqx+AdDOL1QFjEZGzXFWHoK7Eta0yC74aZUPd8F0yIfaaGJNd
	20l2WeEiBs/xQTSGx53cYKyOBa8N+UeN1f9bfigtMgia0v55pdQJO29Y1b/iySe/fTRS8T1Y0EY
	WdYoPWZ5p57jGVyqOOjiIHe+I9heDivlnrLFDugFa6+6D95a7vHl7/SLBoyD9/B+qJYE8vyq3Dw
	u8HXde5tvJ3kcHnmc+Qaz6oNjqpdgs+KeCkNpJHULe23fAk+iEC8s1AW0P83iLFfSk2xExehCFs
	ZqcTCqAX/jLoeMKVJbJ5EGkp0XV7013PJxSJjD
X-Received: by 2002:a05:600c:3144:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bda1f263b8mr65763525e9.10.1797586289835;
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm269088185e9.0.2026.12.18.01.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Date: Fri, 18 Dec 2026 09:31:27 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
	gregkh@linuxfoundation.org, jirislaby@kernel.org,
	dianders@chromium.org, skhan@linuxfoundation.org,
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org,
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Message-ID: <ayT9bwODv9bu0WdD@aspen.lan>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com>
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
In-Reply-To: <20261218022301.31414-1-evers_chen@163.com>

On Fri, Dec 18, 2026 at 10:23:01AM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When debugging CPU roundup problems with nokgdbroundup, other CPUs
> continue to run while kgdboc polls the UART. If kgdboc shares the
> port with the system console, a UART interrupt handler on another
> CPU can consume incoming GDB packets before kgdboc reads them.
>
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>
> Expand the existing warning next to kgdb_do_roundup to mention
> this failure mode.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
> Changes in v2:
> - Move the warning from the kgdboc documentation to the existing
>   nokgdbroundup comment, as suggested by Doug Anderson.
>
>  kernel/debug/debug_core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
> --- a/kernel/debug/debug_core.c
> +++ b/kernel/debug/debug_core.c
> @@ -132,7 +132,11 @@
>   * all other CPUs) is a problem [this should be extremely rare],
>   * then use the nokgdbroundup option to avoid roundup. In that case
>   * the other CPUs might interfere with your debugging context, so
> - * use this with care:
> + * use this with care.
> + *
> + * With nokgdbroundup, avoid sharing a serial port between kgdboc
> + * and the system console. Another CPU may handle receive interrupts
> + * and consume characters intended for kgdboc.

This doesn't read quite right. Your patch is an extension of existing
warning (that other CPUs might interfer with your debugging
context) so making it an additional paragraph seems odd to me.

Also we don't need to describe the mechanism of failure. There are
multiple ways for this to break. Racing to read characters from the
FIFO is simply the easiest one to reproduce.

Something more like this would be better:

  In that case the other CPUs might interfere with your debugging
  context. In particular, sharing a serial port between kgdboc and the
  system console will almost certainly be unreliable or broken. Use
  this with care:


Daniel.

>   */
>  static int kgdb_do_roundup = 1;
>
>
