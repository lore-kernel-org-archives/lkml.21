Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213934;
	b=nAqUh9p5XISVGp1EKT+XMVi2HFQWzPqdgs1PxtGIUuB8GK+Og2Jp30BrPTC5WU6Au6Ts
	 c4C9OplfdCOf3/rFjbgAqk1Ru77UyoWCCfm8Uy0lIxof2InEU/jG9GfOBbSTSey2lH8G8
	 ooSVmw+oukRL7XUQ9ij4kndSNtbDs135ZJRo/e2D5rJ4iJzSMk+3j8JqIpnLykjATpJb5
	 wFxHDSamrBhtzuIsENIrGK+CH/7bExYIfXe9Kvs1tYgEczsETtYfxzrJceWwtG8Xc0GsS
	 K7utNIX4UWNkA3MgPkOTb8LvbkYbMvQh6jBKw7wO0Y87vFr3wycScyiThHtdSJYIM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213934;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wq20UbE7ryp6niKeAkBuuZBv7Dn3ftiuYYj6oFh5qj0=;
	b=AU4KEmXlh7J3IWBwrO3uHerynU66I6GrRcgeMrG3uwkVwXa6YvyjUeJbT0PT08J0DYdF
	 obZ5Vy9abE0yVvh3SmiHejocoEcRIrxCkEOAAUky0KeMwY7TUOMCKvQMR2whqdA9MEJvA
	 T5o9olwM1nvhdeOuErW8Lxf/y1gsyDFCcmDJBqq4Rit9QaZYSz9R6GAxo6H+wxqaxc1/V
	 76vthLjof4jHikzadSWsFU646DJdFlcoKgOzjA/p4drGWbepNRCirSOWAAQEDUZNP+Nc9
	 TzaVmuTZUB8k3SpGNubX6WBlkdvcIwaVOlWb4sbUZC+P6t3XdqgXM16/7nSOMDkuyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UE7VTued;
	arc=none smtp.remote-ip=95.215.58.177
Received: from mta1.migadu.com (out-177.mta1.migadu.com [95.215.58.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1CC606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UE7VTued
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wq20UbE7ryp6niKeAkBuuZBv7Dn3ftiuYYj6oFh5qj0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796213931; v=1; x=1796818731;
 b=UE7VTuedNPwZEhO+9XGoviUimrN/DIY7DcfHOlM27KRJv3SKUgGpS5e9aM1HOrroSpYGrtkH
 xVon8sJX9izhOLsQcRyu+wY3BlA1XlD3TC9UcALWw3IM0MoZX5uu58zXDKKFBivr/kUfGC2S9Jc
 5sycWGzrp1m0qRxPYPmKktoo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d3feacbd44ff3230;
	Wed, 02 Dec 2026 12:18:51 +0000
X-Mizu-Trace-ID: d3feacbd44ff3230
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso5728e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:18:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGobOZu4GNz+OGOOBp98UCc+jbjfTDvmCqZtx3Ak9PkqQqy/IucVjNPZrY9ju2WzJrb2/tx5qxgz86j6sI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aeNTKMpxdWMtWMn8EN7ul5OudBdzgz1fOcGxEK+drukCAlCuq
	pRlj1pXUvN0TAD1ADwK6B2WqbeBMNOhFuOiAyeKSS/qUQ/aOX7RhmfDIyToyYnNC0Xr3izw6dCE
	ooOdH6DaKk+n5sWZ6Pw17aGCjFyJpm7hoeGon192z
X-Received: by 2002:a05:6512:33cf:b0:5c0:7c6e:4559 with SMTP id
 2adb3069b0e04-5c36e06ef8amr145634e87.9.1796213926136; Wed, 02 Dec 2026
 04:18:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-6-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-6-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 12:18:09 +0000
X-Gmail-Original-Message-ID: <CA+EHjTziWS7JALeZxDk4etAMpxw=gQfEAj-Ep-fa+mA9KM7dEg@mail.gmail.com>
X-Gm-Features: Aa3M54obXKsX8f-nlPe7fZFUGneFg1L2DbKvpa315QNBTKLIlHDsCvUETABL14A
Message-ID: <CA+EHjTziWS7JALeZxDk4etAMpxw=gQfEAj-Ep-fa+mA9KM7dEg@mail.gmail.com>
Subject: Re: [PATCH v4 06/13] irqchip/gic-v5: Honour ACPI ITS noncoherent flag
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> The ACPI ITS probe passes its noncoherent flag to
> gicv5_its_init_bases(), but the common initializer checks a DT
> property instead. For an ACPI ITS, this always selects coherent cache
> settings and skips the cache maintenance required for its tables.
>
> Use the noncoherent argument, which both firmware paths already
> supply.
>
> Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
