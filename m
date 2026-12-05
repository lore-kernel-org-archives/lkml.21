Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.116.240.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465393;
	b=xJX3bR0w6VR4GZylKd4RECD8xGGEeWBlY2L568JBZW7RjeVx2MAOPOuox8pUNASXj8Wc
	 yaC+61ErYh+22Dv49aLxUU6PzFmywIyzQP5jwyB3Esn2OzOGvSPUCPHTZBSGJTXWurerK
	 Nn82Xy/RTZ2L4QxOBK8n7H0L43Ma7KI0VnSkrUbTRNdSm7nlbb72in9lZAsbJrkUUpTUs
	 +526sM2PvkCO+w5DpuUphQxH+ngW2Kfo8zfTHPAgVIAi+5gC+/JAAbY93f0sXsiBcM3Vh
	 IQWJV1hooellXnCJA/3jFhEDwTkv9QcbzCCi/zOKD1NFRtxvYWbgcIOSvrA3AvP8edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465393;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=rpygcDln29eDlv9t37OxSyl9wR2u5f6tb6GaZJF/UKA=;
	b=Eep8pZNKlk+1g5HTnmsabkYvqLF/R9AwQzc6vZAulKVDk0vWEGCQrRkKV9sNOkg5a8N8
	 bJXj9jJya7tCRe1B1vFJdY1mA7NR4QTmTUo33LCiHhzypbCouxqqsUGzPs6ruLkpUVVY9
	 t0OHBE1iixNtpA3jDLpHGM78XArLnEVQCAQ0zUxeM+Upr3xuATUmOEcJbiLbQu0bwV3/y
	 6YQsn+AeQyBVHA7RluHlBBL8kKUv1G0bCSktsJURQ+8qnNdA0Ers9FgcLGTg43YYGU7kV
	 v62tFykMahWkfav/4b3PO5SY/yace606paKAQSBDfK1B/M68621LRw+VK+VTc7J62sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arkamax.eu;
	spf=pass smtp.mailfrom=arkamax.eu;
	dkim=pass header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b="fRM0d/hI";
	arc=none smtp.remote-ip=128.116.240.228
Received: from arkamax.eu (128-116-240-228.dyn.eolo.it [128.116.240.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBBF606A6A9
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBBF606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=fRM0d/hI
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=A6qUTmfIt0/XLN
	eqOtO3ri+ejU82m6Xmmr53CWj6b18=; h=in-reply-to:references:from:subject:
	cc:to:date; d=arkamax.eu; b=fRM0d/hIJO4m8TH0aHcJ7kTAOixF0+Us+5Z4He//vm
	wvpOpBN8Fffd311/mrqq3tUkRLVEszoBG3pJmk0s4+yEhxJEfnWupEL1WdGF1BdylfQ6xa
	Xkrb5/SDTLDvFGuayvvdcZrr60KRhnEGVYBZIgfUVt9abT8B2nsprr68zP7K1wQdmZ4yMP
	m4iPZd5sNwlzzsUtasZFqQpdr+e2iBLl1P7qwRBk9LdEMddRIZJDe9k4ndjGnmrtDkRttU
	PQM8hVdarutbkJpeBptwT6VuP3geTQ+jglHPwdSsjvKOqApPHO5noy90YDzZsTXBS/Du9D
	axBL+F2Nq2X4JgrAMhQA==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 3f8df5a1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sat, 5 Dec 2026 11:09:37 +0100 (CET)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 11:09:37 +0100
Message-Id: <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>
Subject: Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte
 value
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
X-Mailer: aerc 0.22.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>

On Thu Dec 3, 2026 at 11:32 AM CET, Kenta Akagi wrote:
> NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> the existing value. The constant and its users are unchanged.
>
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> ---
>  drivers/nvme/target/tcp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 8a2e0e056131..c70804efb853 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -24,7 +24,7 @@
>  #include "nvmet.h"
>
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> -#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
> +#define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
>
>  static int param_store_val(const char *str, int *val, int min, int max)

Thanks for the patch,

I would suggest to use SZ_4M:

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -18,12 +18,13 @@
 #include <net/handshake.h>
 #include <linux/inet.h>
 #include <linux/llist.h>
+#include <linux/sizes.h>
 #include <trace/events/sock.h>

 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE (4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA           0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA           SZ_4M
 #define NVMET_TCP_BACKLOG 128

 static int param_store_val(const char *str, int *val, int min, int max)
--
2.53.0

Maurizio
