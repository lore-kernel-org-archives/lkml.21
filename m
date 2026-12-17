Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510978;
	b=uSFsyErkCV8qqn3PulJwLLDb8OJ1ZOP6vpBfJ+pXudRzCBhQhc2K1g72JjceW+W1IT1o
	 RGDpRKQDipWUVcz8sMLZ4xotGM8yNbCCWAT+XMdV9LMsfXVBCauruyBUfUOY/5J+8zNv/
	 l3O4ZUJFcQDi4ik+lgjuvBbknqoL+K8CRLWWStMpaesyD5IiKiGYzcMOToHQfZR8HVWOH
	 HnMqbBKN3h9n5aGrxFioV30azDVkwAEqm39HEHDXgjimxQjCkxJwDKb6arkvCawoB2yd0
	 7x+4We1iiUVqUatBTGIsNsAUyhefBUVFoEOhJwJWeA2qeMWvu8pywLf3VQJMuJ0QUEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
	b=NR5rriUeaH/db6xcCDgTzdvtZq+Rn9fJbNVPU9h3EEuwFhJ67igXge3NfGkdJd8ZaTE+
	 Knf5XiBViL4aG5Q1ArmYh3IwrazvfvDFMMFY5ju+M21KNCyGC9qcsizaInlhSVgyDcK6a
	 TJhIwfgN/Jw2+LdrtM8uWsl7DoxvfXk0+0r7ljVcItdF80s3NAf6tq97a4wL06+9V/2J+
	 m4US2WZsc+y7AyeB351HjK7blQYbfPtBxT7Lk9xK/woiv10VkW09F2xfGBVnJjQPFA+yY
	 haMoJi+YNYuVvDV+9v2QgRRSvrXkS5YZmpyF6mByJ5uK9uDGt3rK6uF29ykPd8JLN7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F33606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso637349c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:36:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510977; cv=none;
        d=google.com; s=arc-20260327;
        b=AyQ1cGrvwsczg/bEDqngzhdblp3L9xuu53XE4Tcz1g+aGlXgGc40Sr4xygqx67fSty
         2HMaBw1MGx3YpbC9Q56lIfyTCAAU1FlwuaV6CDrDnwKovVwR76zt7t0sNJ+bI0qgz3ME
         lBEsfHkPfJV9HlXgr+FjUBHCJbRKScnxwoX86FuiGuwNcpAlYti5pbhrCi7TDqCGOMUu
         yC1eWYrSVIdI+3/xZ2TIk/56rnIleojJ47KQUV+jqT0pnUS3vzLyyd1T3UhgxxEn3Aq/
         bVUM5YJBOzEKlIkAtnG2RwbLd7QV7W+2ishzXP81mw0Gk3Va4aicbcanCUlfUom/T6+Q
         JcLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        fh=g2HDclJJZsy0ywdvFmyFfx7RrYYVEWCCFfn0J6npdbY=;
        b=GJXxtYRiliSmDhCpw03PepZTPK6uN2vv9r9jpbiTHDLxaHghPPxEFwPs4+Yf9NL61J
         pRu0eG/k6dyPGPq/bbe7VBuV2sTumRnhO9QMv0G4gvPxjNfN/6R3HVJ5Te/sEo4/G7zq
         wcbY8CHkfG7x36vC44UqBEe71vUcoZst7UnH1N2mnPLWcKPAswycuZXKSLu4dYKr0+OC
         4BI9izLkAQNoh+huz7KrIaq4owYQs0lj2OkoPulIYHeVaad8+nSVCCK3rCn3VAQkCsbw
         5vkdgbbUUdqEGRPEK/l8FYI7SX7F9d2LBcYNvLIHUEELRjzMVFfGw2R8hZK2ADG/MhPM
         L27A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797510977; x=1798115777; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=tTvRct8G2EFU4R/NM64BhRbH37w5EvBxSLboxjcvMWdPtHDi+/b3wu9VYLnk88jB4R
         x38Na+dbaVh0VQoLn0tWWxfZK6ylwe1CpIjPSdSC5DSEW/2CVP1/tersprxbTfcxjWuf
         UoecS3DDwoZFvR2v1i+tCDgXOcNSj9jLDiI2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510977; x=1798115777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=m9PA57HfyKw5J4oLFKMrm0UEzOkReBFRVvmjQ2LPpt5kQrEErtsap2ujHd5lXtbUD2
         JSI7tIhxDRxNftWOjgyUic18wpoIhLaP5yfse10vAr/NxKG3Z8JKBHBdhz+7S2eluOxs
         bcefIO/pT6kXFFH4By8wXPcu3Ydu5G4r41Y7GtPvp25SXaTqmBJrH6eT/tkdTRKyv/X5
         Porxqvad/pNnygO67WJorpBPERvE9xEno2AoKazTtuVV4coDPHrLziMBLdy40t5uZSQp
         tPvKmMGVyVgr2dkFwcekpsoHHm180Hsj+kTeQoFTFmBEidfaYnfv06Prn1Nr4+T7dFEA
         FF9g==
X-Forwarded-Encrypted: i=1; AL+hErE8QGqCRoI1pLIQZdbNwYAvwrYNN+nBUEH2qSb7gCCthxWy1bQAUD+VvrO7K6zj5GaGZMpn2HBwzD9TwZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9CMXvm2zi/GYr1v+U3mqdypdaUY5SX50UYokgl040XY8ZGpQu
	cBoJHa+wqSNYYKDuA2MEvj86cBQJOe21KCtag2y/FKYorGxuRKvFOVbnUxiiqgm28Ymq+kk6YPW
	KYWfc2TIFrLNrhrdTVEAfXZX/l7EDUjgQrdrGbxUTfA==
X-Gm-Gg: AZFdTZeKdPa/4gwEHgiK1k1m2mEfmiiiNGg73h101/pEJEiQItYS5fo1PTVDwmd/1BT
	7PjPOMs078qn6DeS+Hk3a5hCSSRwfdXcu1tmgfu9uf0o3nA7WrQvN/3UBUFiLwfsYdTsyf6iMNj
	sIfctZ+Ar//FAsARzD0Wcvr75oiMSolPiQ+KXWKeaLGL462ZgJhJgL6sKGgeQqO+eDn4gDAbLyq
	U61DtT5sD6wBVkjP8SJSzN3MICO5CVf+Nsyv9YdZpL0y2b1nqel5qq1Y7Dzmdyo5HxBCBO3Q64R
	ekEaPN97fEW71p1zqdV48P+dMhqA4ajZCUBS29tpofEPneECLNI2Q+/93YG8C7/Mz6asapAOK/G
	NtTHqqUbgKCg3Lh2Ops5+/uDk8/DJu0ons7O2u3amsffQ1T62ysba6C6su4w=
X-Received: by 2002:a05:701a:cc5e:10b0:1b2:6b17:28e6 with SMTP id
 a92af1059eb24-1bc09e4876dmr1456159c88.9.1797510976995; Thu, 17 Dec 2026
 04:36:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122518.1587192-1-linux-dev@morknet.de>
In-Reply-To: <20261217122518.1587192-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 17 Dec 2026 21:36:05 +0900
X-Gm-Features: Aa3M54q-1VQw10YJ-2T3zKcNaZq45oVUcbRbCyGi2xWMA1hbHbW1aO0Gv3AIGDQ
Message-ID: <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
Subject: Re: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Thu, 17 Dec 2026 at 21:25, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> On Debian/Sid, systemd is the preferred init system.

Not strictly about the patch but is that usable? I gave up on debian
on these older machines because even just running apt update was
painful.
My amigas, sparc stations etc are all on buildroot.

Cheers,

Daniel
