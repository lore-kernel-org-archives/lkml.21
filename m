Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949539;
	b=KmVOmgAl98BdmFZ91Xuc3V/+dQ/FEFmEROoPPMb8ROeFerdRbfMIhYoMUUNRUTkqvi5L
	 HqLOl4Y1lAV9XcZfPSxzozF2xdHRWtSNwkYHf67KgtO5Pi+z5SRU6hhX/60eXM6O3Ehvp
	 diVLVM2JenLyULQJj4tmqL8rduTHQFeyW/eoHiyf49UxsVV3ZKuQUrH50GBb9YTKQ2tEm
	 LH5sBDwRwAWOJHjCAGxmHqMftKPjfbBgfJdVer9PegbS4Dol1PImzCu4UL3qM/lUqoz90
	 570HRDRDiYSLTIVtbHleXeF3ETdWdiXgVkXWFC6cyu3pCAT71bdpjAry/Uxejr9jifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949539;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
	b=2Cvs0RqDxDdp8aa3eJwcrrHLEdeI5lPcbFWmKpzq+doayjuMR7CtV6C7z5hHRFX4Hhd5
	 ZxhULFu65rjvLMXuYNxALZmmKjgKf2O5Lm659rQyMCXtSaly+mi+9oY3xQiRd7IYXQhNF
	 5u6+2fVGqhieLHJg7FuE1E29KDDX7THUyJiAWBybM4j9Iefg2Q11zXtwhSHgY2ZQ3+HLS
	 jBxLNNDLhFAOUV8zoRmYCRG8lImyO3Gsr6CQHXKosNNDF+DICtZG972GRVSPelyA7/vsg
	 2g0nsqGWTyQdbniN8huXtvrT1ZlAyI9nucMFl4ZattR4QCG6NarGI7kPg4a/0Bt6gbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aezj6wHq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lK7XB0eN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D84606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aezj6wHq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lK7XB0eN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797949537;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
	b=aezj6wHqfGfuEmkcWRXu40TOV3cV+JsNX1mqkubJkTMHTXhfl//3281ctpwwDjBB/btcFR
	q+F+rZTB5N9Cqf0Ne/n85dKYhyHluprM3FU33I4iuc/qvlJUgvOcgyquqL3vLJyFFmzAF8
	huWdU5rUbqxtPmeAu0J/rVyx6sCqGOA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-X8TzSmieN_yl6Z8DG3MZ5g-1; Tue, 22 Dec 2026 14:25:36 +0000
X-MC-Unique: X8TzSmieN_yl6Z8DG3MZ5g-1
X-Mimecast-MFC-AGG-ID: X8TzSmieN_yl6Z8DG3MZ5g_1797949535
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efa931300eso707886f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797949535; x=1798554335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
        b=lK7XB0eNXMjhNzL7Y51o7ApN+8BS0UiBeOfM8eV/BEg0aU51dJSK4JzP+Jp7Tf3k5M
         OZsnxdBbjjDooGgnLQS/VQ+qLdHxZH9doH8v2taEaiCK/ey5eEex1ldL2ANpR2FNVjb0
         OH6X5EFJYbqJ4lZZ2KuUchygFgpkSPEIH1OOsjzD92qcSdATJBQNSasGB8FE+G70WWjD
         114GsbghTdnacjtZUQklJ8VAfb5X2p58WenhweBoFH4Ki9EiMg0ytGCPVHC88CGM4hX7
         X+x72DequsWpX8PA1HbsuT/WVb6iQTvuToZ6+4keT0xMi+WuiZzh1FF0Tqj6RwFQwZXv
         Jw0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949535; x=1798554335;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzbUoBUAt0Qah2EPxLp0BYVNPF8mMh2HGtQEHUKBfPg=;
        b=wlivZvY+5ViLfaSuxG0/CwVL2jrhIRosff/z2geuV1JZUhrf8bMySDMFG4NXEqL8FH
         kOIYfIIzt38H8JjZD8PC0h06VSGuRzTss5WvJ7lKjd4jiPlb/S695KqoJfY2WvcTEOn0
         8lxs6AOTP7fLunodQ6XeWga8tMQNtT+C4tx7SlljzPg0PZhgibmV0kj0m576zYRv9wCc
         9wjz493WP1P0knxcdtAC7iVoqLOt+f+8CwGWOSpvQv2M80dRSbqPnE4EfXKtNT8I2QQ6
         0tsQKNYYh4qr76PV92QZJyLrpxCjgc71ysfUtBp7PnYY+bqgu0ZXBsD4L/+cSKYm4l+i
         PZ8w==
X-Forwarded-Encrypted: i=1; AL+hErG00y1DSwqrUsn9gefn8mqvilhl4U2xN/3WyVmYYk8baa53mQolWnd2+wRas+BmjXMC1GZh3iBPoyaj+PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9jkgITrT3L+78D1ekFnkSwPvTYPOR3fNHlhX/IkO/peCPW76p
	4cplHB9VyabZInABdFl+ornglXRpu5AA1Ouw34O99RqLHS0Ll3U42VF3Xn1UzHEHtXwFPA8Vgic
	8mO1fXiz5Oq+gnJdyFrHDN2pBuLZctix2jp7RKT7JNLLRfATlGO1WMFtza8kF6D6XVg==
X-Gm-Gg: AZFdTZfCNZOKIZ/LOWa1iC/mQLgM2+ABZc3Ij4p/gaeOyp4EHbPvl0FQrh63c3mnaBj
	Mabvpp+YnqF38A/jexoGeLeXLVLmXXFk0METwvVLq+6XayuL2tkE16zvZVpR3de1plKJJJHlsvJ
	RJLyP74fNQC8iTdvMRSKsBLptLuC4htNgNObdB/nj3e5RhFFZ+YlhU4VJxu/HRK/w8thwY1I9Wh
	tTfHksfMeYYLfbHxUYAHnKf0+hyfCrJP+wxfJHUqaH2e91ihHEfhCjK09Bkaqa8sCrC7+o/+6w1
	fs4AsmupKkxFX4rfn9r5ZPtkAOCcghHCoDKmwNFddhaHh8uIyCIRv2z0DEoRty1O05WPCEd2LnN
	AI+YoRDX35wDGyspAL1aubxYBmaxusi6XAe0cDFlfFhNvYcQdrUp/1okbFwapHZsQVue+mx5tyZ
	XPZ3MrIdxrmgxYm29HP5ZSAY8QLavq8ThTWxF4LxqCt/ixouYUU3v0dD0=
X-Received: by 2002:a05:6000:2912:b0:4f1:393d:500f with SMTP id ffacd0b85a97d-4f1393d517dmr1864042f8f.11.1797949534627;
        Tue, 22 Dec 2026 06:25:34 -0800 (PST)
X-Received: by 2002:a05:6000:2912:b0:4f1:393d:500f with SMTP id ffacd0b85a97d-4f1393d517dmr1863976f8f.11.1797949534158;
        Tue, 22 Dec 2026 06:25:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm514753f8f.43.2026.12.22.06.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:25:33 -0800 (PST)
Message-ID: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
Date: Tue, 22 Dec 2026 15:25:32 +0100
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
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and
 inet_fill_ifmcaddr()
To: netdev-bot+sashiko@kernel.org, 1045704958@qq.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
 <179754571871.3147.420313491501585220@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179754571871.3147.420313491501585220@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 23:15, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch replaces the open-coded `(x * 100UL) / HZ`
>    centisecond conversion with `jiffies_to_clock_t()`.
> 
> --
> 
> net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()
> 
> This patch changes how the IFA_CACHEINFO timestamps are computed in
> devinet.c, igmp.c and addrconf.c. The open-coded conversion
> (x - INITIAL_JIFFIES) * 100UL / HZ is replaced with jiffies_to_clock_t().
> The goal is to avoid an intermediate 32-bit overflow in the multiply on
> 32-bit architectures.
> 
>> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
>> index 1e9d988849c9e..13819fa92c83e 100644
>> --- a/net/ipv4/devinet.c
>> +++ b/net/ipv4/devinet.c
>> @@ -1677,7 +1677,7 @@ static size_t inet_nlmsg_size(void)
>>   
>>   static inline u32 cstamp_delta(unsigned long cstamp)
>>   {
>> -	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
>> +	return jiffies_to_clock_t(cstamp - INITIAL_JIFFIES);
>>   }
> 
> [Severity: Medium]
> Does this change the units of the uAPI timestamps on architectures where
> USER_HZ is not 100?

The above looks legit. Also this patch should be probably split in a
3 patches series.

/P

