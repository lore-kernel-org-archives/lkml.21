Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842655;
	b=Q2GYQDKGas+s36oqDLOToeDsXcZcgncOK8z9zQRxlXaSOqMH+U+rpxUJqg7flUA4zq32
	 1xXtLEQ+UTz2tZKtRBrUDoogsCDFNMSe7BQ0dkoL5En0WotmhuXht6YNw7OR4V5b1WL9X
	 /jTIle7Is7PmcNRwq0AXDjsK0nCy8qKp1Bc0rHIWaXpa1nqpJV/BkbXa04ubDKR8veEXF
	 CJ6FrQO8zEwichcyl2lKjcME3LNzP4TtwrjBkhc/VHeNcVf5pka0Kl/O8lJ8G6pj8Iesg
	 M7hzKfZZfm0K7z4Hx0eI4gDm4ITnNLgc/ONGwdO4eGgl8Z1n7M0crOf64FzowsjdeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
	b=zvEOqYQHE/Cw7dce8SjoGO6sxJk2CRyWZhhcvMk++OP5fp6o6yWvn8oH6jmMk6xrQwp3
	 m/t3EVVEOZb+vxjTQbx8jDahdlbKBgSBBWB6DsIf2WVwLKUFXyFkzWSvgOB+jAjOBY7EN
	 6o+PjOE/Gk2mSaW2/kBQIU3iBUskssFHF02Ljoctmzsa9I1afi2NdtV5rUxRxjrpulWAJ
	 KVa2mGWbOUEnEcNNnytvW37RL7YScB3LOoLbmGbd1FxSjhOjG3yJxdXIkRuAU13hRHl0T
	 +RD8yraWAemhL8+bdJWEgPPdPUK29ds80CTK1PNw82jfLgsgHd7gCpCSETmtDZJs3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Mi73Zv6r;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2705C606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2705C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Mi73Zv6r
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e297d7a51so7668521cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796842653; x=1797447453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
        b=Mi73Zv6r6xVpGEgiOn0gpx4lmgx8mPE6RzSjAf8US5TAwlrGCvbPZD6xnVnYFc5fxx
         q+/aVSfROpG+LmpYmF8V8FIAlkNf59xjUswPn6aqqS1PzKcVekQbfT/jhWiQwn/6b5gm
         amAcbAOy3xiUW8yvyxRFERwK0fYLwFzObTcyM5dfmBiNX9LOyBfLhIiZw6/nkADscDaM
         DRFg1R6acJXiN3POm3lR6rVPsDU87JvIwVc1espSPX1eUZOyH5kD27a5Z3jDwbySEc38
         DFraljPlZIBjC/A6upTXhibKXpnbrt7kX3JFcLCeZNwwNqB3G2f+4RhPc40AUsBuE3F5
         cV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842653; x=1797447453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
        b=tn0mDLF7Qy0osj79wCupbuR+taKbJC2MtEyABZ0a4h13JAZ4HnmfkUdOmiYjh1QdKZ
         ngyq3y2IV1QZLx+UolfxBm/iAFyVJ4oxvfN0OptA3FCw01QOl61JmYzRrOOIubEK6F1a
         eQZGn5Z7teEZkGOJW7w3v0VdnhblgvIzBDh06rfB+4y/BIC4fsg4E7KonEfbeuJBmqQY
         1KgOVfRcjzM1BrYhkYlKAcSrZG9ISuSraQ1HOPzhzBIElHRwpj7Lo+1LsH9fx1cO06aY
         Hgsy+zqZiReZV8lf12aTmTRB4/8JJkeo5uo53msLY9r7/UGbF4cSKOF4Qh22C1oDXZqS
         ammg==
X-Forwarded-Encrypted: i=1; AL+hErGyygLzMZ25o9nGbWaOrNrThVwj6Vo+Yqiu6h2wLMPU0VBfIJx0WuGJ8JknRbGbqZ88jatEXr8+oEdIwac=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhJ+LUDyx+sxXGpMTD23Jsp/vQ5I2XOUeMP8zR3gI100MibtUU
	Yg9dE7/W4mSfq+3PgP2UB1iXHuPUdJa8keMAJhZteKxsdrLJTfu6hK0RITaqUFeN6Gs=
X-Gm-Gg: AZFdTZe8TgGRxTFhlla5EHlqDYKzZfCS9PWifxX2y7fL8vLgKqMAZ+jGvEZ+4wOy0VO
	nPj74DaQJIhRHexQBd8s5iVYtD+6d7tDdOMww2BG+sqdpsMNrWHcKwKLoKcyTggENcpfuirHAS/
	uIH44JSfCKamNRA2jco2Tj4ury75oOr+Pn2gvGigEKAD3GSPysnsDka6baWwqKQF2rnRod6qTAU
	47SKcqFxsJ6vnKy3j5IiStcydfcu6tjwrXeswlYXlmzlznQjNNzF/KExTV5yPNyM5GMU5Jy0jqy
	+kx5Fxj+HEu3nx710+l4aAftbcxeM3jhCYtFxRqn0ULDq52LdjknNEJR3HDB0nTeeoLfXwakpHU
	Pq6mNlKDjStBHhdJs+38h9Sgz5KhIlrMHXGOPw3hApMHUBOumgx893QI0hZEWKIBxRp+fZAXZar
	WPhJTrMMNGd5HPye3m2KBducph3wErXQRiaUtsPrffZ4+u8XAobEpMkw2MvgP+xWAZo+YKwjLzZ
	NZi2RUSSHlwHiVAUWKKg7av1VA9fa4bBdUyvCM0gdt2uTLtAIOFB8a+ssB1jFJ0hVic5oVf76bx
	FI0kN3j4NxzlpV+ge6fRIGSzBrlranRefaPHnAPdSuQX0x+lDXWAMbyFfVj1KwfHFLp+pS/vzYu
	E/qz0xOTx
X-Received: by 2002:a05:622a:3c6:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e7da0ccc8mr56787171cf.19.1796842652919;
        Wed, 09 Dec 2026 10:57:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c46d438sm27978651cf.19.2026.12.09.10.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:57:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbMr5-00000007p5m-3Hmd;
	Wed, 09 Dec 2026 14:57:31 -0400
Date: Wed, 9 Dec 2026 14:57:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: leon@kernel.org, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jiri Pirko <jiri@nvidia.com>
Subject: Re: [for-next v5 2/4] RDMA/ionic: Check user ring alignment on the
 pinned umem
Message-ID: <20261209185731.GA1855835@ziepe.ca>
References: <20261204114943.3530599-1-abhijit.gangurde@amd.com>
 <20261204114943.3530599-3-abhijit.gangurde@amd.com>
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
In-Reply-To: <20261204114943.3530599-3-abhijit.gangurde@amd.com>

On Fri, Dec 04, 2026 at 05:19:41PM +0530, Abhijit Gangurde wrote:

> +static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
> +				  const struct ionic_qdesc *req_cq)
> +{
> +	struct ib_umem *umem;
> +	int rc;
> +
> +	rc = ionic_validate_qdesc(req_cq);
> +	if (rc)
> +		return rc;
> +
> +	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
> +					req_cq->size, IB_ACCESS_LOCAL_WRITE);
> +	if (IS_ERR(umem))
> +		return PTR_ERR(umem);
> +
> +	/* The ring is given to the device as whole pages */
> +	if (ib_umem_offset(umem)) {
> +		ib_umem_release(umem);
> +		return -EINVAL;
> +	}

This doesn't seem quite right, a check like this should be expressed
by calling
  static inline unsigned long ib_umem_find_best_pgoff(struct ib_umem *umem,
						    unsigned long pgsz_bitmap,
						    u64 pgoff_bitmask)

And describe the appropriate HW restriction directly.

You have to call a find best function at some point anyhow to get the
page list, just call the right one.

The only two driver places left calling ib_umem_offset() are probably
wrong, don't add more.

Fixing this should probably be its own patch and then just drop the
offset calls from here. The rest looked OK to me.

Jason
