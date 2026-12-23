Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023341;
	b=k8KfDILiITZ72uNRu+KLYpYUp7BPJ9Opj0EGWBI/QO3uDI+3z7ZfCPgZqx43jXt7buXI
	 sCaIon6+H5afSY3/Z8MCFyMpF699pCSxKYHnlLwyPgmam0kkqL/e2x+MHNZlVzwdAqKip
	 fItgLpujP33c41sVKliBMWjtBSkUnV6AayOvuE9n3C0jIcUaKFSShevYKMa3ayTX8Q7NZ
	 /H3q0UbZfxjbpamxAR7urEERxKn04xpqA1O5dk2IU//aV11eEv8vM5u6gPJ55rscq1+jD
	 RirxA1GiIixFU6r1XLi75e1nxrblQECANc4jitzQeZKcNR8DHtgeVyD7JdluiN8FNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023341;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4/Wl7IzcnEAx2qftgGJV6b7+k3lM2/Ac6EuhW62YMNk=;
	b=wrybL0mc9E3yP9dL0s5s2bYz94qNFgpLGkCdSi6wvk+e8pXEqKcZWV4HW4tMwBivIotS
	 b/nLXKPumQsF8K2StlPUTujzxUru656PcLmR3Y7NSl3K64wOK1zPn8ykhjXdyU1AlTDWY
	 iDboomVPmdFCW4IZgUWixcJ/0vQP/ercZPbi128bTkEfpw6Jpkp5uvp1GoRxOP40+xkQ3
	 3kxY7d42cOwdhdGC05kxhtHFLUO4/Wf/INA0dNvTzPu/JV6dlhAQL+67KgkbCLqtxqcb3
	 Ee4LjhPiujHzZUBn4blNTaN/NGN/U6OEJEm5wydE04t4uJ9U3Cela96NbeY024w76ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OhigENS6;
	arc=none smtp.remote-ip=95.215.58.114
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087ED606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OhigENS6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZJgifuNngrQC5X79srT0ZUul/j+mawSQcNA/CAAWW2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798023337; v=1; x=1798628137;
 b=OhigENS6EwiAHw9TtTlWo0RS1Y83JnpuGLsavjGaQ/4olHqG8U47k42DAZ2wYHDVmubxuvxS
 pNTkno5Tf2KiYELjk1gR3uyeKrKqIcHDmzD6wv+qOy6ixFJV401mn6BzyZ5ZQYplK9vA9DHONd5
 aa7uMRnv2N/u9vXlNJBxPC9Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7fa573a684096ab;
	Wed, 23 Dec 2026 10:55:36 +0000
X-Mizu-Trace-ID: b7fa573a684096ab
X-Migadu-Flow: FLOW_OUT
Message-ID: <50128aec-c46a-4637-b8a5-75d6fa438c6c@linux.dev>
Date: Wed, 23 Dec 2026 18:55:31 +0800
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
Cc: cui.tao@linux.dev, linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 loongarch@lists.linux.dev
Subject: Re: [PATCH 2/5] iommu/loongarch: Add paging domain support
To: Bibo Mao <maobibo@loongson.cn>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
 <20261222120057.2134283-3-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222120057.2134283-3-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Bibo,

> +static void iommu_translate_enable(struct loongarch_iommu *iommu)
> +{
> +     u32 val;
> +
> +     /* Disable */

Nit: Enable?

> +     list_del(&dev_data->list);
> +     info->dev_cnt--;
> +
> +     /* Remove device from IOMMU HW */
> +     loongarch_iommu_update_devtable(dev_data, 0);
> +     dev_data->iommu_info = NULL;
> +     loongarch_iommu_unbind_dev(dev_data);

I noticed that we release the device table slot here but keep
the domain ID until loongarch_iommu_domain_free().

Given the limit of 16 domain IDs per IOMMU, would it be worth
releasing the ID when the last device behind this IOMMU is
detached from the domain? Or is there a reason to keep it
around?

> +     info->id = loongarch_alloc_domain_id(iommu);
> +     if (info->id == -1) {
> +             kfree(dom_info);
> +             kfree(info);
> +             return NULL;
> +     }

I wonder if two devices behind the same IOMMU could miss the
initial lookup when attaching to the same domain concurrently.

If one caller takes the last available ID and adds its entry,
the other could fail before reaching the second lookup, even
though it could reuse the existing entry.

Unless I'm missing something, IOMMUFD doesn't serialize such
attachments across different groups when an HWPT is explicitly
specified.

Would it make sense to move the ID allocation into the !found
branch under domain->lock? This would also avoid unnecessary
ID allocations.

> +     info = loongarch_attach_iommu(ldomain, iommu);
> +     if (!info) {
> +             loongarch_iommu_unbind_dev(dev_data);
> +             pci_err(pdev, "domain attach iommu failed\n");
> +             return -ENOMEM;
> +     }

Running out of domain IDs is reported as -ENOMEM here, while
loongarch_iommu_bind_dev() returns -ENOENT when the device
table is full.

Would -ENOSPC be more appropriate in both cases, as documented
for attach_dev() in struct iommu_domain_ops?

Thanks,
Tao
