Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139034;
	b=Fk8mIAWS0jNnh5r5PYl/HUmgIuoZzPxEH4Hnt4rVjtLs6mVZ+yCMjs8X4TwjiivSIXdR
	 QiHZtPg2YhpNpghbfCyLWA/08/RlDeewqMhSijTBCrmQ+T6Cbm5OWB8Le1NTBf4zT/CvJ
	 HJrhMIAuDt0kHWeH4+yrKYeDqCBQSfLmm/tynqvxyyLlEtfhCMtUi/kxErMj8GDcK541j
	 DFnAdZKxRNKDpWfFD1geNgON3R9azLUhqIn1d8S5TNH6nrySP2Pel+HajC5UOTxutskVY
	 SGFie/S3rpo4scf6Ef+1bexRAXwIxpJPCSRDSLQ8FhXo9MU04SsTs3cMN7FmHLSgoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
	b=HIHhS/ZCP66myeQPW5UXH11U1QdkQr9jW+b0giF/a2ntY4cO8DDhujKotY/xEe1YL8Hu
	 hgEpbooLyQr49sadxuXVk4/Z+J0TSRbpbX5ZCDmZONZsUBdwt8sIFJpZTIIFSRgugccPH
	 cdNgO0aeFxom0NS+qvwxNNrR62gr1LX2Iu4wVa0O4aUhssQyvL1Apz+MCwrvTI2DVd79X
	 Wr3Q8GXQu7RzYmXsipsQik307xBlsLikdM6W5Ttv4xmRKqHxw+ioa5LY0TtBJIkmO/CR/
	 xqDyJiqgjsW9TVC1czgzfRZeqhOQhT++mwyyUV4FlXH+q71X1odiY3KTX0oxjc2Hj1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VJ6Q/XJl";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DE3606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJ6Q/XJl
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso10258585ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139033; x=1797743833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=VJ6Q/XJlMg2ecZXCA6ldto+xe3K66ufKUu/Xvn+e3B/ajH+BHLR3SFbQIPoX7k4QfJ
         yDpS9QKRTeWntSGD3mg1+5vqqA8L9GVehTXRyUaIHIK5nBR6Hv0pemx0ZzX8HSFz9sKD
         BHvY4XLE/COOM8mktSbyflzKb1mCXVoOEXXYiF4f5u/xJB3ebyL9Kyre7AbRE3tHMubA
         KHKUhjZUYndsQxB7Mz0noJHjaxHQyxA1QBe+n+hVsmi8p84IX4BF3V4WaSPGsF72v0Ry
         Jo8IE6iDThk32EKfmoQhgczlUPW/6t+6DNqFSmiEKtRoI810igs/ahaoLPSrq/vyi+d7
         aQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139033; x=1797743833;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=eS7fP4Euj/bfwROTTK3iWSByNGPtb9KvK9O2zK/FvE4NkfInTiZVuoavRb+kFkxxAJ
         NZ2nzrML611O2H0mML/Bm9qBbJRNXeoHkWzcoJEIk49uH/FUNgC5Gulb4G3iAbvjfphw
         sCG7dq768u3DPSl8CHQwaKkpDRftDoBniRIl99BG/PcGNfdUe8Q5R3d4MHPuQNcVj1Xq
         jyUO7Lont9cpsAM6GedllRnKRUcjJJo330qmTXB29Yb3ZTscnSneXTXNhs+TWIcaXlS5
         7CjnBFi25Nu5vxA+dberZjKiRxN39lX5yF6JMtg2clzUUqyc7jI9a5Dmyt1N1NUWBPCz
         QX3g==
X-Forwarded-Encrypted: i=1; AL+hErESUTcPiCSMaylOQGF1l0cq8SaO/i/TTlLlqfRXnTMJXz1YUuOcWOmgVE+NN5cedPS5ZBWXF0qDvtM0cc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNo9Jwns9jZOnclu9gF+Ls2kz3nXYpKDzwljQokBD2REodC7w2
	ePVSmXyGj+5LcEt7rewYZOBe7LqVXMeKtXfIPq6tu/xTpjpsbDChhV5q
X-Gm-Gg: AZFdTZcVq+wTIe3FiiC/VUXnH09alicLHBnJFjXxK+ZyAgqveyBQLf915ICoDHkyuu+
	yeFryRraQ2I4ilm4+1gfBiJUu7jCw7ZyIcdbLE+vzkyXc4TKtxlynt5dr3FHhLQusl8B4zJlyj3
	DQGIApWP1VaH5CSqe/gh5jtZTpOj5jbNGBteIGtZtzbEqaSGBIuXPNTVolbq6j/Y/cV8P7x8io3
	wVxexnHx2Ax3FNBAZL7ijFhGdBVBH7T5/CDsdaqWNZ2fhJrpqeAt8EhSIpXQFxLF2HzJfOSXYrU
	ht0+PfOoBthRnH1TIBhKEcxpf9oCNRjmwDM+RZ45KQACLOgNXWsnmurFUh2PkZ+Re6UDJC3wC0o
	WswlCvKKAIhIy8/nOsOCy9SAW08yz50r9rDIpTzezJwrjm2BfsrL24MNzTgB09lHwLvjRev+pEx
	FCWNYE/OoKHBEbNdbSv7mmLNTSvYlHcWAsn5YX/P6eAJrfqMeEVbIWYRi8g5ixdcFmADY16H8kn
	VIXUxZW5paaealO+nUU9cANqEjElWE9LVTTUjeq/BF72FxLhwea50a2ZonqRBOZmfBGx3fhMQ1N
	opt1d7AAg2Ic/qCJLGXEYHbdE8+EFy70biyS7enq2Z8q/M9ZGg==
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr2662108a91.63.1797139032827;
        Sat, 12 Dec 2026 21:17:12 -0800 (PST)
Received: from [10.5.66.199] ([139.177.225.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm5759737a91.0.2026.12.12.21.17.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 21:17:11 -0800 (PST)
From: Qi Zheng <arch0.zheng@gmail.com>
X-Google-Original-From: Qi Zheng <qi.zheng@linux.dev>
Message-ID: <10f4fc7f-4a04-4ade-ad9d-d1d73fc2af48@linux.dev>
Date: Sun, 13 Dec 2026 13:17:02 +0800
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
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID: <20261213051702.V7-J9MAcLYkjjKw5svO-tmY7Bt6ITlomjv1w9vlg-b0@z>



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 

LGTM, and there is no functional change at this point, so:

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

