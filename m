Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888627;
	b=r0q+jqmExIKv/25UvFMQw84fSe7z2/46hc4xQhsejaD26Ud+3Eo4EVNrScpKs5jHoVne
	 /GutXxb7Nb3V2Xqo2qQwtfNkUgsks/W2EXjAIBisPHDLuK0iRHq5HJ0Cdm82LAa17esxe
	 Vq+is/q2gfahH6716KaHYq8cCNRPd5255H1uKVfFGxi1vmEnYIdXhfaLBONeB5fXwXjhB
	 G2Pzu8u8GZk4kS/fI1XqwbctAsW/OEbC/wQdlAiiWroPedJni+nzPP9q4M2zSyxppXNO5
	 jJQEz7GcpuiUdR5JeFQwrPbfXnChDsQuAo/98O8Vb/Jn3dEwucIVB6DCCGSCbt1VOjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888627;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rx10yn+V57KEKodvADnRP8G7/HRmT8kyhag7nYVPFqU=;
	b=0Rnjf2tC8tDyNLruvOgut+fiUNAPwWOEmAsoiLkKF2YVm0gbhCpdmQPWzWa8VzYtQfjQ
	 75bB5cuVshfPLTsnBcwI2oO6edokuYTxkGBNy9Wm1wJJUYlSdaCM6XjHZRIAj3t9YEHuj
	 ovr9+Hb3LahUzmL1bVG5RlLWVNPhn2v07YwJZ1AMqWZMrL4TNMZC2fB7s7vuxmihP8fid
	 3NXah4Owckq93DCX1IvcJwZ9BFEQiYLkyANENtFRQaUMkCf54jewXZE0FBz8oOG3W0JdD
	 bWcY7dCrOfkIdqJTfD4RDPjgmjp9rBIxVPjY0IDRjbDWqep+PMAE4mTfYaRY6UZfMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2OBq+Il;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tFywHuR6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBED606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2OBq+Il;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tFywHuR6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796888625;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rx10yn+V57KEKodvADnRP8G7/HRmT8kyhag7nYVPFqU=;
	b=N2OBq+IlXm/othMMqHvk6gauahMTUWncfWo9gzLSCl2SpK5azBIbIJcOYpzkXh7L6Vwhzy
	pjbY6mFJ188WL81/lOAQuJXtZhyE0Cgv0IVoZY/k06xDkFC5PQOppm/rhU36f+cY0ZTzmX
	d+hleG2URPu7UeqKKBeqVjSYvshxGtk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-495-5GmmyphmPJCDzibQkssJ4A-1; Thu, 10 Dec 2026 07:43:43 +0000
X-MC-Unique: 5GmmyphmPJCDzibQkssJ4A-1
X-Mimecast-MFC-AGG-ID: 5GmmyphmPJCDzibQkssJ4A_1796888623
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49337a224a8so1249169f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796888622; x=1797493422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rx10yn+V57KEKodvADnRP8G7/HRmT8kyhag7nYVPFqU=;
        b=tFywHuR6WfNKeHxlUipGl//mQ8JG7HTS6so2Avm/bjN8WIF1baUwkpkWJs7eYHAmVZ
         P5qrbCF7u75ID88bYOg8PtXwxRoXZbF2De91vO4L/hXSfornTB/UbVEVMZWSRGpT/gOJ
         3JrKIZbSD4Negp+0gjwbuHyATxACdcnkQnxP5jahyGq6f/6jXN7d5AHsL2mbERMtyg74
         BJXH4OiTqcQ+96WbOqXTyTVUrRRP6rl+034WspHz41QkNvA5zSy2DJhD8Vn51vfo+Aub
         Ia/MpQN04+IPBZMPTuRTzPlmM//FIG9oV5D9wqxzVuXapP9wsEVmJT89TR2VYhWoj7h4
         rAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888622; x=1797493422;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx10yn+V57KEKodvADnRP8G7/HRmT8kyhag7nYVPFqU=;
        b=ewPAOF57Z1TlTqu/XaKJttC1uY6TDfjLSmxh954SyT5d9L3ZnTy72hfx88kO6AFaq3
         +d4GBOTaSxzTZPT60ZWLZqINPsTZHS6RrBEpA+liXFPrG0LCtR6lHFkwZ9IPvdahA6kQ
         ER495zcFnBfHDB8fAq25Z1xeTC2K9rCVuS8WoakCuKR2KQCrAQk7JahSvVEvNNp/CF5D
         /fI7FqFpuAn0D9GcG7pighII2F7T0krbDBQkkna3LNp+Qx4qeo7RkiALPhlpaOhBZTYZ
         HGlvJpL4gHem4/H0ECGMKavC3BnTMVRZTvSEShl3CVLHY0DXUmo0TgsrdzI9i9v7Wr6W
         Yqzg==
X-Gm-Message-State: AB4q+uHmaxeM6MlDlSwhZAFQxtL8FNXjImRQsk9vuUPuZQVryU+3R7op
	hQTSeSuRHEbwpGg6dwBxTLdAb//JNvt5Ujx22/A/baM+y4AzCSch3WIHvxLGf3GsgwQmPS1mzAe
	b21Yti11uk6WxMtckUwnysYI8Kmv92megY+WAS08s3EaFCno7BDEcjcb7ToHlP9X56A==
X-Gm-Gg: AZFdTZdxyMNHafGlVmogrWTNNHf3+Tvn3P/rfSNgSWD5kEibsiuE2zBUnnEWNCyNUFz
	2eFeluiL4G2D1TUOdwe2QNkNLR/FIO0cA8bcgrVHj5Rxe7pRVybUZQiPEpqW0Y4c9DGJ02q7sum
	J6h3H1TRve65F31uX5Mw8XaIMZtBJmAhEZDO4KZsC7GZnnTTU2KA3JECqKt5ZDAIpUGipNXOofA
	AS8CAdwgFapV7Drx/KNF/ZqAouEMmRbzqb0CJ/5JXxFlS1qrMpkhMRI70H6acftCvlUSPMDbHlD
	M/hPAXVD5HDQaja+6uIRVjnucihZQtQ9b40raSvjAz6f3ffwkLezhE6BdxUf14kGwbsmYpt1QRG
	TJGxQP7472SGH9wYGfxYIzGbfQljOsInbwVV2Li7/siupXaqSZtbe23EHsHu7L7S/SVqP3UsbSu
	OmAWyCghIXt32XoqCI2NullXUZjQgipIb+CfRaOgv7QbK+
X-Received: by 2002:a5d:5888:0:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4e04d6261f7mr8599772f8f.53.1796888622558;
        Wed, 09 Dec 2026 23:43:42 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4e04d6261f7mr8599740f8f.53.1796888622085;
        Wed, 09 Dec 2026 23:43:42 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm11648981f8f.39.2026.12.09.23.43.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:43:41 -0800 (PST)
Message-ID: <cea7d466-c50c-4215-ba73-5b4db6b6beae@redhat.com>
Date: Thu, 10 Dec 2026 08:43:40 +0100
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
Subject: Re: [PATCH net] l2tp: hold module reference for session and netlink
 ops
To: luob87709@gmail.com
Cc: linux-kernel@vger.kernel.org
References: <20261210054102.707-1-luob87709@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210054102.707-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:41, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> Pseudowire modules (l2tp_ppp, l2tp_eth) register callbacks in struct
> l2tp_session (recv_skb, session_close, show) and in l2tp_nl_cmd_ops, but
> their module lifetime is not properly pinned:
> 
> 1. l2tp_ppp takes no module reference at all for sessions created via
>     netlink (pppol2tp_session_create()) or during asynchronous
>     l2tp_session_del_work() after a PPPoL2TP socket closes. Unloading
>     l2tp_ppp while an L2TPv3 PPP session exists succeeds immediately; the
>     next tunnel teardown, debugfs read, or received packet then jumps into
>     unloaded module code and panics the kernel:
> 
>       Workqueue: l2tp l2tp_session_del_work [l2tp_core]
>       RIP: 0010:0xffffffffc002b611
>       Code: cc cc cc ... <cc> cc cc ...
>       Modules linked in: l2tp_netlink l2tp_core [last unloaded: l2tp_ppp]
> 
> 2. l2tp_eth_create() calls __module_get(THIS_MODULE) after rtnl_unlock()
>     and after l2tp_session_register(), while l2tp_eth_delete() calls
>     module_put(THIS_MODULE) from inside l2tp_eth itself. A concurrent
>     tunnel close can run l2tp_eth_delete() and module_put() before
>     __module_get() executes, underflowing the module refcount. Furthermore,
>     l2tp_netlink invokes ops->session_create() without holding a module
>     reference on the pseudowire module, so a concurrent rmmod l2tp_eth can
>     transition the module to MODULE_STATE_GOING, block in l2tp_eth_exit()
>     on genl_lock(), and unload l2tp_eth after l2tp_eth_create() calls
>     __module_get() on the dying module, leaving a live session and
>     net_device pointing into freed module text.
> 
> Fix both issues by tracking the owning pseudowire module directly:
> 
> - Add struct module *owner to struct l2tp_session, acquired via
>    try_module_get(owner) in l2tp_session_create() and released via
>    module_put(owner) in l2tp_session_free() (in l2tp_core) after
>    session_close() and all session references have completed. Remove the
>    racy __module_get()/module_put() calls from l2tp_eth.
> - Add struct module *owner to struct l2tp_nl_cmd_ops and guard
>    ops->session_create() and ops->session_delete() in l2tp_netlink with
>    try_module_get()/module_put().
> 
> Fixes: fd558d186df2 ("l2tp: Split pppol2tp patch into separate l2tp and ppp parts")
> Fixes: d9e31d17ceba ("l2tp: Add L2TP ethernet pseudowire support")
> Fixes: 309795f4bec2 ("l2tp: Add netlink control API for L2TP")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

You must re-submit cc-ing the netdev ML.

/P
