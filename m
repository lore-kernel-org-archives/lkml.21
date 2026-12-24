Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117347;
	b=YmwE0L+Eb5aE5UbjnEG7q8vTFCjoZKjq0Lyrth9m2BDIllidDRPom/eCdSrD2NIpYQQS
	 R203d4YbCFKi/qCKMJmojBu2j4j5D2NsbbBDa+MlBLEv5t6I8qoaBG5BFDOoIFlfcWzlT
	 WbR1bO2veWjhU3o8ZFNmEtbOwksN62pqYcdQXyhhXDpHPaIoaJ+Cf2y2UQ9RSiVch2qNo
	 fa/fzxLMjHMm+bQnSpowYxrthAEc2WHhl1OBZ6aJwr8rMbFtWVspnumMTbhRo4kn+YVEu
	 3YQKUXgdz5iEx2rE3j4WPiHmTJXhRlCGElE1WJXJmeKAoE1l25k/SyF+ExGdfMo1IDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
	b=P4Yo8W3wFtbSEIEljzANoJhQlalAEtTaxVqSxiOcF6O825puIZd2F5KarpIaZy64Enta
	 0vSygTBSYit1oBxfZ15wTShOLGU0TxVP1ax+nEJZmSon5YQ0zW///I5JnoOn3QTO+rBsb
	 uaeWrEgl0soWTOYdMkucVbF0XJTxP8cLHXOthv+QrBfvSgxCuwprTpfH2cHshymzHSHK7
	 6eYjVHldEL91OStrlSyi5+p10PLCGoXV5Dup1HUMUDUrK6HlSqAG3UpICx385YbFNJnzw
	 rF4cLoDGMjgoN/Thkm2KMhp2QpuZJgljqrJ7G2+LZae2s2ITeHCxlqEbTSV1PJZgBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="lkL1d3g/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878D5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lkL1d3g/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so13195145e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117346; x=1798722146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
        b=lkL1d3g/hs22qYTDD0HFrStRz1e/fMKcHfx7kdPeAdbnPmigFYaH8+w6rlTGiJ7rEH
         G3X3geOLZn+cj+tgJSeEgkbNAoEv4l/7K86DfnkC87J5BR+TeewyAGBYdnZZtUV4TzST
         QE3LO2NLCQoAQU3dlD4YU4L5dG4oho+KY6Qi82u46xcck8LyfXZ0yix5u3MyjyqxcGQh
         HHH6W/VA8zX+pbAh2+evVYpLNaOZ6/4jPE8KNSPoodKVm2Y1tK45kno6be4Nq+M9IaHI
         +WWYUnA685+lruig8cVGj21G/9U+HW9LmKDaDxwTD8Kc77X6VGwvnsJufB2U7olOEnsr
         VbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117346; x=1798722146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
        b=otSL5PRUzbIOFp8GqI44o7mRquXP76Y/KmH5LesPK5e3At7KBD4rr1WmjxQLvvmpgI
         0bp8Ct+o9hm8HSRKMFGfbS/iQhzzJjd6BW1Q1i/tMp+WbNh3/VEM0ShPfGMANpKkkqnI
         mDT5dy2PB9cte6tvykNzgrF7kd4lgp687qgWadu4vDagOaAAZarS9lGUwg5+tUYTJhpj
         U4LN7SEZa3zEBlb/OCXSX4ATWX4wGawiJ9v+V2n9sB60HEop7jiKWnUvTTZ8IPlc+e2j
         NSZQnDxL/QQWbxD9gwiNWV0Qw2N8vBLDQNNoQr2xjOemWjPF8OAWl0HQdwkzcrrmCuEu
         YHuQ==
X-Forwarded-Encrypted: i=1; AL+hErEn0usjYNch0LwJDEzGjr/32SGV5DIN4s1/3NA1LG88/s9/04CJI+yHiuxqmCU01Vtou7u3eIcFWuvUm/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vf4bK5NNa6saOBd0lIx+QIQQrLeLF6IeWGOmHLqYyJnCVMjp
	avkj9CX4Mz3uw+2l8wxELBWXRb5ioqCb4K0knzNSDV3WkvVq+jju/2hCZLM+FhSuxAwV3it8svl
	ujWay27E=
X-Gm-Gg: AZFdTZe/IDY/3IjXvzOO+mr3UzD/HIWycQe+ljzkd+zlckrwtF6kHq4iskb4zKeiWHd
	Q5tVeo/PGusm9mpweOZuhowb8c2Pk+IUO6kebjp0DRolCuUTUNlWtlDiKh0Dog0TaUE94iMiOh3
	HRW/6at65HvPuVZum87cmerr8Dym2SNMXVQVcH5Wi46OH69Ov8eRbN0KF265/1hi9wG7+QIWSQw
	XRfixGr9mEOITeljSMY7/hMOR8Mybe611KsVm+9OFIjGpi69cvtaGdxCGX5ZSrzWdL65HGO05pV
	zhMxzn0N6kkS1ip7itclOCRpW+kWF3FnPTf5E2p4wmOtqNgUbTluI05wgsaqy5zOBtXYtUN/223
	HPzefW/g+d2osavje+suQpqMCD1dHHv6Xi12n796PD3L6jk64I5tyzEoqLUopGZAwEw1A2qRcT4
	ySoajqq4j35kkY+QND1K1OjhvbSQhd9IEsiSXsaNleOGEXRFsL+ic7NAaxjyKktjivtzoqDL+y6
	UeAQmzPUxAoeDF/jfUwFbA6+YZacLLQBoeFpD7QwZIXOqPcQKQne2VpuhCHtyUb0B2wRMZG2Dvh
	DBAWq8zoRxX7z8a5nItBTic7hQu9NIuMY35MPdqqM65e5WibsZcEE6Ubu8Mqo0/gti3KTNqWaji
	UgxS9b3KdfjsCX1ztq9p7iHYpkYBjrkEv3DR5vXx5EZIXOpy5OIgMe2iy8ok968AMlg6h9MJkV0
	NQx2goHGI=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr157577545e9.1.1798117345938;
        Thu, 24 Dec 2026 05:02:25 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm11596545a91.11.2026.12.24.05.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:02:23 -0800 (PST)
Message-ID: <b0f6a49c-9de9-4dda-98a0-f5cd5758768d@clyso.com>
Date: Thu, 24 Dec 2026 14:02:20 +0100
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
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async
 callbacks
To: Max Kellermann <max.kellermann@ionos.com>,
 David Laight <david.laight.linux@gmail.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261222183434.26197968@pumpkin>
 <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/22/26 9:29 PM, Max Kellermann wrote:
> On Tue, Dec 22, 2026 at 7:34 PM David Laight
> <david.laight.linux@gmail.com> wrote:
>> If the value is likely to be bogus isn't it also likely to be something
>> other than a linux errno value?
>> IIRC they aren't even the same across all architectures.
> 
> True. The most common errno values are the same on all archs (those in
> errno-base.h), but some are different, e.g. ESTALE=116 on x86 and ARM,
> but is 70 on Sparc/Alpha, 151 on MIPS. Same problem with EDQUOT,
> ECANCELED, ENOTEMPTY and ENAMETOOLONG and probably countless others.
> If you try to port Ceph to completely different operating systems,
> you'll notice that the Ceph protocol embeds the layout of Linux's
> sockaddr_storage (which is not supposed to be portable).
> At least for errno, the Ceph server has src/common/freebsd_errno.cc
> and others, but some of these are incomplete, and of course they
> hardcode Linux's x86 errno numbers.
> 
> The Ceph protocol is a mess that falls apart when you leave x86 and
> ARM. (But that's a general weakness, orthogonal to my patch set.)
> 

I have test and confirmed on a 32-bit MIPS kernel against an x86 
cluster: rmdir() of a non-empty directory fails with errno 39 (EL3HLT 
there), and a read after an OSD blocklist with 108, which also never 
matches -EBLOCKLISTED in fs/ceph.  Agreed that it is orthogonal to this 
series.

Thanks,
- Xiubo

