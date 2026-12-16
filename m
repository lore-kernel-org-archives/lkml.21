Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447316;
	b=zgzOM5WrL7BZXHjARW+qVb7i9OyOfI6qRCTVc/Iv1y/3OIptQxnoUAq4+r4U7gGLoIpm
	 QVDQoeJahbm7mM5CbrBtFsQcejDrtGlGDEzeR+zKNvpokIpPu1HbA/wfg39yoG0g1gI4B
	 uOYmRkVgfI7YZLOQWxZOumkNU4X3B25ovQoixd8MoJQvg9m6/KTSPGiA3JgZvU+yXg3Ho
	 Fc8i5Fr/r0r1wgvABjYNo2enZNKGpvYtqvZKghuRIffHGACo+tudSOP+CEtCVdXIXLHsM
	 v6VDVM5KGJ5aqByur/tmohWY4uWvs5VUlrsS+hwYKgPxps6WJvdt8k8NY4ariBkfCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447316;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=MAfkWXn+4YFR1fBvFjxGQFXHWJhOfOC2if6/5Bslrxw=;
	b=WlQwSVUSRyVlznVYA5QGPo75cOLph/eARL1jQ0dwk0vnP9/3U9g/rpIow/UBSL97sp8H
	 F6rJNivMfDBXW5hjd9BpCb3DwvvwBeW4irMCCWq3zFddKAZkTkCQ+Ho87yNWMzILk/n2G
	 1c7zqEt8L0KVsvv4eGslmaRyfuCfiqRjb22HCPJbZ511DDluJ6TrP41bvhAnA14S6PITJ
	 E79/RoXMm3yHqzkk6XfD3uIGT6EL2OfrUZslmivVMhA7eJBlAciwy+PqA0DRXRPovitOF
	 pB4CoFH4/jlp7FYoJOVW7otlNh/wNsD2HqDpYtavGdP24bzvxOq10XJolGvzjS4yOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=q2sZt9rP;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nuroAANc;
	arc=none smtp.remote-ip=54.240.11.134
Received: from a11-134.smtp-out.amazonses.com (a11-134.smtp-out.amazonses.com [54.240.11.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE0E606A331;
	Wed, 16 Dec 2026 18:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE0E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=q2sZt9rP;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nuroAANc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1797447314;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=sslfP0tuE8uymF6k9xYJKnPOU3IV3Dj3vvV64PNzq+s=;
	b=q2sZt9rPsQ1EkoZoNt1/9UYFN1NLYUYbcrMOp5T/xhNWiQvXxcXAe96cN+bd5fIA
	iUmWkiM84+OzdII1SUt6pg19wJjeIxqEoF32hIgeaKkuOU26vEml9yqQ9lLf/Mf2GI0
	bInFTtn1A7L84Idw+UYTBQf8fbqe0RWScKKYKeO8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797447314;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=sslfP0tuE8uymF6k9xYJKnPOU3IV3Dj3vvV64PNzq+s=;
	b=nuroAANcJPjhS/+ONpHCik9blrHQ+/zbAF3ugKAHPjAY3NPjbaFbLyZSWWvL97Hy
	mGXWhSVu2ryi9bqlnDHgDwrdLQWZJlk8yG5iCdwgYzGK8AuX1QuaHUQXAnzXaU24qDY
	zFnaXlpk2J2xlFKYnf0LahPXcNNopb4Q3gRW2UsA=
In-Reply-To: <aw8CcND_1HuKVJ5v@agluck-desk3>
References:
 <20261119-edac-ie31200-rank-stride-v1-1-3514fcccb130@ahmedabdelfattah.dev>
 <aw8CcND_1HuKVJ5v@agluck-desk3>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: "Luck, Tony" <tony.luck@intel.com>
Cc: Jason Baron <jbaron@akamai.com>, Borislav Petkov <bp@alien8.de>, 
	"Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>, linux-edac@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/ie31200: Give each DIMM two chip selects again
Message-ID: <010001a280356c0b-393d335b-a2b8-4e9d-b9f9-7fce11a5dd38-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 16 Dec 2026 18:55:14 +0000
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
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.11.134

On Tue, Dec 01, 2026 at 09:22:56AM -0800, Luck, Tony wrote:
> Applied. Thanks.

Thanks, Tony.

One small thing: Qiuxu's Reviewed-by reached the list mangled by his
mail client, and it went into the commit as

  Reviewed-by: qzhuo@nvidia.com <Qiuxu Zhuo qzhuo@nvidia.com>

It should read

  Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>

in case the branch can still be fixed up before the merge window.

Ahmed
