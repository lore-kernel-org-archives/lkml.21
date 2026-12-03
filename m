Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315664;
	b=shOQmfnKVCWpfo3GCOoQ9MHIaszgSbHkzf3FpgU6pMHWkRgoYB4+7L35999tRjnjpi9C
	 1t5zfZ/D5cEB0e/LqwabQSHAeMoabwZMZ0u4hfevdvX9G0tGbjIMeVuh6o3k3SZqbzk/7
	 rNPpNwnWGMSCaebmBmJeTwXPY+iBkIcw9z6MrlK+CUHFg12rMiQy6FnqMMjv7vHcNTNud
	 8/r7/CU9naOR5tcdguxl7gPMVlOiP0/NeLCmHeR4EnNCbnuKX2tCUrqp9KJ72U6HDeRn5
	 OtMS5KLuyQUlmnvXjNNstr6dcBrw0fyw4l0nTzuANHqlcB4reSsaXb5dxVIOGjIgZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
	b=J087ydcUW917Wh8Mwf+zibgwx1tyJBks0WcB5zogHy5HazhMkYgm3wWNu3OR9pD8o2GR
	 wNm5KtMmvLvK3JWpV+8D8/oVsZUR6snJXel7NSQl5DcKcUv6TV69SnsL3zfADT4KUt8np
	 kNEYQ2ksPI4qNTL6y2TTI0KJdx7TEVkHxD+FTcrUX7EjaqjQkySRTjWoi8o3Nr6PtppDR
	 f0X/a0BLrri2XU3DE6ke6G99eLESM3eX9GbM9T59yQCus70MJJ3rdgvmtuud5BfpOvbie
	 yxlTdeOjR8F0DkGc1e6EvEhpL7savV7E1ZquBnxblPHhnGKRd2B45c819YAO13MCszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12643606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12643606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so8188925c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315663; x=1796920463; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=vY1SzC81tlZ//9jzAYXg6QEUdE8MtOl3o+x6XCUdtl4cBZxd/JDb2NVtAk3e4y3W4z
         6VOS6Q8BPSULpkT2Vx10LwJttN5PDTGrKTyjitkmRo9RBVKk5ncQh1dBPXZgSVkHfUh5
         fZ2voDqTYkInMuRE2/v4nOOnbsNqcStCUxT7hF70ZC64KhD6BGKZDsJFdnuwW6POeQ1o
         NDqWcFcv5Run+2Ryp5RG97ULAWgEWLD+h8swQwkBjsLBNofKxofzKcPytsTaDgHUxl1H
         nA0cxMfGSfpsJpVj5KvfLGSscXMEkqaNlqiXjKf7PBxb0oQ9s/+kYom0vDOo/FXLnAxF
         z29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315663; x=1796920463;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=LFiBdKjnQYH8YaSeU5tJopfX3nNPC8/ZpYqyak1wWK8mVQT49IAMefk+orDAg6g15m
         Jbsk6PK8ZWzlQ4NCqpOtS7kkJpvEB6gj0ZEnTH72Z3ONqZ9WVmkY1Fe7Y3nXJFolJa8l
         zZRNqkGiwKxoObIbp2rnJREt8BATMsY2xwvLihMdRki+we3Sva5ccGIykSWbTbs1EUE5
         MIYcAt1PLG9Ye2fSEkFL7LT/0Lee3pmCuGeU+ljmgsjemUIb2D6LYk5z/oLkivyUm9G7
         F3AOTMNyquBs8+4TINPrtZIUt5QTBazvIUsCCbPMCTxmi1YDAn+rMoxk1QNnJaGB1yoQ
         fdxw==
X-Forwarded-Encrypted: i=1; AL+hErHclte6opBJ20J8KcFrKRyf8FmwuBhq2rDkbLqwaj2VbkhVmrF02+7R0NMmAtjWwZQalrehLEn5Gnj9hsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9umewRuc6fw0hFk2m/P1MAwqpREcqSLmpURhrqIAk48rb5aHJI
	T6x0IZCFJBRu+fXKoSPzdEBcGOrKj+gIlMtAOxQol6SwDapKbi6ve9Bw
X-Gm-Gg: AZFdTZcA3rVptcpgzNCkeBKyfx9OYEmEYQDrMeEf92WktXvL1Rr7ugSiJYomrs/0prQ
	YxuQHq6UxWdmOvFOEUyTmpkbkbl/0tOgHdOn4EuKht7qoOxae0xFB8KSt1nDZ8Nin9TZcVcOliK
	t0nURp/KxXQ+YMiOQMceXPsQHflu7QsuM8GXJejVTBttlTDXp/Mv0Q0Cd4/DW/Ypvh1kN3Ys0ra
	IYrVkYLorUEKO624qG3FdcqMCy3/5CO8LK5gEEmEvKxT2xg4K6s5QYhNTx8ZbODQRwhgUEhkLcW
	Bzs4gkS/7fXMIwrRB9arcUgY6u7nRazxH5+MImuNnZ4IS7ixyKxxcoR2QS2aevF/YQgK+MRbtxf
	wLyStlt6zk1VBugvZ1mT/kL1ycef26eNjJ8y8EJBtBqa8a7S85sS9sXGOglCqARnMx1q8P/KMtY
	griFVR2vdOsbMIFebPy30YhXpOJm36vkUd3mEwbsoYYfTFP7wk9sBeKdpI57xrX1U1/CxvSjchX
	NPyFCmC3KXC7jR1uD0lijVW3STIyZaI7ZiJXJpxj8k0DJTlMDv8+aVU2E2zryWFDBuXQS07RI+a
	g2IvH5w0lAMcdjxW
X-Received: by 2002:a05:7022:3a8c:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b55691e0camr42514959c88.34.1796315663131;
        Thu, 03 Dec 2026 08:34:23 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95469607c88.11.2026.12.03.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:34:22 -0800 (PST)
Date: Thu, 03 Dec 2026 08:34:22 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Christian Hopps <chopps@labn.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
In-Reply-To: <20261127142550.66326-1-rmustafin@cloudlinux.com>
References: <20261127142550.66326-1-rmustafin@cloudlinux.com>
Message-ID: <179607493115.673138.3309220324418518327@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 09:25:50PM +0700, Rustam Mustafin wrote:
> iptfs_is_too_big() calls xfrm_local_error() when its sk argument is set,
> but xfrm_local_error() reports to skb->sk and dereferences it.

I hit the same oops independently and sent it to Steffen and Herbert
privately on 2026-11-18, with a patch that checked skb->sk in
xfrm_local_error() instead. My reproducer, an unowned skb on an IP-TFS
SA with dont-frag, oopses in xfrm_local_error() on v7.4-rc5 and runs
clean with this patch, so please take this one rather than mine.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
