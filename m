Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878205;
	b=b/BUx6U8QCyBxSjZhNLpbbvbYsT6EtKYePmxahg0q1D3WvTqCrL2OIUvx6M5UlR+g6T6
	 iUTkJuhthPYsPCqT0kcm7v/cqg5Y3KzWc26ZDJAJGofiXgPrSJHggGGasaHo0xE9iGnM2
	 DL7UvOBlBT68VA/4Qb8tmwRuPNpJaOQWRiqdwSQTuYZyx7BtK15oo6Qxv8wPf4imwaqq4
	 PwzeALT4ZfLVWpuooInbAtonjqaGV2/oz4Un4dkoJyXBSZ5aC7DzX53rSsiN957ixy2Pb
	 thYNH++mSaZN9tpE3EMZEMEk+Mpah2VvBk+E4pFnbOpeGm7GBXt3Bq3Jh3GzNvbVkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=WNyPd+1Ru/DtTwBSNt8mBD0LgQhzykt8XAtllJi3d1bmQDhsdTPRl6OdgLMgh84C1rDI
	 EAd/X9AHX0asNyRVvpY+sPnCHg1wbf3hw1OaQQL4LEze6lF2rylGQioxFL9JukwL6IVt2
	 edbPC+uNLrrnh4G+a8ZuWXCJ33EgxSOkGJznXrjJwFrXFhUIx8+Wcaw62pPa4NQjKaYuV
	 4dJDsDX0gJ3LAvZHPMZ+vdD+YomU8xSvVxkEiL4Cgppnj7UjFLlrViQ1qAWZjWXH6BESO
	 j71WmumYFwcE+EWrGMQ2uB5QxfFWBsp9ylBNq2AvL92Grp5qaEBJyjH5oFlKfCLketQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLw3ZS8l;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49744606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49744606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLw3ZS8l
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db6d4054eso1679064d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878204; x=1797483004; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=KLw3ZS8l/v//B0zl8mVeJfJ1C0fJAFEpxPm8S3nqXqEVjlf4lyc5C+6KZ9lh9CbqgY
         9vAm/vru3e7lP+3lyyWrom3FZPmJsIVoRd9dwIUU8GpVL4Gg22u2SSj6RAhxQHWMcMGK
         SSJsp79QjxUSAw8oY+Ma3NtKbGq0Sy7I67doI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878204; x=1797483004;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=PFrVersbzgL8sWutn7wallANXkr8f8887nvp0MY8LcdXDc9+V3D3lkSWf/iK3cJRZ1
         dsN0Apvy0GlmcGkhvcJyVL9kb9tc5omDNE+SaQF0ZK0/GGJjd/HBiluGk9UVzFjCEiJb
         Ttq/lXFV2qzyzxuLXaoa2htPXpU4ZdKXFVLijq3LmaVW30DckFPcGivDexShLBwCLLOX
         DUKjeo08MvsN7bpkoCloWaLj7dFD0mbiY6uKGTJdBAcxwAJ2MNZT2iy/pSMX6LyLp28a
         +PcUZKApMg568L+hLFLPfQz8SRUV+tvv5ABP2wP4uA4BbHQoReISrc/GiGav3vqKJJa0
         wG0A==
X-Forwarded-Encrypted: i=1; AL+hErEnhBxMlgSybKcDuK0O1g3soLjxYz0vqpoYX31u+jZKmUpS0WTMZapW3eSfnQu4wbaR/h3TnHXqQCXFOtA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BE0uK1RFz8bb8ixrgK56TAs/v6s84PjvRdh/BEFkhnj/Jk2hL
	k8aEh6dN0YPemV0tA6AV7PmKj8JcXyQKIns8Yp2Gqv+27WIoiBwxj4xMYHuvuZfzuKQ=
X-Gm-Gg: AZFdTZfiUdV6hBs/MoSPia16KvOfdcHT/aMOZwuXvqVb2uSFFiVby9AqjIWfUlEoU3h
	qwPtuXWKkvPULzTdOjLw6aX7DXv2PwbFOD9HvsgaCUqiTenUtujvL2x1UnRrEIT+mU7hgwWOF67
	QOWUk2okxNKC5X7C7NnjVGDcM2y9HWtaw+aHhU3vC+U5mqYxFfmlGVcR17Vu/x3hzv+R+/PBRZM
	zEVcmQI7yapjjBSEFOKI1ISROf8KeiXoST7hs3CVpynArZ8cdgbs40arXCVSzRIVakzsdXBnVFZ
	0NLVpaQQ8q9bPRIwaF1EOQkAQ93st9IlIYxIX7hfKuhxh/n/nKVggAU8TR2y+hRcUj9I8f6Ch9p
	rSqaLY6oLSPPBwTiJ1XfbxkYGVGPkTZzETiWmDd4Q7t8oJzG74TpIh1LOdedgj/PYxq9nwSV6Xu
	s8alXQTP4qTk2Lku39jhFDrHftIBVCEdGft2m0MMtv4xa846T8ueg4LHwnwLGkw7130NciRYoNa
	jpJ87RaoyU3zJeB38c5oGNQTkOZk4z4RAFnWoHZQEGRx9k2MiXugzsu8y1IzO3jVV41SBf+pdJk
	NB6aTjvJcYa9lZRWgqPjAsnaCtVeD2T9rVgG0/yHR3xhSn7IWOdBYB1RNdciDTo/Sn5o8fZAdTS
	vjf/6bTIjPOymXll3Xww6ye5+oQYpWc46/cTeJ3jmCGxS5umLu1ssQld+ZZumXPT78JBwUfMbAY
	8/WJphi+pS+KUTLhnrNe+lWUHMFtTMiSHewQ3KJtj04DEekPNHekkleoNS3F+MzDeWKA1Aj5j3t
	qJIFewLMZ6DCYWsaPM=
X-Received: by 2002:a05:690e:12cc:b0:67d:d80e:bde with SMTP id 956f58d0204a3-6802d926cc5mr2720447d50.8.1796878204285;
        Wed, 09 Dec 2026 20:50:04 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b2fsm2394234d50.5.2026.12.09.20.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:02 -0800 (PST)
Date: Wed, 09 Dec 2026 23:49:59 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 1/8] mm: support promotion-only NUMA hinting scans
In-Reply-To: <20261210022805.3519876-2-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-2-gourry@gourry.net>
Message-ID: <axovd5bA__C--qxO@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
