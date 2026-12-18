Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615480;
	b=anPt53ma3TerBrUO01G1929LGRifO8g4M7qHBD9GvUhovatbB57p3YhqjcJOaK33+UIV
	 E30zGgucEdwZQtwFhUHTNcbH7+Jks/yhkpF9obdI7sMkanJTvWfyclkxdlHn93fzKmlw5
	 0KjLzCxerVcHYivtTLJdcs931ffJdtFGkWYq9IXHR0+ZQz1krj3Fqy0eTkKtxQoG/Qj/8
	 nuSZLrR2WTz5Tp6MIYo9KjfW43unsgJRpKfSfNSdoOfLtrcmvoUS/uwqFQasyRRfj5Gal
	 7iKExHEZ/uzj0nzCjqiSy2QnP/M4Zkp9f+Htm5g7IJnSuvYcUSL8sqAfcBaLGNGdpbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
	b=T0XhXI/PVM9scwdI5zAibCBcfAuyMMOW1Zritu1z1TxYF+XIdBT1dubFRVcWWQhJZhsO
	 K2IKKN7p6K40D+HPJwaL7qyVDXgYbgRW+PDACALJHv4HAwD9Mk4PsfGB3fHD1TZnQUS4m
	 F60Iwnuvrc6pzQJofRcLJD44rsKatSvMzCM+VZ0RLcZcg1HExZrfTNLmBx3d1cyusmyGD
	 fVh6VClih8212RXoRehUG/5NkPVNYIXj/BKVLLjw037ls+jxx1sa/H/tDwWhfvCFs3WzM
	 AR5axitfAqjuuqbwq/QOKrveXpWshnG4G5nKKaceu4wYW/TWXr6+hgC4z8x7AEVzVZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yno6ppN+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8E8606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8E8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yno6ppN+
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso3111788a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615478; cv=none;
        d=google.com; s=arc-20260327;
        b=O3sIUqUhsrck5Epn0WYddJ17Vvvr4cYklfLryZmWQjCvmv7Pf48HUPzU9jyPCz1bIu
         LpRbwvEM9eyqVvHEJpY6iR/75Ldb1RwiSu+BxPCSPmSGY4Eabv4D78o0n94z9dOifOf8
         ALWwZfxxlmHcWbofdgR1/jEZOrtlisc/se1H0rl+nv8Csh5FrXgCdqOZqKXJ4khyJa6G
         o0ziLetUSLH01f0CXtZ0BM1jNwtLYtqgcNIvYTY7kux+EG9j59b9Jdy9ohJ2+pYYP5eb
         zHrBkaeIyzMYKdMidFD5BbLKLsnTSOx5P/zotJcOCF6WKvvhN8FLGFzjdjDkqPFoaOzm
         M7zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        fh=Q9Z9xXU5gYwNP/JdzWVYSsWJvA9UAEcjS6LB+F5nqGw=;
        b=XTc/xW/8SJbeHhJXQLGHfJARlbaJRBG10gAn86RpIJR/rhoCzVCTScUpdIgRBwP/Ho
         gKxF16mZRcY6yhIlFrCe1dugXM5FJTzgZwJkOreC9IX3nzPDAx1bGrnoqyDUa/+tW+pA
         0VZuGOZLtbFicko5sKhgNAPULQT4h8T5SN6eVDqWPLaG/tg3UR4qM+VdGKTgb80QcWfn
         Clb5mp9LrWW8vL+MWc+S5a3x3Iaj4iU0Wj3kAh6OQTaqfp0KiGe3y6ZecFqz2vdY4CXv
         BtkWC2dawcmGWjKLBfAFuvADfWffWpDLt2WDfV2wZfF1A5dvta3UnKeHrmIBb71SJ4Iw
         uNMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615478; x=1798220278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        b=yno6ppN+fQPuk9cROkc6J8kCU2cRyHIFJOUsbdTjvnUzM1tc45Tl5x9ls5mkHop9gi
         KmBItzcjarTcwAhmgxaQxjamGACBJgaB4lncHns4eiXo8HCJE35CS/wzZhWBh+Spqs1A
         rIA0Zk/xud1x7f+qFucu0n89/6pr7XZYAX/kf07n5kM9NbP5yql6AzNYartMjqYU6cJb
         caAlSN1oO/ikqnkesV6hCpUnRMYsj3Z+FLbFYTAEkup7wX0lMvU85z9a9C1vrbplcpFy
         wyvOriJONXzl92yyM98ISyBORsP6mb9eDcNorcfaMlw37vBHGYFYpUTZXU7v/trwijV8
         u2DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615478; x=1798220278;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        b=o1lnfGF2HiytMIJ7eARBK0FHifcOW2Yoi6zZU3lQBv7e9b5RHKpG6FcPU3ZaTz0WMD
         FIVWtlLZuGfz8lvtWmukgLCJunN5oCRWFPWoyu60T1sTT6ItLfD8hnKJuQxk+4+xPZba
         sxd6d+6qP3y52w3QYvcR3aJfelqK+ULrz7txtlPsMGrtv+aHUfTVZpVjSvUY81W6N7sZ
         wNqllvuyqlb4HOHpBRI96zlyBU2LkIMRqY5zCSfZ+4rCshcLOnU9VZ1tuRRNEm0ff1pN
         PiJPigQA+QY6hr7IJc5DsTxio2rAsdoIWCCmKVi2u1nvKpTivcn0Kq3h9JAXRrZ5Oh9s
         aKjg==
X-Forwarded-Encrypted: i=1; AL+hErGlMGfLjpz379x7DwaSABS0LCl43sf0zB1nrTJGNhxY2ObJ1yZUGeU/ftboEO3YWhheuVYYG3fO+aXa/Zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKoxVBSso19R2IsG41yOZdWIOgFgia2N0gsnCR2LA1WK3KVmaj
	JI6P8yMlCg6hYLgrd0K4aE9e2E+AZt0RpZez3WuqAasCW9FkLR3MCs5VrZYx23BsQc0Ahg3W8AQ
	zWdOoyqf3Vm94Qarw1NYcoxxkVN2FE+YvFgJX81Q=
X-Gm-Gg: AZFdTZdoN8GrmSZgwVJKSNqZg3VHOmjhSjJ5kpqZS4YaDEw8hFLArxU+QViQmj1EZ/S
	c8+2PAsROsgGyO5Vd99aWVi3Cy2e1mIwFb06KvkomEaem+fzTFhNehYlq9Nqk8o+zd+sXSva2yX
	IWRrGrAGxz5EsO1H566gClxEZ3zRcBuWDrAqjNG/MvKLXpV537sd5fCBhOsK4s8Y5GVYxLRolkb
	0q8iPVRJgimx9zBzYAAgsRh3wVXujCKo9EY7I41kZdVxZV13Kier9FdXjZOYyp06PIoytQSXz9w
	x7HSHATrYyAbz9Zvcv/2qYwpFmnyvXCP2g3MGNg63xBFsLXqDioCJelsGskpG6nH8jUStRpqC+a
	3jrbPHxarw2yZ5XPLj7wDfL/F1wWQkrsjQLayaQbQA9tZDuwybVBtIlI0OBtcDMQds1fdUQ8rPo
	C/E9UoahOCn3iBY8gH4ZIOrHx+va3vF/ZCSqE=
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6ccb0239747mr1965936a12.34.1797615478523; Fri, 18 Dec 2026
 09:37:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:37:45 +0100
X-Gm-Features: Aa3M54o3GBlA30FV7ddueXq9ijByxmF7KuK1mYlyqMhuCtyQDJFS2FCTnd5y-Wk
Message-ID: <CAM6ZSYw+EmJFikjGGbYS6etUXn+wyAjiP4mnMbGgxO+jrUewiw@mail.gmail.com>
Subject: [BUG] usb: dwc2: hcd_ddma: missing dma_mapping_error() and direction
 mismatch in dwc2_desc_list_alloc()
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, sorry if it is a duplicate, the first email was filtered out.

While auditing drivers/usb/dwc2/hcd_ddma.c on mainline (commit 93204efc9),
I found two DMA API issues in dwc2_desc_list_alloc() / dwc2_desc_list_free():

  drivers/usb/dwc2/hcd_ddma.c:76-88:
      qh->desc_list_dma = dma_map_single(hsotg->dev, qh->desc_list,
                                         qh->desc_list_sz,
                                         DMA_TO_DEVICE);

      qh->n_bytes = kzalloc_objs(u32, dwc2_max_desc_num(qh), flags);
      if (!qh->n_bytes) {
          dma_unmap_single(hsotg->dev, qh->desc_list_dma,
                           qh->desc_list_sz,
                           DMA_FROM_DEVICE);
          kmem_cache_free(desc_cache, qh->desc_list);
          qh->desc_list = NULL;
          return -ENOMEM;
      }

  drivers/usb/dwc2/hcd_ddma.c:103-106:
      dma_unmap_single(hsotg->dev, qh->desc_list_dma,
                       qh->desc_list_sz, DMA_FROM_DEVICE);

1. The return value of dma_map_single() at line 76 is never checked with
   dma_mapping_error(hsotg->dev, qh->desc_list_dma), so a failed mapping
   can leave DMA_MAPPING_ERROR in qh->desc_list_dma (and pass it to
   dma_unmap_single() if qh->n_bytes allocation fails).
2. qh->desc_list is mapped with DMA_TO_DEVICE (line 78) but unmapped with
   DMA_FROM_DEVICE both on the error path (line 84) and in
   dwc2_desc_list_free() (line 105). Since the controller also writes back
   descriptor status fields, should both map and unmap use
   DMA_BIDIRECTIONAL (or match DMA_TO_DEVICE consistently)?

(Found via a local static analysis tool; not tested on hardware.)

Best regards,
Serhii Pylypchuk
