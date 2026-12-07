Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613814;
	b=tTo7hbSMyproxhe+J+Vbdq0koPuPvdZyomL+EFVWnyCPsE8F2mDLXBDGqijqtTaLLyTe
	 8MmpzcL2UWAHEJHl9joAOVbMA5oKVKDWUqwrE9pttjMDOxq66VFJB71Mo2rbZMa8MnyKv
	 VYW1qUtVDQqM6G8O7acc+kHwY2Jub97wbbWGoIF7kJ42pfz6eCvViWdGs3Vp/2P/rIfLy
	 JIV9kqTI6IrW1ywHOThQG5FTVbjfLrO45dvAA6MZjvO3B2HE+dUmeVN354LUge7TqjplZ
	 En4NCnGxQ3PNLbMkyHdcTDjO5hZ4ISjuqbmTUHmCPesQDip71v8pF4DHU+vH11U/CaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
	b=LmoMkamlR+UysNJ2gYBXJrNKUqh9ZtLiSVu+78lno5bG6u7o11jrVQlAJE0lVB8BMyRb
	 QK2nRcXPlxdCRBsGVoUh2RkahzMk7twuHME6XRhkC4BTJFKjnRp/SPMIaEaSRglxf/YLj
	 KWZU+MdzhaRtx8/aJYbrAm4Opht/POG//1RAohmawdtmyW2yls4r3GzGXbB8EFNvatToX
	 IHSkaBv1fngjbvZfcL7/Pel8DB9uKcNyutgmME5YB+UnD36YlPF4ZUwJBrc/Jp02G7Dbq
	 sn7h08cJ+PiqO3vLVCa1Qv+DKSwY4puncCAKNb/JKlK1dlVpuR/7LroG0KAUbCljwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA+wZcpU;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736C7606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA+wZcpU
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so156357a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613814; x=1797218614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=bA+wZcpUy21gQ69VmP7EccMEUIuwCohcb1XjjNUyVPJ3W01QdFAANyBnzamh8qRC1S
         v23VA5xTTy6ETHV7bvRSSuroMMrndVn0FyMUypLOrYc3i15v4nzTu4BqS1tGhW8iiu+y
         wKjGrsSPJ9gNmybOdskdoTT0JUpxeSXkPF5fSIHpzb0yBULA+vd6+8mNSWAp7a7M0hnl
         IMddh7kd/EIa5J5i0LXs23wkml151Qnl6cGdUHW6THTTk6kD2hLOJIQTofN5ZpKg3+KR
         9kMBvKi2cWLoE57gC/7cm3kQLU08ikVYV+qXplI6zU9CP+tu3PMSQxm21a87S0172SUw
         eo7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613814; x=1797218614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=iWHQ1QYZ+TX0GRjT+zHMmDIXrxxLSom+l0DK65WrMp02O33D0PYLY/LX8bdXcdNYAS
         msFMRo7UWATryogpb2FLl49aQ8V99wCWWVtW9oHurcfrRL1yi7TZLPVyvdKQWz5JVhx5
         JggHx+bfFD4vfZ+OtD2n9P+/n5oUfQMhcYOY+hEjlemiHEgl9qMLJ+FAdBspzz0PsjAl
         eqDPrNRQCWvQ2TgliazTfmbIIYSHW20iL3dN5IH2XQj6L9ahP7Yn9fC//Qs7fD1WPFRv
         L4lSrgneNfGAexH9Z1KzfbiuBjRENH/FfGKgnlv1XHZc37yXQDagaSHSarRDrXv90ycW
         nXRQ==
X-Forwarded-Encrypted: i=1; AL+hErFRq2JswytMvXQeJ0t8rEgPDjGoUk7Oiq9ekmh47fbCpXx5lbd0qOUeAeieOkRDg3+TUaPjdzth0sbSs2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z85vHuO5WInVx/SYlxXIbZEMaFxQUS7ereuEAsVW2CS7lDjSW0s
	qsewo68T4gwpCpHeyhDu3J9vi1YwadDRJ/jbvtOrfVoa04FpvNmEOvT3
X-Gm-Gg: AZFdTZdMr6NSpBZt6CGzQY2B2zTwdMvJKAvIB4RxXWlRx1cMiV7kbXNfMm2GosUM9Hl
	f3Togl6MzNO2lRuO5QaMTx855rmbSIl+hFv/qLZ0s478oeST8aTX/fBm4FIhUGUrQ/dwe5FSLQO
	0FRsWKUiXRPQHAC9M7EBJvx+oJgGSpvi39zYCDzCrzyHwW2vQCkJi5zfIpPsfQTZJ+rt/CvGkFQ
	oAurDu/OGLG38NKkyp5XaLLgdAhFcMufvYvfGzZYXniEJRJkDtxsKn0UrhS1e232Y5wPLkqD2gq
	MVdMPbu/6v9XFRcvNhIBG5Qojq8jW6h6/RDXnBGpUVQ5ZTl/9CEl0BYuIB8iFCAyR3JLC0K8y+O
	iiBN3GyDNzjae9oq2gmWd4EuShIek5U7fTTSfUn477MfVaM0V2of2FT4B8pkFvMWbJpb1+ppVIC
	0lXr66VU4ifyLvi9mCvXX3Kmq6aoZYXebJhkVa/yJ5kv34g66O8TFqtUZ1EXUqkeixwcauz8mgF
	pOVV4vN6cfJ6UkTs2qg4isYG9xXXkRoy6iuo62aaiUiTGsdYl25noRONBL+xjxZZ0sKRcaz9X9q
	rVBrbry9mZDqspqfZfmSt/kxZlVO6C6o9w==
X-Received: by 2002:a05:6a20:748b:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-4156261e0a1mr8951682637.59.1796613813589;
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12336d2cbsm4479254a12.0.2026.12.06.19.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: sashiko-bot@kernel.org,
	miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v5 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Mon,  7 Dec 2026 11:23:28 +0800
Message-Id: <20261207032328.1846420-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-253154@kernel.org>
References: <sashiko-outbox-253154@kernel.org>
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

Hi Sashiko, Miquel,

Thank you for the three reviews of this revision.

On the uncapped bounce buffer size, the history of this bound
is: v4 clamped the request to KMALLOC_MAX_SIZE, mirroring what
mtd_kmalloc_up_to() does.  Sashiko's v4 review pointed out that
this value is page-size dependent (4 MiB with 4 KiB pages, up
to 512 MiB with 64 KiB pages), which made the clamp both
unpredictable and ineffective where it mattered, and it
silently shrank large requests, contradicting the series'
no-degradation contract -- so I removed it in v5.  The new
review correctly points out that fully uncapped is not a good
place to land either: a userspace read() can now pin a
device-sized, unaccounted vmalloc buffer per syscall.

I do not have a good idea for where this bound should sit, if
anywhere, so I would like to hear your advice here, Miquel.

On the remaining findings: the missing size backoff and the
sub-page __GFP_NORETRY behaviour are the design agreed during
the RFC rounds -- an allocation failure is reported as -ENOMEM
rather than silently shrinking the buffer, and __GFP_NORETRY
keeps a trivial read() from invoking the OOM killer -- and I
intend to keep them.

The __GFP_ACCOUNT suggestion is a good one and will be folded
into the next revision: with it, the bounce buffer is charged
to the requesting cgroup.

Ping
