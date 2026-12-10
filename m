Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893538;
	b=x36B/RWXb7PFMHqS0J/N+isRd8P75wfTanEMpegSl4qK9tvtyJ7bl2hM6QEkLU34IjP0
	 1KGNSGQa0/K9WJmt5HRxj5ks4yQUjJoAHnUWLfDhWa8LiroK59INOvEbjNtK8uVT16mTJ
	 HM2H0Ngjkjer6E0FCBLlK7bFwhdlfbnJ57eN/OpEnrS3O3PVfNfywRn3yBhulwDj+/jsR
	 8HhKn+8cIjT9ixYAyEgri+2S5UCltE1OYqXaXQMhTxRAsDcNDUYYucAfmhn4zurcO+oVz
	 cWsOxXWcc8EyvEt/XvMzsCguJ6tYmRMsArr8cMt8uYykj0z5uNN1wTjny5ArNmpc7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893538;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iAvGInh8FhMPmauz7EDrt6MH0MKJ+nyJW3b5KuBn2GQ=;
	b=AptFEMfPJMVpzQtBGjxtMj/VRg7Hvrs6peuxeWylvv0tt8Y6JcAe5xVBZvYf2733O50j
	 TycaIpO0QGhPcU9FpnsfosLWNZcFpFapXqJSotIVy8Y3kfXDJJrCf3+NcnEwfeRzubX3U
	 YKV9yArnwK7Mrafthqmx7mjRu9z/FYZ+G3jsY6w5G18jSNQBgD6T/3A1M2gBBkgXsyBDn
	 8vlHiI6PpOUHu5Qr865pDYR3IQRGLfcf3bw/viirEFCaoHQAl5pkwWokZMTkT1jGNHjtx
	 2M3VqfXWh39tsLL2fbSmwurLAugpLdIdpUiRdjtfqHGv3lFgXxYqvEXD8ovf0Ghjd4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT74I04U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6541A606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT74I04U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639E41F00936;
	Thu, 10 Dec 2026 09:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893538;
	bh=iAvGInh8FhMPmauz7EDrt6MH0MKJ+nyJW3b5KuBn2GQ=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=dT74I04Ua0YnXm2R/+yLffPAodXJ4pP7U2uQLKgAiPtGggo4VvAGPFDFe+DkHb9JU
	 lfe/cs5dhlN/nsY0vc/dhm372+mqLfmyLrNdhAGr8LeyPssT1ykOqofpM6jJj+hLL5
	 zL5o+Es7B/fIdZCCFVVAyiiWV08oN8i734/k8FcSXmr/h2z7uLjLn3CcVIo3evQ3bs
	 +CNFcWtro/RufVqnszColQWB35++0oSfdixjy5/t8h+qhYY93mhuV2QdlDD4X70GDc
	 fAryAYnIxFFuL+kIyxro2JcUcwdB+bnS/zTA66P7hfVFazXFYHR/V2WC2MqYi8I+yO
	 YaxhLn4MbKR8A==
Message-ID: <75dbdf08-3e62-45e0-9905-ea0e1cd030a9@kernel.org>
Date: Thu, 10 Dec 2026 17:05:34 +0800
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
Cc: chao@kernel.org, Yohan Joung <jyh429@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 j-young.choi@samsung.com, yunjae00.jo@samsung.com, keosung.park@samsung.com,
 Jeuk Kim <jeuk20.kim@samsung.com>
Subject: Re: [PATCH 1/3] f2fs: set FI_UPDATE_WRITE for in-place direct writes
 to pinned files
To: Jeuk Kim <jeuk20.kim@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-2-jeuk20.kim@samsung.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20260828072017.44569-2-jeuk20.kim@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/28/26 15:20, Jeuk Kim wrote:
> f2fs_dio_write_iter() does not set FI_UPDATE_WRITE when do_opu is true,
> assuming that the write landed on a newly allocated block. That assumption
> does not hold for pinned files. They are updated in place even in LFS mode.
> 
> Without FI_UPDATE_WRITE and with no appended data, fdatasync() can return
> without issuing a device cache flush, leaving an in-place direct overwrite
> in a volatile write cache.
> 
> Make do_opu false for pinned files so that FI_UPDATE_WRITE is set and the
> flush takes place.
> 
> This can occur on zoned devices, which force LFS mode but allow direct I/O
> to pinned files, and on conventional devices when a file is pinned before
> the filesystem is remounted with mode=lfs.
> 

Fixes: 48d180e2bf5a ("f2fs: zone: fix to don't trigger OPU on pinfile for direct IO")
Cc: stable@vger.kernel.org

> Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>


Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
