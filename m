Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218523;
	b=rRt9ZH09cbAp3sgqMN7zzCXoeuaFs2m+wt2GEt26ZOJfuprFjoKJJaBcjlH70FbbjhX2
	 AOyYUlqSKtZ7ZfZycCxJD8waLDSfqMIgK14g76XCLvbb4uEeWEjuGMZU+cWUOdCpL/bwG
	 lVpEDGBZvfaKoEj7EAQjUsVB3iHPRzw/7ZeznoVdyT5FBfrQJdSpQwY5yrTqWm6Qfdskc
	 iiz71O+Ut2wblS/horPB07HF1MwSus+vroMCowKeMoIvyKpBe5Mbu4nQY/X00CQyxIVof
	 Zoq2oS7WKUoZQh+ivwVeRMOz3VDKU5Cbl73L/KuH2BSTHi3ByOsQpG0hEhVs5hYU6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=XAXl1TmktbuKeqAPByZ8GS2HntOSMFa6IHWcVdQYdTE=;
	b=u2F/Hw4TKE7VtZmFEvpF73B2tK8rGfp0+dP1VeO6d9q3WJXq9P5XU4aUVkxZvTlUdaUz
	 mQganrliC7Y24N+EnlSMKZW7kVZrjC2DMdME4i0dspa7hpfTHH5tXlcD4PcUWLaEEebfs
	 O9j2F9UUbFt6RAIu6Hge8z4W4xxjk3zWaHwdiwLhSnsKefDkG/wc5Fqm51za0ingFWMP2
	 Zi86cYk7fKPCBhH21zC7YmwOIlH660aDdO2RbfRU8AUMUGhHRO7HM1n0/msdNFiCfbgms
	 dgTWYg45t14RdY0pi0qnRJ2KtvRekRTYvvBgM2Ki8yHaoyBaJ4NCBSWIm1KGWPjgMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gD0c98k9;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609DA606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gD0c98k9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u+tGKTpcH4H+7A1QBpIDgsXnV63qTdltUEnxP1Edw5Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218520; v=1; x=1796823320;
 b=gD0c98k9wLQDxacThCuQCjupfuiWKl/eVkE3qNXe6GMuqgfwlCgtFoZzEkmG3umNPaDXLkim
 GJrBdsI4WINWHQS71B8KvcHoIpzPZTAxjb3S/+V6bWcoGkmeZdAYjVgsrXmk9cb+Ihl2lncLbpL
 ZNd+tl7QOA0MXKIyXoa962TA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18b55fc0c4bfb70a;
	Wed, 02 Dec 2026 13:35:20 +0000
X-Mizu-Trace-ID: 18b55fc0c4bfb70a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6279e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:35:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHE+/pMepZt/t3YxBTq49gjtXtEZ3XKONZrQqgw7vG1Je+EYbpLsAAG41z3l3P6eWdr+QquiAtZ0BFiR1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MS0lvuvwaIAUMDoAzQwq6JZgCcWC2MzTHz9NlQYSvQmB4J5mB
	vF/OMc6W8aF3NtlA7wPXmRxrJHWVaAdY1nUIys5x3HNpBUD0Kod1asDOLUvJhPw498C5VqvHjNq
	HhjrVms0IS46qBWx1Ndfencs7+4BOwJi+3NxHC1ad
X-Received: by 2002:a05:6512:3f04:b0:5bf:f1ea:16cb with SMTP id
 2adb3069b0e04-5c36ee48c39mr139757e87.4.1796218514823; Wed, 02 Dec 2026
 05:35:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:34:38 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
X-Gm-Features: Aa3M54rf92m25g4In9ERYweAbmKRSuIVclEGGeJnpesXev5K7Hs_2NaROsQjsgc
Message-ID: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Subject: Re: [PATCH v4 09/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sascha,

On Wed, 25 Nov 2026 14:40:31 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> When the linear device table exceeds the kmalloc limit, the driver
> caps the DeviceID width before allocation but keeps the original size
> for cache maintenance. On a noncoherent ITS, this cleans beyond the
> allocated table.
>
> Recalculate the size after capping the DeviceID width.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org
[...]
> diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
[...]
> @@ -594,14 +594,14 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
>          * kmalloc limits so that the system can chug along with a linear
>          * device table.
>          */
> -        sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> -        if (sz > KMALLOC_MAX_SIZE) {
> -                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
> +        if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
> +                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));

nit: the device_id_cap line only changes whitespace. Better left out
of stable fix?

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
