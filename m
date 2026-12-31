Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709941;
	b=28gGcEnt20TfJrvAeaQlMk5kTdREzZb2mEM9gf+JSgGqkn5vmYeDo2VSzCpt6Z+z497z
	 HQgaHGw3MT5F0VLQMqaY0AEIQNauJXA3IkNDLeJX2M9dRAw249mj9vUXFaFE7S2WizA4Q
	 qoMfW4+9u0a6oiamUQePxKCybsGHN8xOH1rsz1n0TbHzL0pCePduvJAjLy6425d0/M7bI
	 daUv2dyGZsYrnncozDZobcq0xRqP0JZnTQ6w980zhYM4AbMXcJrk83O16patXX+v7aH5/
	 RYpRBnIFJINODtm8fJZCtoahpit40ddT5mk0QlZbAOQtbPJiGdnO5IeigHz16xaL2xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
	b=KHBRDkLF3L1Y5PxKSg56GG9AluMMu4/Zirv2Ti6s+5PN7jTm8IPCY49fBKAO7bG8Y3x2
	 FwuowhMAwDf/Gvsb5a4T6UiF2NkY4yTG9ZtQ8xvbN7z3NcwdD0tZmpkHP7eq8Yw8rnUf+
	 Z1bDQCZTu9Celt/WWRnIlD8F/c4duJ0W/ZS76aMeRjDtFnUBv2dJASvPOeK2K6/Ydvuut
	 SrYIMoTLgoYUB+jbiTD0FzEu5q7pllguhaHCykyGVZSHLAJy6AWykORwlSKx4uUWzYg3a
	 IIH88RAhh5dUBHOkPckFL8T6/Yxugu0yXPClE9olGVbKKu8duDIQe+kr45bJt3o9d3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ;
	arc=none smtp.remote-ip=91.218.175.90
Received: from out-90.mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C24606A689
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C24606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798709938; v=1; x=1799314738;
 b=XfIuRyvJHn0uV86kAH5sa+PKEvuewvhPpBu6DP8mie4pmVKKw4NwQ3+Nmx/yubT7WUO817m+
 BceEJHKK9zq6ro6ajcAdbHkNJQlqI+l/cnA2PEtxul5ZqW/FjHLlyx/AWETM++KDxDGQGWsN6Dh
 HuFWFYYClBhTnWDcbqsBV0WM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0d43a62ffe13d33b;
	Thu, 31 Dec 2026 09:38:58 +0000
X-Mizu-Trace-ID: 0d43a62ffe13d33b
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: xiang@kernel.org
Cc: chao@kernel.org,
	cui.tao@linux.dev,
	cuitao@kylinos.cn,
	dhavale@google.com,
	guochunhai@vivo.com,
	hongbohbli@tencent.com,
	jefflexu@163.com,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zbestahu@gmail.com
Subject: Re: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte extent records
Date: Thu, 31 Dec 2026 17:38:44 +0800
Message-ID: <20261231093844.1488792-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
References: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 12:40:48AM +0800, Gao Xiang wrote:
> It seems
> https://lore.kernel.org/linux-erofs/20261230083850.696126-1-noiroao@gmail.com/
>
> describes the same issue, and I think that fix looks better.
>
> I will add you as Reported-by: instead, thank you for your report.

Agreed, dispatching by the record size is cleaner than validating
the sentinel value.

Thanks,
Tao
