Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665183;
	b=3cNIU8ly2OYyuydj5cWnjpkCYPTOFR2JPUrD3SUzDeRSbcCwwlKeXEYfTc3o4PqvuumW
	 u1e7Ie9p68KRBS12JRCj1twfnszs6pp4kbzJ0hV796Hq8wICvYuOmbuXOTJyRMTmHJ8yA
	 UZauGj07ZOIJyqQqqpOwcd/xL+LVch/jb9diYI9UW9woshXrwYOb50+OvifSyn8Cp/SdA
	 F0EwdFsS/6lFYQD6J+lc6MwYeW2AJwPF5aiOug7f/jHaVa8Zh8X858zN043BGdltlDEzl
	 lrwVvIBvmPXrEpUAMb44CfyoH8fT8TYlAebnvnlJBwabSrv/29uYYlADD3xYiqqNnPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
	b=soGvtBGzMBTbS8gD1TSn4iBUKxFgBeVFFZm0ns8Ubom1tWBASAAFiTi00psFr7k2hP2a
	 jv0VmHYGefZO6C4stK9CcjipszzUbamAmEsELJcW14HhCVOmKyzY2xlN5ilawQGzzj6Ij
	 cJkrrLaU93b9Q0LEW4ThyBpVJRlU3LNBgbPqQVi5+F1A2K/cwuoGfYBBYRU0uGAchngHG
	 eN55n9a1+H1JF/JEhQvozP+Ei1bmJf1jAzj7zu/c12x9sDt8nmWcRHRWRjX7P4VnZ4hlr
	 BNO43czAAfgwFi/ClbpBmSaiprk2fzWX8E0jDzJT2w5za/ylnODJJeJvsgV1ZEXeilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NoFiDhUo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D2A606A691
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D2A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NoFiDhUo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so5010296eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665182; x=1797269982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
        b=NoFiDhUoMYdKsDDr10OclZVTi+VxnTVDmLT8RIySj/CYrReBXPoGrCTwAZn1zuoO1X
         ZxZJd3G6zsBQ8MNR3eHpYagVV46pJv5sAF/WJtScvjwY7k7+MXDyIl7COlAIB5yqBWK/
         t9O8JBOtS6813O9yXGRseFeBxBBP73ef2S5T0QjwXTseiq7NE8KYWmusoZbXi6SA6Jti
         AKC5TAQ1b8G/jllFrorWV1AfHaIUsyOX/xab249ZM2AyDpDSg1h/0LyHiOTX8117ipQK
         cGklqNcKVVymdq9Nn2NrIX+IVvBEjbnqyYHiOJUrpkHwMr1kfQ7n3QDVa6UvS4ZJ05H9
         2w5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665182; x=1797269982;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
        b=pWs5neaBXCxIQg2SkDLGoy/8wVP6Tl5jil4N46ow31AaEuuqI4Xbdvyt2IVrbTtLib
         JhHPu/CqtMJeBDSCcoo9A9gMG7Z7A5MraCb1+Rcnf0zCSb4baTOIOMaRpXaOhvKNQot2
         JmV+zmSpa40sFiprPe7QfoP4T/JOhSTiyHrWJ71Zph+BPZP9/wcvcv8E8xzr6HdF7jTt
         I+CGTKH+DqrCmp/T3VSUy9H5teSz3iyDj/bnodZVWNQ2oW+dREsYNSVEN9d0ZU0YfHxo
         pOLxR0iifycR9JqHvaOdxtM/VlN69hB0/tt+y/zDwA381PYdoIefnd2PrDACRMDy/7GQ
         NYcw==
X-Forwarded-Encrypted: i=1; AL+hErHnQamTwu4/Cuh23IRvVeysgXZepoFxMjqPOc6ECGjcPHQduJAXS41FZgtAq8+f3JzLF/UlbBbd4AgLOb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyOKCEPs+h7UmT6xTRO3zx8ADJ6vp2rGcwp8CPglWacB2PwHcz
	aTS2HtrQmJOAgFixBVa1q4p3TbHOZdwUEbckOLvygoyAa8n9unPAW14rBb0tyLbh+eM=
X-Gm-Gg: AZFdTZdonPWPqMEPlFlNqSdmi7ioBDD9FRu/Rj+HPqK/Hd89fNMx+xrQ4bdZr9dcWKt
	dS6dPMBw2qoVJsLEJrWUPOSW7K7XeUET1xEElgSblUtztWGhcmDurU2/BBrVvSSPEZM7EIC/odP
	NevIaHpca/cI3Vrz6ipijcGgJr3M+7HYTgjHMi9vDs2NNDIflastPphYFJMPfRkMUNsqVW3W665
	5iSt5JhzX50XYJQXCXyYQGdpQuTzt6vbkmZKb9Qv5DUEPTBuZuj1srSNOG3ZAVzq0GlFEa9alh3
	11yF10zjhby/5ULPj2PjsvWJWBglbG6P+rvBG0HkDAliuHS5S6NF4ul57gBx7ABeI/S51tqP1LQ
	ZTdsRjvwIfh/wB8D2oeKLMLx6mLDBg9u72MnkuHOAl0NnzeG9CwT1nRe8hcD2wkAmDymaLc9FQ1
	/pR1tvtUJ8/NFUM6R1LHwx73ENqLYdeiOtmrH3w1yDf+kBdkfvLYhTSDC4NB/P3Rbf1aeBr9BBy
	fZzecXsHFWpNr5MTKg0vg9aQevcd59Orn19taotGVGaxC0+iXW56vMmRzhFKFUHfTE6gOHVMAmj
	eZvnu3LUhHmCFBbu8QfTMo72zGjmZ/MVbPoqDCh9slAAMvjdILAHnYryJ87NGd44kUHUsSNG/XW
	3EqI2fLeMwjBEO6y4lBabU8V5cvYWkEDsKuWX1BQBuB2qXZm48g==
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr12368899eec.37.1796665182227;
        Mon, 07 Dec 2026 09:39:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: asml.silence@gmail.com, Diangang Li <diangangli@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Diangang Li <lidiangang@bytedance.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
Subject: Re: (subset) [PATCH 1/2] io_uring/dma-buf: release the I/O context
 before the target file
Message-Id: <179666518157.30850.14311944210899461205.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:41 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 30 Nov 2026 15:28:36 +0800, Diangang Li wrote:
> io_release_dmabuf() drops the target file before destroying the I/O
> context. If the final file release runs via delayed_fput_work, it can
> drop the importer's module reference before the ->unmap() and ->release()
> callbacks have completed.
> 
> Release the context first so the target file pins the module throughout
> teardown.
> 
> [...]

Applied, thanks!

[1/2] io_uring/dma-buf: release the I/O context before the target file
      commit: 2a959c01b692c56c95867f252dbc8ffec5e2f769

Best regards,
-- 
Jens Axboe



