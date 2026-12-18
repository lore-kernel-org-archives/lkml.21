Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612998;
	b=ehXvfUtSLpEIMIpwd8RIfrB9bViX3O41N5WrhPrHepAZMrHTfAI845V87Ws3v/mZQp9C
	 zRcUM6fgBP8IZKyqX9QR5WljcVd6PgmPZnpDuw5gGgdOk/LbNV0ukkFfUTCA23K1Ybeoe
	 EI89hWprD5po3O6sOJ1joM8XBccqSOMhHWpcWb8BXBLf4BNWyv7oAx/Ts/xGa4FTGgI3O
	 CfdZKZOfP+tRk0rUAH1ZEXEAe1JwiWzrfBg1THzVZLEXxmt5fYi0B+kl58ymrHiHMrPaP
	 n50O/5urQlKmfwE4fAvYIf8n0Xtb9HktT3T+lqPc+73qw1LqhFRiqVWwJcfr/bONp/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
	b=CyzJE3KwwuqIaTTi8IrChyExzaiZLPx3kvITDO0LFs+Mi/Ass4Ao4d7IvZfHWz9705T3
	 1V0gGHt61+jsK+g3IdaPF9Gzz3vpCg9Z9VogzuTyc/NTwMaNGIw+iFmL5A4UV+uYU6ukt
	 0R8sVpSAH+vBftIy7WsnYvLhHOn8jx4M6qGt8qx2lbL4DAGl3AwppLlG1IerxROq/4AjZ
	 kTXR20aHNem9Xh4ivynPlyWVuE2YCv282thPodRyjkyz1ttZFRzsx17PPBfyJpWQwWthk
	 raxDb+CePkQWoDYFauI0ZxymoQ68/nUcGROUgPuXsxGNFODSgjy5IaCQA9L5TRQ/N3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GxdmaE5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86284606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86284606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GxdmaE5b
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949589c1495so191227985a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:56:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612997; cv=none;
        d=google.com; s=arc-20260327;
        b=JLkSASu4gRX9AjEmXEToSMQWqeR7pcn29WLj8ylyTFo9NdIi+kg6PVy3Ymr+8QYbFR
         KkaZFxukDdQjidZBcAL3dhEv86n65pEq5J36OlyXR64wWzFsyjgUOI+ahW7adfnNlDaM
         /MJgoJzD41SoXi6Xa1UqIWR/6qPEoedzxSowT1qfeKL+ESSUjodzMaWiZcQYRC0QNpy3
         znROn6htZtJcdIhLDCoIONPbCtqYKMD/Eh8F3DNiuOWgYENxzfuGFuAPnxYZW1bVA8Sb
         6l4ZXtI04IBRQKfzuBt46pY0N+GIJbQkOiv3lc83MUOy2aa8pEO8f9xSZR4FdZ0oN9hP
         1zLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        fh=pzBNKN5ZWbe+DVWZtGPCYfAERpE+s9li8B5y+folXRM=;
        b=lReqUtMqwBX7hWR/5AuyS0yjZD3bdVq07tsgVfNovJ0EdZMHCw0L8+dli11cw1d0kG
         NGre3/pbAwFJSoeEzsUhdpeS7EF8z4z+Ueo4jxsrb/I06v4mmEG0AtluHJfghcOPffJU
         UffUIU/urOuqfQDpbSBRiDGgcqkWm3VdEkeGvm6srpEApVsP44U/jp603qbMGQ3r0GYw
         yFE4Z1aIgS3+2x9py/vJN5WfEmf1NMywU09JtwIFvXXjr1xF48j6VXJM/Thp2YvVMjLW
         cR0yuotfQ800aojyf2Rf425DY9iQ5KE8j20H3H5q4TAQ7mVvA2FI/35ecZ/9S+jYM61G
         VRfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797612997; x=1798217797; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        b=GxdmaE5bNalL0QyJJh3WmGSkPXK/n3dwjh2NhSlQKYE69di8sXaO4CNKiUuYT6xRDv
         nTt3OzuXar38jIitoo/71QukSbBG9tgZQH+T2GvqdO1p8SXY7iPHxNdXWlsC3unS4lmX
         pctcceYBMQ1XYYqXbRE38Y3jSpU5k/MjXd69s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612997; x=1798217797;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        b=yCQzAXAgTbpL8tWqwwyBagy3+uUWTi/IYlvbRu75cedZdWrxg0g4tVismoI0kLDTp9
         t5mALMFA7BG/Am4TgTOVlIBgizXkxc8uRlN8rEROwvdXOkyA54qupagQB2DvaU71GpKP
         l97xjDcJ5ewEi5POP4PQWSFelAW6Yk7xHvTlIgZFmmVlbegLut1oqIo3rwYROJaaoOLT
         lpefwsgYfo0wmwNE06unsm9DxIpDEP+wUj2ESaU+rvVKPs8ZdJnt8K9p3TMdH03Q4Kw3
         H16rBC7heDAuoY1kk707MBmQXNMlHcnGcD5+gzn16GjttGo+V7OGRijsdi59as2aR5mr
         DTLA==
X-Forwarded-Encrypted: i=1; AL+hErGHDmp059A5Nim3Y3XV2ljWco+9kMzTeesAI8amTzlr1InjdsGY32vtz1eT2wHBk9TrVL8lY5K/5RcYtzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8SWcfQDZ04mQ8aXDa3hhwKVEl4OP4WjtH93OzWaXBbzhvPLOv
	pKNRWWaAawTP2coufpjBg3vN2Ww99t1XrxXwab8aDXODIXS6j9WTxObe86eVKXsTinLEdNfQv0z
	CUxTALdw7ZbEpTUniU9zWmYTT4Krf86AXNb7eQ7LOVg==
X-Gm-Gg: AZFdTZdSsRmzjki5/ADNwWZuO6R42r42d5iEtbr81GNNyzktkD2JK5b1ROnf/bJe7KQ
	NOFtsegie/eszEC+lW4VftpPQjX4Q7dzPlDvPXI5SIL5cDRLw/L4QPQ4/iLyoHJmx7EmfZxEgbC
	lmyFUuTfJx1xxLNBad1a7DTZdsplzPbGjBLTcwX7yrXM5ZVv25rIMYDijbIHYz9BtQ7hbzWpcG2
	8+Z6xd1mlu6JSyFgTrJwsTQCtP4hGjvuxISwfGKC1qgaFclHgW06yQD1bxOjYfr5zxuXaGoyH61
	ao8aIl62l460+rgS7dc2g9ogo5p4pjsV2ZEP0EhwdMBbZsOIj/HzdgF+l78fg59CfGA1UvjmY6A
	rHleOlVi8Ck1Ukus0oZO8xXfNUSEHc0K6MvsRN7hm7B6wpeBXSLQ0y4eiHMR/fcxUK/9c/9gtG/
	xua/tp9ZAEjaSa
X-Received: by 2002:a05:620a:f04:b0:949:7759:7fb2 with SMTP id
 af79cd13be357-94f12aa8dbemr1043557085a.47.1797612997413; Fri, 18 Dec 2026
 08:56:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
In-Reply-To: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 17:56:26 +0100
X-Gm-Features: Aa3M54pk8eLV3TeIzX5E6e_Ab2JSN04lxY2vYjR_M_jDMWSPOIrIrMnQoge2bJA
Message-ID: <CAJfpegvEG_uG+sxm=FNcyOpXS2d+m6rQFzs2ghCqzOCXdq0FFw@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-final
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 17:51, Miklos Szeredi <miklos@szeredi.hu> wrote:
>
> Hi Linus,
>
> Please pull from:
>
> git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
> tags/fuse-fixes-7.4-final
>
> - Fix bugs introduced in this cycle, all simple few-liners.
>
> Thanks,
> Miklos

And missing gitstat:
---
Miklos Szeredi (3):
      fuse: prevent UAF write to fb->backing_id in fuse_backing_id_alloc()
      fuse: check connected state in fuse_get_conn_for_passthrough()
      fuse: don't invalidate the data of a DAX inode

---
 fs/fuse/backing.c | 6 ++----
 fs/fuse/dev.c     | 2 +-
 fs/fuse/inode.c   | 4 ++--
 3 files changed, 5 insertions(+), 7 deletions(-)
