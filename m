Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225405;
	b=Ns+f8hUx6fzdaM+plGvfyVR9k+AY7S+O0rfNPiuXOyM4pMgK/K7f3raXICSxT+r5Rboe
	 9nserfw9KXuCjPv3eHh3gsJKjWYKv7iMnoVeDsaIp1PA0TKPYmOi7osz90xtfeQkPbiYU
	 zAwV+r3tLKgEKAVgKHCeypzfO9SgaDgWaBqWM/3sKCqa2Be6RPYL3/bUb8Au9ptRlY924
	 +B5UHb3/FRIINldi6lEG0tVP8Qfql5KQdOwvbQczoYPKm0gGqkY7smkvNG2+t0YCQPDrY
	 6ExmDuRoLHpOlT9iXO+aFY27AmnIAU06d4SWcwQ3XXJEXz0jZ52edgCOMip9KHnbhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
	b=q773qgFwvmfG/OzD4+Lth8NkiRMD9L/QIpXL4AT2qKP3HQoKuuN3m9VqnMycpav9k6RL
	 X6HGkDbt8yu8Onfb95O9m0tkG/6hGvN1dX+48ZOkQOpjeY4f3w6FopLJgu+BAAuk/K/qG
	 skSB5E+bHvTtpENjhiXJO2VLBM8dYbKuEADZCGrgHZkjsqOhtUnT3caOuJ9fbYSV2Vsmb
	 rtMjXxgsc5BNWlgfcU6ZDw2cyEcGR7NJzrhLozKN+ZCixGHvrRzdQ8QRUCDb7RR+8EwNR
	 o6lLRxTILASE1dDBWfLlA6zzZmUsOy8GNzhvBIlvTKUS5wCdEjcBh4U1xOwhWp2QvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j9rtHTfS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A37606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j9rtHTfS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso33770345e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225403; x=1798830203; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=j9rtHTfSrE6QZ7df2IDzqpKQrMESxI0gV+dyC5J05Atd47aSZxhIiNLWCh8L7BB8VI
         O+5HKRcTJNeJU65T4s71bgSKpTrt4Xm48iCQmRlpefGQ2qq3aXyn3eKOerl3ar2gK1Tm
         IOar7XAecPeR+cL5nt3Pj5s0zspXq01h1R6Sc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225403; x=1798830203;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=SNBCglzynVMX1rrFLkJjdIcY1BBxLW7FpH7RfHccvo67t9Kxdk6IchK+Xd9l95kHrI
         CwDVSErgfgb2L+QOzjq7doPiwS1mx+Ry5Qmc2qu+o5iTUxkRHAV7eG/7TyJKIkM2Nq9j
         2QR4fws3yw8N4dxEXEuUInhrAGeD+TBQc7UTS0Tu1txvX2kT9Z3Id9dIK49mE89e6SMU
         CHzklKhKWhDsX9sDgfzrvnKpm+20ySEvwBnVLxfb9IOX553rAxK3QMqN1+KYkdQ9gvn0
         MEushv5rGXhJB2FO53AahKt4ypPihlGpFVBUmS2cCGFbpux3YWz9UYOKBmelbtq3nAHq
         0OmA==
X-Forwarded-Encrypted: i=1; AL+hErF/RCaxtwI/4Jzk0GmSZNaKNp5RKAjd5L0P3xAQk0VsZ4urN/+rXwEl39vPGx243DkbRvpT99nEG2SQJjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPUI73aFVatCrzVjbBlkNIwxDVuB3BIqQGSAm3CsnlAjVTTd8c
	HpsaUeFz9a3oR4bMDLZx7KQRxs6NRsleb+e4Mf7rDFmaAawPlF47dk28+b76pnN7MdA=
X-Gm-Gg: AZFdTZcJ0rcGBp/QY8W2BOGU5amRrnaR5NalhRT4Yx2mALqBs87Z3uN8qYY51wtBkMu
	LqjIOljYgl/77FVOUsPb28KMBVYVJeBnDsrzFjpGtL+MMaP+/rExk7C+DZ6ap8IxItvjEcc+J7p
	/aRRhBpENMcFXe0Pozhjw/wAYyZApmnL+arHoqJ4PMVlMZJrclJWoC6bPN56/8LbvJVczVRBI9K
	0K2nv5QhuA5zWT8BQXKvdUAqiov0+IOPuzBXdOsj7AVlw6LtZhkMIR2Rp0uCh4Omdmhzp++cCvo
	q3bZa86HCBWtrR74T3W6AkybSTmUeYPhIjGuX0LF1XKp4+cpVt7pQ6Gk/Pz0balak2KTHqLYoyI
	SW2gvmfnqWi5D6lDbj7vg15//UpnqVLEPG488B68+uWg+aFMVJbuwTfsBuIGbL+Cz22rLxYP3YJ
	cxHhTlMf2XR7qNwbSJOieIUpvB6KYFkpNmjNy9mbiyymRsfFg4SOehuuHgt/IFlPZFCwqWYOwHL
	BrqdS0aEgW/Hk6pVIUcqZ7QpmWxrBdv5cs3pDaaKf2YaRJeNF1C01mqsLsKSpPodWLpzVWoRxJ0
	wbCbc+JeLunHAZHicJqNdnNmgJmcbDiQqBDYlCTtB9QVoA/FhYtlrw57fQjZ92Uoml+Z8kJ1WqD
	YKiGR+dRLwLyGq2ugPLBNDaTELVa7aeyBRNnG51ZU6e0sS8grHj0HsiPOUCd08Xp+GfDxrzfl1K
	M8RMjcYW3ixcNo8B0/B07A43IxjAwVtS8yIjl7lmB+NmMge8U8eyNJ6soxdzTHG07rKX6jRi2br
	ITCnmZwVDCwybaNvvimRresC+aydA==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr210514515e9.18.1798225403105;
        Fri, 25 Dec 2026 11:03:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40610549f8f.58.2026.12.25.11.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:03:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:03:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
	devicetree@vger.kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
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
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Thanks, these look good. I reproduced each of these and have verified that
this series fixes them.

As an aside, this isn't necessarily something for this series to fix, but
stale properties can also get in through kexec_load() as far as I can tell
since userspace supplies the device tree there.

On arm after kexec -s in my tests doing kexec -c from the second kernel
ends up passing both properties on, and the third kernel then oopses in
__kho_radix_walk_tree() during early boot.

By comparison it booted fine when I removed the two properties from the DTB
first, so maybe that's something to think about as a followup.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
