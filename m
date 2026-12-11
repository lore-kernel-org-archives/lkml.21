Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993956;
	b=yS6s/2ffT9qsQSCcoIZvUvgnBD4oTegCtiICNFhmtFuJeEse8WzStwAC7je0W6F3tod7
	 kbdR9HnoJIw80zkhbFeb4zpDnOexEwClLn98RJUujGRuNgpmyjUE+Snb7VKI/VUO8QAzn
	 u/awaLbRkEo810T53xPJ27bUoWKrNwVYnBB8JNwKIsAPrVYmsBsa+sF99b+JVF2XEwvDc
	 95Q6f3G5tUvvAy+nDU5ZnYuLykcaZSRRM1zancgmWTaMw8FwjvxAbMf3Ys+j9Vx4OtvbF
	 aKHupm/xv9MfoS9QUYxQ+MIoyt+WklbtWkfmFNnGF10wpXBdB1g5HJd0iErvxjZa99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993956;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1rwsU8u15BeyZTj/9SrLhhRakx+gTRr0s675tcMH6UY=;
	b=FAYSMsbQ1dWy67rg2SsQTYvmrBjZIHFBSBIA3CpUwy7rpvUY2dlhPegos3ScjWkP1ihy
	 fz4CJeLj6scGR4dqBqy1ygV2YKrFT4j/4dWjnhKzSxO/b2x2A1avzKDV5hXGuC2Bp/c3o
	 CUOBIKU4Eu2q3j37mtxV8LLSu7g6zjeyj+lL3ExpwG8auO93PGslRk1SoIw1zlUNi3whS
	 6rzDm+xXWbvrAdEyzX91DGqxcl7PqxQD7F2V8z6b/D3nN+rRF1mTiAjMRzWns86VXibdD
	 aHazCQ5z8Zy7GrnCg9wC2SLw4ftDB4Ycx/n16Eb7ahhJrkJLvOgP/jjL49zV3U9OMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="A3Ie/wxF";
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A32C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A32C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=A3Ie/wxF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cAzBX3gGWHF4J9KnKikYP2OyytxcUjpZx5rGah8go0I=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796993953; v=1; x=1797598753;
 b=A3Ie/wxFGywGxXLvOq7KopeiIG2oAT8iCrLUR2hqSaX0bNrUVgIvnJME15MLeJqk8gdIqdk5
 f2uUCJiECcnwW5yX4Jk14bu3jJOSu9GX6qHWbzeaPHAuwlomSHyUfiVjirbBdRedF0PDyT9cpfM
 iCVstUWNSvTrG4eMCrhnK0Ay9xq51ymwBRHVTTt85U51QvGe/QTVfRbTW83CJELz9tqoesHnHhL
 jDFn9ZoPDZ6oUsxVsJ1ImaWdkmNluQcp8hPHBrafmC+Ip774H8lVJ6B3cohXqGeuXoI1R2TGQse
 aEVQ+OxsOM8jjhK2GQcJmKHu0h8UQfUnSWR7rpH5naKRg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e0b7007f5cec052c;
	Fri, 11 Dec 2026 12:59:12 +0000
X-Mizu-Trace-ID: e0b7007f5cec052c
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 20:59:07 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Zixin Wang <w1355457260@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] docs/zh_CN: Add core-api/irq managed_irq Chinese
 translation
Message-ID: <axvzm0HNEHqxnzzt@wyuan.org>
References: <20261120160539.103773-1-w1355457260@gmail.com>
 <20261128091723.983803-1-w1355457260@gmail.com>
 <20261211124439.3004704-1-w1355457260@gmail.com>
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
In-Reply-To: <20261211124439.3004704-1-w1355457260@gmail.com>

On Fri, Dec 11, 2026 at 12:44:39PM +0000, Zixin Wang wrote:
> Hi Alex and Yanteng,
> 
> A friendly ping on this v3.  It has Dongliang's Reviewed-by and is
> listed in the Dec 2026 #01 What's cooking summary.  Is there anything
> else you would like changed, or should I expect it to be queued for
> docs-next?

If nothing else happens, it will be later applied by Alex. But given
Chinese-doc-7.5 has been tagged, you may have to wait until next merge
window to see your patch be in mainline. So don't worry, just wait
patiently :-).

Thanks.
