Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376740;
	b=iDY8weqF+e3emQlxNHr3imhnVIfd+BI09m4tWizgT4IKbIE31IW/HKfXiXh5wKxj/s/v
	 1wS6rIcLNBDODCQrw7cRmiQg2kVAsh88gY6wmCyyTmTXrXhAxuwW+S8CB0tBpQYlF1cmJ
	 7iJW7L/h52k0IMVCb5C5fDHQF4H0o4tYrUhf5aetWwB/aqhHDcaQaIUrbRbFfrsV56uX/
	 fdExgV3etHUmgiYA+84bUZbxxiLQc/LDI4epzGlr7HsNJPtytWPLD51mflHOdWzgYg7GR
	 MBx2RQpyye2TbQHTWpXX69DX4Y0Xgdkj/EX8elK2kVARF2O/XZLYH67Jp0I7fT4sK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
	b=LuDXkoGiarliv1KNOGiT6JFvOx6hn869EGM7E3VehgPc+cqoFF2uGqhWWVCf32aDnKk8
	 umYIrmc/auGgF7PG1IYq1q9F/ojpnKCdjSg1tc09hgQf1VW8tU5tA+B2pavI+o0Nhl7I/
	 TIJ2JcsljwbtERj06z1lj5i7LQghQYXhAjYmA434W9958Kn5NvEWvv+q2rnJIuktBEClf
	 +cYWhAZKj3i9uFS7fCq1O4Tifbf6QxfWU6Dj/3KWQViTbUNVtXhHFdflFZlo4FJueWknO
	 4hzB1eFDTjhTGX05xIyro716MI4yqA4pYe5Lv4GT28rdZdkQZMv8kz0fX26whpLzvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5GIxIM5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1523606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1523606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5GIxIM5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso799053f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376738; x=1796981538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=r5GIxIM5xLXkkFCBlkFsz3AgJ+kCYz22P0VrtqE6xiJQlB+NwuiDZotJWSkb1cNVAK
         wpPDYpm3BYN6UKkDwOd0H/242CGct2JsfrI1FssuXTGXoQaPcbQVqwDfLnmqmDhpA8sv
         ugSWXwMUvMpKCBZjEOxYmQAtbas3Z5M6bkM/It3nXaZGlWhVtvzuquWWax1x5WMoWQMK
         Cjh3Tgm9qigvpdZ40LnZsDE87vw7d2xzLSSuXuhB6LSxcL8QskAg8zHnGVvkmW5E/dCI
         lDME4BAytnO8ZZy9M3Jrt9WBYT7e/c5MPxJPCMfT7SDY9O8S6ph/h1cEr/FOuXSSkPFU
         oVaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376738; x=1796981538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=kSGbjuGG1VoWxhscoKD3a9BXZd+Wz4Ppr09AMRUDAK+cI0JDXbs1lRWRgPwr08RmWu
         dAhGZXvSOMiOuS/wRm9C0iZVLDmLHlNvjKkFNBp9HNXUzAGozOQE2G+GklHHehnPH76c
         AQNV1lnUTDR4qbrcYdMMYLM7Fmyhsbvt9UfsVfcWOF11dzn9bWtGacR/mraDPkQrNDuJ
         Gm2htUIw39Gc5HXRjp28rVyrphC4fAmH2GqqoIBT7WgMYqaN0oOt8oDfOUe1OpFwp9Ov
         msRmYQ5i6ME3uUGHzQG/IbvnAWx9/mWbHtCfPFegliEAa8he63L4mISu2LGgUp/o/NWN
         4ctw==
X-Forwarded-Encrypted: i=1; AL+hErHEOlFY8SKPrxNuMTUrfpsbmnNVbiYY2XTnTijwI8WH14uc1OuZqNNGy3CKPHcTQiCpSIiPryJE/adt6Xo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9E/DIPX6yaT9w1B3K6VKTPzGy0lHbQPctG7SAyj6osX0QTBzv
	oKPTAxv1CCTaA4053UCzG5qW5VB82+7ilA/1tZyREWAgS1O8KO+q0wApzdFlfjCH
X-Gm-Gg: AZFdTZcAqGB5OD5yvNOAxH0bjOQBjeavTd++EQuR7aK5JxRRoGF9bdklaPaoetBZ8eU
	bOcWPGuC31e38/lxU+pAqWZKMNTNnEZ1WBYrbwseW/uvxIKJIa6eq5NbjQF5yjSgAOxBv/7B2RO
	j0KfHEMrDfxbDSWv4Q4XCLQlArPeblfA7ezo/ZVAd19OI/YJ6I8oEERgOMRb6EAvzkRDoB6vBOQ
	hPSE67n+n7U9dTXsrPn93Z/uXrhlWlSc8nl+3zmTWfMqYETHQbCwT3f2OSiq74jclv4oFCq3xVJ
	y8YSGI4tTzppIjzdsRSoPjirSaNHLpRmaaY1klQi3rka4+pQrSYFpUmJYd2SCAjIPKvVUywKXAo
	lZK4uLG8ik/lFHbrvq3xdM2a3fNGcKpFkMlB2FVF+tDyUO44dybjuA/jxFxmgGNlpw6aKBm0rCs
	K2Vgwdovyd7J5yTRWqJBxa7axE9miWjhdGl8ZGsCw/XSMdB85lzJGWGr1JIhnN6s/S8lVPjERQx
	Ma65jBJXDf8maKcUljdmpacJ2jX+xnIylulFLcaFW+aUhJXI6bnfkqpKwhSYJWbITUsrmCbFKrl
	SF1JfssLGOaoNyM6RgXIgoZi5zFcNWAk6zn4nSjp1efvI7dXXPiFPoAL6+KYoDkByye1zhzwC6J
	s
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr2626765f8f.47.1796376738036;
        Fri, 04 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm4656214f8f.12.2026.12.04.01.32.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <7ef2d75c-defc-4714-97a9-83838b4c4f09@gmail.com>
Date: Fri, 4 Dec 2026 10:32:16 +0100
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
Subject: Re: [PATCH v2 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
> mremap() does.
> 
> A THP is the exception. move_pages_huge_pmd() creates the destination PMD
> from scratch and does not mark it soft-dirty, so soft-dirty trackers such
> as CRIU miss the move.
> 
> Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
> mremap() does for PMDs.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
