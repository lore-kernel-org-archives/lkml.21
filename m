Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181660;
	b=hIrXlK8vg2CTFdhZLIpYxRJgrXy8h3U1FVMDxa+baiwL0W/x7xSU/zS/aIQEfLCHYP/q
	 7mhzk4IwnEtabesZCdnfzQXzpw2n86ekuj/rgFY0xFZCO7PkZwymEOLT3IqvVdRkbmL/L
	 5j9XQWxQ/1uveStCobn09Jxf5COPQfUoVMYNPyYhRcmA4qHbzm3/OLzrpbM7lQHUBZjkl
	 eeFHtgPZ/xOyaYAVmcgULu6c0wncJ5OA3ydpQbOzDXzBaLs9iqNm4584Yz+dSqYYbDTJp
	 b+GIea2GKVWWMJLgsfonXVaH1eWxE5mDdVViQH4kQ1jF1qd8gtYl7JRhd92ObGh1Y9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
	b=4ZMV+S1uj9CCeq8uBV1/ccIsttdq/4doFi/zDAbRfQy81CSogbl5lowJuY5dgQyuQcZ7
	 gc2ZhVRDDe8GlZC0aR0w1pZEROmMrKf1P2CgoffEAAEfPO9j+OfYc260UTvh3wQg+D1vv
	 bE7O4Nc1cDO9aBEVHTyc1rpCpDhsGlqnLRMkMqyYwXyJs4VyuGtrZ4S60sfMW0KPpldtk
	 vl3yICRxtAu+Mq71zhujv0v+jrp097LUf3PInQg4sIRZWAXe34BOU6ukp1l7p/rGFOOYS
	 wUOsO3y84GAMSBjwBpuTL9MNZ4eVDlawjYL0JerRDB7OCcl2jQbOmDWS8vWe5NrmAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuQLZsIL;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B56606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B56606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuQLZsIL
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9578443f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181659; x=1796786459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
        b=KuQLZsIL/dAXGxMSk7NkdTu4QYy+u+Ty7M+DRTTI/LdagSkMS/y/38XR3m87Rd1Psw
         /7LzyfQMp3kl3QuOzMLtCbnLPx6pvFtBchO/8pVQyU0aUFnNPbgIU8gdDv5tkU/Xq44o
         J9r6jIAum+iK9UPPdXDl2kECPdzz625uEnAEFuLg3bBWkjgALdWa4abmLDT+UPpcrWdA
         7c9d6k27PrEyhvA0FINMN4pjPdS1lKGqCPkk7But8XaQlmoJfa4+06de6hylvkK6Zq6C
         HldS7z+3J8C7AW17GNmFNY2sVd0w1JmHAeyF1Vh4Zyf6Xdg98R/RwdufnCzjZ04YftqP
         wfvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181659; x=1796786459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
        b=kbRcBwXamv8UIyWNEdw7mddzAx4ohPEeMW3gGfYZydvvAU9wgUJqf4sAxTormBwJXy
         vER+2SE46li+yS2ERrbjmFRZMR6o2F7EocWgmNSm2RwGFLiRLOYDi8rFR70vWVFJwK2Y
         g20jCp5b3nnf9kteWyIg9mxnv0IpvAh9h4OR6TlOBRVdCBVKQO1IdR+Q3ahZGFRskZ3T
         JaoxtF1qbpzZijl0V9SesrjI8/dSfTHnEY+krnm++7Inn5H68KQOo8MvOlc3tNG5hE5P
         vNbJ1dNFZEGKlFOhoby9HEq7JhLBmns29rNce57Lli5zJbf9ScmjVrxt2okICyE8pufL
         uzZQ==
X-Gm-Message-State: APuU4Z85rh311MF11ORMwL+s9Rt1NHmJ7+8w8AYok5CGjJ1+5KL6FINk
	a/n6ZHd5dPOiKgv6rGf9iBXHcHaVhKn+Omzu5YCmaiX8x/li+tXqcj/QOHZgFo0aRNMWXIZ1
X-Gm-Gg: AZFdTZdWMnKfdSn+dHVOLU20mpSyHdy+1qUjGEcowzmrQ3h0vcA48km6Yxf7HMmF28d
	FetIeYex5s8H++zbYxtjFfdb04Zw+27PP7gGkTzCVrcKZtnQVIHHNBgQKRZWyIub7w1zDhq0dRw
	Mmhu/t2H3OrDNz99o5H8bkHrfZH+r78h5CF1s4SMfeptaWZS0RUdEUgkwv+cuidI9fa+ItcYyyL
	2gUMiCykWBCC/2ZjeIfhaXQ7TSzNVvYZSMrVpc0lJ8S4kHlS0O+7z+jh+ZPTEfzgdugxwpBcQuJ
	9DrahVxPKYZiURtQ1Lqoz8iE3Sk0Znkl5Y5ciF4unHsyqmmWXFZYTNxQviS8gyZehpXKxQpmUiK
	epPDnRZcQ+8abCeN/STZuXYS5iy9McOkkTTR5ML95SSqjnUxyYmFunCw89Eq0qznvKqCJ7k+Utm
	jljNLgbzUJ2L8cwyTJCvJIp8vS3LNs2x7yB3v8BF0HnAHXpncySANPfcs+nRol2nDCcdEy8v1ce
	zIGyDFS3jsf28aFR5yZ9ZlVMPMDxlNsHIOXF6nf9X0qWmjj3BswCDsIHQX2dtT40ETUC1Kcta1N
	Z+NES29eGahTkH+BuODe29m/uODoft27b3bicA==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr777546645e9.6.1796181659045;
        Tue, 01 Dec 2026 19:20:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Michael Margolin <mrgolin@amazon.com>,
	Gal Pressman <gal.pressman@linux.dev>,
	Yossi Leybovich <sleybo@amazon.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 4/5] RDMA/efa: Check EFA_CHUNK_PAYLOAD_SIZE against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:17:40 +0000
Message-ID: <20261202032044.1705331-5-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot be used in BUILD_BUG_ON().

Check that the chunk payload fits in a page against PAGE_SIZE_MIN, so
that it holds for every page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/efa/efa_verbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index d56eb132545b..1c27484e5b39 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -1478,7 +1478,7 @@ static int pbl_indirect_initialize(struct efa_dev *dev, struct pbl_context *pbl)
 	struct scatterlist *sgl;
 	int sg_dma_cnt, err;
 
-	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE);
+	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE_MIN);
 	sgl = efa_vmalloc_buf_to_sg(pbl->pbl_buf, size_in_pages);
 	if (!sgl)
 		return -ENOMEM;
