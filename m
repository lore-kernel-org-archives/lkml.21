Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980824;
	b=T3Hkh43SG+WpxBdY6uOXQ0dgLCmQ1HpZAElJopr6eAtxKr3h1gK3VpdSJDwTTHcp6Hrb
	 O2jSYTU2Sbg9FruZxCRK7Kzu1iV6rmdhcaKhQBTLrker6e9D7CbBRooQKKQJ/ELui1EaP
	 DoJZGYCebSCO6LN44Or/I5vx5ATSIWPY/RLOMJF2FHcL2DQglyrdkSB/zLgf5p35yE3tP
	 T/zhF+LPVAHeHG4Hl/yEQ4ORKYe0gjFUyj/aPQMR7wPcudNsAiVCTYaX1F9C1V89rjWcP
	 qdXTzmMJB994mxp+BMyPxqwtj0zHTip2olbAl0+t1+8fN78TxH/JDRPIGRUugnv6SPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=MLEX1n6CE2WgUKKQo+KXzShagp+UBr7PmnvYgmPG7Hc=;
	b=S5nDcK9IccBWw9rNKXji9RMHf9sCzTef4Xz3JdriFpiOBnTbwM81epwk041rpCpMVHlt
	 uisNijYEBpnvOFcyjVNsH6GrJPr6t0BY2KixopdqX2GWCEGYTMSzBTt5zQyNn8pOTdcl7
	 IdzU6EsOg6s/aHWOirpuoxkSGp9JlkOTGU/1Db67fh+qXynroaWYTczKY522UnraKXhqw
	 SThdnmt6wogOEFpOXlepaNnMJ9NXbLXZTa6+moZa62QRXpnUuCz8OGhIqMMtT8pmYtKji
	 jReX5saVhPOkBXK+CahXpyuZWUQWq4pPkZ/DRBeINUgqv8CHWWM+VtcWx8O+OO8mvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="WKapwzG/";
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4F0606A330
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4F0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WKapwzG/
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso11245113d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980823; x=1796585623; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MLEX1n6CE2WgUKKQo+KXzShagp+UBr7PmnvYgmPG7Hc=;
        b=WKapwzG/Z0e4NgPAd0CK2bld4nwo56eAFwEZ5yZtc7bzAeYV6YDin9BSjgrnRZUMe6
         p18h78NHgU668yBmFMraVx9RLJcUyuoeOEwiuF8bkraLnoLapkBpU1up8auYQVrNEjve
         8Gfw5PIiCHLwQbsTgCTPPzGLFr5GgXI8nzy3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980823; x=1796585623;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MLEX1n6CE2WgUKKQo+KXzShagp+UBr7PmnvYgmPG7Hc=;
        b=jcSU6ijoxQqP5cFku7ZiUfZc5tTCCHlm2FSmVOMrPTJ8QNdLFE8EuzYw+4ff+KoZiX
         ViLg8DMkjZzs92y4E5oJGjreOjbQ58HhbQ2yA39otzBaMBA8oXiYIAlq/7twm6dxue32
         gehLPqm+WL8KeRlnymQGU0gi427/Jw/y6apWXddAuE/4NKzZPnExdX/iaet2MAF450JC
         QrFS68psMq/qI7Tqsu7U6DKYE4Yi/+qBgN0Krm6wIaiTvAoMFKfEn289k4NLBmHlK2Vb
         aGdxmG3PUBk5NXTcu82UP8gplgyB28+hvtPshy/ORSbQ+h8dtIXp3hk3K5AOoPFPx3Ff
         CzpQ==
X-Gm-Message-State: APuU4Z/yzybserj+cMukkFNQDsw72RCdMyv9Xl/nNppBhyNS1ElgX0yj
	9j9s8yvwQj/nad3MXxQbXogqVFbylAiymL8Kh2iqY4p3eFYzXtfR74pcxmCvoUoUzfk=
X-Gm-Gg: AZFdTZfmW+LshC0ZZVHDOM5huIYhZH9ikDMQWGne155DyA7fp3BzMoCiaMq2lLymwOT
	AdeqeDlOUPds03OIiALgojZTdBYP3/6fu9KWBbqm6uc1kIFfzqzNGUaF4eD671xM9sAqAEal+EP
	X/nHWehilxPNh7HXoBhF9Rk+eBJoqOWYCjlDeOC8KLMiWMInu2Mu2tKcQjYsoGPvyDN4b46rjsZ
	EZ6asQslmidDBxGhh1T6afXutG6Rt/+V4O4nlwSJE+LrZ0kmvcJzNyelqamNNh9vo3hmXd5S7+P
	FwPiSkrbsmly+mp8wTxUBA/TbhA6qTaM3+synAAPAqxdXWxaYvJkyI1Wwvm7A85s2tKc1rDYi9A
	F/HA6ROgKAIuxaPsgHBMy1EVm8pOgb990nVdFeB9S4S1S77XPlTLNQgfmaF82Ttu+utZhJ9VtU1
	DBvQ9umAA6qkUetPwcJ4CkZaEEHMRqGE+O+nOkmwLK8pVqo40XR+J1ezYmCXHquDX1QWXdkd7Mr
	+GzzgWLwtCrXnDjrdSTtlYb5vpYL+bSj3H3AcDfcx+yKmr5z4d0iPxNoitTHqFKtBkyS428if4C
	nf5ZV4VI/osaxm2px+blBg3/1QxyajJe7M2tVo+EMorhFolExRLbvoFe1wOrFfb3IKHp8I92Eym
	HEXaIdmxph2gXScw5SFdn/KHg/hnbmdzcRWhecxPLAT+gEgV2rhT1a/916PCksmbXKhWmJMnuaL
	QdEJKErtqqqdSaApBMZPczuROTh6nj27aa81xaQ+EOuhGcZDDvFUaIh5/xUQgowZ7hEDdeqpSVI
	U3WUwPF+HR+hp08EXB+pNWiGpidN86QrBTvjYaGY3Ny
X-Received: by 2002:a05:690e:b8e:b0:679:94b3:a257 with SMTP id 956f58d0204a3-67df4482d44mr9490937d50.115.1795980822883;
        Sun, 29 Nov 2026 11:33:42 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3353258sm14540353d50.9.2026.11.29.11.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:41 -0800 (PST)
Date: Sun, 29 Nov 2026 11:33:40 -0800
Message-ID: <13c8fcd517154be888f62bc76754f4052b3590ff.1795963468.git.chris@chrisdown.name>
In-Reply-To: <cover.1795963468.git.chris@chrisdown.name>
References: <cover.1795963468.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] comedi: Prevent writes to the buffer through read-only
 mappings
To: Ian Abbott <abbotti@mev.co.uk>,
    H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

comedi_mmap() maps the pages of a buffer that wasn't allocated for DMA
with remap_pfn_range(..., PAGE_SHARED), ignoring vma->vm_page_prot. As a
result, the PTEs it installs are always writable, even for a PROT_READ
mapping, and even when the device was opened O_RDONLY (where VM_MAYWRITE
is clear and mprotect() refuses to add PROT_WRITE).

For example, with comedi_test attached as /dev/comedi0:

    fd = open("/dev/comedi0", O_RDONLY);
    p = mmap(NULL, 4096, PROT_READ, MAP_SHARED, fd, 0);
    *p = 0x5a;

The store doesn't fault, and the byte in the read subdevice's buffer
changes from 00 to 5a. So anyone who can open a comedi device read-only
can overwrite the samples in the acquisition buffer that are read by
whoever is running the command. The same goes for a one page
MAP_PRIVATE mapping, where a store should break CoW but goes straight to
the shared buffer instead.

The DMA path is already fine, since dma_mmap_coherent() builds its PTEs
from vma->vm_page_prot.

Let's pass vma->vm_page_prot to remap_pfn_range() as well, so the PTEs
are only writable when the mapping is. Writable MAP_SHARED mappings of a
device opened O_RDWR, as comedilib's demos use, still work as before.

Fixes: ed9eccbe8970 ("Staging: add comedi core")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/comedi/comedi_fops.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/comedi/comedi_fops.c b/drivers/comedi/comedi_fops.c
index 6d71ceeff6fc..d31214f1a8c1 100644
--- a/drivers/comedi/comedi_fops.c
+++ b/drivers/comedi/comedi_fops.c
@@ -2574,7 +2574,7 @@ static int comedi_mmap(struct file *file, struct vm_area_struct *vma)
 			buf = &bm->page_list[i];
 			pfn = page_to_pfn(virt_to_page(buf->virt_addr));
 			retval = remap_pfn_range(vma, start, pfn, PAGE_SIZE,
-						 PAGE_SHARED);
+						 vma->vm_page_prot);
 			if (retval)
 				break;
 
-- 
2.56.1

