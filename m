Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879661;
	b=kcS2aMrGgPtEA7ydjFOUqTEQ8M6zi71PkS8PhhoyxsHXzMO2bozr4Zlndm//G9cRmibu
	 NJ9ERWDLA6fuf4NGei/rxTvIE4ZGClthpMA7Ndz4j5j95rE1/eokgRqdW6PUanRBvLh9x
	 gNlHmn29NvHprGo2TVuMee+ImwROxOjBHs28eTNOkJOjhEhJEyoiBI3r08YZq0jvQbQ5Y
	 qDi6HyI6eR5mQV3sbW+JRv3t0Bp9AYKpzYI4//l+qaagOVSrEP3xB7V9vqwQpT4V6bDPo
	 PA8rdxdc9qYXC/nuu83SmuBwW/pZBJjxMPIaslftO1oM4clQOyVlgkbifDkPJdeJ3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879661;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3q9PMl7xsaSzXWcQ0OWiq9H+IJViTdw8RUoyrNBpGyg=;
	b=UPrXH7zXrYPrhSGXxNNAP9QsT4u3kyK2sit1hbit/JLZbvjoAX2qWICIw6quVriLAZj0
	 RzqZUCKaxAYWzh8fQC20vTJknwYjrUEh9cJtewKQTfQZIzp9UuN1nLdRRIuzWkGN5g/aH
	 I77y5/3Z7ngpYsqXwbL0AUFt8f1qXr/I3xDFtyb7f5r3fi/IJZpKDNOHGq9ekqVVOmDYy
	 Wrl+S246HjgaKfjQAqY1eZOcYcZ2URmleUpnFjaA87VSuvKqg+kRRXMQMCyffmPdZmc2B
	 rXjVT76gX07UxrUL6RUADcey7USo+B0zmcO5UG6sKqe2gKD+18zReq45O+/Hd0Pcv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=AZtaPOtD;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=YQC22lK3;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BD2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=AZtaPOtD;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=YQC22lK3
DKIM-Signature: a=rsa-sha256; b=AZtaPOtDqEQp484s3HaIFu2X63Ht1l9GMeqUQrXBkFjQaEY4ZBBLhh0FJfJ5tqY40dKpp8MjACq0QG/3daceQvdGpU2MdOtyoLTu0NaFejX2sDGWJI9DEJ7CSft0x0rPVgpdMnfX+K07PaapYF6pLi2Wpfumvivv6jLI/f36qPSFWCSexW6gWIgJPSheAMU01HOVt8Zo9jH+THlouaMISs4RCEI6ODsjyXy4Vk0D1i9HrGeMo+3OdJJ+TU7kRd+mTltIDYu9oPcMk2leKp/9qw1DCG438MmqgpDp35U5TEHEvPtD7V0YbGBL4Dgx+NXNFHDw4iZdCFB9Ow6D2M+3GQ==; s=purelymail1; d=atomlin.com; v=1; bh=Y7wbsGb6KM2hJhP/gCTS6lqepoa+HQ/K3j3QyP0kI58=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=YQC22lK3L9l0sGi6h8F1KFYICFnKZgtywy7Xe69hCwrJ3XzEETXkEwSyjeoxmV5YQcXL1jGkvZ4fvZLgelmMjJXA9iU/DGQwIkKZnHwjPVQimzUsfSvcjVMemaNGPKWmXAs5CSoZLLjKmeLpqBz8d6h873a25nJIZoytgp9CDijzjNg9xZWFC2tD9Ovd8eYgv6jBsqMcESwhPoL7SkOnueK7kr4WRkn80oNTERCLoAMuGE/RvZAKcSfgnvbDj8vJRpcVxZ3dUTSGDMFgH7HfYtGQXPwGpZk7DUDaltP8/VY5iyFeWAZCeNbKUeYgUFkEjU/XWxw9PegFJ9IFUtRMWg==; s=purelymail1; d=purelymail.com; v=1; bh=Y7wbsGb6KM2hJhP/gCTS6lqepoa+HQ/K3j3QyP0kI58=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -804237289;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 05:13:57 +0000 (UTC)
Date: Thu, 10 Dec 2026 00:13:56 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Chao Huang <958028483@qq.com>
Cc: linux-modules@vger.kernel.org, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, linux-kernel@vger.kernel.org, 
	huangchao@kylinos.cn
Subject: Re: [PATCH] module: report why forced module loading is rejected
Message-ID: <djxoyv3j3jro2sxf3ncs7z6rhi6pkg74oruup6z7hhf6ttxcno@g2hiu6r4qzl3>
References: <tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_192A8A137B6CC69DDBF028C27205824BAC09@qq.com>

On Fri, Nov 27, 2026 at 11:43:17AM +0800, Chao Huang wrote:
> From: Chao Huang <huangchao@kylinos.cn>
> 
> When CONFIG_MODULE_FORCE_LOAD is disabled, try_to_force_load() returns
> -ENOEXEC without logging why the module was rejected. For example, with
> CONFIG_MODVERSIONS enabled, finit_module() with
> MODULE_INIT_IGNORE_MODVERSIONS suppresses the version sections and causes
> the module_layout version check to take this path. Users only see
> "Invalid module format" from insmod, without a diagnostic in the kernel
> log explaining the failure.
> 
> Log the module name and the supplied reason, and state that
> CONFIG_MODULE_FORCE_LOAD is not enabled before returning -ENOEXEC. This
> also diagnoses the missing vermagic and exported-symbol version paths
> that use the same helper.
> 
> Fixes: 826e4506a0ac ("Make forced module loading optional")
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>
> ---
> Testing: rebuilt the x86_64 bzImage and modules with CONFIG_MODVERSIONS=y
> and CONFIG_MODULE_FORCE_LOAD disabled, and booted the patched kernel with:
> 
>   vng --run out/arch/x86/boot/bzImage --cpus 2 --memory 2G \
>       --disable-microvm --verbose
> 
> A matching test module loaded and unloaded successfully without flags.
> finit_module() with MODULE_INIT_IGNORE_MODVERSIONS,
> MODULE_INIT_IGNORE_VERMAGIC, or both flags failed with ENOEXEC and logged
> the corresponding reason and disabled configuration option. 
> 
>  kernel/module/main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 34e0204ea37c..010b5d69e50c 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -1124,6 +1124,8 @@ int try_to_force_load(struct module *mod, const char *reason)
>  	add_taint_module(mod, TAINT_FORCED_MODULE, LOCKDEP_NOW_UNRELIABLE);
>  	return 0;
>  #else

Hi Chao,

Thank you for your suggestion.

> +	pr_err("%s: %s: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
> +	       mod->name, reason);
>  	return -ENOEXEC;
>  #endif
>  }

How about:

    pr_err("%s: %s: cannot force load: CONFIG_MODULE_FORCE_LOAD is not enabled\n",
           mod->name, reason);

I think adding "cannot force load" makes it immediately clear why
CONFIG_MODULE_FORCE_LOAD is relevant.

Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>

> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.25.1
> 
> 

Kind regards,
-- 
Aaron Tomlin
