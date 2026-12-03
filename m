Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312495;
	b=lqmVa5kTW3crH9dkcYVn+tFbF7fZ2pzDVUlR5IRqTi9XoxnltfvR9otdHZyRSdiH6JT5
	 YQzhz4xeIPl5SBlMWYBhIwF4khFp2RAtpQYiL28hnrkUlrfVUdJJKx8YTp/+i4q4K3xAt
	 cyTIEOh8KaJruPX+wLBRuJR8SB9RVNNaHqSlhDXrlAIL1uVdCVKTcmJs7Z1idWhWRwSVh
	 x4D6aezndObNuWBaXD3zZfnL3iCuD8EQ1JIsYZilzPuuOHLKGvSbet5Lqps3EOyosfCSd
	 xgsRXOm/y+CAMpzMrXUJxEdnHeiPO6qXifUOaEw2KEAxfTlPqMyoh/1zIlPJ+Y979Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=;
	b=3dclDeujRk2s/O2O7xjxRRgZWQcrS4fG8/XDIy2GLR6CU4JtUN3jtoUO8sz2wnogGkya
	 jTtvLrD6No3w7m3VajcwGCwIERpm6UY+QQ4xHLx2IHaRWlmYDSlCb00X7ik4YRN/sB3ET
	 krPCpRyestZ3O270gtJin1NYcLyuUWLkBaBPzTjKr7JyEOfVh5VHD1/s2yCNh0v6vnm4W
	 Zw1/MHbGGrAW4EwP4/2BuHwYaagvV3/mHMXBeGExotm/H2lLT+GgOTE3NKtVN3DBcSDOH
	 qmu7I+rUkSmcSjTUda6JBA6MSR3tetUQexG3tVddGIzCxRzMSAeFhqvbuHbK214aqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UONim+lo;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C4F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UONim+lo
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5786e099cso15028524c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312494; x=1796917294; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=;
        b=UONim+loK4EVbw+CiffFCIWUUkmiryVVzL0jWfejEs0iK4jCs96I4oXY8GTUya/PTp
         H9ljmzMnOgDb7B9YrH683U6r6VeUjVFy+dOe7qXCOAV6x6sb+o9j2SCcjfiRSebji8xw
         Dd4Gv4Tg0Mv2YHxa73TAv6Bcuu/5ASuo7oRKekJhAqT6WOGccq7DbnF6k75fC/8Dlj5M
         X0LDVRqLRWyjsfwHl4cSbQftfubTssb5dO95kjf6loz6aHl6T4xzZuf9zljXnSzsW5Kp
         +0k9o94qqTFbWwVCxG2aLwjH0b/Lu1JelBiSrKSzQepsbbAHqeM5CH+6foTtwX0yYyGr
         9prA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312494; x=1796917294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=;
        b=QfOuGV22Ueq3b3vHpROQgnp+eBJKGulM6GSSSDQCcZ9Y1vb5yZt59igCkrw9Q+kUqy
         yPsDZitUwrzYMGBK78AOC15lgvkCQPU/lO3VBLaU7SLqqpMmXqccaKet0lmqrBFTHjyT
         uXhGT1EsZgv5FLU4K1eefZ1VwCztEcR0dp0joLFB3dnaxtsHnE4fY7yIUnDpOr/sRXiz
         RcDdt0IEPfnjbf8sOB/uIrw7Qmwvu7wZdTaEFJ/xs6Zi0xWNcTC5b+iV6IP3BUWha0xA
         e0Hv1JNj3AuMPv3crASln6KA++dvQcSu8nCe0yjXNSgEZM98bwea5zZp70rXBERKkN8H
         ogJg==
X-Forwarded-Encrypted: i=1; AL+hErHIDLc3XhtXBKX7gGO4MrmvddglJR51kZe9TGyHNzE+z0x71QhV8GVkAl+9WI+WF06Rsh2YEdl86jUQdGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mH0LbwDoogRaWuBDVCwB12xiy5B9gnWokSDsJuRVLZ4TKQP6r
	YLfPHeRqcEWC+O6GU2bGVPerTghQ3czdfvXS4Acvz4yYjZI1TXHvyaQESprLnTEV+/s=
X-Gm-Gg: AZFdTZe1fQqWOzE1CMFibu+07jN+DwJMjFZaCj7+Jt5yjxxBF5q6PMgxrxIsfMNMdAb
	c6B7aU4fFf2rw0yy8cpOPVYPnq1nu+q7LcmU9hUAkRV+4Z2Tajpo9iPjOlHmZRxFYUeO/aLJkrh
	vQlJCVJhsmBxrZmfSwm1boZprHjhgwHQwjv4hK/B88/9ZFueP8T5LEgynKbmZ1WCC0C6h7g7ZT/
	LeTndV/EHqoDiPU+PZs2N4d/5JMP52AP2BcLN9E7c0mrDdQj1YQMB8liX3w51ciU1aoqtLEfDpr
	nHIWwMk10Kzb7c0Xl2kBR99vfRWVBEbjf2CwjzCVmtCiHlNcJBw3vcbdwARlHM/3gycnBuyrtPx
	5CV+I8C/T8Cqn0hjxakyR4BZ4FcX+yfr3fq4zTAOiPR6DEUhFJ+t7eq70cmFC0wPgGeS8rkWDON
	UPOQGNoC/iDu0M1zclpLpQHP0ef6xawsm0i5qfulU9myh0eMUzZa4mcaZ31KgtzkLYLZu53NC+s
	qxNFvf7tcnO9e8GpTdeGEaPV6QIsQ7cKMFBAke6XzaJAeqh595J9s1A17USH21SM583oFCoVUjO
	AFE=
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr54651791c88.6.1796312493622;
        Thu, 03 Dec 2026 07:41:33 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm167740204c88.9.2026.12.03.07.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:41:33 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8w8-00000006lmd-0qSU;
	Thu, 03 Dec 2026 11:41:32 -0400
Date: Thu, 3 Dec 2026 11:41:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261203154132.GC1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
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
In-Reply-To: <20261202141657.000002ba@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> 
> > This RFC patch series introduces the arm_firme, which provides
> > the common APIs used to firme service driver implementation.
> > each firme service driver would be implmented based on the smccc-bus
> > with common APIs and add firme attestation provider with smccc driver.
> 
> Hi Yeoreum,
> 
> For an RFC I like to see something that tells me why you don't consider
> it ready to merge.  Is it spec isn't finalized, or your have questions?

I though the spec was still alpha? I know we are still having
conversations about what should be written in it..

Jason
