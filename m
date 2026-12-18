Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564997;
	b=hi1kMlDfruSnzQ5ObNmKFa/tOAbZ1vvzZ3PX4nyxDiCY4UEfmz7m6sDqJ6u0jGYc6+Fl
	 bjoWwpUrWNKy5mIrrsHuabOlldY/4KM8SRfsCQzfbJXVrVr6NMENSE2XSvxm00csa8z6P
	 +dzJ/Cu5odNl1uy7OpjaKIV3j1+3T4Kdk/BUqNjLfsh/quAb+q3JT4ACUh+CE3CHbaV0V
	 v6X2gR2lFubGwfuLOudhBAal9Q4S2SjAOX7cKx9jEjG4oJPXXcVo0C9qz2v9FBswkYT8c
	 ZzRxee+bI2f6ramiQ73R13IKHiT51ABKsVszaTaaQ7HVxyh9IigvP4W30hPjMxIeiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
	b=k8knoaEf3M5c2iGEjQa4m8ngIScJsk/SNgOewWnzKOVJKuH8kdnhYpuX2jPah9xgiEy/
	 de7sFYMz8i0yzXfGguFIbu7DJBL1Ug5qiUQXNByxmo0Py5x4EGUxB+ohrwHguSi0Q0lJV
	 9hX5zT/MrPFSAPSgIw9uf9KytT29paY8N/zNRHGx1+pvEfhFoy/j/D20yvgRxd8gsTD1H
	 knizDnLFQADO8rUuqzYkPruJ4WHQNEfZoK/QxZcd5KwG7y+D2A/67E0VRHqPQrikN+X65
	 kMprqR3MGGUMD7yorDm+XF9oegLQRgtBje736Lfp7kbkhh5rTwwU4U4KhmbVpOBzTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTBE+vp3;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC070606A69F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC070606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTBE+vp3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso12768615e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564995; x=1798169795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=aTBE+vp3mfTGs5eqdNEkyYtKY3yBMarLGjoyCiFi2v8XIcyFGd8sJnKE+zHamq8abK
         KHVYsPvl5u6Y2WXHetyG9N9NYsYWrSjxVY6d/2beyDcmd7JrzyMB2lZzABBBuuihE2hq
         m2etcFQ70JaFyjFW8DIvyQr7o9cTEYwYRPVc9gDtFeOHgWhBs2CbRBCnz/3GLtHSnaVw
         JvsO3S5zo6psIeGs+O6rksm8o8u6gp0Bk6ygTzN5VBgFrhEyBghD++9xRbFDmVShdaRv
         sMlXW0BgPvjHfFelbDDca9LbE1D2RuZBn5gZ7U8DWfegaSGjRxvez9BrO2jnycZucRwl
         4A9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564995; x=1798169795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=L1Sb9efG5xdJpF1Rn44Ra9Nwy+GvY9iR9ML1XNtIqIQuYnKWNCOKpJkOGXtUdt+vPB
         as2gmYy2JjqObNnlF7Ue2q/cfvlkJUY8XOKIPIbHMNxnWWrrGXNKxV+zsNBbYLWOMcuQ
         KVDwCrWSqAewKdM9I9vbM7+eB0kjrj5s2HQhnf6nDN1jXWGa8yOy9XM5zKpZWle6Tmu8
         A9MeHpgBSem29et3a2bPqnP483lScPcx916wrpEl4a/8HZavMmS+MOrsYPTeTkvGIbiI
         Prnnq35XzBHvmHTtEs73//h269t6BLthVR95CGqaFJeJGE5HflNPcIegWeQoPSL+bFWo
         80fA==
X-Forwarded-Encrypted: i=1; AL+hErEBJK/3S6WQYPd8EchhOCLgbMnoL/9yke/xiZpla3r9nVMR/myH1IbgnUTR4+VtiMUrM78clXFVlAQfTxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELo600EHe8OApm7envpRfv+ilwEQ+SrkWT7gi4f8sa8dWjcg7j
	7rC3IgfbwsDrtw8VlcbHm86kpZKD6V1b8leeNdQ8OIUC1tWx3DOVn6rpyLjI1o+L4gY=
X-Gm-Gg: AZFdTZcy/+PoUJVTZk9BoO+BWdv17cgL0QmrV49bEJRwVFI88babCRrceCSrSiim6XU
	li99aoIBhAa9Rgkuh2ROEL0ttn3lvSuUziil5yWjXZbj8/PeLo/7dw5he6d1YetYtYyhEssP3TK
	dKmCzb2mkCrBQhwLvFWAAHJsH9SXP3UzCQAcSP1i55J9fgxron+k0kSpR/LZY5qRh97iY3fMMAF
	WXXdH3rXrsKJC/ekJT9ayGj5GKZQ/6xdv58EpnNdc0zaoqI7w5cIlgeHNzXumWj86Y4wEvhnmG1
	avu3rkv8Kpl7J0V9TxFb4sZW1d1FzUM39Wq5SYQxobWhOUvmpyU6OOsUP3FjnbZxz677t93sYPv
	Gu8QcOzGlxfTcP2XiXyTpSHxnRqlFzAK3HIkGVANS174j0s/Js+yTykgJVpJdZ365WvDvRfjAkE
	MqrLQYW48qb7Pp25Wb8ZqlcpSDw9cqrM3W4u6XXSC/RqjC25AYd0hNfXf8jR5i4Uk1JcbEr2CvR
	Wg/X6r3G4og28hVrUshth5ZjxxG7OqtcE5tOjaFIh9Imf/YFObCR/52tfnejZQQKtKrlFrMEPsE
	J9BF77tqiYlhYFAZn9CKfhkcIzNcDLrO6Rd4qVG/8a36AXY7YEIq0r8TZB3XCEqELG7RuOkPj5P
	9dSGKXX1WtMThNxxET8RhxF6+kc5eIQnC6FwbWM7HK9k9LCzR1hos6dnESB5y
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr50691365e9.17.1797564995317;
        Thu, 17 Dec 2026 19:36:35 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm84652185ad.62.2026.12.17.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:36:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:36:26 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <aySp-I25FtQi1Izj@u94a>
References: <20261216145305.510565757@linuxfoundation.org>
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
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246510
