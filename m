Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334976;
	b=MZgOVd4LtKOQvPddKoQeD+6+7kWpLra/EsloVCNyVLODLigVVz1R6fuz15h/61z6NKnd
	 87rlwDNiBt5x4mX71I+Th7ybP4NABTBmZV99dlkm7kw7x0owHqlm0V7YhTVx/e+lgXFQv
	 Pbaj8xePNOkZ6Sb7TMuz8LkvH7Zv9GH7iI3vaNRVS3kejSv8k78pxgd3bNqpgFNSud3eN
	 DLDlZLzgeDXe0VeUu9t1zwTwBg9Wnw4YI0sntCItkKRI4iJ+wfFbI6VsaUDPHE5d17dwg
	 dndH/UeQiXMellYhyZ2yeryZewig7gdgDRgNZ8qMGIYook72VM9dLKCGbUwmGrX5fFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YzNfc5N01QmQ/BOEvGsAGvt06NRRiUE9yiWTPkT4hnI=;
	b=NIenPRV4PagJ4rWFslAb+ZdFaQkwdJSa2Kls8DzpxNEPI0HX5WN72iCA8X8rLSBA9Xq/
	 +DI9nWoTxV6n10EfijfPFgXodWmswBa0ys13QXgC9sPYZmm+/8WJdah5GqilGgu2MKknI
	 tRagDWr0hcaUUm3xoFUzvHRzqr/Ml0qzRjzaarLswoVdCWkMyzC2SAoikBcnSSVe8uXym
	 YY6Tc0AFZlBmnV8bwy5zRPmW+0rtpyff5Wyr+mM5Pgn+ppo8wGmtyplgHlIUVdAEL9nXX
	 j/GshGIim9jVhwNr0DB/Zr7uGzDlj+Dfbo1WKuD3Xo+9GBkthvIT90TN1ep3gFQ5hxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sMADTP+T;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E23606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E23606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sMADTP+T
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JxeXlmAZRVT/XC+NRL43mguybtvFXnD2q7p0MyxMFhc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334972; v=1; x=1797939772;
 b=sMADTP+T9Iv/hKQXDX2em/W0A7tRxacQESQ7/IZCfTQ3xHInWv675/7wvr8QY0PCQTwxF2g/
 b/1vkAeUTBAuU/80gP28WBFDbxNA/253ImGrZDDSfdEzYTi15uNmMqM0T0mb94aEiwwmASLgRuy
 MJjPALBdjK7bXrgYB1ghKK2T4jNcFIa4NPpwPyEWlBd85LLWyAIESu2n+MeGgvVmUpYTzdGykeM
 jW5daKE9ku32qysHG7MsPdPFuLqoyQBtqqnNGKiMQleU+AgEGxfqHNCOXy9G5ogmxx0E2zU7e9M
 IuUGERAHXl8h4Jeu8hiAq9WuHKpRolDBEh6+NFfE9YYtw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 15e44c77fa993ad3;
	Tue, 15 Dec 2026 11:42:52 +0000
X-Mizu-Trace-ID: 15e44c77fa993ad3
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 19:42:47 +0800
From: Weijie Yuan <wy@wyuan.org>
To: "Yaoze Wang (Yunyun)" <wangyaoze999@gmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: Add i3c Chinese translation
Message-ID: <ayEnt2lj6Qhxfca5@wyuan.org>
References: <20261115034307.15-1-wangyaoze999@gmail.com>
 <20261206132736.31-1-wangyaoze999@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206132736.31-1-wangyaoze999@gmail.com>

On Sun, Dec 06, 2026 at 09:27:36PM +0800, Yaoze Wang (Yunyun) wrote:
> Translate .../driver-api/i3c/index.rst and protocol.rst into Chinese.

Please note that this v2 can not be cleanly applied on top of current
HEAD:

$ git show --format=reference | head -n 1
28ea7058275e (docs/zh_CN: sync process/cve.rst with upstream, 2026-12-04)

$ b4 shazam https://lore.kernel.org/all/20261206132736.31-1-wangyaoze999@gmail.com/
Looking up 20261206132736.31-1-wangyaoze999@gmail.com
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 3 messages in the thread
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Will use the latest revision: v2
You can pick other revisions using the -vN flag
Checking attestation on all messages, may take a moment...
---
  ✗ [PATCH v2] docs/zh_CN: Add i3c Chinese translation
  ---
  ✗ BADSIG: DKIM/gmail.com
---
Total patches: 1
---
Applying: docs/zh_CN: Add i3c Chinese translation
Patch failed at 0001 docs/zh_CN: Add i3c Chinese translation
error: patch failed: Documentation/translations/zh_CN/driver-api/index.rst:22
error: Documentation/translations/zh_CN/driver-api/index.rst: patch does not apply

I'm dealing with dependencies between in-flight topics in whats-cooking,
will get back to here if needs a rebase, which is very possible, I guess.

Thanks.
