Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378081;
	b=L9VmqXRP+HFy20Zo+ekN4T27SGdCBwlx1lioQ/rObnT3GWX81h/HLZ2k1bZ8VdspCx+6
	 acIK92orUyUzySIrlRyOyfquWyz99xC3lVbmNO7n6FmBsZT8azqsrjuqPmPKlIzlyguR2
	 32nZ5CPXSEbiFi15PJp1jiS/lhDphd5zU8XHPgfU4Wdu7z2/R7R4O94eav77bPz6WMsAO
	 rZeHGQ5dETU4sLtPrEcl1ngbmgS5NdYnZa0paexOR32t8C6X3Dnpg/Ua4TiOTFRDKlN8u
	 xdbJpsdeVY6PxHwDCWMgZJnY5BKiVOZRab510cGjTjZOFCEckMlGkI64YVZaB/JbJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
	b=n3pvglRMlavLbcByuIHrHoSoLryD5FsAgjNCccPcEhSsz09Jfbj04kt9fd9HvPf+hgYk
	 cOfzro9J539Bpiiv602sXY7ICmERTDjvjO/4I/u51QUYVhRS6SxNwkLkG3rytQ8N0QGvN
	 gOdfu6zFavgHkMrNBif8ruIRGlFm7eJAUh6n8qiqmnTz00vOqnMzxZHDPjkMXthZtYHAn
	 1HBTCjOIlTmwJSPjxDSfaBNdmqrydTy1U0gCsGQ4zzk/Fr5BuHSPWJcUiExzod/viwE7R
	 YH9U9WE6iGlhuLnT374po5wyelzHRS3r1w3hHd5KjOl8dH7L0x7uOyhRl7sYWDMJotg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmJ8QadX;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2083C606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2083C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmJ8QadX
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe5eeso412395b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378080; x=1796982880; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
        b=KmJ8QadXpwz+TO9vfNXf1XNonFR8KnxibbxKnLl/L8qGDxbOC/bhfCDqhzk/X9J2I/
         fTwXt9XYO1rgEjJ4kRxZIlbMUhiNiQ/PcXTW8MMoamF60uOdW9uU3J4n65KRCit7+6HO
         c5IofFSkjXmKBvWSCmMurXOR2hRFKmara3q/0GRECYYXHvJFa0ArZ/pyQ5OimGnv0TW4
         hGTTWYLLm6Lqw/PkO5FkGqOs3JrK7K++It7pUQhgFx0InKR9d6j/1BMCWXkuB1Myh/Cd
         iJhnVwvfBp/a6182Ft6fcpAu7mgza4nP2UULEIyvap65UHqaMcLdTmdvKfm7bdrPS0LN
         F08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378080; x=1796982880;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
        b=Omz+5bvKyKYGxIqPPyushFLoL/6z1gP4fCGdeSEnrIygGCNZ12Gy2eMO0lccM8Xby/
         BpAkWoAwLMGCUgIAsAGpt8PfhjRgcoxo/MpR3BPFnoL8Gb3Rg/V12gSRBoNMsAyIjYtt
         HX0PY1oYDIuvJ4cc1WqMpXTTYeT168CXdxsU7FVGViZntJsUb724J7ms7N0mXwQ+W4eH
         e588tlQRcgcI3xmGE0UAztL0iTuNSo4bBQFVBOuLzIGLXhds+HrZ8+I9mPzBesYmpzwI
         MwWsZcsujETpSjSnFXTMoHdDfY49HH7cZhe3C+vubaQ5XD8dRP2LLBKIWJpBKi5vXbyZ
         c9eQ==
X-Gm-Message-State: APuU4Z/lYsc/f7hAgsrtwV2I3c8fNasDP9mGE4x1yRx8iFVPI0BwTSOn
	WlaqZHtsWQLwXloUJcKzwtka161s3D+VB8qDL+NYIHtkJnqVZSxiCCeK
X-Gm-Gg: AZFdTZcs/h7I6NGWXWe/Gw2Nv6jNFYRoDwMUjmLFe30Q/ElPtRbDMT11TJrlDCGXJRq
	hdr1/fChOGiBTQ5VgIaHFB74qfR8AmBekYAk9tAJxiJ9DrehwevSRyNreZq3f4rtJe8mhjAFYqj
	Qt6bR0XEAtWZJLwofo3LPPtUtuR9eAIxVnnEyH9MXAEBM+uHw53DCPHC4B+YVxNSOLMkdMaSFBC
	xXem7cPD4TsDLw2KlG3M6ninCipn4ToGAlFFjZrDehIEsvYCQkZxKUDORv/cBSxQkO812fLiMhP
	uGarju+WiEsdh+YCK09EE6hRP0DX4drEC5+FEWoO/3O2cZIUd/NRdAP9N/5R5W4nqBgRRvE4Mf3
	MHQnSVJOJmklXdeSmmWPTMty19VuCzOdUxlMjgdUf5PHpb6RzypuDqBR6wDBPXr/CeUKcIeOAWy
	Do4LlAxKRrERE4G5sXLyj7Pz+OiwrF3E5hhrAyNT4pA4f17pYljkT9D+2/aYl5L/RHB9RNxmdTJ
	iXy3enudUq6F7P8QkZpV8OaDiDdC4QEdGVaNsVc75UpiprumUSZTf6diNp4ywSwtYN2hWcQu3o3
	GPYz9QIchCpw+73uS1UFAFamfqkdSzgczf6gYGkyUNgE1wAi6dJAUJFu9JuEXN1CYkKydFzx7lT
	VwPZ/b1PCaN6jlCPKTDc/cLKUSJuP1gXo17XRPKemAikSx4EF3f1USvxGG5hGNZOHMIM6rcw7dE
	TtbjIdJP/Nl7q37lLzIlRHe48e+2H/MArhDTC7UvR18umZfkMxePJwLRE=
X-Received: by 2002:a05:6808:4488:b0:4f8:4a95:9b3b with SMTP id 5614622812f47-57f209338bfmr1243519b6e.68.1796378079953;
        Fri, 04 Dec 2026 01:54:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f16740bsm1292955b6e.0.2026.12.04.01.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:54:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:54:32 -0700
Subject: [PATCH v2] serial: 8250: account for partial receive DMA delivery
 to TTY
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
Message-Id: <20261204-submit-serial-8250-dma-rx-accounting-v1-v2-1-f84eb4abbb2d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwW6EIBCGX8Vw7ogQt62e9j2aPQBOka6ihdG42
 fjuBW16bwKHf5j5/n94sojBYWRt8WQBVxfd5JOQLwUzvfIWwXVJM1nJV1FJAXHRoyPIY2qAd3m
 poBsVhA2UMdPiyXkLq4BaSGka0WGnkSXaHPDTbYfTx+3UCfWFhjI+d2gVEXRQ3vS5RPTg6YLHj
 X4BAb+XlJBOyjlAAbEteqI5tpxbR+Udg8ehnILl86J5NCMfnF82fj7kHm4D2nuf+WWSxZ9PTta
 7SFN4HF+yisPp39unI8AI8dZcGlErXV/tqNxQmmlkt33ffwD6fmPWeAEAAA==
X-Change-ID: 20261021-submit-serial-8250-dma-rx-accounting-v1-4122c91dedbe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

tty_insert_flip_string() can accept fewer bytes than requested when the
flip buffer cannot grow. The DMA receive path advances past the entire
range regardless, but does not record that some bytes were dropped.

Increment buf_overrun on a short insertion, as the PIO receive path
does for a failed character insertion. Keep rx accounting for bytes
received from hardware and do not retry data after the DMA buffer has
been released.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-rx-accounting-v1-v1-1-c11795914ab4@gmail.com
---
 drivers/tty/serial/8250/8250_dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..46fe4ebbf451 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -57,7 +57,8 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 
 	count = dma->rx_size - state.residue;
 
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	if (tty_insert_flip_string(tty_port, dma->rx_buf, count) != count)
+		p->port.icount.buf_overrun++;
 	p->port.icount.rx += count;
 	dma->rx_running = 0;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-rx-accounting-v1-4122c91dedbe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

