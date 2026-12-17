Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543952;
	b=OPhjT8Zrb2rfh4WL1Fj4vPButnku09JTXbi9sX2ay0mYEPo+1AGfinO3tDlaZYzdVMkI
	 Jg/hZU1/M1n1KYOGUIH1Mu9iNyga0kGAo9BmKSIPYZCVZVrfiAvjhkvzHbVO2ReFxVFTC
	 +aaGygFHB9diR5KBobYa1OcLHtvmJ30fh0AahKMk3rWut1uNpc6CZBpadGN2fac7dAB8M
	 K+i6k5SXcaMe2gwvCtTFtda+rKRNZbAhfWaFmAYBU2PE1MUYAJRz4hrRyiKNB0JWDNiGQ
	 0XINzy7mAVc0Ef1H18vvc42qteTj8vF14eFprm9qg/HyJXoRWPwtD1uDt6ZVSmvyJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
	b=3u/dpx32ojFWedDB3bImL0umbQdDroqDkONYMr8z9wTqhBIaM54FFmgOz0V2W9rCwckb
	 quMr1poXeS7pbB0SGTRRyW908kES9VwmTNFkjPje0OflEQ3TiYr5M1Vu5+1yR01jiA16X
	 J6AYt2VioLUv6/RAZl5itFHf2yqf+d8TQrXPQfzSZPQurr2EXqK34hswImZGbwqD+mm90
	 6ujXZi6a/hsBOVEEpIENTbezdGXR7brJygf8qYaw7SGA5dlYVRRuNrg/6LB6TUwq0eS6I
	 ZhJ+wc/fkwwiRI6WPpuwfBeMVALBwhZDMdeSqT9T5rCdxU9p3H7TEN1HYg1ZYTvd7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1+p5px7;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D38606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D38606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1+p5px7
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1144612a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543951; x=1798148751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
        b=b1+p5px7PQtn8Py6HOyGwwZWQZ0E3ZNt9QnkFeUP6Z0Br5VHHeXYKHEgu7rs466Hfl
         Ka3GPuBebS11S1VctL5y1WC9fB59Rs89uf8Fhd66xs7YqFMIXgGQ7Q0VePdt+b9nejDp
         EbJJHyA2rHN3Al1Bsxoq6ssvhjd8TqrOcIO0Vq8p7Sc6ytMQT9kbl1nhXtckXc+YL1VI
         nBggLqZrUQGMigR1kUMZ3yezJC4l7YyTz09aOrnFxGUVx2oXQ5BXXghbU5VjiZ1vOIld
         T0gPRigYhdSXJVMHFsj7boa6hdjmMAgJFX+N5quviLr2bB8pZyJ8xV6mpEUOVwICLxHf
         jgZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543951; x=1798148751;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
        b=ZkNOm8hBBtOZdaxYOR1wGrDLh2whwH6t/y9D/bwSpJdT4JA2xCEA5d2H1Y0MekPLt1
         aUQoTegLEz71P5rmidiwL3fgLP+6InDaX/3Cu8u3UjAihLa73YDvKCGcFJ95xOJGpg8f
         l0hi3YwGmnTNUmrNnNuO3dVwK0vmnKX/ITdQ7kZpUE9uU3Tlj9x36FT7BbkqeNPN/KNy
         IYXDwvfgrT0LFL14Q0kylMTfY6GAcXucZy4iOqMi1RxN5JrpyOj01RM9nepixbjfkhom
         9rub8DskRcsQPRxAvq85ia9V3C8HDivbZSnEU2g0SBC+VKz1F5CfdP+2eTk0SqQ2Etqz
         z56w==
X-Forwarded-Encrypted: i=1; AL+hErG9R9SWKSreDE1mp9dFxUVOBCcOhlmqZfYN0wFGmeOI3dHGZYogm+JtHOSZ8mVZ5XbZAfLpU3Uxih7pc08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPpx9hUP4Rk2amy43xVt8qnL2CgdaCEu0kXgor+Lq6WFaMPJRg
	2xSwb0qIXUW5O/L8KTuVOGGZ03DcF3xq0JlVxG/ZxtqJxiaeglnYbqSxM2h7npvgpaWJvNpso99
	ZKC8t9QzLNJVIvhEuv7d0ZAzGpdl5cYHIFA==
X-Received: from pjbgx20.prod.google.com ([2002:a17:90b:1254:b0:3b3:f708:e538])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr2459511a91.27.1797543950727;
 Thu, 17 Dec 2026 13:45:50 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:50 +0000
In-Reply-To: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214550.2085984-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
From: Priyank Rathod <rathodpriyank@google.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: mani@kernel.org, kwilczynski@kernel.org, jingoohan1@gmail.com, 
	lpieralisi@kernel.org, bhelgaas@google.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Tianyou,

On Thu, 17 Dec 2026 18:56:52 +0000, Jiang Tianyou wrote:
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.

Looks good to me =E2=80=94 factoring out dw_pcie_wait_atu_enable() covers b=
oth
inbound paths cleanly, and the ratelimited -EIO handling avoids log
floods on repeated config accesses.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
