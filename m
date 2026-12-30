Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643766;
	b=1SftkHP+NUAt5NI50Z+/xqdmnUnflXVWFJprtzDyxj9Si/Vv0AuIxq+oESPc3z/a/sVC
	 B8OVwOtZgV1ompXhUznOZ5uTdy+uv2PPKRiWbIida36doTXZu4E971l5PdpebmpN4IucK
	 /gLpXpxFRa2VhBqlRhwvkc3XeJI4E75LBr0SwmSGaT8ehwN/5+Q60OZsewzwkrszWMfYy
	 RH/wlHwgStDJSWGTSDtlwpQdin6Z1FLIbsBqZlCC88VdQAwEMeMMorFx6yNkLI4/84uAs
	 6SpChghvhEeMnBztwV3AuNNjmE1TojuuMI9YJNStWDjcg9+LThV8SwiN5Z7WpaYjshA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
	b=gX5tpQ1m3E8ldK3v9pEM+VCUl3HStlgaEzXOBIJaqh4RQilSn2Pa6mqpi9YVHIfXXoTq
	 oOBRL5PUqc5WJ31RqtXJK0xGetXQ3wl9mWR5K/4PkDGEtTa+NQC6W2DuqyVowcKwr+CZg
	 YfbypdSUnHTxffjmHpINMqgZLouHjwLdPPMkVTlEFjA7jyiauNwwXXl0AGQ5cfjcLqhVb
	 aBDZdvNYaetjZTw1wyJ/dULkNCCmmjLaoJTv350Z/X/Q8YfVbGrZDGI2oUCEItu4/8BCk
	 IblcMX7FObuMs43XzGKRSV0G4K5DcVCzEp+fmxdjKbXbUs1lICLdg2h59ZDuOpFP32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lURnc+G7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D37E606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D37E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lURnc+G7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so11091579eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643764; x=1799248564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=lURnc+G7TCIG6N0c10El25GjTM4bzWpbpg0CDeTl+zX/CKfd7WsRr7V4maKfpiNoiW
         lQ98Z+2p/wae5Hd7c8gvz4aO7mS9KMYSbGjx/jaS4HEGf7o4m4cu0HT3NbnkemtkesN2
         1KlXQefDJelVutrxC82qBrop2brZz2mYFZ8QAlrbH+dguzb5L73vG6vx+/H5W96L4eJ4
         EsLtb4ND7K/sfZPxzFKkbbdAQteUq81EbtFHIgSB0Jah8gnOhOjZaeAsKgRh9hRcpK9+
         zeGd39htd/o+UYPlgWbNdswRj9wNQLdLrBjfXDZ4ZGgkrHSJnKczlnndBOPR5CZfAKpG
         aFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643764; x=1799248564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=dSogbYiduBBYCW+gWIxzozOCTOZ5wyEZAv4AaDQ1wRcdBFnqUvA4ygHTkz7+cSF+Uh
         EIIcBEunxbfuqkj6/sih8v21n1jX3wL0/at47o8C3oJQ8BF8dGVAHVmqaebZ4+3Qne9J
         2nqDS5ZsgtQwKJr3YrW28/IzydPsGzKNkDR71NbfHH4yqjnllF2qBKjO2xBb3unGdc4F
         8BC6jcpINLV9ABUx3env8JXBtQrhKWAFoAJpl/mNnuPsLawyq8pD1tZ45+2dLBNnKQNB
         nbWrn3PyZO8aAeysh1yoHR3z2o6rSS3Rg/QELrkJ8lQKogo97sA+WQ9SHG+sKMujGzf2
         HLTg==
X-Forwarded-Encrypted: i=1; AL+hErFHYM8npWmWcNJ/89aokTwbRQCccxXP0DnmsufF+UFzauY80n3llQEEjSu1IewTmtRiCZzc1DhgHPZG7Oo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKq76WwmL2EaMbDTW9qLwUIomCdKYJc2Xx02iSDIiYFgs8xjgw
	kmt/rooe0d5oRjrGXYNpku4xfy76ZwRPGtCC5Q3+SiLQ38kMoJ5N6CXY
X-Gm-Gg: AZFdTZdKClOxnlCVoTbamn2KsfSX/Ao2Fft6ReT1OQV2NWuFFP1BxQ0KQnlYcwGdhhz
	DmfZYFslnYLdRc6EBR1ZX7Xk+HdUTiA4mSpeG+ILVOnggme+d7GkJsfQyMQpQ+fMkRJSDNQ60Xg
	+f7Bj42eNKfYZeA5+CAEzTKEURnLr+f9FKg8znsyCrGN2EJVeQx20W/Z8F228lojlGHwzqHJs45
	PJ1Fx9xoIRariQDE2krRgqCwjHGjWDyRN/OpT+jXgrE1CWW4oZNWJfMPQpJCbizh19yVW+cCzNO
	Rbq2R2P4BQvEzlPvUb3f+3mlLQiGtKrnO1he6MBPiwe848LqAZcXZJVImOLZtYjW97avu2Hu2HE
	1Zjdr5LsIG9v8WtS86uNxGhs2IA/9DxljJ6PBspUgee8Jd2bqmiVbEx17TWyEm3/RYaQh8AWP6n
	akrx1vNXpyvcMNUEPCjic0pRRcHXL8FBY/lvELloN+7glv9JMybnrMC4fTqwoHnQsU/NFynbVDC
	jBwdATCwzIiXu87LGKWVum8anmuaMcVGvlQZyrnM+UyzgZwjRSrY1v0sS19qx5mXbqX9odUDFkT
	5kBwo36a112Z/0rgZMnUf/XTN9/I/geNwRp5WfW1VkzX0g==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr32375359eec.24.1798643763953;
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm85490200eec.3.2026.12.30.07.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: st-nci: shut down SE timers on remove
Date: Wed, 30 Dec 2026 22:15:56 +0700
Message-Id: <20261230151556.827283-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

st_nci_probe() initializes info->se_info.bwi_timer and
info->se_info.se_active_timer via st_nci_se_init(), but st_nci_remove()
never calls st_nci_se_deinit(). If either timer is still pending when
the device is removed, its callback can fire after nci_free_device() and
devm cleanup free ndev and info, causing a use-after-free.

In addition, st_nci_se_deinit() only cancels the timers when bwi_active
or se_active is true. That is insufficient because:
- ST_NCI_EVT_WTX_REQUEST re-arms bwi_timer without setting bwi_active.
- Both timer callbacks clear their active flag before finishing, so
  st_nci_se_deinit() could skip waiting for an in-flight callback.

Call st_nci_se_deinit() in st_nci_remove() after nci_unregister_device()
and before nci_free_device(), and unconditionally shut down both timers
with timer_shutdown_sync() in st_nci_se_deinit().

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: 8ae01f796771 ("NFC: st21nfcb: Add support for secure element")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nfc/st-nci/core.c | 1 +
 drivers/nfc/st-nci/se.c   | 6 ++----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
index 1ad3275e6c14..f535c8ecc3ff 100644
--- a/drivers/nfc/st-nci/core.c
+++ b/drivers/nfc/st-nci/core.c
@@ -166,6 +166,7 @@ void st_nci_remove(struct nci_dev *ndev)
 	ndlc_close(info->ndlc);
 
 	nci_unregister_device(ndev);
+	st_nci_se_deinit(ndev);
 	nci_free_device(ndev);
 }
 EXPORT_SYMBOL_GPL(st_nci_remove);
diff --git a/drivers/nfc/st-nci/se.c b/drivers/nfc/st-nci/se.c
index 607ec768eb7b..8ab18cb23386 100644
--- a/drivers/nfc/st-nci/se.c
+++ b/drivers/nfc/st-nci/se.c
@@ -751,10 +751,8 @@ void st_nci_se_deinit(struct nci_dev *ndev)
 {
 	struct st_nci_info *info = nci_get_drvdata(ndev);
 
-	if (info->se_info.bwi_active)
-		timer_delete_sync(&info->se_info.bwi_timer);
-	if (info->se_info.se_active)
-		timer_delete_sync(&info->se_info.se_active_timer);
+	timer_shutdown_sync(&info->se_info.bwi_timer);
+	timer_shutdown_sync(&info->se_info.se_active_timer);
 
 	info->se_info.se_active = false;
 	info->se_info.bwi_active = false;
-- 
2.25.1

