Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838039;
	b=lROjomTZOf6PBzi7FRHVYlqBm5VMMqIZB6l+Jiu1kDCKsTYSQ+YEJRUaaEYckS4fB6Pa
	 6XQ6knVc6M3rwMyGldu1PfAE/aThev1II4jDuPsxumozpMBK56YHqJ9343yNKww62n+Hv
	 KDmk9PDbfzQKBEFwA5tK1ali0Z6tXM2a/lCZ/QOLxVQR5aBFQT2zbT1Q6r7VwCoNn1/B9
	 Dg6gjsaDytFdjiBChpIdiB5aiOxoTKSRNNd5ZqBQr2FfqXeQElfDhGL0u/0pof8F1uXWI
	 ZAfqmXy8R/nK9yksezk/ZgNsy3N05enJQ6UR8dquPpShxpsM4QTQtB97dGEdG5/c8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
	b=AyvphYWyHGTxFibHgsJ8VwXQWocRPGqEJOaWkI1iERg3jFfADq4o+N36ivUp5Zo88B5m
	 010sb5HXPTtztg9jCkwieogTjDixtVY7krobDUQVCxHYJznK9I9bWC9KBr8/ucHrb9PbW
	 QBtEdLLJVmaZACKhbcsJdi6OWVknvWWWEtcGciZcD0DJ7R7K7zHDK9GceE37Aa31cZPCR
	 8qsROxbhdwNKRtf+MyUzLbkeYQezVEHU4DCWkq9F6Cu/MQWGogyadGqMiCNd2xnW7JC+A
	 I+sJ0c2MvBzCvWS0S54eTy/cbJ5+iRtL0pdTBwGp5kUaBqQLDt/zijE2d/ghGY4HNgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0DC606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6df5e315bd1so1093722eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796838038; x=1797442838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=YVo+wdtPxfS3MbhS2pbF0KpdIY46TpPzn/G7x+oDSI+YB8UiaKVMntf3BesUErSNfY
         Qxe8i+Z5so9ZIq/2Tow6P6I4kqraBp8l56jRR2SaqnhYLwNq95BFVtiGJ5vkvgn53wA0
         u4XeKs5+B6WhdLNXLi86VQvfODZ1aezEB2FchGzPzncrUPBS8hMg+badr0xG0FA7WknI
         UKoKErTls8Am6Ih+u9c3ArLd/0ZN7o4Y9ZAe4CShaWos3if2MI2e7+5jbUr+sKXE43Dg
         NPeS5deZmJC4iaSI0rAIqwwana0CD2LmSSsasigtpSf9IUKKayKpF6ZiWkoy7W6SY74W
         JR4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838038; x=1797442838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=hBHTrIscbKSp78BIUlAbIqq8o0av9m0zSJRgNGKD+hEz4sWl0ihmv0GS/G3bJP6SGL
         mlhcihT6idxLgASfei4OeyjgyqLi5aIoZKMtPaMiU7Cs8+ylBVIoaRrLqlFi3KikxFHw
         xjBPJ9QyhTW8IpGZtxwFz7hnsb/9iKltNT4bv1avsBRycdsT+aPcRGepe2/iyWWN+13z
         zGSTvkGl+9RsfwLxEODDMITilpHKg2/Pfx1ORjdTfHlcTLg4/0C5uWm4fVd4gKJKXVOA
         aJnEkRk7S+QX6GnxS2a+LrcSHgA01g+tQozY5LFeMrTE77ivc+M6DBhxX/js7W2sTq0X
         TN0w==
X-Forwarded-Encrypted: i=1; AL+hErEl4N1z/41rje8868ZrZFwtJ7EjIJQDsKIxg+psdpkJ960WzhSKnXkyImKvRMy0rscwropqjs/BxohcKm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oDy/GuOrUc0uEmlg69R9N42y3TBMVQkMtA6EXoBGsfrQsXZCK
	1NhF/HMJzV4QuuoZUaUVpli42DvjEZ5EyP0lrInHgCb9vLQyUc5RN0ZOYLocZwcbCII=
X-Gm-Gg: AZFdTZcA/EMe+N1SlQGfsswO4hxP8Tkm8NioIXx81ZkLlEtowkCDyNOotKxK08xYu0S
	b7hWBiowjqvLjfCMhiyfbRqYtf+Sn41JOsal+0bc08Lc3OPMdTbqwAjOlXjdfV6byGzQQtTJ625
	CPtbJZ8oJ4Df2U2iJqHAAhpyysOkJSHCFcolxFkg/QBeqCXphp93fDMr5IFnPmfPa5BDOfYoYtV
	8xjGSqY2xi/dFL2UnQd/2WAsWpm4SgRNThXLULpoZOEdklpDoZfPTrOXi93O6baZ89uK/fID4ZD
	VzGjt4dRaacm0Q+3I49B1fTngXFSeLo4cOt5GFhcc8JNT0Re8cfk0I4IgTNAI7DWkjCbJlkG7Y8
	JstF3/3BxVNkhmxd+E4xEM6ap+6IxlNlYqbjvZMTUD0DHFqAvrw/sUrYbxQWaXqdQsRwT6jsUqF
	XK6E7r4+77ZqRLAKglAyMhKvhh1NEwhCjbthhoa7d6jd26mZPRLYfSE3zQsHvUcdFV03JcrPpxo
	w4aQF+zmbj8CKN5hKZu2Kwu7zZcnMMHc/U7wC1vjzGlAe64aqzErSn1YZ6l2+4juJUu+2xAFFjr
	HFshWTfyGWX8336BrCJ2n1rxPUm01Hs=
X-Received: by 2002:a05:6820:7087:20b0:71a:f583:67e2 with SMTP id 006d021491bc7-71c299b7506mr1878149eaf.18.1796838037899;
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2383534fac.12.2026.12.09.09.40.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Message-ID: <810a0313-3f93-406f-b4e2-8a34294e95d7@riscstar.com>
Date: Wed, 9 Dec 2026 11:40:36 -0600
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
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
References: <20261209172420.GA1662172@bhelgaas>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209172420.GA1662172@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 11:24 AM, Bjorn Helgaas wrote:
>> But maybe that can be addressed whenever the need actually
>> presents itself?
> OK by me.

Great!

I'm working on sending one more update on this series (today).
The main things I'm revising is the descriptions, including
the subject lines (as you requested).  For now I am not
planning to revise the pci-ep-bus binding.

Thank you.

					-Alex
