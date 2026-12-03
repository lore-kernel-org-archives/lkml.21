Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270447;
	b=nr2lrmyy914ntwRh60spEYNhjl4hY0eI7UM6Nxa1RU866Kbf6c/sdz6wzBPrI8YchWdr
	 oJOpyQajGYCRc8Q3QSjqV9P5y0Et0NDOiXv2ZbPJfLaLSQYowsDMiE8A71KqIVcVgAd3i
	 SssEYbWI4ZmTuvdHTZFWAvpchcNMbOeI/EH4jEOVMaKaxLW3cLpVRmNyUdTVC5Eyadi34
	 issj7mqPyWP3tWJNTTVz/X1Sfwa1i+0j2VVudAVj2vAg9FeTZ/tDpOsnkv/LpNrv0GgTW
	 6zp5/nNNeI3cq8BYaFpuvAJt+1pBgzq1ls5dd9PBk55V+DocE0mMGvasqr1Ae2GBIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
	b=eyiCWgAwOwRhP2h5oEtf1Bve5tyc10J/bv7VipSe5V8jPlLxhhZTqB9tf3NRFb4GH5S7
	 CpJG89gHvU6EkJateTK3EY2ERzaYATib/cd/LBzQsp/3EeIHyol09Fde/6qYBTkMyTQYe
	 VIfgSVExsqxrtXOu4rI/SYOzXCLeTLh5SRXMzMAtgZ9R7M4wEhXOaa3C5rFMvNIh5jswB
	 JSJSuYh2m/26724QR/eCvhkqXLrC755pCR6MwhjLbCHwc5zVYW5zbh/1fb1e3mnFE0jo1
	 aOS0rcU08cPOWrz7gzC6kn42NhBH8ZzkL5saDcux764iPq3+dkBydw16VnT3KKjvBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKBovKYh;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22623606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22623606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKBovKYh
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so10072905b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270446; x=1796875246; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=JKBovKYhrfbiVmJibEqKwCEglbdZFsyLp6D04ZauLzxD5PpnbtsQl9glptjiptXP69
         TrqdP8h1fS/fQ6qUOV0SxMW9ilMPBJIzjU9YYI3tFfZPxpu63qrpBshmtD/lcT1WgqSn
         MlXudyrF0h2rdEX/u85RpmIFRJ6Du/hMkTR5s3+yg2N6kTQNWZge+H6r8MJLNOUw87/R
         alCqKogeUdFVv+9D7tOCgrknUiWzzHOt7IcSvsrr4rFC0X7AxBXFonUrTR9vJEtf015q
         sxgx49kEBsud80XEnZIDL9/chVMbQEQwtWcPG2YFF96Idk6x0zv1MgGXXyw955PAIb/8
         4Htg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270446; x=1796875246;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=Vwek+sM0P66A5lxO6e9w0msq+v7Z1qzL+yuXl1Yzwq21HzV/zmhyWehIjTg5J3owFF
         65svii68uLINSOZUb8e0BL6IO4BFAGM160I66ShG9L/gpSNUcWbjqGHqZn+Z6YT27n/D
         veBY0ZT7KrrwMBM/Jl/eIncxZaz3ucO6jhyRmWProBOveW+jnErnnSs06psVgOFjA8EZ
         nIt47dzwicDQrcxBTJdCZTdirX3WEVU+I8vRlhPIzyrd2Mhz2E5R+ZeGgn/1Iw1YZAna
         sPRtk5Rah2xx6psyiNK30GDKaLmUGyVcLtFAWtnR2+pfxhudIlT+fYEGXI9W1YAAICWH
         PCDg==
X-Forwarded-Encrypted: i=1; AL+hErGWSdAz7O1mm+SbkHe+gY346FgNoW0PyWpFJA8LaQ/B1EnNokrl/Si2P+qDMUz17bnxps61CmA6btYDZYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UAl1UuRrr1flXTvRBFgf1GNdZZl0F38UU0jlFqP1BI0cAYUgA
	KclDeCxnaOeGwlU8ADMK7NvZmVxcW0bPVMTO8YkYIA9nKVY2DYml/+vfQD2wIQ==
X-Gm-Gg: AZFdTZeeBQG1Avshu2etarNE3hP9tXBFAk4HoJR91vjExo8BX8hh7ocpfgyJD4kasyA
	dvffVdz6mMbW+C35cu0sGIg2TP63GcRCa3CdsAbLHroq5OhAfhZo3BDIRjXr9N9DEbSpJFUGd2m
	rPU3FJ1o5hACvpuyWEml7v8DOqyJ64VAGx4i3+EFXeYU0k9ELIgCd1qAJtpHBIlbeBa7QdEZHTB
	zllpCjw4+pirUsiztC0HDMmHINg5xWphV1Uw1irYTA7p409l8eiQdcnVSMW62PkrZfXWKsthTVD
	FejgORXApEPqVZtmv5DcHoqLhkq9YRTpXfJ6FKd32SkaMWRx4Kg6NqqhKFtzDVe8ITH/GmspJyV
	qRbj2WtKaKzqNFjpfQuTDc1vEiXJJruZ0kIwGb9q8mI0WNZmZM9VMYijd/JavBulzsycC9cZbaa
	FhADPoMhicEwJDOlyntXhPT3FwexHcgJo9ogEC2ZXTN3iD8gmsPPJ4v9Mo/rIuFs9o8PRvfNV1k
	eZlohVXZfMROYw4CASjXmEnp/QvMsl4+t826/IpzrQPS6kfBqxsbB2YZ/BFB4M5i9LsmphAUWJV
	AhJDj5kIwFq9QnIK26tavcKPgl7tJ071reIxjqQRWk1MFW/qFyLcsG0JKU7SmSOAamUOCCMQ6oq
	PmadSuncXV6WksSnS1Lm/ZIrHcWQRerwr0G9xoEHnf4nyG0XtaWdBJR0g
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr38207948b3a.1.1796270446029;
        Wed, 02 Dec 2026 20:00:46 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm23022108b3a.8.2026.12.02.20.00.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:00:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:00:45 +0000
Message-Id: <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 05:29 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> On 11/16/26 11:59 AM, Tiezhu Yang wrote:
>> v3:
>>    - Introduce SKIP_TESTS() as a generic utility to avoid fragile
>>      hardcoded string arrays in test runners.

Every runner still has to call it. The series changes one runner.
More than 20 objects with an arena map go through test_loader.
verifier_arena, verifier_ldsx, verifier_zext, compute_live_registers
and stream fail the same way on 3A5000:

  run_subtest()
    bpf_object__load()              creates all maps of the object
      arena_map_alloc()
        bpf_jit_supports_arena()    false without SCQ, -EOPNOTSUPP

I'm not going to accept any selftest tweaks because loongarch
doesn't support some feature.

pw-bot: cr

