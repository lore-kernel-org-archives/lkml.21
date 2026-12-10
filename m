Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921258;
	b=lJXfNViYgVnfdVmufriKSZvkjp9waFw4MhG/L8RClTBdJySfbycrlKzikRFd5e0f78ew
	 ZUAx3G/wFLiNgVNoHtjUE9JO5qjKwu0i/JhadL6aHyJsSiMe3p1XuLu8w+AJehCwyPe8G
	 SbzCWlxVdwjwOtl1J9QhEkBHJQyy8//7OT2mOMl9dY6Rqm/kYAja1XLg87EBQCOTWfZh+
	 FLQ4EkkoUrCryfWGhe43didfLfw2UKJL5lPvYdHZhIuDJ/uoyJr0cblBIdLLkyfSJRn3X
	 KfiPnLDtuJ5dTdA0c8V5whdy4Wqn5IVztOsO5TnnFiXw0o/pVnXEWq1t15+jxskn+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
	b=BTUCq1nModmXmSDE4T/zdyWrpBl7BUlo5sMXsnWP/xEieXiOjgTIh268ng7CrZNB0wkW
	 GpAkbK8aGOtHDuGzvQUvSy4VGdaXqVgGl80tOgvtPGPaGsO2xPjqZh1P/J+2L3PoD3I97
	 XUzlvuQcJTXJx/aD0rzvmAgr8ghMt/MnNPRyxznIGoNUvOQonJ7p6TQW81Mi4oszJOHtH
	 IGQCX2oDjBjQvtRi3Y6ZV2fvEc6b6yLIUESaqbqhEE/Ah7ysxVWDgIOBsv+jlw7+ILdJk
	 ER/3UBSfmIVFL+HVqfveYO1sS+Un4EJa9IDyF0nO0oqEktH9BHzIdUVU7jJPnsdNgeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC5D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57f16997391so9475b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796921257; x=1797526057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=I1GZ3RVJutRg8CB/A4s/FbUTMYV/8NYriCGhoqJ7+2+98oImgDBCL8dPfmBeg7g9nh
         Bol0nY9BA7jad3c40FW7lZIlQfvR+kQRGb2tpPRFnYSptKBfqLrL88H4aIVlovRCSu03
         Iz1NBaeEiBX2SmO7OJpFPkE/Yq24YvsYahP63QeecP7Gg9pUX9482n7FhP1rFM98v2ai
         38xy2/NSdUfl4woWWqxDQLdamTnqeg3JP1jdkpA0Pqh2d3WeqGzywY4570j2jXUDTPkW
         /h3UI62pzt4zTsJHDVqjPnbzLi31fmMin3cSB4nIdwwEcy94qmgwGQ/nlsIhfVItFI7d
         HnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921257; x=1797526057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=Ixwk7fx1FM3FTWUuEgw+x7SCNorJk4ff6xiA0fv6QN7Zk4ZxVu2zqtD++UZxIpyqy/
         d8ydeZhiBCzUVf74Vs/7YChPgMWVXvLsUbY4EFBpkjbYarK0X9wniSk0eu+PXaA8EGKI
         YhRSPSCrqQQ1nEJLZ7gF1t484Ehfl+VhPrWBFAtvpsIRFiWTlL+y7QV2UGx5mjBmPN8K
         OLxoejPXO2RdO25goppQ0VPYAl1/z493njSeQF/AJ74CEQBlF4/Skye2aFBouUI8jsAw
         WjkqU3SzKIdytgob2OFl+OYWx5oiDHMycGv5eQxtBnnGbt7we/gEzdz8wuRlsakBRsPn
         YQyg==
X-Forwarded-Encrypted: i=1; AL+hErFfbOHPTrutqOGfPcm2blA38vUOytWQwzgki3mt6vHrMzKMQOVBkoWSvIriORP/BzBgjqIrbUnwhhtW5x4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe9g+ZkfR2k85GKD+N8WO29eKg+q2vQWAdX0IiZfnErFXrvvfO
	drg7ciJnI79tCmk786U37ZtzooBJk67464Bwou224RmID6CPwJEdliHr5KFxkuc07cE=
X-Gm-Gg: AZFdTZeDQlhtijuGmnBV8kotufAB2tHcrBgZA0lDlPaWmz3Qh+9RL8hWt/4iqRQthHR
	P9toK1J6d0Rmhi/wzjly2Z+i6owqm7IrShfPnaD7OQDpC5MqmyddpHXNIFEqOeVBixNo/HVRwuj
	Dkd5+zAR0cfbqvq27WID1tihWlCiauBy3iL8iW0g0Cwh46KmL1h/+ZMrhWW74dzIOT737nHvNaB
	VDhnCJ7YMWy7ae57Xniwqo1e4wboPkQI10eMZfDMOEFsL4wJIfRPCcI39h6O/OWO0XC7+qRcwM0
	FPcIN/xEYt1N8WcDwlTYvNAvJ/u/cCTecHNW0WluDfP8IAFy3oaUpABW0z63EwnRDVwc7Q+hY0n
	RP3HFuF1j79gbP/VV1OiHTvvSb0arSSQ5nibir5ZsTxZoWLcCRBJeEq2biGSODA4HzmDrWArXmg
	y74Kro1BoulPXIr1nFejvo7860uu6XuWQB1mAn09GfV3PJtqU7YXB5Z92bu6bXsYAM4Hgu21b61
	/dh3zgwJsSTsguL34Akp5u1U7gfH2+bbwytd1OcyB8m4W/+b9X5L2oiCiObwzXMUX0DUQzD93zk
	aKIyVlwjlaoMCoDcuEXwZQPEvXzVLjxP3Th99gBkpxEGGiog
X-Received: by 2002:a05:6808:13c7:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f93efe462mr5934201b6e.46.1796921256741;
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm4072688b6e.13.2026.12.10.08.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Daejun Park <daejun7.park@samsung.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Mark Brown <broonie@kernel.org>, linux-nfs@vger.kernel.org,
 linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pnfs/blocklayout: include linux/pagemap.h in
 extent_tree.c
Date: Thu, 10 Dec 2026 11:47:33 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <02E747F1-4AA2-4357-B31C-88139068564B@hammerspace.com>
In-Reply-To: <20261208012755.2570332-1-sashal@kernel.org>
References: <20261208012755.2570332-1-sashal@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

On 7 Dec 2026, at 20:27, Sasha Levin wrote:

> Commit f770d34f7112 ("pnfs/blocklayout: report data lost to a failed
> LAYOUTCOMMIT") made ext_tree_mark_committed() call filemap_set_wb_err()=
,
> which is defined in <linux/pagemap.h>. extent_tree.c does not include
> that header and only gets it through <linux/nfs_fs.h> and
> <linux/nfs_page.h>.
>
> The pagemap-headers tree in linux-next removes the pagemap.h include
> from both of those headers ("nfs: Remove pagemap.h from includes"). Wit=
h
> the two trees merged, the block layout driver fails to build when
> CONFIG_NFS_FSCACHE is disabled:
>
>   fs/nfs/blocklayout/extent_tree.c:756:17: error: implicit declaration =
of function 'filemap_set_wb_err' [-Wimplicit-function-declaration]
>
> With CONFIG_NFS_FSCACHE enabled, <linux/nfs_fs.h> still pulls the heade=
r
> in through <linux/netfs.h>, so allmodconfig builds do not show it.
>
> Include <linux/pagemap.h> directly.
>
> Fixes: f770d34f7112 ("pnfs/blocklayout: report data lost to a failed LA=
YOUTCOMMIT")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://d.kernelci.org/i/maestro:e6c2e817bbb13b4860911e73ce6c66=
ae2729dd90
> Signed-off-by: Sasha Levin <sashal@kernel.org>

An easy one:

Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

Ben
