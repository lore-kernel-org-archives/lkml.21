Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580279;
	b=xFgukvt324WHLNLGwRo+O6zF/KWezkazpUV2JGLwKfZj9NJPxjTci1Hv3vpXlBKZoqmV
	 OkwMuVO3FpKClQqAvaymQK8vH8e4wkRfsgTgg9S0KOVWXO5gS8gyLhSYvNl/Vp0fPFIUT
	 2xeo6qPopQW4J0S0JMiGFbF4pMIuLEs1QhVAn5RKBvt2HsXPl4bCqwq05zsmE2Sduo6jS
	 bsZVX11SfCO/qSmJpjC00EzJkq0oVdCQfBOwOgd15FwChIjIpcMnkezM4V0sYjfpnufAE
	 19coOfiWdlHWe/ITtrTGMIvh8AgwsSsqv66O2TPft1seDANVkQf7nFDInalmdEHXi4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
	b=cMGzPAllglSPkDXIiy7jWCBkSaqOj8RQDJkIEJztdgR0JJhB44i+qr0Ps7LdOXbbvqkb
	 PBDbWvF1/SKFkdmn2v7wf5ZhrSiojWlKm+NCfm2xvbntwnUPEZBqT1H13U+cKuKBHaTw3
	 p8/8rjucnhSfZZG4rT4c1IepPGCiesc0Fy7lb/ErVBubbUefIuwQftF9QYT+9sEMdA+Rm
	 i0wpFFAAbycPPWU1cLRR5MN0gLK6PFDdQX5C0Q+K/QD1H0kYpX2jyFh97r/JsAhqoRoWF
	 jskNF+qZP9+9ZehZ0R2OAUcYM1Cm8NNtR8NoRRJrKNYCEpaCeASIsjtjpRTaKS0EcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuO1uicN;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE39606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE39606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuO1uicN
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1157801b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580278; x=1798185078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=PuO1uicNsruRx8SxeibZ7XrWFf5G+LQP9mv7y8IIrS1hW3c9pd52gadkSL+jo1Mfdl
         ciRoNBXF/m4hOwSSRV7hb1jA6cFMC2uCPU7QHjjWnzobl3+bpXSF2aUaasZ2XseuRnPO
         aFyzkoqa1lLke/13raE2UbQhCoELcruk0NEp1Gi5lba5oUdfEkkTJMNt6KoiSmmWB9+a
         KA6XLM9Gmv0qN/dc5oFeAPHjHqicYEFd/IZBn6yoHijtC7ieU06O7xokQ70uXBq79MAa
         xK8bRwDItdX8/PLEmmsUNZrtC8d1mwJ37vCOVNOwe/5EInsHTwYophRM1Iyd1tZOeQUx
         Epdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580278; x=1798185078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=AJfeEVVI4rTZ1hC/9E+4TPdSsT0fIpqvdqZZgpdPhKqExgEIwRKYfE2lxOCnzLk+Iw
         8NqHY7c9qeeneG0r1jzhtA5nUULwL0XTjYgJOHnuf/G8oy9w0Q0rR3CawLliWBRbMhNM
         smTn+FzVpVrCoI5DVhF07xWMb16K2lFXmBHC6NCIgIs+ckubZ4a7b8IiqJ7DhrVwEJ1p
         a8cIrA4E2U9EOhHEpMbOsWPrYXtXqNMjROufaqfkLEOL9BZhW/L/CYf4xc4+1ghb3egG
         h0N+p+JGJ4g0BKuovb6GJ9Kg+xbGJXIDhMDkhbpK9Qx0e4jBVn4AKQelj+cNqhSp2Wjn
         S6KQ==
X-Forwarded-Encrypted: i=1; AL+hErGjMckd6GdiL0bXdh01mayg0ld9yxXcig5eZl7SEY5ed0NvaeuT8uqtHzs2mgS5dGhassRO1I0ZnvNg7vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxUsFWRrJSIi1So3V3ILLPM9r7ti1QrQiB49fPNLkQajcx+Efj
	lFbs/Ih7k/kdGII93VHeoKF4gN/aJ+KTFDs5UPPJXakN6hYbdtSni6/K
X-Gm-Gg: AZFdTZeTJO1lJcerxY72eMKiadznmyvSVKJZVs9qKOodg39EKcHL1m7BtNObjjKQ71p
	hCPWplXKL/0moNqoeYLVm71DQXtwxs1YdiC4dUu1x3HGyMiUwmSbAqH9/9rvkW4zHFd6o0c+RGC
	LdVCwZKwL3x3OLSY6fXmnlp4gy2Du7FqZBgkgyn+TGmzolBBM5ZVolopfeXeyDRJEikBIkmUkAy
	amVRYYlw59s2AuRL38FREaXuJQ3f7sTOGt2N/3122cyju5UVnxDb/BdYXW4TzwZoWEk60/CRAdq
	YW6Fj1I0w1uputInlpkycUmMosRK5B4Fg1RP5VmKFmLjvuopNU2KgtcLuPGhqRX0mecjYjAkckn
	WNYLedg6VoF7ZtQjnUaEaLj0/ahQ7ou6eJrHOUsIeU7oRXluKFfkr00aIncsKks9/yELjeLv/Ed
	t9+xB4Fu72Y/2vPV/WBh9mWUCjeq8jOxNCHSryIqDYsQ994stMQs68dfuTgwSoIN8Q202JMTtzF
	44mVjAYm8nnCWsPd7HT7Lx/DLksRfmyOYsjt9jQDnrFEorzAovHCdyac3w5MmTK8ifJqUyKb3sV
	9vcpdJxW/RmLWisY7R6ORdRFbBmaCHS+krrseXsfjy+EtJ/cPff78z7cD1LgmdMcB010SoY=
X-Received: by 2002:a05:6a00:22cc:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8f21308678amr3579572b3a.47.1797580277810;
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm10548842b3a.21.2026.12.17.23.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Message-ID: <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
Date: Fri, 18 Dec 2026 15:51:09 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
To: Ming Qian <ming.qian@oss.nxp.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>  	pm_runtime_put_sync(dev);
>  err_runtime_disable:
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
>  
>  	return ret;
>  }
> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>  
>  	vpu_core_remove_dbgfs_file(core);
>  	pm_runtime_disable(dev);

You can use devm_pm_runtime_enable() to simplify code in probe/remove.

Regards,
Chancel Liu

