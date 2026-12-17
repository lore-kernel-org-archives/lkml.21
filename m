Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=5RCNEJZ/T/J9xGr9n+dSCISNcT7x2W5oJyyQSz4kwCuo4pv3vfGJ1mcASNMnuAsZq6Ch
	 CMPOEztk7Zt3LzZNChvkcCLL7ZDd9VUNa4iOpnJlDZ/lE4XL5V8qypUyZ9CJPTv5DfhSv
	 RAOfOqcDKRr+JMeprQvAPathTDpuqKy5CFHs4+TOaW0qUBCQETodA+A2R8fu3Irzz90pZ
	 FdgAgTnmv/UvlzHPEf6GJF2YZFtwBezHpYAkDAZZCAyCdb7oqOSfEqmFUER6/iAS5dDUG
	 QGx1WXnIwPasMC/p446bzEmgmqa27dyjoPS1Af9fknaX6vmO1lJGbf7JUZnDruYcwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=5b9WLVmSZiaMY60zLZ1R9X+b51HRKNBAzSdrg3y0waPL6sub4OY8VhWXL49PtKDNGcEG
	 h+dILilfFIi5ITUlFUVR4hNCbuSmof73UvwQkXnp8WcOYMIAeRFrrpHHgimLxJmh2xMpB
	 EpidGti09NjmGs6gZwxk5abecJnUoCEP6UvklfSxl0/spDM1WoWYpiZtC79zecBAXoH6c
	 eiLGcYucXonA5TxTGiaRzfjjQwONsPw2O5I+kujf0dBNusI/UP6M4+JDQA3/lq3XCihZE
	 jvA1yP7Lih+xEPW+aBmuW3Tipb92mdsVGwwgkjrYGz9aYQLTJh1ysFZMe7NMEtI8xrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9101E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9101E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so332096f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=DAYnDLn/3iOUPksflizpiQ0emlL1cXpYjsS8ysoDshdSNtxdzL31TC01C45gAeVsH4
         JsS8cVdPfrfiBht9z9d1pqfC46DuTifkpjEYJN1hiR3p/XIa8wSOkWK2RiP9cQEky+BA
         Jn1v3gKMC0z/5wOhAwSaid8IWK1tJGqNuOwRZ8FZSpGxx7X5s189Pbev3rbhbzofxn3l
         IQRP84XunJ1mJZtj+rB+0ZdlguViJ0nI8NzAwsCHgUyxLgUUl8jQ11sgN2PMoYpKrpc4
         z0NqGTCx3ypK8vJs3mSE03QKx01GA0FSyFtre6zOwImPRsqR/6xPIXBBgSN+Vq54ghVR
         8U9g==
X-Forwarded-Encrypted: i=1; AL+hErGwUA6vv4uDqnAZdObAl5F3ay8e+MM5rjKzxtlE4k887ITzx0kzBAlTc3Ol6a2T1ft1pWq90pSO5U6OBMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtEDZM3ACNM+j7iKl36kzoKudUT1Jp+hQo4Sc1OhXiHTNaicD3
	is23xqIFREXagQYM2DWJcfw+yZFAEKExT/HcDUCox5uo1fZ1Za9EB0xX
X-Gm-Gg: AZFdTZcLy8Sn97hbnYn/uEiFeHf/D+OQ2ImBC1cJQPyCPZZ7P3wPioizfZfQA9aOb9k
	Ugvczjd8KuP70AWEhsGVuUz+nKesSGsKN7H3qE8/k5ZPQb1FyISMcQl/G95YzV6JthJkUr2W9E8
	3mPgrI7RnF5JMxcx/VQmMlhc5yRuX9xTyVZ9Zmxz3GGQvnRKkNRVD8O78Ci7Vg0fARkqVq94h7p
	xqCZXcjfKcuotU60rVbZblVFyZ3FH1gGQ0mD26vZzAbTayrUwBlFAIAToDqW0xRej3tQdXdjAPl
	PUbsEBNkK0Sq3rcafN/Nl6p3qgF0wAEEPbfqmh4rQbIRqGnhnK5MnrQda1q90GKAC0BS1+VqcZU
	7ga8arsvsFYoH09bY3JIg+2P/aF6zx+2ua5myb8noCKvgCx2QJqMDYjGhoX08SAR3SjDhrU5OBK
	HNqfo+CxJ9vPzh/Cz1IfoIFqqEO3tTUkvZBvtjvLeA7ksvwxWi04/u8pXrBV2Y/JJFHi2cw6u7w
	aeve+CbiLlH850s8jBJezEeTiS1ebPdXCS7lWYfKjjiDCEjrR4NoyMYZ30B6MTp9BQbyB/WIpe/
	onA3AT1AJrLDljFTJReU6UtRTmL6cm7D37WTbugGecUnZ0Rp0V0aIUJ4/MIzxzVjc5oD0xNhrOb
	Jdr9skSxmHAP0RtyhnnUS4duNXLzTGKw2Do9XMxqLvGOYNAriD2QgHui4PToRvXMrgcATTqLXU9
	Sg4+2IFekbqXuk3Q==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


