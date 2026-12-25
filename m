Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187263;
	b=qWPGxQkDbPqZuLNqFoDjfseA2ia/6gPmHfMH1JsmJWZUVMG7frJTV7reYPRugqFZUP/q
	 WC3fPLLGRwgWO5pkzSbqEg6H2IKk3eK+UcDWlXTEuhEpEkHgWP8OwHr0vX93R0s7E8egE
	 L+ifIauQRYNhUjS+u/sPrthePh6HBt8fvrsmVj5RwQP+dtCfs2x7CSoRqR9NSRyQEi42M
	 v3iASsrPgCZCw3OcAeBnkHxl60hpOqFWiTtTW5IWf5mb9jQ9JJ/OU8GJeueWCG3YqXfn+
	 Ers6UN5qBNjQ1OxfhIm8HJodsb1VZ6nOGQ+IgrAEmx18VWBu3Kbuz4ukXTchKbnW8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
	b=WwdxVXLQf1fmE2viT+Ad8E2qSmE8V2MMQrl+adhY6lX46MqrySP76L2YCpq8fKkbEqVy
	 VIKaqSoxt+EDdnnBvZ7OaSAIu4rAeIf6oJvNERGn5Ew2LCC8vu+RUA6TSwjEQPtno1vi5
	 h189sM3Am+7g8Fin1WYSI9gJnRUAt30BbXzwggNy3vx6Bckl4qp/jREpZIOdfTr/MCB3e
	 8QiM6Mhn4hlb9qaqqI+LfNkX/QdnAVJgcbtKJ7slLxCYIIP0RrYF+gYn2oPxXdB1zPwB9
	 X1oSqJTem2bXwF9jXoH1aL2ikoBXDbmIWvtg8tubp5yLWosZ/KMCz68S95B4zkclceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D3E606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so31036265e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798187261; x=1798792061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=ddWWK+S8qMSqmJ/5DbeWqA0grmDyBI46P+VgJSA01yf0/0m85QidTrB8Sy+OeYSGPD
         SllQr60sMIj85BdOJiRKcqo2EXl+4zpjImEbehwSRS3yvAqRD6xRhnTqsXdw+Jtd5NCu
         uWlV6Q/uuKq8JGQ7tiv1Wr1XghcaovMTO2hFRD2tUSSEVvkwOugHOd1gIVO8Tqt9eAeG
         Ba0FhH805YOJUal8XzMvlUHJTxdZm0AJ7szp+Ie5hG8UVM7nivhlmn6HdKL3uk0exvRG
         sxDyr8zJc44JLVi8pnUXCYs1iVWj/ZtR2ISGtU9vgOXUmLRiP2kgEG71fXnjBuV2pH+f
         I4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798187261; x=1798792061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=LeXbpXnSgJoTeb+oDM8luXNVK0UQ8ETIf7alVroBOLhIzfmagzvFnTG/gUf7mp7TlU
         Snwo+PpOwHi9f8rl2mmOAl93jOfmDF/vCqH+6QJGFKfsFAyx0yUl5cfsdu1LWhtVWepZ
         pET2A/gsRjAxJZSfmI8fN2GnUCJqzusva1NljoxTlBIdEDGtrbAL5zVNmvdVThyLXA0c
         3Kq+gtnVh5UZvjsOzp5bgrjqOkTdaqdx/V70vAnQSbKVtdZFHCnDZn+VaBIgCQ2j+hGR
         mJ7YNrXMEGLCZdNjbzrgeZvb5IlT2Ir9Jd0bzTIcRaxLXF2QfTDH34hRL9gG2cgoeu8r
         9rAQ==
X-Forwarded-Encrypted: i=1; AL+hErFUzWlMc22SBHVRIzBXLIK+KO425xqEundfaVdY+j/7I+Gy2gCrEvuVzUJO87y5CKvrrw6dy5yZlxr0OQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXQiV5O8R8FOcm50q1j77AIc20cXSA9Dtx5wzGS0deGZar5fvn
	qmgSConz4iHDE5nX/NUq78CuNpT2n6L4y7mwjLXn10fsrvNDX7jbfW3rVDwARXxHPA8=
X-Gm-Gg: AZFdTZdYMKSFOFhglXdnd0839aLDxjjoloizDaxl+MDoDXRZRJdf2K8v5v826SfLNAv
	gII5YFBeDgVpGux8uGaurKG+frwmKRYhTbLWHu+b8WuuHwjlMaJHBBDl3p572F19EGN4Yd9Ft+H
	9rv4i5odET8m055A92dl5oox9z7Ls+S5UNOMX+ZucLV3sGfMg8LrYu8uc6/2dNbb0jrYaxTZx8U
	xdOY/M7AO9lGnYYcPU+b0eMxxVTuNQd5EQR8a60Q8sd6UDQBkC0CeW0nqJRd4zuHwZ5EyjX3pwK
	jfhPpfkpamrwwQRQzXZ367CpMAGGUzwPhdpSmZYyJe3GQQTmnS5WU0eh2YXhyDFIWCKeC92xHq+
	i+wtOikJBHfweWjJiXbr+TJg8pUh+A9I8g3tKQPRV2+LFSG57AkE0dWK5jnAYO6c9zSK11IwEyz
	g+1TzBsL2Jxni+94DARS3Xvd7xqzmlxIGb856CxCeinBljSfG9ACklalOa4k9il5+4zbJ+2xtV8
	+yTTY1eDPx12uKfJmoToWeFWNezCcxrc+oXbi0/Ybw+JYr6Itzb2HVcfmMH5f2b2+u/Pa2/P/ty
	GKmicrTs7G129Lk70sHa/8GqHeVF/5NvqTNKJ5B/OIY4dXRii5MJ8F17BFkssiLZJIQAZo0NQHz
	FLjs3Hq3mXHXXLD5Je1G6Qz87uhtdp+22
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr188913215e9.13.1798187260950;
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm32102112a91.12.2026.12.25.00.27.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Message-ID: <1fec0627-d227-46cb-b21e-10ad32cd1964@clyso.com>
Date: Fri, 25 Dec 2026 09:27:34 +0100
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
Subject: Re: [PATCH] ceph: fix inverted condition in has_writeback_done()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.

 > -     return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
 > +     return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;

The change is right, but the same one was already posted as patch 1 of my
mmap series, first in v3 on Dec 10 and again in v4 [1]. So please drop this
one, I will carry the fix.

While testing yours I found that this line alone, in my patch as well, is
not enough. After ceph_submit_write(), ceph_writepages_start() goes back to
process_folio_batch while the batch has folios left, and that skips the
check of nr_to_write, so done is rarely set:

                 if (folio_batch_count(&ceph_wbc.fbatch) > 0) {
                         ceph_wbc.nr_folios =
                                 folio_batch_count(&ceph_wbc.fbatch);
                         goto process_folio_batch;
                 }
                 ...
                 if (wbc->nr_to_write <= 0 && wbc->sync_mode == WB_SYNC_NONE)
                         ceph_wbc.done = true;

With 60000 dirty pages, every 2nd page of a file, and 13312 pages asked for
by the flusher, one call still writes all 60000. With the check moved in
front of the goto it writes 13312. I will add that to my patch, and Cc
stable as you did.

[1] 
https://lore.kernel.org/ceph-devel/20261217-ceph-mmap-no-overwrite-v4-1-a672de671598@clyso.com/

Thanks,
Xiubo
