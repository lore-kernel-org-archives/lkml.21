Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224438;
	b=Ki2HMBxbvsqc42HrsEz3HIQT7m6hZfUoXhqLqbvcFwIatTnJfYdM5MrbMX/ULu/d2h1B
	 +6ZIOw242RwZjp8UiEdUeLL2l0sWy6MOzHI3kG776DdHskQuR7HCFWasqFt7uPmIrk48Y
	 yEtVMSB0hnZePmvuPHe632+gdbrTlHRAp/WFWFwYZCFA9SZyWsMCc6ZuYyxB4KeMmr/PS
	 RVOxM2CL0AUNnWBL3SrZMpbNGVeP/ByHAfrt5AvuYMyO31Oo4muVCSZwHrm8+4Hm3jBWV
	 7Z8z7OztWgzMAaelJZ1vMDElZHMrCk91egu4411WEWhf1MJFeMPK7N18k7c/tjzHxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lhB2mPOJpr9qOyCtjmBZarVDa3qfkw6P930d7idSsN0=;
	b=oeMP+hddd00/jW5eTGXRv99iacuaSdpAtlgWBZV91Ucj6qVAN6yls9z3Y1iVHiOC7ncS
	 ct2rQC5UEtRlZjBfLj9kHCseICOg7SYQEWRPK4FmCMSvJ4tjeWWX3rJDc2Rvkh7JkIXwp
	 /q10lLRAPCmoDl5LhaqOlmN6pSqvDAKzLYbyaOpAhByJqeUOPbVOW/btiMBxrLUu4l+9J
	 uBgVbN4jKivAb6fUUdjo5oOsb4XVR/nQ4wZDIoR7HhIPrWKIvqWWO0ODIQxy4ucB9iEZe
	 4owviQusNtHFZ0vqq9uLFP/6lfqvH+sEDXOnfWrXUfHMZW62TF6ZuplQvxC4WJ/3XOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfP4hcqM;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39467606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39467606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfP4hcqM
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso4259091a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224437; x=1796829237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhB2mPOJpr9qOyCtjmBZarVDa3qfkw6P930d7idSsN0=;
        b=rfP4hcqM8d208bqI4FfH5uiwPxNSPN9SZGG1ep6VzCwbdH9G5VU6KqXee7zf/bdt2F
         jduz3Q8tQdGEQbQs0hAnce6RHUgk7WPp2wTvOslO5kikT6jycaSXgZr7C+97kRUUjw50
         YlwIDj2pBO2IRv6Mw8z7p98da36XO9UbJMcUVUdeOGYheNVyWByH/b/+Ze2so+2K+MUr
         7bAx/dEGGojTEIUF8f+s4U7aQlTGvRLUGMVBzgkcyMWPdfSSkH0VFejGQVgX9mlwJ0yf
         CMIM3BlxbRqB7zEk+DF4BHStDxDatNPf7mH9lgLh/w/7NsKtn1b5GoYAeh3sQg19HGzY
         LoQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224437; x=1796829237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhB2mPOJpr9qOyCtjmBZarVDa3qfkw6P930d7idSsN0=;
        b=aXak4Y9OUKoYzoh1djq3SF70n9AuS6kTMPpBRzkyDy3sbNkf7CrdCzxqK7eEWl/dBR
         KepGl8iKbbq/1zLhusAIbX5YzGBoQ1PaTGCwvIDycCJ54c9wTAQwMEltONrM53vhgxd7
         zoHznZKg39UCGDgE3XASnQs1Ims6xprANAs7lvaNYhkxEVelhg/9UveFOwj+0aYM8AA2
         cEWH520ZhdZmjbS2xlF20orzgE0LdxY/45RyHHnXdYnyLB9zdyu9Quw6OOeg0PMo7Nce
         nsyuBi1Sf/l260IlOvDSowQfoqddYT6k+pKyNdj4cE9YG+MY+8Xwcf+QwyirlHuG4dVU
         qd6Q==
X-Forwarded-Encrypted: i=1; AL+hErF0incnQLYGuFnAWRfRDyPXdPVatLxwpbJJjlXH7hAtc65No/DNNERL+r1406N55HbkU+Xh8QCGVOCuIb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rUo/3JoH7RVfMlyQjI/teoaeaQZm+qlpVaZDrJqpj8pDnSJAT
	pGQBICB2aY8rPn1RNLAGeWdC919Pa9I0jXnVeQ/dsMQN/zlthLjE78s5
X-Gm-Gg: AZFdTZcyy+aabZFBfpZnWC1hG+A+sXHtwJCcNf0JXepuvhtFhW656o0MYxeN1I8Jf43
	PqJ9FFuc36BTOP/8xAJeLnFm58YVHU5QCa7sTiYp0d1NI9pWF7uv9qGnVEjTsB8zWTyOoQQU6rq
	pA0i6Ds6w4BgvJcv30qx9Eqt5ljMKN/VxPLztPjhekEktr1Ot5a33KvJ3xLtcqhw0ppCqd29NYl
	TQqf15kBK+X0Z1VtCczl01ydeINj5vFK8qr/rAb+V916onNpyMmwu4QL8V6tdaR4ibqNYVqfFaB
	3xhmOp7x/kB4HV0XrWShM0GOjjUN3auSUXAWlZFDuEi4No2AH3Zj9YKp9d/xXWUDnUs0Y6fbvs7
	BpdWjtmfA9xqnGYK/7ho72bxCUKb1ovs8fvf/su6JcAT1nip7Fs9uQNzrlsXoMF87rPv7MWJK6L
	mXt7RHY2Nh6EaIesnh7Ujuxv2v+Ty7F1kcVDsdUns++Mfsa+Jhfnf+Hw0L7/I7+ae2Xq0Etckuc
	n3sW6qKM2lb6n8xLLnr2oFn60o23LRg7h52w1f6HV7gXHeTa8UWEjjbtFQlAK6KNbkPJ6tB9Pcy
	7ZM3uhiEyMA00JuFnpQh0YncIrNm
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:7885 with SMTP id 4fb4d7f45d1cf-6ba7b468283mr24347251a12.11.1796224436326;
        Wed, 02 Dec 2026 07:13:56 -0800 (PST)
Received: from [10.10.0.155] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba7b9570e9sm14864449a12.36.2026.12.02.07.13.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:13:56 -0800 (PST)
Message-ID: <be0cdea2-c076-4845-9293-178c95b54fcb@gmail.com>
Date: Wed, 2 Dec 2026 18:13:51 +0300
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
Subject: Re: [PATCH 2/3] platform/asus: asus-wmi: Use __free(kfree) in
 asus_wmi_evaluate_method_buf()
To: Denis Benato <denis.benato@linux.dev>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
 <20261202-asus-wmi-eval-buf-v1-2-640c12d437dc@gmail.com>
 <e15170ea-7eaa-4389-b2c2-f7d47af13999@linux.dev>
Content-Language: en-US
From: Bartu Alev <bartualev@gmail.com>
In-Reply-To: <e15170ea-7eaa-4389-b2c2-f7d47af13999@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 5:45 AM, Denis Benato wrote:
> obj was assigned here, you moved it up but I can't see any reason for that,
> in fact moving it up only increase the possibility of an allocation immediately
> freed due to an error (like the return -EIO).
> 
> Move the obj __free line here.

__free(kfree) does not allocate anything and is a no-op when
output.pointer is NULL. The reason I placed it before the
ACPI_FAILURE(status) check is an ACPICA quirk in
drivers/acpi/acpica/nsxfeval.c: acpi_evaluate_object() calls
acpi_ut_initialize_buffer() (allocating return_buffer->pointer) before
acpi_ut_copy_iobject_to_eobject(). If copying fails with AE_TYPE or
AE_SUPPORT, acpi_evaluate_object() goes to cleanup_return_object without
freeing return_buffer->pointer, so output.pointer can be non-NULL on an
error return.

That said, if you and Ilpo prefer placing the __free(kfree) declaration
after the ACPI_FAILURE(status) check, i am move it down in v2.

> 
> Yeah... I think that this should be patch 1, but Ilpo might have
> a different opinion... At the same time 8 lines changes in two
> patches where half of the first patch gets dropped on the second
> looks like a bit of an overkill to me.
> 
