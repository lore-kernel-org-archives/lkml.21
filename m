Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341519;
	b=5bFa8L14EJpeMNv+oCcGgUNx+15Hejs3imcjySA0cuOkBJzshq8RMqyz95y3KYJolpmW
	 7/1SgaYXHbJuZ7T/glBifwGK0ZIkmiOshFDizjuJHfwVfN7fg9aJF6BB7EH6RjnE7rFdq
	 dN/EkGCtybPo4V9CGAlB8y5hCrvhPAZgUA1bUtfHeJ6DIB1Rs8PcWEvHuu2whQvvTGuyp
	 U2RrWEYdeJfVVWtSLvaFwxP2M30X0ni58rlNTyTKCalpHD3MR+7ChIrW1tXl+gpXyCjVB
	 EN+Xy5IjPok2sjwuFhs37Tqod8nP5NWRcBrZ0o/v7D9JtEYCtwE5VW36Kb5foD8QT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
	b=LTyJ5RtwmfdoQXVbOCWEg0J2OSZHjLErygi5hwL372VQkv3RQ9P+TyLQn0mSmNVZ+KXp
	 6DOUV1+PeEq6RYou/JvkmTGaTfn9F7PYgrBIl2AIrF/Vrrvrc4GH7T636uE7jNKY8p8pK
	 rqLFWlSuPCoPJHl3Q/AbY6NHdx5V6Y/jT1Yat0DPVAvnKhss7I4ql44iDFciBpIfcQZaA
	 nF6RvaiZRTjnas4jAyMX4jkn/2X4LEPYL38kg5FPlaaJNBY/+1jzIHdEkVrP0Hlni72Iz
	 ZV3nK+ceafb6Y15M/z78oYZapVry+HjALjB901XJXK8yFe2Nkb5Dd++RFxvngUCGwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrA6LZEE;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC42D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC42D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrA6LZEE
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10285430eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798341518; x=1798946318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
        b=JrA6LZEEAlaBKfeGvMP0YJPWxtyR3wiO1vLXs6ApSUUJBxzAv9LibqSe2veTK4zVnh
         8+2oJ9wRS1rjveGltpALw3Jtxd6Uqct6d+b+C9dOm2rwrz63jLcL/nPDH7NwSUcX3Uip
         mxWvDi4ZEn88IgxIzNJs3gkQ7WQrU1y3Ph+C6yTqx0ISwD4uLz0Is7rfVJIDSQFK5SJI
         QSxQw7LYbCrwWj3czGJuTa/lrTgH7sgQ1WpS0PiTapNLvrTQSxXK9R7E/vA7z7WagxCE
         iGeKtBe7DEQlDFBudI7GgDLQZ0jpwNXNNnPdOAgiurzu+7v0KjA9Io6XShqc8YrwXgq7
         muiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341518; x=1798946318;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
        b=2EJKbGVwTS8XWkq4vHD9SwlLVq++9wZNt3EBbv6in8FNL4EnNkFRersJE71VmTm4mQ
         xUvb38SgFPUehBtcBVIm4iNYiSrCBXpgW1f5US/QZlrhPZy8qfhARGsN6wCQazGwwoJA
         hO19v2dYgUvNWPkG9vjOq1nE4WD0rgWVMxIMp5dQrU4T6zACBmJoEJJd2WU9+Kmyo9mE
         RRkemCv+xIg6S8SYFxoF+LvEeByPrl9oh76lD0s2vqS3au+X93VkMDVOq0zUaWVvWO4r
         g3YhGyopuW3KtYLRNimv9+XPKnnwwz7H6+Trn4vOoc61aTOcyuOaUEETy2PQQWts5vC1
         cXww==
X-Forwarded-Encrypted: i=1; AL+hErENCu+rnqRMV+uoTQxwNbl7aB87FxBUhMBjWxiK9oHyKE7yvgegkAsyjruoF46JkjyrR+GatVDvT3mm48k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDbxfeZdfUSF/4pb/SSYjovg2ENejTdG2Q6+qFZ/lpYjyHUzCv
	/tKlwsBHLUvcCVBqF+sWVPLw+UPwdcmhxhRIWOec/sZVM2vUnimaLXIlHSmhp4xHjw4DFM4ahB/
	POKtayxo=
X-Gm-Gg: AZFdTZd3jsSrPX35e7NW1guXtzeTr+Lgo5g9oi4Sx8pJM0+47GkT6RR7WQ2+AnN1NeJ
	HK2pW4X4jSsZE+VRXS1vCi2DYeUn4isAX1a7Wq+M5x/9fGkB+X1YFm1kF9iboIckVWIzaIqgVY3
	wK5c4exjUBPmF38OTNnpJluv+Gwwb0mPVvfbN+y7b/FUk2j5cFq8kC2BEQ9HKutJbh7uyEwlwqY
	29InnkjU8iTFZZAR35OJXvRnnu5If59zNLMPZcZ4JoGo3jxnbpwGbISwTjIFcsqgkLABOlvwI7P
	D/fT+LczOh4JZE1nRWMEZXX88XQ4/cnfVOdOk956GEAScVBWeiA5sil5tKgjdYYwxwOM84QjniR
	3qYzbhJNMhGKuISqhWxqCe1Y5ZJfxb+Yb6l95PmitJN5jfIZAyNKVx6IHMs0xUeZIj/zE44tzVw
	taZ8GrFlOEgFXpiKyQFrwTjjsBLXF4jBNiYLezssAlhy6KaemjgO0XYJ9uWMNYncKWVl4VwFC8F
	mYbQxYt/YfCr2R7cBqgi9Tblm2k6DOEB04nL/nh99eanCwiEGnEoxs21296tNj+xffjTJxdpj0q
	8+dWm+Ca5O5HUGUNcKr0FtG1GKx9YSwyHdQzgugz7//I122oHFj7tCPJpOjXfjNj7R9Np24O4DK
	8mtNKLU9cFrtM228wsJByYX1yiVdm/BDB8U0qjVjY8Up/jRxjDB2cd25zJEFiA6QPlTvKuEDggk
	/xZIbz3J7kTe0G7DyfMA==
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr21539030eec.12.1798341517757;
        Sat, 26 Dec 2026 19:18:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm16020333eec.21.2026.12.26.19.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:18:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Cao Kai <ck@hitmux.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
References: <20261226130103.486775-1-ck@hitmux.com>
Subject: Re: [PATCH 0/2] io_uring/timeout: avoid redundant scans on timeout
 lists
Message-Id: <179834151697.155366.17589074830224589043.b4-ty@b4>
Date: Sat, 26 Dec 2026 20:18:36 -0700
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

On Sat, 26 Dec 2026 21:01:00 +0800, Cao Kai wrote:
> This two-patch series removes two unnecessary O(N) list traversals under
> the IRQ-disabled ctx->timeout_lock in io_uring/timeout.c:
> 
>   1. io_timeout_update() currently locates the target request via
>      io_timeout_find() and then calls io_timeout_extract(), which runs
>      io_timeout_find() a second time while ctx->timeout_lock is held
>      continuously. Cancel the hrtimer directly on the located request
>      and reposition it with list_move_tail().
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring/timeout: avoid double list scan in io_timeout_update()
      commit: f9572951d50937b191e9652a0dc603f8bcb47212
[2/2] io_uring/timeout: split non-sequence timeouts into separate list
      commit: 3d1884c726f361ddadc4cbd475b8e1e7b4d2c343

Best regards,
-- 
Jens Axboe



