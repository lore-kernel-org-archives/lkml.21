Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485578;
	b=l4CCiEHSBLmHCEaxB+Tx9DqNBhaVnQTZiwsFte/rWgRQhrlaWlu9LRsW8l1Q5+Sfm+uY
	 SKR+pemaDVniNQ78RrDLNxFERC0XRjWLgiMD7mK9Z6tTgnorsW4xejRO8meQ1X8p+UIVG
	 OtvBVuIwhdOYAZaZqong5u/BDuDYtBAe48yjcxq9EsXPxfkRtP6r5MDYrulk0v3X6U2VA
	 hbU0m5c8SurjqFUEu9oU3MJXrPfg1Doo9m+ZWzYfta0DjihM2pqVsH8ni2DSU3U0Q0slN
	 ciaCCA6uOvkleKxdvAtMmkRFuJpNbwIPxehA5JNFXBKnhWOhZKmxLgh4INVT26DdM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485578;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
	b=asnKbvTDqfHqr+8csYpFVcaXVNCnrmRdJTF6BIOglbETXaAoPG89oD52LzFO5TlHQEx6
	 G96jd6gVMkE+rXQE3UNp8ryNDAlrdL075MLmDwDsgggnDBffG3sc3BgklMWjrFvSP1Ebs
	 uPatEYWs2uIBlXIYPphVk9iYP0SssW/PCRh8Kcf7tw/0BHDRABeOSCOqNvIoMXY08ez1o
	 QOcipim3qsmMJObxvLRDUpZSugirprjAWW+ubnwNNIUqXu3beivSFYyIzcehV7ry+K+Te
	 EbDkSCSzcLSkttZ6+AMhCPAbl99vaecLnH4oElAZ2KVaBCn08SGiLuNbjAulFhkjtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WlGnTivS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OLqnJsmj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226D2606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WlGnTivS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OLqnJsmj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797485577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
	b=WlGnTivSLQ/J0+onOiUPptzTA3D9cm2hv5LLDB4Ac2dQpBiTr5HUfX4Dja+dUtrtwQZgTV
	p5yarja7qp8BX80PdLlowoD8tLUZDCjeH4Pd70CCDonOLWGyyrOVxlGxR51I17eiMjCUcM
	IkcExZATr1whHQtlfWm9l3zRJ1yK1Ec=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-7NuRqnMUMACcZ1CyALsAhg-1; Thu, 17 Dec 2026 05:32:55 +0000
X-MC-Unique: 7NuRqnMUMACcZ1CyALsAhg-1
X-Mimecast-MFC-AGG-ID: 7NuRqnMUMACcZ1CyALsAhg_1797485574
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so4154945ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797485574; x=1798090374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
        b=OLqnJsmjndXwuogcQPpIesl+nrFA0DAW1WOf5rEd3/rArf1ytM+trVYhvk3YbnQg3C
         2Ymf7ybZrQJaSuTjjca+lIm3sqw1h5Iib4Pf0FN+uKwzb2PkMkbA4HnGIJHH0RZ1iK0f
         zc5TCPKKqBS2apWCFV3QdB9/58sSDRdeSd5N4LfeExMBQszJqv/cNSgvjS40aWRxXBjb
         Wvc2YMcN4CVTwlbb4DBaq0G3oLnqNE4MdMhIqVKXwbILnyHjkWtZh1hYZorIXSrwph9i
         yUiSqUVmdHePwhR47S6QFqafeHjjl2D4tXUWoPKohSWWW7YC4jOkcS1QlYFaZepBIlu0
         VRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485574; x=1798090374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
        b=pPIMUmh2ccvuLfzpk49qZUKfxvn4RNIn2Y4ZLQKjterIn2qW1Nn13AJIlYIxcaFEF/
         0h7nd+UUKsLli7tfQulDyJpG5cEbDVMJeIUaKRsCt0ag9Uqpfh3vbtFuBzadqvbkZvFd
         FaE3qgbnQWnfMNwyOlSK5qPzaVc9stIeVhEBKk+Z5KA6WackHaaifvk8vWkUJB172KEm
         tVH52L5miA88VF2U7Dh6ZmRs/Br3ATcfm2slcpRxetEs07K+GEiXSCvTUiV4HHlug884
         IxbhKT2XPNk3gNTkOWfWiw4UnyTCFih4R0RJeXSx2+nR8viEwoj3svQ9M1TFM/m59Zgr
         lETg==
X-Forwarded-Encrypted: i=1; AL+hErHmmIHdpzDoM8YcNZ8DNoFiAxl+FhsbvpXp/uvK1JtnKTEaq5aQ+qTcUTblKHjWkj0jjuEkw60asxayFqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVDlamvYHwQSGAICgcH7QvYT1ObYGC7a0Sz3EJPlqC6JHrxVYA
	A6jaTZonu6fIIL79iMmmJPBqIyBvK13jOef1C+tJWj678mzGrPz610aM24mWQukFmQfWX1ZMbSB
	32BFxjA7XQCVbBGmLQNUmqHCQKuL7/mhoFkHkG4QMpZCKCsZNVqG3sQW/t/fTyGPpjQ==
X-Gm-Gg: AZFdTZfv4mRveihlcIgjZpT+GQN7la/WwaFAzxmI+aX6hMdz2Rx4GxivWuAZ6lC73Pm
	tEc1ImfDN+1eehJr4y84mrJR5PJlAb/Vb7oni2LfN5baqhYvakStQVvP1K0l2IGpqYiROqSnJCA
	4HvnY89goVbRbSAMn54vogOA8hIMmyKtCx+XJr5SZiy1yap4hcYJokzTWL3nY4WdSHLedwvSpec
	h4eSKVbVHpYg5gHo/5Gouz46LqB55jGkA+D/oEWESnzgn6KbrkO4tsmiNMouSIoXU1WUpRXvErT
	4LqohdfivZRtX+fJSmwnLanzIJXqmJ80rayYJxRJCzV1rh67vtTrgIu6zoG3JNzWQUIXrrW1Q5C
	hh/8deblcFZJuIcpItnR+babe9j3XrCxLFslAjVwxxcUG2mZ1I+fnfZGY3Te2M36pjuAvd4w2cB
	17eNrVjgAhMl+4z/xA8N+ihkQX2Dpr9b0NhhOaifWpuzR4iaugAQEciZs=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr8269735ad.43.1797485574058;
        Wed, 16 Dec 2026 21:32:54 -0800 (PST)
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr8269415ad.43.1797485573489;
        Wed, 16 Dec 2026 21:32:53 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc4:f16a:a99d:432a:2581:f71b? ([2401:4900:1cc4:f16a:a99d:432a:2581:f71b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53239bcf3sm26983335ad.71.2026.12.16.21.32.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:32:52 -0800 (PST)
Message-ID: <89af6fa6-ff82-4c05-b58a-ece059c6b4a6@redhat.com>
Date: Thu, 17 Dec 2026 11:02:45 +0530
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
Subject: Re: [PATCH] x86/kexec: don't write before an omitted command line
To: Hardik Garg <hargar@linux.microsoft.com>, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org
Cc: hpa@zytor.com, baoquan.he@linux.dev, rppt@kernel.org,
 pasha.tatashin@soleen.com, pratyush@kernel.org, akpm@linux-foundation.org,
 vgoyal@redhat.com, kexec@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261216193154.43677-1-hargar@linux.microsoft.com>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261216193154.43677-1-hargar@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/26 1:01 am, Hardik Garg wrote:
> kexec_file_load() accepts a zero cmdline_len, in which case the command
> line buffer is NULL. setup_cmdline() still passes it to memcpy() and
> then terminates the string at cmdline_ptr[cmdline_len - 1], which for a
> normal kexec image is cmdline_ptr[-1]: the last byte of the boot_params
> structure that precedes the command line in the same buffer.
> 
> That byte is padding and the buffer is zeroed, so the result is still an
> empty command line, but the code writes outside the command line and
> calls memcpy() with a NULL source.
> 
> When no command line is supplied or reused, the x86-64 bzImage loader
> in kexec-tools passes a single NUL byte (cmdline_len == 1). By contrast,
> u-root's kexec command passes a length of zero to kexec_file_load().
> 
> Only copy a command line that was supplied, and terminate the result
> only when it is not empty. A crash kernel's command line still has the
> trailing space of its prefix replaced by the terminator.
> 
> Fixes: 27f48d3e633b ("kexec-bzImage64: support for loading bzImage using 64bit entry")
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  arch/x86/kernel/kexec-bzimage64.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/x86/kernel/kexec-bzimage64.c b/arch/x86/kernel/kexec-bzimage64.c
> index 3aa77006adab..af5d957cd4e9 100644
> --- a/arch/x86/kernel/kexec-bzimage64.c
> +++ b/arch/x86/kernel/kexec-bzimage64.c
> @@ -86,10 +86,14 @@ static int setup_cmdline(struct kimage *image, struct boot_params *params,
>  			len += sprintf(cmdline_ptr + len,
>  					"dmcryptkeys=0x%lx ", image->dm_crypt_keys_addr);
>  	}
> -	memcpy(cmdline_ptr + len, cmdline, cmdline_len);
> -	cmdline_len += len;
> +	if (cmdline_len) {
> +		memcpy(cmdline_ptr + len, cmdline, cmdline_len);
> +		len += cmdline_len;
> +	}
>  
> -	cmdline_ptr[cmdline_len - 1] = '\0';
> +	/* Terminate the line, replacing the trailing space of a lone prefix. */
> +	if (len)
> +		cmdline_ptr[len - 1] = '\0';
>  
>  	kexec_dprintk("Final command line is: %s\n", cmdline_ptr);
>  	cmdline_ptr_phys = bootparams_load_addr + cmdline_offset;
> 
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c

-- 
Regards,
Mukesh Pilaniya

