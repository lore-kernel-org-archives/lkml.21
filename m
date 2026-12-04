Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371040;
	b=pxfC+DEMFDdzaX4vFkVaVqNWS7xsLJdYkZ0oKNG1oS3E2MiTjJtOxR+9Bnm9B97XgUdE
	 ZdTdOMg6WMXSQ9PD8/i5Rvgo9X/r2FXjioL1aSWlJ5dzd9VmiKo9NPlotuiNzvseHG9kx
	 ZCu13mXtfVU0DQLFAp8S9VfcWFg7pvM4Vwd22Vc+WMyWghReLfSKk2M9vtGRQILx/MEXb
	 /mVfpT2HPN+QKpLJ6hW89YAx7LNBjyxKQBKfX9BndMQihxS3wOCss/laLVSDAnunbFWgu
	 WrcsAFpX1OcbzyWVWqqz5rVAVrMBKJH04xo48LEQoJs3K0I03Rfyh70HMTDuXNiiMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371040;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7gIOzjYnqU5u5+s01Q8YxCuQ0z42IywHpxwaaGLDI9I=;
	b=nB7IzBp4UZJwM/O3kMYq4Vw9akOdtbFbBat7NQzVj8o05hiMvOtnj4hnfXSVZ+QETvze
	 JLIefMedvpl4hh9HlZotFeLqCNsG5FWKWYcvAlJw1pXTCUfjx349YEMcHEC5UHYla1Ihf
	 QhI5Z6gdH9m8pML9/22L4Nri7uB/INWFaAaVZoisWc7Q2g59UyO9u2jU9Xz/TX+T6Jn+K
	 1i0ARSM2kgHWP3OMnei948pWtcGl8Cp912HN1X+5REeNf6NleI0BNfxvChXtWufD7jXjL
	 96+QLiXytMcQufydkOEWrXLTlDRu544Gl3LQu9AguTgSCGpxjFhKaOdimqwH8UVM5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBF5606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:899464cca8d85eb5654f6387084901fa,BulkI
	D:261204155714J3XTS5HR,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1700587904; Fri, 04 Dec 2026 15:57:09 +0800
Message-ID: <e8367531-9f4d-4197-a3c8-30b05cea88f4@kylinos.cn>
Date: Fri, 4 Dec 2026 15:57:06 +0800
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
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals
 are unchanged
To: Aveline Noir <jm5905938@gmail.com>, SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org
References: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 01:47, Aveline Noir wrote:
> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
> 
> Return early when both intervals are unchanged.
> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Thanks for finding and fixing this, Aveline.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
