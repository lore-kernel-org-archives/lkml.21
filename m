Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350463;
	b=PIYPaBD35eSeow5pYNHjFmJ82q3Fjm7azkpfOOqcvFqvW/Dio/2DIEHobeqKCBdjsvzo
	 IavvEy+NHJ8Iag+92wq/PO9knKP/ZGn1L8QNEWwlkRUNW4p0I3j/iISI1oaMdGgJb9R3F
	 2NX8209snuoYBnrd0UWc/27kNiYbOSqD7yHltik+fNQTAqmIWXBpVfpJVVyMz2LnRtB3l
	 eRazoTjQAYf8+k1Mv/H07+K94a/LOhPp9RclhVZayDaC6IaXBn9HNrEpIM5kzg2WBnT/I
	 NUeJfHonXCuFgzlXpLw7Pq6QaaLU9N2O7zT8xh7In2OGSpOr6o0dxZhfyVgIsXjqjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
	b=KLlAlWPWGckQ8yqZmRKW2i8EPGGoDyPGZj/EUa92gqEHBqxyTcgc6mDbvK3XAN7AD/FE
	 bMiOnlZ9zTeaeWf1+iyyODTpifWM/hZOk2xe079N7O2eh9u5d4rbv4edtp6/MCoZRPDSE
	 onBvKEZzVXtM/2K+8bSf/VAKWNrK/8gqXkPx9mtfUFXg2v6cwtjIAmAsuDLtpKfXDaTSY
	 ykOiFgB4gU79yGkpX2IZQHflsxZBrcCGC2Exeh9eQK2j6vbATT3qpJDTMAZakDVIC1UJL
	 2B5YHDul2ppKNyx0jMULVUxUNf+4XkiQ7hD8m2QVaWjtcyws0ch7/n1PUDhhvAyGBGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED7E606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED7E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-53ec2cc397aso485866b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350457; x=1797955257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=MXzHSnKD1WsNWz4/De/MGw47mXk9QkXhrG3k14JfBMv9txea8uuRrtdnpperTKurcR
         9F/Etiuojpyrw6k+ERWJx7unyYujHOf3aenmbMvbDIFuNhHPhXQAt8WFkQK9vC5NikZo
         jei7LK080t6dpE0iVEWaNm/YkpUTUUcWAD55e/IF8zSo1sUjKl4uIR5RmACvJXXFy3OY
         tMfcIL3vXWYQu7dBqBiE70wAbCjHB81Zlc9Dup/+Ia6o0PhplAQ7013WbelEnywmDoUg
         ylEIIqRWAH2ReUatpI3kSowA8IMbyrby5CHSVEpNHe2EjAIXFKt+LhAmOMlZ1J11z1BT
         DRlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350457; x=1797955257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=q2bCh4irvUeFAy/Zb+Wz5Y8iCGV2BQHApeOY3PpElzMKEsLpkz3tkV+vPvGnrfy/LQ
         mu+Sg1Wwn8FuquJ9wB2meEFLc53nRDRenGooJHgYn6zCeguY4JgPV0ccJkHj7Q3O8vCu
         auwVM99zEKsGNXFIWQwS9rLn8+vhuN6Lx4tFPubj2r5slxpWqqIjot8MjQcJY86Z9dh3
         sMAu7SL6BzxNCktGiYABBIjyzyXUV4e33Ky/B+fu9RISO0riftav/PjZjagSKwQxlbHa
         WSEyJfc09+MnirAQxUZwCyFJMCX3XkGoHRafWcD5nR3b5WjKmV08iCIXL4Fv9339qbPM
         pT8g==
X-Forwarded-Encrypted: i=1; AL+hErEnC/imiPJNWPPuLb7OjNl7zNyiZcNYLZAPS7QSZw8mmk20syFWZfTJWcQ4ywYNfHP6smZZWmBdDUQKmwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wll0Blm7eUGGYrPdqanafQoSOeSxSipn6T6M/NEmqPWFpHCmH
	9p5i1AZpBM1oHh5tRZcHU0sWAusKIkRSLFtCzn0G8nuydrsx+88cgNVXSQ5dQXV0B0I=
X-Gm-Gg: AZFdTZf+mJcVdxBVm3EPCYsja97HA38cEpynpK7MmBUp7E1dy8xWhKPAcf/5OD3eNhu
	MWkDZ8Ng+jdUWnbtPyGMFT5e8Q3wIStMl34i2PjD30hG/QfR66HxPWVNNLnWi3WqTexCeD5nanA
	J91Uhgx1jBIai1I+Hl24W49XfBVrrR3yNUnjFwKOToAKcV3gRv2UBBO51vAPxnRNALY3iOrs88L
	p/PwcEwYAjodpbAKBUvqaOCeXzKCyktQ47cuR7BZooMh3FdQTGdWBuWdmOB+OTMbuo3D4Bh+A0o
	2rvULEK6rUlVr1lLJoUPrLDp6J9MisrxIU3vg5eEXM3UHI4Ft3VCNRin7hxMEi0I2gJtCljiD7M
	Ah8YMli4txbKJCX2/odvDgS2XvMKo/feP5z15unRuSR6jcc0sr2eMyCewY/E2t2l0hltohZZj2k
	uevzuEdfnR6DPVlFv4WSZI7G+DsC4GqpMI0uwV5QFBhyYvNT++cm5vpWPv7NrFyl7mz5dJK82Vm
	Hr8y96Bh1wcQqJWzN7tFqW1ubZlaDN/dV+FPTpF0zSPE/YlWiV8X4cKc3ut39ndieLUHLZ2Igpc
	ipQ9nevpbMm1HCO41RfpP84HOlcUYa6gqjsX9tr9iYuyUEmg7OcgIu3jC9iplEwU+pEBsdeLkBz
	YAuJHKHc/8+G0s1T8FRiUZEyoSH/sgyYGOLEcS2QRfpP9J1I=
X-Received: by 2002:a05:6808:5395:b0:4d6:90d3:e183 with SMTP id 5614622812f47-57fedd409aamr9774695b6e.44.1797350457084;
        Tue, 15 Dec 2026 08:00:57 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm1494568b6e.12.2026.12.15.08.00.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:00:55 -0800 (PST)
Message-ID: <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
Date: Tue, 15 Dec 2026 09:00:54 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:19 AM, Bradley Morgan wrote:
> Thank you, so so so sooo much for trying my series and deciding io_uring
> should be the home, I have one short question tho, what about rusage? Have
> you tested/accounted for that? Since it seems you've got a better rig(s)
> then me :)

It supports rusage, but if you want that with your waitid with
multishot, you need to use provided buffers for it to have a space to
attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
you don't get rusage. So yes, it's all there.

-- 
Jens Axboe
