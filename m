Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407075;
	b=Vcsg6gGMhwUtM5YJpr+ZBu4I6Cc8AXPicrYwgkLPRem5xxgvfduDJMD1I7husvTR7KqT
	 JgKhbQcWdXNHth2RDgoOweMYUHb6KGChxfnW+2AXbUwuzVgoeid+CGDDw4JCSdCqu4Pq2
	 1fk8U+SFN+SZOnFrRE3zHSmuW4jt9A95c74WXaMcURiuLkP6UQLoAVeca4UPyG8U4SjPF
	 EnxfobjIkXCc4NVfMJLZfZcP5V7h+FahmcS2kxSMIIkR1vqPj1UGNll5z6NRYrkWUyrti
	 GDUGmYQPhl8HXKGRR9yswewaYh2LlobqkFoxrLA0Av0mpI2J+/p5F7PQJ20oHTiKABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407075;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=hWD6ozejMibxBp6fs5duUwgjd+jklAi06bO0er+/82c=;
	b=CUPAPAJLhQdpvKEqVF19NInvK0xQz5lMTfYuB/rdL+8itp4RAnXKNuY7/Ep3eYzvpjSY
	 kQM/Sc2YKXjBTweq7+ZQbj9VAS96ifl4XGJJsbPxsrs/2gyeCdqYOFhRxMbE2AwUJ3RhH
	 8ZpAoFxDR2yzMiXlohsrYhHz6gt5KvUoaz3fecATtspUsm09uqnZyUP543SJCV5bv9LH9
	 ZSpCMfaIH4C+bzLL7Ju8qIuwOp0XPwKMJniWg0sM+kwlexCDWcV5ajpQ2xPSI7wXqWdZy
	 r+a3Go2eXgVcjcUR880PhipknP/47giADIPwe21yWiseJAQaEydx37rJT63zbqpE62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BTersgDp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FBA606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FBA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BTersgDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hWD6ozejMibxBp6fs5duUwgjd+jklAi06bO0er+/82c=;
	b=BTersgDpLHKJG7tJ1jcVDPjuzaD0jkiyEbh7l8defZuZksmD0P+OlBlDtF09qdSqytC+wv
	UkFL9U0UK/ZIaHVex+7/kWyCUgRj6NqKudFNGEezyVIRg2b1paFeEqWTyWm/6/I7dEn1K9
	q9rrVV4pmFA9qOSuuHtaGrSvhOjhwYg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-171-AdaQwniaNCaiiCBb6YUs2Q-1; Fri,
 4 Dec 2026 17:57:50 +0000
X-MC-Unique: AdaQwniaNCaiiCBb6YUs2Q-1
X-Mimecast-MFC-AGG-ID: AdaQwniaNCaiiCBb6YUs2Q_1796407068
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7903D196B7B0;
	Fri,  4 Dec 2026 17:57:48 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 545FE18019F4;
	Fri,  4 Dec 2026 17:57:46 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: maz@kernel.org,
	oupton@kernel.org,
	kvmarm@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	stable@vger.kernel.org,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 2/4] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Fri,  4 Dec 2026 18:57:38 +0100
Message-ID: <20261204175740.2153746-3-pbonzini@redhat.com>
In-Reply-To: <20261204175740.2153746-1-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

From: Marc Zyngier <maz@kernel.org>

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 282e4bafb084..0bb7a37f2b83 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1922,7 +1922,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.56.1


