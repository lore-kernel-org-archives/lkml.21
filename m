Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966136;
	b=X9DQcX51IXJ6uxah1L1ZJOZ3/xsFwS/XUNemRaeGNEEu9pq0Dc/jdSzSLEe+F2PNcnZC
	 q/KcGz8yiXHOFjn+qNPgUVfFwX5Vr2GHq4ZHdO3vqawoyITfEyeSzKMdNTaWO5aPF7DM3
	 zFSahO/h62FdQe75HTwSTMTTRFh36OHCnSQFwC2/U9H9eM7ShV5kTIz86LL3NVj4+GqW3
	 bboUsIHB/iVftFbZsJKPLAvaqd/2CQEeSC6Fe5u5PVJGjccye74ZiEudTIvveqQ6tELw5
	 4WWFpI8jbKapr6gjSlWwPmhOoQN0ki7MArPSYXy/E85l3FJAtNVt4i4xIY7uAu4pQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
	b=PEaWum0Zm8E3+bAhikQtJqdpH/ZFFuHzz2Bgwp9NJbzqfTeG/WZiEQPITZm2rX5pO26T
	 8EHFcGXuuBvdOGQqSPld6HWehgvnxkQxRlGu7oMbzqyFyahQeaNd22bUCJatpTHxlWtNN
	 VwemaT9fJZEJdxmcJ9ttWVdiX/TEV5b4xhAz99UYsFi97AFddRvVvbKiPV5AfSDanuCBh
	 vub3MzmlV/PrR8r3pQkzeaZmANQQ8iFf+m5XGr/9QcGXsoZq47xe+cRSaYeGt0Bz90JcY
	 VKbNrlhBYNtWgzFbYInmIPeJSm2+qos/+GAUFHXpqGAf1yJtTl4v8Cb9araABhMF1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C85606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso591133f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966134; x=1798570934; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=rHLupOWscK3M6NOlfvSmjphA3lXLm3vQKZ4hsYwo3TUfQJvhIG7lRxVUwirizW5qhH
         fquzt+Nt+pCuvdf8mN2ZjL4kZ3DRILczDFy7TeFbAoDxXeI6l4LC4TA/R9646MqeODdq
         c+gqhWJ2TkZg1rIqoW3vSDF6IJYSNoacdz8HA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966134; x=1798570934;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=id5Jx/x0Tp/yYZ30aZ7IJyH+yQ/obm5zvSTTWwxFib6TtIUg6rPyr3onn022T2U8PN
         NJPNuqU5zXv4dFAm1LNTR6HM9UggxnE/0bg6Zxa0k2lRwhDaouBF8aPSmyB9CUi0EPVa
         pixSMG8oydRSIDKNWQeJskoEu93AvGaQUIbTtm5B2uUAcz3mo2AX5em3VCxLFRhUTXei
         YazeXUVXh2lnSIaY3AL7KTqPkm+z6Gefh9u+tC/mdPhrvcsad1dzueg/T5aHjLw2pQ4V
         TSBRN7iLjUOzoniPo1Q6mE3vRVEPVKKIL5WXeimdxC/lPqsFx0jcM/Tkgj2WveoNRtnY
         atjw==
X-Forwarded-Encrypted: i=1; AL+hErF34inh6wHL4VfFUnkF0i62Ukd/DipJFHYDuGGfzbFqVlqs8osKHsLUi4ZY+OYgzgKSRrcukZkpg2HV+Zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvVM0H2+YpXxsOFziJTfdZgc3S0mIs3r+lEQfh3hSySFtO7ntz
	GCsCP9/8Xg2M9KSyUdFLqUVkjC/Ne5HxGzJv0yz6oPodQhfAhwJuuG7nJ+KlD17xzd0=
X-Gm-Gg: AZFdTZdccbkgOe3365ubn6357j+LuPRlifUgARk9/i8oMPwyHSW26xUDd04+nRO104n
	vU0QfkV7/PgRjCnfOUoCVHI0M5vFBmmICTG1Ggp/apVeawGFbC5fNJ+g72O4XDqfTiFy2kKiPpC
	yoQGJAmyQvvlzDFdm/rxxFdL7jrcfuSv0eJ9igjNd0HIUKclwV0KWyER6Oa1V3BElEeCnVP5sKz
	47zTBGWt5ccgvRjnNuNlG8MmUeMNBEBDXMVjmZFZxdHDmOso3ZUy4t7H3pgdy9pMLabWyLhKXus
	L5keX3hqzVPDdY4x3/BQNZBAPk7VKhQnan1LX7vg32KaT+2MqAeZ78KCnmpaBj8yhOA/gOv7m20
	Z5lWgh69qcL+J1Npz4WkRDVfpENDi7G+6fSrT72+fx2pWzUOZlDI6i8h3m/AyfrfdjXKdJFgkr9
	2ROvwNim3Et6k9KPcR2e93JnajCRu9hjzCrC59i7npnpzmGG/v8QnaE+dcKpQzprIU0DhU+5TTM
	2qvjGDDNEkkRzRkodDVy1irrp+ybhEyppIr6tf00nqzlyweSFDuNuTAKuFOZ0CyDOBp2ogmraZk
	vPEiFfNUdnfAr3/u8WSl7JvF05zN4guCmn5i6VS7zrT4AjNkYswWhUhIISwKjjrBeErgBjF88C9
	44Sb6CwIP1SNUwS/PSSIGYEdYfk2LE1AFZDRf5GByHa++InR/pKjQf8TNI5eF149vCA5wYYcxgv
	wYJM54tPpAgxZpoZjt5gJ1cQB4henMza31tuBNcTzguV0skdZ6pzOiXk7YUbdQTJzhgsn9uEGiX
	egE2sCElDfSbA==
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5284094f8f.48.1797966133754;
        Tue, 22 Dec 2026 11:02:13 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm15842459f8f.6.2026.12.22.11.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:12 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:09 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayrJMW5Q2X0xQRRf@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.2804947506470647308.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.2804947506470647308.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I think you want to make this a list to avoid thehtmldocs indentation errors:

Yeah, I'll fix that for v4. Thanks!

>CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's
>keep it this way). So, let's gate this with CONFIG_SYSFS

Will do (and for kho_sysfs.o as well).

>Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
>on transitive includes.

Sounds good.

>Let's call this directly from luo_late_startup() instead of relying on
>the implicit ordering of late_initcalls for these functions. We do not
>know which one is called first.

Makes sense, I'll do that for v4.

Thanks!

Chris
