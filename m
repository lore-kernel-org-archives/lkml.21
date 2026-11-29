Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925132;
	b=1Lm/AdDi9t+VGs1kFhqEU7GYQH0iHop0TifGHsLNTgnMGtYytP/9w9zH/Co/0oh0P7nO
	 cir+ae7zlAmgYEFiB/7ETbFIXZEWYKBX4ga3nUobtu1t4vhmc8LWTQnrsyzXMTqtIBL3h
	 +U2nxe0kJSMyhBVWlAbZXyii8MpOEx4f/FFpQE5ybTq7TKNRrGTIzGj0XXYTAT3YPse4Q
	 eShlzwViUWUacV6eesquuNO4mYrOQPSVUgWOC+WzTSkuyvIyTHCH+HCvKwaLSfffi+pYt
	 aPKuiYpWR3VBQSJTpwlFzAqhbCfJRqxsTlfHaZAHBeHnbtvJ5YmbC83TJKR656I9l1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
	b=Y7k+rDFda5UlpPrmV1VyDxl1cPL+FxZVKB5GUdrZad2ou8hIQ9i9xJtY2V94dgbbZGED
	 q0z1nXuk9mTrs3Grues6/kNXjsOovLiDCOFQoeuQk1UOqPyOWy352qAEMyWMX/aOr0aHb
	 nUWai9G2HBh/jM5rfdAwEt2J6SEFzdayTbQhuVzQsZt8qNheoj8hJCj/MQKBlTrPbLX1v
	 3Owz3jyyMFYtXDaZlEjwIlHZgtt0usPQsmq2/FORvzNLJQW7c0Vauk2Z93Os/LzuHntsj
	 gUjXPkpQC49oBswpYmXbCyCl2AAPk8viF5tv7s1nxxbQ7E9nvCNgrYu4UgMo6pNm8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A77606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so69941925ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925132; x=1796529932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=Ya7K1taLrMJQplaTqsGGcKPGjwdulhIJ86Gie4hbyB5hHCZgKBzq3FS9YqIX9Shmli
         gOhgm6bLEosX0VG+x4P+SGsm/fvrCm7yUV0z4M0v9yf3UuMmDXUcs3RQrLKJx5+x5REt
         lBNyNXha2ososWG9ysyMOygncR8T/15kQGo/I7NWK+DIXzNbEUje8Zcl6RuXU5ZhjCHM
         UCFQqheIKxXccvaJ4tz0EasNFiHZxMhInRkj1BDViC07ZZtZdkye/p6F5Tc1jnFTYjlG
         VBAzsAR8/rimuEmA30N6L2urtQ6A9mT+9dfT02XU85UgtGqMPy1nDkY/WjlewXBkQwKT
         EKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925132; x=1796529932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=h1YSJc7Uf64yTww2SMNkRb90j9oTK4atK5T3oon4vFO9bV0dQmLRy3ZqzOLb6o/5no
         iLc/KHuVsx4fBDyI+DiwILaG5GWguicichVfCsX13D2fj3tm0irNwsqjH8Uojpmym6YZ
         gFeUx0hW6LtXd5YjA0lVxPCiHDXOC9pwPIuD4P92gnpY5hH1b6CyGMnloDQ89THdX33l
         XQOYXb7wa/roGTd5vzUsjs1PqAwIp8LRmByCmUH29uIrcVbiSn757C2bbtuQW9HFQfGr
         ZRElGrlkjULGhIw0cODgUan8emRctbmgwyccdxzXsbg097767BxzFsKQ6xlWfIf9gH6K
         TnVw==
X-Forwarded-Encrypted: i=1; AL+hErHm13xoQK0DGrPZS4LewOgYzE+7RnS4iZWODtpndgudWWGQvmFHSqLGcAz5akp+HfgZWovmsJDLYN3MOyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Af1XtrJft+JhKIClKOn3h+Lr1RGhiXG9m7/AUI3CP5EqkJONI
	Mk1d6RKEYpwE/N7d/++CkiDJNbjdbvPP8d+F4jdaLTn3RrY4aJNvbu7b
X-Gm-Gg: AZFdTZfkl0+uoQ1+zOkQZ4gYwg6oDaOn5wNXJnwQwGHBLbSyKrdqat2P/nl6HhTHYqq
	7sWsPwDNre2NhXyYHCvTm2DNwetOodZZj9qHFsqC3J89UCurD1l6Doan96XT09O9l/YKV+9Zy96
	IvewQMEng6CjH8Q9xzox56y5ZDcIiN/pap7wB06AunF56pLcBuqAgP6eVT9uTVN+0gKRn9TxscL
	q9+T8w7IvL4a0KQv5M4WItyMB75nh/FK7ra5VdfjLowOxvez3JFxZ+FgrGKmp+0rAHvrJqk12Cy
	sT0AYWAdQR3ANAsuRzfEg6SRXRPjIK66q4SaZzAoeaseR6iMB5qlCKYtaXhmkN8sq5coY5Jd5DJ
	kriDkktMWGXWy+/7yvcAk85VA1Vwu0yda96BvVlba0wSkua3SHf0Jy2srtMX3cDGAvkuOsEyNNx
	xunFuKGABw/sU2+MdKY7pbZPosS5F4SMeKxOiHvwEX1miuuy3+17X2rRdGz5skFRfw6mwVIyRaQ
	xlj9ftQtEfju1gRVRQV+QGheKj3ykOpXmOFGaUIwYeoPp54SMqf5oNFDkoxFd543z0Dl0yPPExq
	PLW9LtIbHaDDTY4DvOukAtvfOSo=
X-Received: by 2002:a17:903:37cc:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f04ebf86e9mr267547765ad.60.1795925131753;
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2ad2sm144401435ad.16.2026.11.28.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Date: Sun, 29 Nov 2026 12:05:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi
 support
Message-ID: <awuke71vXaYqRWnp@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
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
In-Reply-To: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:22AM +0000, GUO Ren (XuanTie) wrote:
> Add a match entry for the "csky,c900-aclint-sswi" compatible of the
> XuanTie C9XX SSWI device. It is identical to the device matched by
> the deprecated "thead,c900-aclint-sswi" compatible, so use the
> generic probe.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  drivers/irqchip/irq-aclint-sswi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
> index f48f042dccdf..9dc2b31f880c 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
>  IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> +IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> 
> -- 
> 2.43.0
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
