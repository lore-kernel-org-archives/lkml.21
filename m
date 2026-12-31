Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712217;
	b=nysOe+dWLsFgdsl1pUakGSpAbuRLu4LvtzBLffDx4ajtEILC7YkYmOaYtSDr0bjLfsxc
	 TMThCcxTQ7yBc7Lk6frjx7m7MKLIuADgq8cF7rJuwD/OZk5AaBXzsfbj26s4jI9MXqt+n
	 3yoMmVtiA+gp4msBL2+xYDRsY+DVxxsh2DA7czONnumpU/zkpoLrjEMq1C5Y0R6iLRfdx
	 Nr1H8JKZY6b3+5illbzAINjxDNtN0RKwG0hCeMLZOXJZLnJJkgRBVXTxwJb5fZESscJb5
	 qE/oXv31Fz3vF4WV6Qt8iFJqrg/tJYD0TsVEVMTMzIjfy/HzTQX1C0wms4Roh/UVaJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
	b=xMhYJUJSFNdymMK8cm4+V1QH8SvVq5mwv8uL37ElfyOUrlem/Dz10iqwNE0G1zuu2Ju/
	 UepxGhJQCvKt/T3Tcjg8IvGN+O0e7SBAjf6FaIEwaV7YqwtDQMJZD7oEAZjwSCiBYFgjN
	 p9IJ17f4isYTdWRZt0VhbGsUwZ/q9vbFPiCf28r2J3yIuK/Ve0jMkrj0ngdT47hTQXU4z
	 FH3Zxnt3G4lcYkRqgdWgI0PufHI0UsoTUDnzQZCItWcViiHuWgSsoQh20OA2uzRYBil4O
	 I1xBjNOh7CYS2z0aQ8oDoe9XEt8nr24/W1Sgue2R8Kc9l4mz59cePwtM7pmWB4P/GTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pRVEOF4r;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA247606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA247606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pRVEOF4r
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso60970765e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798712215; x=1799317015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
        b=pRVEOF4rkhHHIyN+cdU2l7LC0Ktrt+Of1jEUW/fact5SSVHFahyiVbjVcUQit+z0HM
         SZi0wvZCAdUr/mQ561P483B6ahCOWvl7xSyJmgGhYoNBE16LsP9Bsd7N3QvI4ceIMwYY
         KM7+IL6E4mKT42v/rhl+C+FPBZOYYNLtXRlGA0o/jYAo8AYE+4azXd1IbgvpqC5emcNp
         Ii6iMpsyCKG10HeIO4iQx2Il6mNHD793D3ngr2etMUlkFSNllgJ8wYN5cUdn7n3WzhVU
         gql3Nopt0mCruiDJEd4lGEXeuxxATp9s97FdSN/vQRgqXd08BhhI5rdzrvmEjXHW+GEU
         s5qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712215; x=1799317015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
        b=VtCb3Fpc5Tdg89lp9c+EtrLRRqueW06bM/jhgEsefAbYiVXcVFaLMjPpgZL/fpmRoM
         Bq3SsdsLS9a8Mqpe+ReX6IeO56nrjnrC/2ZVEGb6nIYOORzKSUiTQQMCDwG7EOr0up7c
         AIrU2U92aso7+CsWM5DTiye+xkiBSGxR95vZoLvxoCb99Fx0UlUS7W0IsQV/8C6xkcu4
         7oLOPb+xJLoH4CQmPFs76nOqkxCDJwHFtLzBhoDIm7tDAQJ2q7sD6cFVi1Jz7dpdcxc2
         0Hm5NylS8VJamJybxtg2bOHCCr+yhKefr9hXl++fPextbyuLlvdsj8mUmGHRl0SDVBdh
         8PZA==
X-Forwarded-Encrypted: i=1; AL+hErEopA0CI2hPKqQ4yXhgmSm9Gj9PVX1IneURcJs/DS4OZrn9BI+KCzN38SXfVzYk67uHJvrn3nc3i3HmoNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFV7rkjpXLOT/MnvZbDUGrA5qfSkzlk0YHYBcRU/3m23ZHYPpG
	XSRFLT46sfJST4nnPAv3+scaUjxq2S+s0DPwOi0KHib+3Wfm+BWV0JwrFhflgiTjym4=
X-Gm-Gg: AZFdTZcg/m0ise3Cw6EmZVjBxdzIIgwPzKIEwS11az3dmtbvcRKam/O9O9YSVHrXOkU
	hDrFg/OE704/mBX9AVtJQ+QgcTD5L8/ScTYl99i96EqoH3ZiMy/cPLXyY2VUfSJxBY/+PblxhBA
	jZBS2O6qoRUsuTjEEOoq0EI5Tc52Ybmm+qJC4k8505kZWr186ePtMgW98pddGOLJkp1F4hfXK1w
	g1VI5FPyiQt8sGnRoGeNl/f+lo4HGEnmJRNgi9VsJ5fA4/EUIRLNeRvxgbnaBAIk61JxpslShkd
	wqjSWgRN0ZnOyE7oWvtaBrrQgxflanDIPut2MQeDo53G9WN/bIOfV14QsU/lbfyfUtyrO/vzHpV
	ob+KEaqI/IjQvNMqo4D2JIroCvCL5vUs3w8CBigShhxrZWuFISGDzdWh9vKEO8Nnhd/lOoXtAbM
	CMEO6R+Q8vv7lA32Cfz98P+9S2LjLWNhE1pDM4PiVvLN/XiPKggfLMU+7aBOQjJ7nq5BNbjZ9V8
	YswtHiyM8X8e52tBo3qECGdyh0v+Wr77FpY3ky2pltQ/0nHHJDiahH7tBTvbqz9R8vdQZBvTuKQ
	VeDEuDP+CaqD61juPOuQrAe9i9ptXgK7dv3Shr21m9f65jEyKem26hGtvqv19oSS604qXf1Uq/1
	dDkComQ==
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr428009665e9.19.1798712214852;
        Thu, 31 Dec 2026 02:16:54 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm889544045e9.15.2026.12.31.02.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:16:54 -0800 (PST)
Message-ID: <f51d65f9-318f-4ae1-aeac-b6b4e28f6fdf@clyso.com>
Date: Thu, 31 Dec 2026 11:16:49 +0100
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
Subject: Re: [PATCH v6 00/64] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

My local tests recently hit many of the problems that your series fixes,
so I have already applied the patches without open issues to the testing
branch: 62 of the 64.

Tested them for 12 hours locally and no regression found!

These two are not applied yet, because of the problems we discussed in
their threads:

- 30/64 ceph: don't add caps to sessions whose caps were removed
- 35/64 ceph: shut an inode down if its dirty auth cap can't be exported

Thanks
- Xiubo
