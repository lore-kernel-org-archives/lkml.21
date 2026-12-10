Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906882;
	b=KWI9Nf0UWGgnFdmo0HddXDl/r+xgtSBpDJtMCdbEeSdAKa8bF6KAP2v/7kqW3ojp3/q4
	 SBI3LgCnuTJeJbcHXN44QXHYO1E7EvJFzlDEoxrTEUiXqtxt83Aemuzq1PGN75Du5lZnS
	 UF/mKHh2hNENINBDBgen+fPmsX+GyPRAuPu/udnZCWFu7BkI1SZ2VsXgsVqgQbE2V1CEb
	 0sCUkXT+uj1QvwbDvrjkIjIvWmENXuyDcPpGjwWk06RWQc2e+tCEuj8cqEZIWdUFmamc2
	 wmj7FQAWXNf/4binJVWDKtm2BrnIhhJhv/pKvTOIDtYCehwK4hRsNG56SvWqguVaG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906882;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
	b=By0GtbrIRuHBw4LevIle9HcSI08jhDjnLk2NwclaQLEOZcrJIHIdQ8kwbZLPjRDArhpt
	 zxnD/DjOiGMZb5xrTj37YBmi9ihesbrM2aZvCw7JIDpqqFPxniBk2fojtA5D89REfg3/j
	 N9lfM5tc09/qOnLnlFl8Q+zvf8O5V6YmGNfaArI8U7DLEJUidxQI6tp7bBDE/SgaSRboQ
	 glp+bk31t9ObayhBEdXz2T43jvQuPUmNaAW7yrHI5UGWQjEGAHftwEHHussp2jZd99LNp
	 2JHxFaqJ6hDvLk3bt4VYP1J0Czsthfw6sRnbpeoTI/BSWXAVVjpgQvwKciKUh04ygWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DQaBDiD/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ki1TkgtA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF67A606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF67A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DQaBDiD/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ki1TkgtA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
	b=DQaBDiD/8t5n9SbS6z1VtLFR0/8Jf5S1DsoUhGEUf1l6OPJ2urbbshWBqAj8brVDQrpzOE
	0UV64UXZgNkquRtHxyJNW8q7cy/uYWlb3oOOWGZnGuyEpFAMpZGTljMgs3USh3pNSM6JrB
	fuFtDbPq7t75qV8KsF4X5tVzV1eKrOo=
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-286-wLreLbQQNHmQVeWAwxPOAA-1; Thu, 10 Dec 2026 12:47:59 +0000
X-MC-Unique: wLreLbQQNHmQVeWAwxPOAA-1
X-Mimecast-MFC-AGG-ID: wLreLbQQNHmQVeWAwxPOAA_1796906878
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6df538053fcso1654824eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796906878; x=1797511678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
        b=ki1TkgtAiS8L3r7peD9J17bS33yv17eNYs8h6Uzg+PxpGB4J7+9ndsWY5/Pw3q+PD6
         4XYuM6LFY6R4vCkmdMIHEV6IzhpHCVK849UdQQw/T14coDpZeQuoiQw50p6QZ6Qa9/1n
         Nk1Xi7EzoxzONw9sl5LNgv+bQWtNz1+yxOZH36GS9lXiihogKE/8ljYmI0KKUE6cM9pG
         WpjG0w2IrrJSJyMWHxNrcfyIH7JgFK5ouT4y1HVNcBFhcumLhzR2/Quo7h6/nxvPExJI
         YRmmxetkbljNkbWRXeQPCdHQbqhIu6K99qWi6A9FtDVmGu9GyGqGgD35d1am/bwKH5ky
         34gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906878; x=1797511678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
        b=w8tIS3uZGNqd2DImZ2YP75h3jQGPAFf5cvnFO7pRaSufBcBzI/ccv9X6buG1kiiP+8
         9fZb59rPfpuaTdFjdorldSqNpRa5A/PSwXo4k/pAUFvTWKOsMMz9H/BIibjJ2riihMPN
         DuQIiF0a1pVpH8HVFWohEJ6hBlKih6LJ0fBLDnYXbFXU4J26v0rJv+eLZ5Nz2Mji5kvd
         oZnDF37KsMLjEHevq9GIVpvDX+XkIttxcezoJkbrJG57WtwZlKk+0X/I7tApizq0dI35
         g09mVb458ixttFvmG7zg61FcIhuQK0ffbp2CViRF8iL+eQrY1F7U0Cvmn37/3VhkFjqV
         pguA==
X-Forwarded-Encrypted: i=1; AL+hErEQZay11ZFn8LHtwAX19X+pZXCBc2//Qd+amgqMjSQgA0jSKBt22VSXvX0WzhWfIk5MiqUbYgBhMcdH7f0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nN4tCZuBa6/ANolVXxtjLI7Pi24WWRMcuuSWGCXQnqqOHL5MN
	pI8FItxUlUOY2f9QDd3cD57bTUNh7oJYHF7ADgQSGIH9DbuaIxhxZPh1xe8VPyv7W312/5b+TzS
	gQZtLHM80et1EHm6cfN5Xa3lH3/3r5tQlsEEcJmFKJc3UDnQ9WdXRJHjh3wnJYP3n6g==
X-Gm-Gg: AZFdTZfn3VxqqIyPB+PstO3u8wkanWRViicYYMr/vW/TwzTsXddVDkt0erT9I6dr+58
	8nZbsNAIli94GA1xEeboXYctOANBUjKPssYrSRnpAMs4JNMM42v1pBYM8A1a7uIwotJ5MTozQ3j
	IyShxMa+lAnRlfGJ4TlVHZjXv+WQhY4r1+eipYC1S2auZsFe8RuK7gOJ2Yk5LUTVfldOAmLEphh
	j4OsPdnvZkxrQqqTVMOkmLfWMxrA9sqvXgbh5OSVyW2Ke5ma6zblEU33TOb9u837vg4hIpfYEPf
	P6YWXU9yVN+tfthZe/dxf1/NSDB8TChSMYTArluIxKdYy92zVoBO2b5ZjKiUukJx0hew3w6yo+P
	rb3TmmZzMMIZWeBp0wxixvu4HnikjqdJC9lr0dT9BUg4wTm9fTOKmoNt2eKIqpzCF2qq8jfFus2
	bmbp8YSoUPYGyYOpUKusEY7cfKjVFfhUHVpivvdnS4Z6jy
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817179eaf.73.1796906878201;
        Thu, 10 Dec 2026 04:47:58 -0800 (PST)
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817165eaf.73.1796906877804;
        Thu, 10 Dec 2026 04:47:57 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef? ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4145123fac.11.2026.12.10.04.47.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:47:56 -0800 (PST)
Message-ID: <9e433f46-5a0b-4643-aa90-bf416efa26f5@redhat.com>
Date: Thu, 10 Dec 2026 18:17:49 +0530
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
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
To: Chris Down <chris@chrisdown.name>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
 <axoOvAk5RNbx4Qly@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axoOvAk5RNbx4Qly@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Hi Chris,
On 10/12/26 8:00 am, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> +	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
>> 	isize = get_unaligned_le32(payload + payload_len - 4);
> 
> This is wrong for zstd because the size is only in the frame header:
> 
>     kexec_file(zboot): Implausible decompressed size 3460855772
> 
>> +	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>> +		return -EINVAL;
>> +	in_len -= ZBOOT_ZSTD_SIZE_LEN;
> 
> For the same reason, this cuts the end off the frame. You can probably use
> zstd_get_frame_header() and fall back to the le32 at payload + payload_len
> for older images.
Thank you for taking the time to review this! I'll get this fixed in v2.

> 
> Thanks,
> 
> Chris

-- 
Regards,
Mukesh Pilaniya

