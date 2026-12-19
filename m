Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711779;
	b=CabcYT9d+0D4mo9gMccYMI2+CRMab5IHJ6bsoxUmXpCM/TquykVZxiHIWVYhb9uir8qi
	 dQF8/emr/eibfqRwVLD6IGAVK5t+KO4hElmndSGjR1Un5j9HhpxTpuXlTtrhBLQg+ngeM
	 t54Fjn6goGPu8wnPPxbljMGuwlwNHn8gpJvE03a/T8z+8yVzwjY9sRfNX3BATrwKWTqtv
	 EV7LdA4hK2A8VVQjQ9H6QHID7KuvRLQQCTJH3UCxggmp3Dxbb1erqJhd7Pd0eEcMypVZw
	 Xdhh05/KoYCc9XfiKIfKiTDvPkPuw1RRJD/frv/82OZNBeXiGqelbbncyI9YgXdn0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
	b=0XXyEVT3fddXDhIf2wpn9j9T1XVa1XDzN7l10TQ9v04EINyNC3pUNn+BVviUCJl4Tktx
	 0A14GnWyyv+WB9ROp/tcQC830jBHSQvyHwWAiCL5YbhRVjhdrxz33siJttMlNtpKZxUfx
	 UcOgGj6Ht5jiah/RdqroJBpGHD27iT5dJ3Jv7Io8buju96Xux9zIwqKOKFcstjeiCD8eD
	 AzcyXh5c5kPRl+7pKDHQAUUpBVfpM5nS8VvY9A7zgrTtrE+vt6H0D+e5ShM1dtkVEjHv4
	 f4ctvAGLOqwslNYTn/BmbX2h9UPn7NQz8+AToQwyFXmM6SA/e893psEmjYAwvXR/FAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE345606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE345606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3869773a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711777; x=1798316577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=jwUYUkUoVFa9lig6asBHUk5Vq2hQTdnt0p0UjnfEE3IzeFEUnKBw+El4N9ltiRHNHZ
         aF+tXSy87V+ka2lELrdNnvCi9+tsI5ZTv8g9QkUy5Po2E8pXgcQ1QxDboqrcpMs9Rw52
         zR7EJi6LJSjS9u2eQZvngsSYMv3lE54qkX+SS/db5uJ1+VBbHFs0ixbxoVXXMHbpf9L8
         St5TZTJCtFRxw4aniSO5EI+7QqQYmA/KhNAQz+5CtliEzup5Iveph7MEj4ByBood8Cxc
         JlTSPXrLJJdNPtlUqmQDesRD4sRKlZcWsfkHdxdrfulTPogcz8PmjDLTm3UUSdl8lspV
         +Slw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711777; x=1798316577;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=Yu18i4J+IEjFNK5QKgWf0e1Mc803l9EMfhaKYOTszuDdDqTUCiSqkOPfWTynSCSaXZ
         rx/sK0L3gE+aLTApKqB8FJMCpZ9X8tut6zKnvN8qmzzQJ2w39iDfDFbKELlOumZDyx+f
         jSn8zlJ0LjwtfLmEdLmdjTVyKsTIoc2lVmwuYXWhrq+DTGJpU7F1MTXSTRoNwR2ivcLU
         c77Nm/rGDiq/IFVJTceHa55G2yG2EHMqSn/lJwHdpBJA4V6C9m/WAknZMtQ3GGMEGcrT
         tVGKDMCBjEFyNi7VxAVCJzypN18NvThaTJEo3knGOASgsHuLKUds0Mi/MgT4Ju9aCiYU
         9uZw==
X-Forwarded-Encrypted: i=1; AL+hErEuPN34VqFvC+fr/tgUb/0/TVUKuh5UoGFrc3j1C2l0yjUzuWfX8bvAH7XiKcbaefkYnZCCo5E/zt/vcGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYUCteGmXx1vNZvPRq8aFdSUr4Q95HkoPSfEu/EkQXqHX5FbCo
	erPt7zU3goZ9SJ2icbQ7E69n3wXR+1coqDOnPKbFX2LIlONczFEijmPOyb4VpVBAOQ==
X-Gm-Gg: AZFdTZf0Y6l0jJFjx1VCvLMKZ9ZzPvuXRonnP5jl18DzxtE/Y7B1efHOiReIjGqyiDT
	53/dd3ryEZvaRtmD69pqWV8xKnsby2ELkS7iLRrAoIvUwVwQYfyGAthJ1xAHbf1xpIiZfq0Uaez
	YyGv8ruCaxKC9hVwPFZ3U6X8MmzxQhNrFLPmzDalSHXIblh8Etz8koI34/0SBtaOMnNDyr4SgUS
	ODiiqyAuLf5lpRaaDbAXFGDSzHhs9G35rCwzTNn6xLYzdR6djp4cxlfQb/cfKd96QMpHb/RenSK
	ptPRetGefzb87WXPZo4o8y0pa0b4FwJ2XkI1N7smAUsN62DbqiuTeh7p8Y3Hbv4CIUeFefx6vQG
	11veZsVa45mYps9nLvzfAzS+S6f27U6FAieLkIlFgKJ6Fp9YpMJvg34gb4FgA29s2BqWeB73qU1
	NHBRGluS3mKctnALvlsiDfmlt7A3lpo0AE+HaDgiq04Ln/ED+KaRUbtEeE7FNN7IaAJpjN+A0+v
	F+4BBdrDl/bJ4stX4MCZTOjHqO4mWXOPJrukCt+YsxRkYrz3WjC6LWGNu04bLoxfkcv+1rtGB4L
	5qU/EiVx54sC/TVdpVQxnIW8pYw/sZE3bghLdmN+imJmrKvODJu7pjenk/L7+8u63bX0IEY+yQH
	GnRtL5xCpYs7wOWnCk2Ock4NsE7cZ7H777ldZL5rzuJLNQZMtpNnf67Ed/+Ye7AsMh5AjDxDZQs
	TdjAdL7075RhprxuLR2/DTfl+h+TnShXCUBao3LLfAYn9s/WcZg+jBHroL8KyQsRJLhPKIC7SDp
	35LU2rtfahGoF7ggxPveRfpnFw5Wuoa9lmKQxnGPXS0YoOrt9f4DzqkaPXvKvmA97AgEJ6jgO03
	FxmPUQT6qO90p5lNWvdJTbcaCnygNuUVEw==
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6ce613e50e2mr753977a12.1.1797711777100;
        Sat, 19 Dec 2026 12:22:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm632672a12.22.2026.12.19.12.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:22:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: gargaditya@linux.microsoft.com
Cc: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:22:58 +0100
Message-ID: <20261219202258.1688717-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-2-julius@bairaktaris.de> <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-12-2026 21:20, Aditya Garg wrote:
> 1) cancel_work_sync() can return false here. If netvsc_subchan_work()
>     is already running, it fails rtnl_trylock() because the caller of
>     netvsc_detach() holds RTNL, and if the cancel comes before its
>     schedule_work() requeue, that requeue is dropped and nothing was
>     pending. num_chn then stays at N with the sub channel NAPIs never
>     enabled.

Right. v3 drops to one channel when open_chn is below num_chn,
as you suggest, and names the case in the commit message:
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> 2) netvsc_xdp_set(ndev, NULL, ...) runs after num_chn is lowered to 1.
>     If an XDP program was attached while subchan_work was still pending,
>     netvsc_xdp_set() took num_chn - 1 extra references and installed it
>     on all N channels, but the detach puts it only once, so N-1
>     references leak.

Right. netvsc_subchan_work() lowers num_chn with the program installed
too: when the host grants fewer sub channels, and in its fallback to
one channel. So v3 does not reorder netvsc_detach(); instead
netvsc_drop_channels(), which every path that lowers num_chn goes
through, clears and puts the program of each channel it drops. The
order against netvsc_xdp_set() then no longer matters.

> 	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn) \
> 		netvsc_drop_channels(nvdev, 1);

v3 uses this check, after cancel_work_sync() and before
netvsc_xdp_set(), which then puts the one reference left on channel 0.

Julius
