Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417200;
	b=10fL9oqK1ue0zjDRfGDI7xrf5sO/EKJATWvIdp45H9MvVoBP5V9Z5sAPzlPHpAhl9jAM
	 O8Ihlkn8QSxav/O/dXX45uZYaXFL0UotmXq9bMR98rRyn2GBT5y8LcR7hNo4l58Eswsuv
	 DyCSArkbMt36VteX7OJZ8RewvtjdPSXx5iLZ1kMXpsm+ciDwSg/GGAbAYVZZzBh4nryVz
	 pjiqJxoat60emGlPwGwFYrqiwwx55uMH8HxZqYd75U7s2hxvhXQFSutHoFxeMoMdNKDWP
	 khdE++JytW5WbQlAEGnidp8stUrMNU1wFmGXk0MGw1jIzsPEewKljhKL4PXzARnf62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
	b=rmnCQdrGAIOMPijy0T9yRwpneF4KIDGcw4bGgTIAl993DPa2rpIJSVL0zG8wQoTHg2oc
	 nB6wGcTB9liFtvOVk8G9EqhCpkyjFabLUil8bLQN8lRBmp1++Hb8ZkxC0mRgyZIfXLuTf
	 HdD7OO/vDui85jLr4N7u08NAyu3EvFuSEF59EGUrdVSjJhrVC7uU003eloUTe/SlqbeAL
	 5K7LW6G/dKBLV06/CNLSMZRotS/0EBG9XYC3Pu2gGzH20ewI9IGq4wBDdJpl0kLm64Tn8
	 7KTbWTx1laQMG7EHEJmWq38/OCsAUGRVcjJh7gBp2IhD8jxqsaZr06V4wCCpIB+NnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K90q/s4V";
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A8F606A6AD
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A8F606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K90q/s4V
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4e359ab6325so371174f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417199; x=1798021999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
        b=K90q/s4VvXO8y39zc2ZSkPgTJMHz/OPJMx/Rs4tzUT666uZyTNcYoAC1Ua8LToVv4t
         vKeCf7FTx6uh3hh50Gij5k9E5T+H1upRStvS7k1oTjwuHptqmvCX6Gol4W4LkNEdywBp
         OwpEPamz9PFupZLdnAOBRYgRaipphQo7lk2rHGwZ3cqgXNiSpqa2mBE8PlMya3h+cpLA
         rylToY19J648msHOrA4G65kWGD/ti5Sk7DjLTVq+ue2mf3lV3YjtM4THGnLr1F1JX5pj
         JcFr3nfynPy4KOSIU8d5vH5sTGeNI6qNVBJqcxPEyS80SBgrA25uh8c53S/vqST6wMwa
         NO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417199; x=1798021999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
        b=jhoGQDO80WrFdjWyVi4rQhtNkk1/kTEQw+S9P8OFCiV+MHl3k4i58NAqDHRhoILryC
         U+RzQf2lkMOR+DyxL57ELXqvy1kDg/HTsLrIQC/wd8qazl7EV8BrVbavEsReEQodnAFu
         tO8hDG8CrC04gzxofeiLnDbqcS06fSTc1jrNesuTlWwI7J/yyLG8AIKEgKyT7xOiksZl
         wyxqVPkk+ZlfTImKf0V7VKJh3chgy3XDF5nYubqj/IICDcDTxW9I5i0gUOs1uUvtJLgW
         LrUpKP+I8H+63kC4UM6VYv7tlU9vLjuL2nCN0R76JpI3opwgQPJS6wbtioCixNZV3erc
         JcLQ==
X-Forwarded-Encrypted: i=1; AL+hErEWjYOIT3vJw0WN6gmV40jw0nm5hr1odV4rWgLRfqh0DdHPnhkB5JM88lVgmPtoRn4feol6AjsB1LBuNNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBfoK2ezjj3PrlvhyxVi5k1S86avmR4+ffjvx5YI1jvIM/9QN/
	PsCGlZFA0dKP6EUjXSOpf8LLXy+RpfHh9DOYtCYP58w0ERlPpF46VJTs
X-Gm-Gg: AZFdTZdDZ7Ze0fHklYeHOQlm/IaSRva+7jbZ+pu4JnPCFN63ZhD/sU+8rgClLRTdW9N
	U7YnfikzaMvwhRRbaZZyVLwssiKKl4ffNpvsa9gSXPTIuyrBKG4oFIh87Kwo4KegipzW6ro9zok
	Te6hlXak2bMqLx+xQILxF80kqzhFuNKiv3fRPjQjNjmeNJ9YAZTodPyzhNB938a5wEduY7kgC0/
	K0LtrK5zwhV8YcfJE6p6TvY1C7RTu+VZRTga3VV4LxGp5/7ggQ7SB4S8hXUGnjZG207PacMj+j/
	ai14r6EDTdtE+wRTCxI5zf1XplFCHsVXE8J95K2FFNHc0/pVM5z7ccS2s543/T//YCYN7JRLkhm
	TDxwV3S8BXIhaHeQYeO8TaAAY7l+IWPXnXsQLQd9Vf4SC4jwWUXTu3mOV04gN/isrMGNsCPJkq1
	w50eeoWE2hZKAl93GOPC+I/3YqVridY82p1csOyDbSKFi0d3/ycJPjO92KaM/9QrE8WWEcavPLq
	qzmra7khJDozRhFT9XXV0N6hLSMIu0sbJT5qLJGEqnsuYQZY0nq+IM+GqgUt9i3PswDQ2DEiDJp
	kRjrccoH8bXUsUJJg/a4By1/p3Jsfw4NQlK5146DDCEwEL2l4Oh6/m48YUir4WETaQ==
X-Received: by 2002:a05:6000:3101:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ea7ebdc9eamr3623430f8f.17.1797417198466;
        Wed, 16 Dec 2026 02:33:18 -0800 (PST)
Received: from serhat-ubuntu.home ([151.250.47.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm5647678f8f.29.2026.12.16.02.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:33:17 -0800 (PST)
From: Serhat Kumral <serhatkumral1@gmail.com>
To: selvin.xavier@broadcom.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Serhat Kumral <serhatkumral1@gmail.com>
Subject: [PATCH rdma-next v2] RDMA/ocrdma: Destroy the EQ when request_irq() fails
Date: Wed, 16 Dec 2026 13:32:53 +0300
Message-ID: <20261216103253.13501-1-serhatkumral1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093740.33240-1-serhatkumral1@gmail.com>
References: <20261216093740.33240-1-serhatkumral1@gmail.com>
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

In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
function jumps to done without incrementing dev->eq_cnt. Because
ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
can be leaked.

Call _ocrdma_destroy_eq() for the i-th EQ on the request_irq() error
path before jumping to done. Use it instead of ocrdma_destroy_eq() to
avoid free_irq() on an IRQ that was never requested.

A custom Smatch checker reported this issue by tracking create/destroy
pairs on error paths.

Fixes: c88bd03ffccd ("RDMA/ocrdma: Fix to work with even a single MSI-X vector")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
---
v2:
- Drop the EQ doorbell write

The checker code includes AI assistance.

 drivers/infiniband/hw/ocrdma/ocrdma_hw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
index 35049d3497b1..e04e1e0d7e6e 100644
--- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
+++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
@@ -3101,8 +3101,10 @@ static int ocrdma_create_eqs(struct ocrdma_dev *dev)
 		status = request_irq(irq, ocrdma_irq_handler, flags,
 				     dev->eq_tbl[i].irq_name,
 				     &dev->eq_tbl[i]);
-		if (status)
+		if (status) {
+			_ocrdma_destroy_eq(dev, &dev->eq_tbl[i]);
 			goto done;
+		}
 		dev->eq_cnt += 1;
 	}
 	/* one eq is sufficient for data path to work */
-- 
2.53.0

