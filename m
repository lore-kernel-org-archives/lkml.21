Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072891;
	b=M1T98YOE3UAjRTLXPgnSUOh4cvX13P4zfpKYTt+CGE/LylOjCTyhfQPwrGBCarFtqpZD
	 CHyM7Mvq1uOtkMSZH5c8gyvGTYgakGVDQHCzgJrXJqKVa30rDXCGA5+uC//yELSnLFDaF
	 ZbzPDzTOqs19fSORzC2MJ0acTRMnz2uhGgZ0FmvM9Dk2oL91gXzkZIGegLpMOJtD2hZS8
	 OEOKJFq3IRKT6bTnkG5fTaymEQLyXRadc1HmY0hUve4usV1PUtof5qCQMPvBxXatFyVWs
	 g8ROAZQ9sYlvjjP5PzrXMPAwEMNJ6R67CNp1hGg9ALwbc6q5yjt1spzY1KvH8r0m9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
	b=wnH3k/INaKbvB3pUnsTh+UE5UphWueeuqi2r0Eytw+IssAYbPd89Ii3Yhj0dyIdP0DBv
	 Y2Q0NuruqK29DW0b5ga/ohGkERGdtpfQGsehNYd5qzJzS7bcSF6pZ676ElKaBXsEXvH9C
	 GMXCC0SQRM2MTttJ/lfCYrPiOnUHzFEgEs7vL0G88dkV/X3GzTcNchvYNlbbrInBwVYx6
	 WJbAZ4QH2vtdYgXy4tiRiXwE8NVVanIHftfOtSUQUEDzAXmQnmu4LkhfvCzcerCqAnBVu
	 gJ1BzUri81INw+Q/mFfWQzqU5tBUaYaGKWBbFx+eFCsScVgcEh523Y+wVMW5MBmf9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=QQUhgXLk;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369D9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=QQUhgXLk
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so19040735e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798072889; x=1798677689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=QQUhgXLkhlhIxM9PpdHeDYcHWG6Fo73tSW1V+HL6yfOiVohyo8UylLFbJbpo4EKl4T
         aZphCEN1rdq/96lFUO50uYbe9Jn39cw/wod6wFlJcY1xLDRH5E6w43r4YBzkhwOoEj1X
         a2qbsoJkBwIUSSEesml0sCup0NZPghL4RvPxbbzEBrR2N6kCrfT+YCWlvbebBRPV5Ugf
         Ojadj2oYdz4RSSD/s7frqU4JE3kNTLKIRMyP+7Q7/ov3t9m3W0hSNnZWQlSFjiOafeJk
         tzgSDTqtADrnSUIWz820e10wiodUCLz0xrWnuQN0Ko1Nn2/vKYzgiIEmckauLDEirsvu
         vobw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072889; x=1798677689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=z2KOjC5GyY33aidcuUw1AlLKmhsoO/w0oNUQTeCImGkdkmkdxkUe3RS7ZxRk3EoyM9
         Ij1K183pZNsLIENDv0cnP1fuy7HVWvV6vF0P1hSCUa/zv6sr3bwkIyPgyjvJ0Zhu657F
         IOwVEgTDSiwRaYwqqSMylxliXEeCdqL6CVODihjq2H2umrZEAF3hNjnk6pS6lxCJrgsV
         yd7mEh2jl0R25G3AfkyOGqKFQj/XxHEAJWCl0polS2MGa+boAHcARHK5n8b+fhvFUCWX
         ZBOVbVIL8Pmf5gG7ftuS7M6wWl3wVVEg9TB537Ogpu7VRfM/kDJD6IwfWAKm4QBR6QFz
         4m+A==
X-Forwarded-Encrypted: i=1; AL+hErGfUU3onlz4H/u5SvAbHqu1G3tlpVQQSbnWmPc9QwroJMoW4fFBNTEkbo3za2W6XMqNc1hdH8AztTCQ1M8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEA3JV6YA+/X8Xehh0EG/OcwTnybW1J989SBbXkFVN6+5iY8a6
	OW+HSPjjGiQ1yNw0/g+/qGTlEArxsTmMdRb6qWOx/dfUuLsZ+yX3TDt51zIWKoMf/2MVvUTMkXc
	63CNuOW0=
X-Gm-Gg: AZFdTZduE/2Yk5abmEjjCRvXeQ7G1Qlw1W3hFQB6ToLeirLmYjVW14HHxE416W8gkXk
	omh39mVUK94IEFEHCfLv0K+erlScW5n2sn8i6V45rIPojzfUHbgb7zNemCus03rqXyF6Ez7cPvj
	PDyyQN/pmNQgJffXSqxJ7nwVRxrMebNL35zgGLPSjiXW47NKERX5LxA+Ry7RMzvscN7qbdZdCL5
	1vXchcS7ANL5HlkbUqr9yRFqCJZZK7nfQt/mg5gphyKvttstDGa2Wu2XYThO5K7ffLoVx/OYXDd
	EsOz7FYZarbPusftQ9NnHK40iKjgSJrbFkaR6OnTEYO7tTXLyqBkmsgAjQe4BzhEK4fQ9C9CiOg
	SuOhTLgEIG+CuTDBUzPT8m5RDKKuyHhqfEqR+/OTxakCNo5ubn4LNspeQnEMOW3wn3TCEAkGlHP
	WHzHG87oe4nWM7j9E6H6ZBX8C+viSxCESJTeFZethE0/IEbBYuVshr+FJedtjCUCVU7WwtNq6Fc
	aVr1zhkWsPapzjb+aA58qyCsHBXJjse9QCC3k+a3gV+RP8qHHWZbyG5ecu4UeHx/Zt9hk14uQEc
	UgEFKf4g7JTscgvzPOfTKRrCMnx7+LxXajCA6ERAveSRjfGihe4jC+9zF/GSN4C9UF4t8dboRdc
	Ayd8qCP5RYbakUIwjHNyV+0SxxcvtXFQiHFVNd/qT+ZQmrhmqCxmT970asTD87gAATMY4av2AgV
	GvMTNZadw=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr133599025e9.34.1798072889713;
        Wed, 23 Dec 2026 16:41:29 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm104501895ad.9.2026.12.23.16.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:41:28 -0800 (PST)
Message-ID: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
Date: Thu, 24 Dec 2026 01:41:21 +0100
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
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
 <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/23/26 11:21 AM, Aditya Merchant wrote:
> Hi Xiubo, hi Alex,
> 
> Sorry for the slow reply, I was away last week.
> 
> Alex, thanks for the review and for picking up both patches.
> 
>> To be safe it's better to send a V2 to address this.
> 
> Both patches are in ceph-client/testing now (7ccf52823ddf and
> 52117d176e39). Would you like a v2 of patch 1 that also drops the
> <linux/pagemap.h> include, or a small patch on top of testing? I'll
> send whichever is easier for you.
> 

No need. I just updated it.

Thanks
- Xiubo

> Thanks,
> Aditya

