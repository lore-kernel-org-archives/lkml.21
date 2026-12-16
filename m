Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440634;
	b=N87ForktvRSMabczb5WNAcfN69Nyt6cqO5HcODb9pQGHl2w0Dkrp9V62jmUVPmtRecaD
	 peTQkn9kJ64AYZ4Yv9boWMI2UCDQ3nnryJ831l6StgiQu/YUcdDIi4evuPiq16Y91mMJP
	 oL4FABe1CqVq2eLSR/WW9rSTzXjDadGwxLdOtz5dfXGQ4s0cHlndyK7CnamwGqnH5IRcy
	 zXv6A0EbME81IS0jTSko53O9i3Zj0PFPWlqEkboA9bvlRKSsr8ZSi1FP9JiQa9rFq8UAF
	 P9OgRvVTBCHix6E7B+2VsXLe2HgCDBwxsIkmGxR/hCcSp4DEUseUnR6mfMBEnKdr7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
	b=b6DMP8W7YeqnWGCBLuzCLbsC6oyxl4FKntne9hz9/yNqaIPk755hrkiABFf6GQqQwFeW
	 jivSED81mGnNKd1NSeJji3KjV2uOxg3LGieJqFN5R4xKtBkarFKl7Z7vdgPNvSU6+7aQt
	 I94pbIYvla2hB3P2kzmy9OouFc8ZEyuYCUbvy6Di75jlZLlzq92dsRhll01/FHWkRhPwv
	 D2E7NL73TlGgghqxqSHWex4oPQu9Ht0e88TbitRXUHa5bJMq9ZNKHqmhZfbHluvMKx+Um
	 T3EfnzY87m3Ccm66ckoPRPZEQFp9KMr2r4amUr9E79MRRHP3qFki4T7cWSz6IujS4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F185606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F185606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a86637fso13018645ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440633; x=1798045433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=f5Yy9w5VidrmOipdcN0K8dIroq/YSGjlZgic7TORkaeNySjXBf5ckffJ607x4GUhzo
         Jt9ob2DuQ2U1FGSf4Jh/7/NsFEju1VjijcTyDgrOVPlHFdu9qo3UaLwKXzUADDkVSg/p
         ITD3cfONsDb0TrmQyFAJeDqo3fUAhZ1rxIkZDo/HqECOP3zqaRn6wR5fI8f+Y+aA4kSB
         1W6Y/fGm0Itunk+AQ31Ye4EcJuNG8oq2FmJaBZyplaPK6o8XDgq3rdX2pC4yUDHgoTZP
         b+enz6AEyUn4VmFQ6OETAyiSvk6nhCjlL1cHNJGqESCjx0mOuXIMGnffCRl6XfQAX0NR
         w9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440633; x=1798045433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=KQ5MegEN2bFHtxba8GTB8uRWVaMcsNsbP6x+GRFHQ+AKLqiruPtoJX5jtmtze3UPIl
         EYFctM65Jt0DD++cEJXz7dOvGjdZlNASvyn6ja2vyBLXEYEMyX9Uxyvk6mdGxNG+9jrB
         gfjgr4+7xyHiL3h/+Pr7lMVvEwe+oUUwfiauVdwbSRpswFRWgfn8/+uLXndb8SyXvoCL
         yNmVikqqq5h3zA6wwftL5uaAWOMKZdRWgRKhlemKoiwJGQZzTk31Qck/SWLsIA2x3uTB
         Ikyb1JqhYYUzTy3hgBT8RYD8EMGnpye1ESvy5mVdqlzpB3bPDnVcDyFBW6ve3FNN8rjy
         9eQg==
X-Forwarded-Encrypted: i=1; AL+hErFLOzn5YtncXAMCs0E9A4jsgNHiRRkZ0FCNOpfHTAdWjUukdoBKgMMwXMPTvS4c/OcvkDpherxjC4CdmgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxzxMipoPuZM1eKNvBN3s7NZbmQFgSGgTBH7GsDJ5rh9CMgdN2
	Uhw+m+eQP69YRSa1/qW04v46bKEHDntbj6Oe5bjAC1MbJ8QCJmxo6r+P
X-Gm-Gg: AZFdTZdF5ifEadrY09KzBiUhd1FnokFAUBDa9kj9QeppEUjbIM6Kk+7jQhbcNzz5mta
	9sEoGIM18KcFvWZfSLA8CDqEQiKkRJyvBj1x2Bo2dLAm2cU9VBsTg/4DoFnAkhlE8xkxhE0Unaa
	YJ5+w6UhGp2ZhA/5WYhL+duA54zGGwz7lzGHFGTqhPkmbd338fzftYOA6RyzMJVkQ4p1bsTQNKf
	yQDspMzeUQOmY7+8GSfxQ/JVe5cV5pfRGsGE9FZtnD5wBEWHm+59JJ/z4RNWMnfJAXLk/NF7zce
	JMhgZdWIAzD4OalNS8TgvhpKa5AvyY+/v5HB5Ppbp+C+6wZ71boLw73pKoh4wW/nvwdCyaeZ4dV
	smkX8hNYLxUkYt7l+wfzcjVHgvSRmzGddqSzY/t3dO+JfI8O15eQMqhsMoBq/mtu7QswbmTjFWu
	hGcDKihWGpIrDCh8GCgon3bXt9B4U7dn+g6hvMcenBAw/aMNw7jqeQ50tATtn1KIhtEyFoTjhs1
	Seuv2oeTmQFW4D873BKeKrmGZFu90KUrNm1u4eNNCF4b8kYto9a0CF9Fs1bAxG12kiZlUGBhyA2
	IwWSydO5mtNjtHpIN0u+q8hvjNJC+x/nCBmK/t6OwTe7nBo=
X-Received: by 2002:a17:903:3203:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f51f635f32mr27885945ad.33.1797440633456;
        Wed, 16 Dec 2026 09:03:53 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm51033545ad.70.2026.12.16.09.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:52 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:41 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <efkrvkxggvernkvvmhn4ussj6iju55kgygxvnsp6ss24m77pah@4zwyxhhcsk75>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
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
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

The intent is to mask all TSEN interrupts while polling. The
downstream driver also writes 0xffffffff to INT_ENB [1].

I've asked SpacemiT about the polarity and am waiting for a reply.

Troy, could you or someone else at SpacemiT confirm on this thread
whether writing a 1 masks the corresponding interrupt?

[1] https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c#L46-L48

Thanks,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
