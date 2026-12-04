Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395690;
	b=LsssQqeYh+Lat6qYmTt0wgySrDhwT+UxZz+FBZGcwJn4EfcFUk2/gHDCtXmBJUEL6K9F
	 iUi0ka9bRq0CrZrtHKtFjUHvl1NPolbocnmBKrtGsaTnv1z+wfSisF7rSufq+pPmEZv8K
	 9yCkXNSsccEqSoVRkpTPqJCjebW4T+JLIHJuLxRtopPEIpqTWRvGdMILrDI34b2CkJo8B
	 V6nBjP3cOSDvfPgnel1sN9GdLImbC3x7w/QFExwvtFaMZoKmpjVExQXvPsGey/sc+vGfi
	 VdPsKddACdBgwPluqqKZ6i9hpndT3HapAZKKc9hHDsncM+p54lrgLbbEtzjEPxTK52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
	b=ZiRfdeGd6BNLBj806IkI6/dd977DpgvzIJ69T6Yt9l9pCkgTphddQgTQwdbKkGzYHALn
	 PcgjYTJfuTaOB+qaddV9l6yvweo++VfBtTUzlY1Uh3GzMWId00cZ4g7xOTwmsdv63RWAJ
	 83eVvWOqnGSg8lKhlSYvS5TuGGRhnxpGYmkN3s6sMwP3OoSEzKGH74fLhKoZH20egYa9+
	 DuK8vD6vMeDzfl9RAnercdMig5P+0FsAB1s9bM9pxe/j6iVU6ICld/nljMuBMR83CMNk4
	 T6Add7jFIbHKFrPBiYnu1ihi0H5uIEbNtQfNUsHc2XLqGDHq8cepFDhL4I/zq75PZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDu7wg9O;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0130F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0130F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDu7wg9O
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso543545a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395689; x=1797000489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
        b=CDu7wg9OF/8eyLUGSTN2aIStDwGIrUf/yiP1Nm92McdqnaIIgeNQK+X9xFTB3kDFsj
         YV+2DShjukpS8npvNU3hRmo7sHxiZtHsy8G6YUju+IyoBcDpDgCKwHQqNQocfgvLCuoS
         cpHWOsGRxg92AXEGK/OhvN3N/V7/yKAxH+mSEeRm2AmlarwtqFKzwW8cuS62Whp0G4zY
         Hsc39hVVK3/HDEggotxJhMkLjK9TFNF1e82n0PDe4rV8mdVtQTg2AU1SyJx0UzKWc8xf
         EvmcnXkMoUTFLa3K4CADLvWVH5yJYpigIJ9ItC3t3FyUt7dXQZPyTfTqMCM01nza8RGO
         w9Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395689; x=1797000489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
        b=F6MhgrizofzBqDIEfSr99LjwEc8N93+FZVrC2gUTOzIxyr2H1DYmJWRH8Ngw6uxWTI
         rqqSb1noVsM7bJv7P589AeoiUW3BT59JlZjpbVF3yePgItd2mKrWeYT50XfKcxdT2o+W
         qdbb1pfP5lwTVAs074nJde7fF2ZzQKBLa+6q34xNug5qG1OiBufmRF22ZUPUiJ6ILmcN
         h0n13WDXlY7l2/Bvv+ar60dPX2u1v0ijSyqKEZNtGPFaJiaykr3PCM/NflsRpcFfY8Ry
         ozrpFxk5nE7yowa2cA6hPQB+5d1vHtKJVagfyunJQtGw2ZrFtC6iMxmM8QHf29qv5Mwa
         h69g==
X-Forwarded-Encrypted: i=1; AL+hErFAdiLxRQBn7yiWHuPk/D5P5FML4IeSZ4vUh8HJpIEbMRmS4j1p3/iFICftofKpN8zFfAx3iB8b907LOeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDJGR2EuoB94RrUF2KfqmrfV4G+RCPsYAnUwbxT4FWhvcfKBVY
	9Nc5wOrqt5CHdzSGhR0CMyMo1eE8WTrgSmoucYn9Gj9YKiGWdWPCVyfe
X-Gm-Gg: AZFdTZfLpWI9khMf+2toPcTazsndJv1YSOWJSJ64P8r+IMbIVkH42bLzrpoI6HWDtgb
	SEkfU7xUi+nuuXv/3ca2re60HdPbelIoFQKHsfbIGeYlfz+S4+DixjqZ85fFogY7lXk7j1+PxEs
	x5UCJdX/LFjI4h4Bszk1IuTW6ztm+/XEkMxeQCiInKgfjZLQPZCUQfjbXULaSmSijfNcMqCTdYQ
	vLN0JJmjdAJXPX+cGfMXZIbonuCmX5Jxytrnn6+CuL29wA7q2wpbMY7d63L2FisH2V5SGiWqKYZ
	G4Df1BGBL2S2QHttZR3Q6CjPsGGdRTuyZcx8puXRrSt27a6QFUaSxicNKUAeVGMMO2HsjgxuTjY
	9SfMPpmTrEAjQlO21pELgGaUS7GatyJKgRs+Qdn+QwqsXdLH/gJy10+C9A6okjhgBMh66MuAO9b
	+wL7IZgOTS8uexq1mapo6tWv5xLoR0n9y1KCA1Wtp1QPnWyCSIakZNsNQ3P/x9ktkkpOiQToxMM
	YTKdKVyVmhs5CQrJaytcazJyyprDFHerUB3/f12lvHhbtKyN/PPcX6qT+4N2lMttddKpaPLRg3f
	f1mb2AyTgYf8qz/r+T5lh6gVFckv+bHAH2TO47xIGPWe7TGO9tRx
X-Received: by 2002:a17:90b:3901:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b5e06c6053mr1943077a91.65.1796395689090;
        Fri, 04 Dec 2026 06:48:09 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12358ee24sm1492642a12.11.2026.12.04.06.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:48:08 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/fake-numa: fix leak of the distance table copy on errors
Date: Fri,  4 Dec 2026 23:47:54 +0900
Message-ID: <20261204144756.1993910-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202164612.1573222-1-rppt@kernel.org>
References: <20261202164612.1573222-1-rppt@kernel.org>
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

On Wed, Dec 02, 2026 at 06:46:11PM +0200, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
>
> numa_emulation() copies the physical distance table before calling
> fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
> freed.
>
> This only happens with numa=fake= setups that fix_pxm_node_maps() already
> warns about, and leaks a single page on systems with up to 64 nodes.
>
> Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
> the errors that happen before the table is copied.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
> Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")

Looks good to me. Thank you :)

Reviewed-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Best Regards,
Sang-Heon Jeon
