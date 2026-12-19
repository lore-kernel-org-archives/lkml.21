Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661291;
	b=sKL7vBypf7zXB2WB79Hf7kiKUblThBlL7iEEDXUM1T067cZe+WsmaEBlL5Mkv91GqFbr
	 pujA2Bj5tXFgKUFGlr03LEu2Ie0/EQsOZb+S64emYxSaGWkHRSsylxEkZihUSt7xyGJXD
	 zia6XAOYlFp9goq9PtMOWywvaVQ0NACgCdt9PkqPptV4y/f537swxXutbu8gAJzCeDFy+
	 /pRk/7X9EgIj1j7Lqe627ckcrl/ZHkVCE0JczmQs6oLtMgwYwAeJf8ZLQ9t5PNFSvEhou
	 wKqt0gQKpZp7dUPd2NVV7Exjf9tNRlxfevEIhIAkLaEyGzdFXePO1+iZzISjfCFriDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
	b=VYF7ECJT+efAI7s/EP5eC34tUIvhxKVZC5+Lc+k1cWRWgOyu5cVIC8vb0ErZrXmp9SnT
	 Ti/YFUZI2qMaEpNHK2z4RgsoXGToKHx6ySyExVF8dQmZmUQmGNHoyBODTaKKdgZzbR5R6
	 g6uTX++aC8UhRqeqmqRaX33x9IAtyoTC1vRqPbSvXIu5IetckEFlZBQkvcua1ljWjJ6eH
	 zFzP/yJKGP8Ii8HTPq1GotLPMXCaQv+wQ/bQakMLa64mSypBsjYcozg+5IS6bB9ozEmY2
	 5dEIJdjIrZvkFnMxRwcXpzPkpiyKKCBVMbGh+iOfapDX9y2oiaEs95b471Gv4Cljf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ncc7RLSu;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3C7606A6B4
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3C7606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ncc7RLSu
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so1946691a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661291; x=1798266091; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=Ncc7RLSuk8pt3jdF0n5qe6V8Ga11tbpJ9z8QU3OdwNPqTFb+GLEXohJ9U8V+RJbPWS
         0GpHFx3AiCzLMaOiq73q9xR+zKEefTXGH5ZyA2JxEkM1TokFESswWhpkLokU7tKN8TS0
         cQxFRLO0D1FGGwwlqZ7qk09r3BZixJjP85+1ShLmk9A6DtM0y6plkMjRgu4FHzZkC7xO
         EgmyKRUCvqzH0cW7QlzS/AqxIIS4hI6FJ+ob99P8XZXQpIlZd4sD3SAc/4NJ9vtlKLP/
         4lnhwIfsFpBPXtcVm4pxO9nm16rnhVsNiG1IJJtAEIwkQw2VAWmVu0bPRqa2eyL4DRSG
         JM3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661291; x=1798266091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=piE0pbAvtIpf4AvUiypXvVW5GohlHMwfbEnoINi0TKYMo/EUeqpkztV3k/u1zZtVRK
         JLQEN6BzBmCNPYKMGqBgyBcsZJOWKA/5OWmW0Wg/tiy+BUdvD7By9wQ+r80B57NuLuqa
         tb5KcfzI0Ou60icwLl4XmA7osWnNPuwiZSvxVPCAbJ7NJtlAp1VfugManxAwncYv9g9d
         yQ5UzNBkKfw5XzYWOr1Gu1Egt9MnsLeU5kIbv4HJYukAs9siJOdgeBocYQ0/G0ByoZ8V
         i+A949OiLsx5PV3wr78vHwDQFnL/SUIcmQHFGvXcWJy9p89eJUU7JD3hI3tvVwS6+ddW
         FbHQ==
X-Forwarded-Encrypted: i=1; AL+hErGRrc99WoQAN22mVj+hWl53XLj8aSbExuEvx3nS26+85yzqJmTQS4Bq50Z6HBmzu4pRV2smmU9bN7OJuZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+7B1ECLM3pd8EOHa/uGyHYzj0GJsJSs2pbt3l3umSh+Y7dS/9
	IsEV+cjk1FzlefYVn68wWKWylbNo0vJ171IKqMZzmVqCaT/c1cVcDShnFs3biQCED3pk4wADqx5
	gCYHH9Huu3j+awKrsFg==
X-Received: from pgjg19.prod.google.com ([2002:a05:6a02:8153:b0:ce1:69f9:cfae])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328e:b0:423:ca4:23c1 with SMTP id adf61e73a8af0-42cb6baf0abmr819144637.39.1797661290556;
 Fri, 18 Dec 2026 22:21:30 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:21 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1226; i=rdbabiera@google.com;
 h=from:subject; bh=NNXzPyQIHz3pCcqqLbh/8SuiGCX5It1dGu6MPdaFUVI=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJ/Li7atbvoy6wQnej/9hvO/2m7wpS6+MdTbpb7p
 xcxSKl7dJSyMIhxMciKKbJwl1ySPhW+14HDqngBzBxWJpAhDFycAjCR4+8ZGfq+xNd3KXJkBvi/
 b6lxLqxvfP/k6vrtQnPOy+yesW1iZDfDX4meW09UIrJ3bm+0EnS+V/pq8teQ4yoOT9ZPmPkz6pP nBU4A
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-14-rdbabiera@google.com>
Subject: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against the
 soft connect
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

dwc3_gadget_exit() can set SUSPHY while a concurrent pullup is in the
middle of the soft reset in dwc3_gadget_soft_connect(). A glue that
keeps the usb3 phy out of suspend for the reset then sees it suspend
mid-sequence. On Google Tensor, the next phy register access causes a
fabric timeout.

Take dwc->connect_mutex around the SUSPHY update in dwc3_gadget_exit(),
as the soft connect paths already hold it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8..c902e759ab5b 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -5017,7 +5017,12 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
+
+	/* Don't set SUSPHY while a concurrent pullup is in soft reset */
+	mutex_lock(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
+	mutex_unlock(&dwc->connect_mutex);
+
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
 	usb_put_gadget(dwc->gadget);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

