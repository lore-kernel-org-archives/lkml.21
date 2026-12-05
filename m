Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466520;
	b=kRwb/iV9sCDDhUHH31jNE0QwIJXj4cSmV73q+X7V4+BJ0jWPK/Kb3w10VVV1U4LbcDgi
	 C8k+6QalBl0pQkUrz0KFjdLNUKRXXBJMFivgIklDma9a5uHvKhfLxgoc8ZwN0aRHiQkB/
	 qeK8kpIfxZ8vv2s8E4UT+kswwSEnDZ5f9GU9P2VySwQ3VHabuD4qEbm1M7eZ6YPYCNXe5
	 NOvzs9qMokr8bTiiPQlwjJUd029zwhmKI/ymUO6b0D6I3by3ZIXnK5gMfHcYmpexEOdjX
	 5Nr9a/uA6JxFQ72/5pPjVXkkXPk/TI5Ty4AyredKJg/7ctOT7ct4wCYhZxfKNZVPFiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
	b=gYpjwitpUnEq99UlSyWKQL9nam85nZb7JI2bA6ECi82I+Se1uGb4EKWXgdVlsqZyxgE/
	 s4plgT0Vg9XPuJTQGvZqLpdstzFm3HuEKFCA4tygpOhIXi5iM/ECL6jDfkG+Bo1qVg0ap
	 5Vi9VHs0HhBXyq8MuFcPkcfTJaxk83D3j7k89mwpWupc7QnItCfQ7Ju0UwxnwAYaNfPZg
	 oyVVcTBViKVmL8eaTMSSsCfHtuyvPoTWUcndcEc9Rx13HjjfnTfFRZwNxch2RVXO2jk0e
	 jpVcgTHiSw2vy18p385EBUg0ZMDsSMWo7VXI1f8+EbnYlOT0Cqlso7wLnra1WQzo9BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KvLK1OO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4D7606A688
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4D7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KvLK1OO
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a070781f63so916853b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:28:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466519; cv=none;
        d=google.com; s=arc-20260327;
        b=eseTQsGd/Sr+41p0zeWzN22gpfUGJeojcyTJ8vYepUSQp3yE/ZjcmmJVRH06Bktl86
         YbaJhGHXxPIFel1e7zedY31OBdeme96czpy6Rfc8cxAAUS8n+rUbyq+qgtXIhbTloEUS
         fsFvyAqo9k0Pc+BvGk6qpiisqXG9r7znYSrEMrlqeXh8ULexjtAilN7RFusUV2jdlMAP
         su0FKlnIhU6Ez74NS26hQdAEy9yXY8+Al0tWaHnoElu3ZxtRz4TRgim1A0XpaFQ2qdho
         f63b0HUcD9Z4/MknKquvq904tJs1+lUrpvcacMI3CfCCDYURCsumW50j7N+p1JSS+Poz
         8N2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        fh=jXI6M3+cM+tlC1ah1fe8ZhO0Qt/OACep5IFx8L+emE0=;
        b=roGyGwkmgKUuNWBUB/SP6a7Rhm34JFnHZuiy04DV2W6yFP11Fm7xo0F/x+j1KqCSDB
         04DoKXS6WyIX7MO1WCSDAuLMSx5ryqiiqmN+3PUamdGPs2zPNq5RIoREW4rmT1XRnsy7
         QgPIVFbYkb141dRhVXgyUg9iJkjSSg9VYtLACC3eNV0LRZc1PUqeD8rHVv0n69Rrvmcv
         C5LFYgiTKhTyuDnXTL6wMcoy6Zn1ReyrsS/XUOUjjTnYy1z7UxnyHp0TbyyxyA/7B25W
         eT/YqkrLnD/tLtfGuJMZTY6K9/OURcGIjMDekL8YyqEo2WW5dWV5WIzpVyEkLH1ApxdY
         JJiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466519; x=1797071319; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        b=0KvLK1OOzI2vXQC9K4gFGXhl/aA+T2SGf+fL1cFJLWQJqXxAdyfk0FTZA0L8CrcbT5
         rxTVDAIiI4lIUB4KzLL1uidFCifcB8zf+zVYKYTH713gH2R8UGSORRKSxypMewcyAVXn
         oyqHYrUYzruIf34RBgnPUwpft5Eam706epWW5FUg1s1Ke9RjS2hKQbwv5a1L10fScuwp
         lH4m9wPzastOhkZzS6aMf9gGvbIT9emaCBFU9y5hXrJfnAjIL6TM0bR1Zd2SnwaL6l0/
         hJpb34D+ougqUI/HAxpsiwNCeNazlHWGRrD6f+goeqZNnOu6kYzTzd+vAVKeJIESBBkn
         rPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466519; x=1797071319;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        b=cRPe9w2trN06spyKvfsLpnU3gE19s+wThQHXjdVGdK+pzGpdyFe9aIvqgs3F/wU9nz
         wl4ejaNXbLNdR1RcfV+GoVcEzovD90R6zKOJ4iFpOL4f/2ad36mPOC+YSrDKWVm19hh7
         cfYKu4eO0ZI4uQKoiilZJP5GUTWQbYortZdJIkvH1hJIVXUDTTh519Iwfbkh0HsUHMmo
         l3/6i0MecpYKCu6bsq/Ra3I74CPJXGunnFJILPH4kAbg0ZBQCUc+8zjPu+Oc1A7lyJdd
         544eektlBbSMUZSxu6H8txaJBYWhJDzcqHBpB1efS+0/l8UI5rsFsyjEFZQgy0ua5P7I
         fl4A==
X-Forwarded-Encrypted: i=1; AL+hErHQef3jBlRFIAZ+Tv1pY32An1kcvPHsPnfn0mT7BA8910FGpJ7Xh81CrfS8eniDrDLQuVXuploBd6Md2z8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t5Pz1Pvnd7tlUnby7F8K0iD5Z9uWXtc1HcgKPslXZQAemYYSS
	qxkf1C6HLUAxvVs52RScOOS6IX0Y3SV6BoQBinxVMM6UlK+b7InJ3Bn6r4QBfP2x7VQRftuLULv
	uu64tKtOMqjsJlfgJ95D82QckxnBq/24=
X-Gm-Gg: AZFdTZd88w8EulsfCiMM7kZfi+WIgYvmYHT3gB2tfHcw9sgYoHBSeO/fJT+dAoVksSm
	XsdTUErN9hUZ+KxyX72cJ+q6sfGQhnA8N3B7I/5ZKicr6+dS+wqap8AaPSOVhXKS23KJLJArGXR
	bf7BWJWCkvd57CXgZlIInZJb/Lima7rmmH/9MKFrN/+GfzF7UdLsu/Q+HAw0N6Eamo6R5DUUWle
	zfUH1igi3mIG2fgr2uMl9XQDnhaWEHdKqr0Uba/Dd/5FYuP4pYSZbchis4MVgC3jtRu68f0UA1t
	Qdm3fWz+O4cS1IfDD1y/u66zcAUTO0Z1CZ0EcAgfnCWCZiwU3jyV8adonpU3ns0lmzeAzaEg9mK
	9vZifeYeCXzheq0xe+CqTL8bUqr4elrc/72S8ZaHbQxmr+/hh+/ETxyZjst+6PXcygPubL+bgcY
	o1Qyi+Xcw1dKlej0IKzNpUSU7aJpiaVxf+bBq0Dq7wtr/zQk/AWK4=
X-Received: by 2002:aa7:888e:0:b0:87c:e6aa:30ec with SMTP id
 d2e1a72fcca58-8de2e2e72a7mr4303901b3a.49.1796466519072; Sat, 05 Dec 2026
 02:28:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111644.63432-1-phucduc.bui@gmail.com> <20261204111644.63432-4-phucduc.bui@gmail.com>
 <475a1771-c5ca-4e20-8344-a60df3ff39e3@amd.com>
In-Reply-To: <475a1771-c5ca-4e20-8344-a60df3ff39e3@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 17:28:27 +0700
X-Gm-Features: Aa3M54rCrJq7eqsZjNP_iUIIC-urCidFCfogwF41pSbgEd0-4E1t1xNUcuFQlkw
Message-ID: <CAABR9nF6Aft=faoog0nh8mFagpj7EvFf7=XaOhmUY3BcGKq3iw@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mukunda,

Thank you for your review.

> > Changes in v2:
> >   - Enable runtime PM before registering IRQs and components.
> >   - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.
> The kernel patch convention is "Changes since v2:" not "Changes in v2:".
> See Documentation/process/submitting-patches.rst.

I will fix the changelog format in v3.

> > +
> > +     rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
> The parent PCI driver's acp_init() already writes this register and
> re-enabling it in probe is redundant. Drop this change.

Thanks for pointing this out.

As far as I can see, acp3x_init() only runs on parent probe/resume, not
when just the DMA child is re-bound while the parent stays active. With
devm, unbind can clear ACP_EXTERNAL_INTR_ENB via the runtime suspend
callback, so the interrupt could stay disabled after re-bind.

I don't have the hardware to verify this, though. If you still think
it's not needed, I'll drop it in v3.

> > +     status = devm_snd_soc_register_component(&pdev->dev,
> > +                                              &acp3x_i2s_component,
> > +                                              NULL, 0);
> > +     if (status) {
> > +             dev_err(&pdev->dev, "Fail to register acp i2s component\n");
> > +             return -ENODEV;
> This is a pre-existing bug but since this patch touches both error
> paths, please fix it here: return status instead of -ENODEV.
> Returning a hardcoded -ENODEV throws away the real error from
> devm_request_irq() / devm_snd_soc_register_component() and makes
> failures harder to diagnose.

I have addressed this pre-existing issue in a separate patch immediately
following this one in the series:

[PATCH v2 4/9] ASoC: amd: raven: Preserve probe error codes

Best regards,
Phuc
