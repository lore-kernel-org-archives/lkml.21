Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665182;
	b=lclSwoDTCLKDtS3gzrqScoLmwxveKUWjskSERZq+BQBe25Bqoak4k+EaIVGGfiTPd1DR
	 g48Kmz5yQGjW2O2hLrLdRUW87tGwSXeNeFl5zw7Sej23oNB9Ei6lUCHlcoNCWx+AbPas5
	 MRRqDeYVkvcqX3j7OmOqND82eAxqmVL5G5FUQV2YVxtXTm4gtvragRkCpB8BZUrcc+bAO
	 Mk1B6uYzxWaEHVLZS4cRH618WElDizPS3jWPcKKiIrtVei4lhO/Dn/OnyVxW24v+LASZ9
	 YVLB6NtTowzEcFi1r9mJkIiqJpHBwoqXlXfe6w7LTj+eQ/7BLo8IovBvXChIKNi34ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
	b=DZ4Zq/W23eQU+Or6IWMCwo9OXyUyjfA5FShqZ9J9YiiT4XLm/nzev1K619/GsDKgZK7L
	 PtdiHRmuZXV6PQhSAaxkm8RsUZci+ol8bxVeFORFP6o6/IiO3lAmFH8aHkDh+UmtSpJHB
	 SkXs3tBEFd0guK56OM703Uq8AIzRRky9NWHR6oCQc1jk5vPACTjouAUvp84t3juzGoeyA
	 louW/4OUKuiiv5JUGff9FDQzxN7LKLIHlHcPv2ciYlXCgQ0GXtOXSXTkK7ZDO1l8ok28g
	 XvHtvnHn6ofiyUTxyWYoB1GXNqT6cxs8xTqK79ZiWyNdeYZ5Z1sENwnLnLTkHZJRd4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AD6606A682
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AD6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so5080996eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665181; x=1797269981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=Y7d6w1Fs2vp7djBOyMmsIgl0EgnINJvWjdK97rdvUJ5YZrjmlvzt8P33Q4+R1TyMp+
         cnLLl/38MklXDAcYfw1r9P452iL8R6Lyb7dSs5aXT3HcKVVNUKkZpwEDDZ1rRwXhBNzx
         uGE8dwa0NIv2nYFcNxTwqHBDoxME+f4LU70KtGl1BqDPhJBBNQWUUhLubfKFHGbGSo6G
         E5Rvv1ts4qkzDYB8CkoL5FPgbltGgHF6LJ7/dvs51UgRIdLFuzrKJnn/4dbYdTk/CULP
         tCYiWznn/fYIOVFSJueZzLY5T/xnwUWIV0wTZXSudJq5CuNu+WpWVLdGnA2HbhgF5/bK
         fRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665181; x=1797269981;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=LifxzJbSCJwPWNwf9ggWtPSUMt6PoIJx/n9YISp2O9GffwjXt5W6iuuuerhtgmDjh1
         fPa1rY4A+GqaRjl0a9Ymv30gLKmExzzapY0CkNFiIfaWFdjgXq3AMN/EjqwAL3n+Roii
         c9Z+eKUIyV9xrJn6wiBU3IhyxGyd52x0piONaB5r6iQbMPZCfhh/p/V2/cqxhxhft8it
         TAncOFuRKnZ9FbrZciDJsSfDYKUUmnoRwYohLBX4LaapTfKDCdu5ozElOgYcopLPE6Dj
         E0PMEVJVT7l5XdjxfABXRAz9j/Hg81BL0U9xOiEVyxDUfPSD6y1fYnX2QdK9hAzqiHjz
         Mg/A==
X-Forwarded-Encrypted: i=1; AL+hErFo99oLwXnST931NNTlgf4psNXzGmLajZUGiD/tIzvDC3AGfDpXF7c21QA5+CRMBknuOIEOmfYeQPQx6Nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFoQl4ELKz+Ux4R5qphMpNG1zztL2zcHc5baknvrIMmYHIau0I
	TZ90YuGcTLM/+B4AnYSejDFsq2y+9xeXSGHBDl0nboVzjwWFGXKuAmrecxJWvBSDKgY=
X-Gm-Gg: AZFdTZcaAyN//wJ8rDFJ4ZC3El8VL+slYzEDftD7KEfC0vzl4ig8qPuf0Fyv5+IAVpW
	VDg/Cpd7ectIx0qe9Is4BMVX36NT5AkXI80cUGIFUlfc5ixAipwfkDmRGa9hd8ZGAVL2CNMDOER
	6eml/gDPrBgCjNLBG1fWlf5cv1IQL/53zqSFFVwjvRrTh3t/uXu1i6TfcWRbMcn6iU2kpwgAbRU
	xOm0xsb4QcROhyxnyqGXhjz7mdRJeIRWx3IVUPNvg9CU63tPOW9YksFq66yH/ZMjgHRLKXg/HLn
	bkVM42wyjiKPTRGVZqS+ZLau/9ztaCoMq/0KtHyIaMAyoxYJ/BGP7Yj8KqYGRZKnsRxJ0rIyBUr
	dLsh90jLm1kY1iWBJ9QMXp5ObcimWBoq1SbbY0Gi0lH1AcxnEFEmSLkv5o9t6N2iJTwOW1ioVY4
	5lUTUtTqnHSg4sOgrjF20cLfUgdbP8DAmSC2UGH+BO9cf+AvnSQcz8s25KIJSMPhKsfQc269IGx
	NcHCqqHZ3+vnf0aH7plTBPWFdi4obp/+iu6ln8ry9slvkWVzHZ3MRoCXM/m7WXseifQ/S5ZqqPY
	eZDgAB86/z4QctOvkbT+UKRqMG4ksdcBZnzkCTEZX8i73llKhSUXzzjSyH95H0ckbIrZxf4Rytb
	md4Kv+CG0USYS+jFjU2i6tdcHguPEhXvezO/9+rslbpJbyHBCcQNFXyLksJd6RXQzEk6UrDA=
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389aca0f164mr34251eec.27.1796665181376;
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, 
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yedidya Feldblum <yfeldblum@meta.com>
In-Reply-To: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers
 before ENOMEM
Message-Id: <179666518066.30850.9964889218308759448.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:40 -0700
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


On Mon, 23 Nov 2026 10:07:04 -0800, Juanlu Herrero wrote:
> Copy fallback can return `-ENOMEM` with an empty freelist even when
> reusable buffers are queued in the refill ring.
> 
> Drain pending returns on an allocation miss and retry once. Drop
> `alloc_lock` before draining so buffer returns can acquire it.
> 
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
      commit: c0711eab8db5c462a6ffef5064fdeced3cbc39a0

Best regards,
-- 
Jens Axboe



