Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181421;
	b=IS+YlOelqKDPrskWw/v5wH/cWP84iP3DAyiuJ0a1LSqWq4wcgAIwRravcHE/KRtTb+4e
	 0e9U/cAUzJjPgE44kEvDjzTFCSoheVWmfN4aD97I+yYmy+T9224c5CdvD2UpcIrbXMQ/M
	 rVQqREBvDuyMy0m0xuvjXtp9Z5dno3oVQ1BuvwSgokl/FU4IwUyHMYlJJ4mrLVjE3Tbgc
	 hmLaSlKP3+7jA9xcsiw+fTy6vLql4FPdBYarX18q/eITAOrHQoqZm/qTTIT5RTq82+eT0
	 kvcvzjtChjveYQgPkac2+0WHc0cVdP/E/7YuA/ug2O97jqlIqYpGZbEk3k1hhksidwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zg42j07HhZyxm5Sle/CMP5m3Fsb5VRXlaLNy87tKqm8=;
	b=lYocK+JcYlFO3HlVB2tpVvOedGiqSwnMhxMtXDQYjqi/2dKKELxdcNHgIP7fUhyLO/LK
	 uiHATjYEahl2TK8f/wX0CVhRDfNPhtapYGN5Zqsq5z6zBApNvWsJz6WcBEDgMw0hqe68a
	 KRbCr6z/tjHJANnHxbShijVs19b/ADvk+tcanCLePqn1H9ukMIKp+xBLP5pQ9CxNwynX1
	 9Kq3Q6aljAEP9mHMxsbSFQmsrgq75XyvREpVsPNiqP8OHMM2KQNhu6Nrpp6eGv00mtsK9
	 Nh8Jdb7sF4OxmWGj55mfKFj0GwxaLnc5tmsOT+PYriBdrDFAyRlmJ/w+LQ+4JmKjBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5Ipzw6C;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178F960A260A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178F960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5Ipzw6C
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so7228803f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181419; x=1796786219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zg42j07HhZyxm5Sle/CMP5m3Fsb5VRXlaLNy87tKqm8=;
        b=b5Ipzw6CtkZF+heENkqsXslh61oCjg0Ey8DKCyVjRmguR/NqUXQYM3MB/dR6H/cyi9
         eMrmBqdYCRmUQ9CsoycyA/jqQpiqA2mLU3VUUDRIxTMl73dy62dxsZef7nRkVWLbGS3Z
         2JYoCan0r7FLfWK14TcJZ6JC8F1zEQ4W7nR1ly19plLiUEAK6JYwa6JQkJkYXyy3++qR
         CrjwFIGFJZi1lUlueQNEpdjPI4Ba5vbz0W6XbI9ecjbXSFB7JnKiaGXcF3Gcs1TENZVu
         kfpbOMXVNuARsJQRcr8bFj6eArbbusdKNa4Npzq0l26OlWA6LgwYRdtarroQ0KNkzhJr
         iuTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181419; x=1796786219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zg42j07HhZyxm5Sle/CMP5m3Fsb5VRXlaLNy87tKqm8=;
        b=iZ1xEF2dKynz4A5PQgROrAgjqy9aJ/nRLwgJLgrjlaL2EDuKBQVDXhmd/WXtbiJ9B+
         mNHbZ/YyxMMy3X/KWJVIOp0OX1Fp5CUZ9DfYeSF8nXp8js07yK59OzP7VkQDmDbu6Q+6
         +uw0+wS/pGmbpPgQm7TKwj7cGPvMmPxZaGTbGFhSJW2Xyl7kgM+DFhneJrmmirgpcHBP
         lFLKjnSPv5OSVIJpLFfJv/BLYYL2fN/shW64Y7dM339z92JlHNMFMeyjLLEytOF0KPD0
         e9b9oSBIibHu8ISRc5FLA/NVt1wDY+QhJMvcB4JGTqe2EFnoj9wNRxTM/FbctyNoJwqo
         54ew==
X-Gm-Message-State: APuU4Z8K1bJDvMH5cOMKwTppl+k0wMRby9VTrx8sV0qTvUzk1jgUGIa7
	S8k1Wo4Ny7Qh0dfD5ylj1gtojnxLOH/V1mQaF+vHyOcUk3crCMLM1LcDz6hw6RahnAZAvhwg
X-Gm-Gg: AZFdTZddLCS5Itnl2ufaxv65iMJei3P2KTtt2fVZxPqgvomSeQAca4dsgpTzFJKn06J
	vlMoFr8Os4/x/x3JSzRlO3SYZOScGvr8DJS/MWSR+yxNUIzkBVKNQI2hAo1bvNYkI2c5V0GR8WD
	8QUkwvXu83Qyex04rxSdM/0EZSZc3LmpiM/aOSb5EA5dF787yPH4wBTdpuN4i5LatoIC4W0j+J/
	OXedxk4E8BnTXuH+iDj0/1rooW+2ro4+G41C3mNrBE212XtaDnzSuhFViWqpEUXcd5tG15c9S+U
	SRb0Ap9oGXoAvegGMyqio8qbX0EOjI1xLF2J/OwFVbxcD8SOoETulFSEM43w8t8kqrHPv3ee0kH
	vQdcBG28E5c2Pdr3QJJEyQDOTseVX+55EiFGITdgJ4QrI9UqbovfnYpTEvTLCzv6iGH64KTv4U2
	011MvqKXOZ93zSmNrj1qKHkMk7dHEMB7Ab8tGIcH2IUP2fs/dwK1C2CZMCccKFO/J43HsZB40oD
	c0KO85QY1CURu6e5/WLuYj/LUrr2MQTC5e9njs/twTCXagpgTw3QGM03TBNWd5IpW+Pts8KIyDl
	wHy+boirycZI7LUksZB6N7eVXGrRAqJfPCYdol5kltOHOh92Sb05Es4pmTY=
X-Received: by 2002:a05:6000:2085:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4abacfea524mr75503162f8f.6.1796181419500;
        Tue, 01 Dec 2026 19:16:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Subject: [RFC PATCH v2 03/13] mmc: mmc_test: Allocate the scratch buffer with the test buffer
Date: Wed,  2 Dec 2026 03:16:24 +0000
Message-ID: <20261202031647.1690622-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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
compile-time constant. BUFFER_SIZE is derived from it, so struct
mmc_test_card can no longer embed a scratch[BUFFER_SIZE] array.

Make scratch a pointer into the same allocation as the flexible buffer
member: allocate 2 * BUFFER_SIZE in mtf_test_write() and point scratch
at the second half.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/mmc/core/mmc_test.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
index 4dc16649e61d..686e91b36ab6 100644
--- a/drivers/mmc/core/mmc_test.c
+++ b/drivers/mmc/core/mmc_test.c
@@ -138,12 +138,12 @@ struct mmc_test_dbgfs_file {
  * @highmem: buffer for highmem tests
  * @area: information for performance tests
  * @gr: pointer to results of current testcase
- * @buffer: transfer buffer
+ * @buffer: transfer buffer, followed by the scratch buffer
  */
 struct mmc_test_card {
 	struct mmc_card	*card;
 
-	u8		scratch[BUFFER_SIZE];
+	u8		*scratch;
 #ifdef CONFIG_HIGHMEM
 	struct page	*highmem;
 #endif
@@ -3088,7 +3088,7 @@ static ssize_t mtf_test_write(struct file *file, const char __user *buf,
 	if (ret)
 		return ret;
 
-	test = kzalloc_flex(*test, buffer, BUFFER_SIZE);
+	test = kzalloc_flex(*test, buffer, 2 * BUFFER_SIZE);
 	if (!test)
 		return -ENOMEM;
 
@@ -3099,6 +3099,7 @@ static ssize_t mtf_test_write(struct file *file, const char __user *buf,
 	mmc_test_free_result(card);
 
 	test->card = card;
+	test->scratch = test->buffer + BUFFER_SIZE;
 
 #ifdef CONFIG_HIGHMEM
 	test->highmem = alloc_pages(GFP_KERNEL | __GFP_HIGHMEM, BUFFER_ORDER);
