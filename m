Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219507;
	b=wxU0R1E3hsluIAGCvUb/0jUyrZfTjgK2hKcEnIeW9xGZaxljVCi8XbSPIBr3fgxyg8o1
	 P3CU5rScnnOBAD4LI3lg2fc02UtZR9/5VGfVxOaNQ5ipsKiPPNquJiGEG/ZrzXLbR466o
	 PCkISsbQnKGxERvbsX+VsI/+47tDnhxgizhton4yk8LHdI2jBMkuPMbRELjf0Rnujesg/
	 pMV29bLHzT/SG8CyI6JStLvf+aH230/YOYX659n6RX6kqa0H5SIm1KIoi2lsgelvGyFFf
	 N4VAPelhTBgAgISj5veCUUtgaG8GxGE0c/sOlRLaJjkzKcUcL1LkPacVG/LecIXpinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219507;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7162G1984IVaRIN76pb4d37EWJ5slm3IDZOMELEIRVw=;
	b=D0b4kGkDK04IiQXSwXefrINxqrf1/uEiqQ3bwodm9FbfbcAj4iBPPdnIm859elAC9yPH
	 mMLMTQDM1qZHsdDmdJVE+Y1kvumUlVqpHIZa4w6NUx5h4IegZSWIiTxE04g4QWOTsXygY
	 49AY/lyVWjz3BVIO3unV/YruTXS4obR0W9mnoWtL6yefkvDulxOnVB7vxD3sMlnnRjadB
	 leMjwk2Gsj4cmY6VyqjPGw363eCgZiJEX9/PH/HTNBrDQBLlYDrzfW+XiupzHWkSI06ra
	 ydjU3fi0+IOCTYu6Z/Dee7qNShFR6ky7q88TPbf+cvDtX060eEaxI+YkL97Ourj2tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeVYs+6I;
	arc=none smtp.remote-ip=91.218.175.119
Received: from mta0.migadu.com (out-119.mta0.migadu.com [91.218.175.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2781606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2781606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeVYs+6I
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7162G1984IVaRIN76pb4d37EWJ5slm3IDZOMELEIRVw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219504; v=1; x=1796824304;
 b=oeVYs+6IdVRhV3lvSh5qD4cKk0rE8yeN8CEjorqcB7aKhvCEuB8EIHcRP4nznTMQIM3umV1B
 NT4TmL3X6n52UEYl+6hqq5ABiNw0aCGeeYVQGGaIAS9wfxBFC9hsYoK7sQfrJ6TCMYolQ2RblVw
 aH4qwT1H8dQ+/UP5PQiM4CXk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7bf7e7838467ec29;
	Wed, 02 Dec 2026 13:51:44 +0000
X-Mizu-Trace-ID: 7bf7e7838467ec29
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6420e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:51:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEut1ke8bmH1bPu+ZkOBrK5Zl6eRymK/Zkxh6fSOeMgi14hcJO3i1aNtXCbvli6ywxIqEV4wfa38GoUiOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DdvEENn2IRBnWH6feICO6/j4QrkSI8dP1PEZcH9xIZOvVMY4F
	FYM1a8/9YJXvYLddVjYY10OLjd+8tOalPy5unpVW0VfMJRWdKTVpMwntTepUdmj/50MHyN5iacN
	R59aoXceRI73+79m1rtvTwF8pwGMEEDTHsx7crpSj
X-Received: by 2002:a05:6512:3191:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c36e1b82b0mr182523e87.12.1796219503613; Wed, 02 Dec 2026
 05:51:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-10-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-10-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:51:07 +0000
X-Gmail-Original-Message-ID: <CA+EHjTx-3C0e4cbhvuoZ2KpVrK7HA3XZTB48ohpD7T7V20Socw@mail.gmail.com>
X-Gm-Features: Aa3M54rmMo3Jp2sYoVTJNLnrVdRDVL289Ds5qLgFIqMDk2T4TNAoIPPWHaPTnyk
Message-ID: <CA+EHjTx-3C0e4cbhvuoZ2KpVrK7HA3XZTB48ohpD7T7V20Socw@mail.gmail.com>
Subject: Re: [PATCH v4 10/13] irqchip/gic-v5: Release ITS MMIO region on DT
 probe failure
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sascha,

On Wed, 25 Nov 2026 14:40:32 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> of_io_request_and_map() reserves the ITS configuration frame region.
> If ITS initialisation fails after mapping it, the error path only
> unmaps the registers and leaves the region reserved.
>
> Keep the resource description and release the region on that path.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
