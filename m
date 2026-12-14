Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257017;
	b=NyuwP4a4qDTzblwhAHyAH7f2ZGfJt4HZk0IqjGkEoaHSD2CIYPrti7T9MGEyHrHm/MoR
	 oMrZRvYc5YqIOt06TIFWT/lKmMHpi4FHWpyyOAsVMsF2WJyZps1EQQSyGyvnC3QnvmZvW
	 HOUmOJOzAHpYK5NMpiZv96ehk7abT7olHdNyKraABmoF5jsE1cLVkhXxh7G1mtkCx0g8B
	 31oO9D4HYrGgwzDOLHIy8eoVE59YD1RP/S9zqySvFkLysGOlJdZiMZsEGKUhr1H3PRLF6
	 5675iMvSh2tuAHFD/hkBRvZbBeEL5r+bn9yWbRTz/rSw203bTcT1kerxs20bC1cKmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257017;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=W3Uf1vP8Kyf1Gz6CrEN0dFjW/cSfGMYnRKOGSsZQSt+qK3BtMvTRzdSgsojc476uIAt4
	 qBjuBgfLHWk+3ygab7nWParPGrVCMw2xoA94HCK5UL6AArv4B4uBkbiISjTUNLMsT5ktH
	 iIU2Xbz4iAb5MgxxN9pAPEFXOmDMjIYpdskbxd5Eu+3KhBiH1DR3RveV5Mxxm4LXLoODg
	 MLuW4q8kkpMcAy3MGlhCLlpWlh/YXZ3hqWCkEusdec6B1Qs/mrcMQUDLqf3xs0HaoMzT+
	 JHv18u+Xnjb2AN7lnb79MPzz9h//rh5rg2hjMnGNZS06Tg9x2AJcv6YNuknFxQT/hrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fDTMB219;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A3G6olLu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7337E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7337E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fDTMB219;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A3G6olLu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=fDTMB219MFOfAV+QzlAJdWFbYACRSAlNlpPMgm97zgzbqYUUt8lq8K6Mlfd2Lu/H2xExSV
	YNH8KycZbyuAA9NTcNc6H3B/TcPsSa9BjlD8C8T7wxx8ZiuPg9WL9dwTvZJK5oSmwpSoGG
	gI6iFkJnt4twkk+bGOdmyoAR8MbJ9LI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-YEYr_t-mN5G6v4vBoq5H7g-1; Mon, 14 Dec 2026 14:03:34 +0000
X-MC-Unique: YEYr_t-mN5G6v4vBoq5H7g-1
X-Mimecast-MFC-AGG-ID: YEYr_t-mN5G6v4vBoq5H7g_1797257013
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso19172325e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797257012; x=1797861812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
        b=A3G6olLuq8kIUk3LBYdV1nAznOVn+4lp5EAv3yeL0DdJS7K6xMj6DhuPHLwCJzRm8X
         7n3Ycq24RRUUa/7Qn8wh9hUTyZSVBWR/pEa1KZH9K6jO9fqxOB6eAQxkS2ItMVkrgWb7
         5Wuaa+aSBVO6K+RoDnOoI+1aF29GSW4G4TcpooVmsiusd2+zlCFfVwb3n/rdcPqXbSZp
         FI2DvZjvK7gypucd+dJGDso7T/yKlJ/0g1kb5vgx4gEZKRU4Sleopx1003yMFAWQ5u0a
         4rmUF3sxZN+6Zqm97KWj3aXdRVVKbDoveQXwZ+X4ySSbWnFspnMHF26HUD6/WT0VqGF/
         wf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257012; x=1797861812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
        b=DRplQYd4B3RuUIgR5DtuukJc2VRjBHkMyexFf9eXfRglrLikrQa0KpMrecrcxB62M/
         IGZYslNyDDY6mxosytsx3M8P4WQ+1vPqI+rsMwfV02aZcyiTD0PzP1qtwnzw0vzK44tY
         zWwSBWFVpAUWyeK00HBsiW1susayJygzDJVOSjlq7VSUxITcSw48ZFiaVqprFFGkp63+
         mXD61RMRdp39amNuCAZBFGJl5OwoullgP/gnfgV08L+Zo6DE83xuTVmDsXwvC65KYszp
         su7V4C4HUP7zW6hLHxIHXj2zllIZzjI6izoljE90mZSe1ODcmAr+NNYdsT1e2zL5DNTa
         oDxg==
X-Gm-Message-State: APuU4Z8+09J1Avbu/XLjsahgc0xABEx2V9vBhBTaAU41BYSiGdCJRYi4
	TCaayrp3e6qD/eFauvBv5+jl9I1QMtWTvomh+Dw3F4p7v5/GVZ4Py/QJlo39WxQ4jBLg9I5AtH8
	d6FW4SRQrVQmXs24uNhEyGapAiKSit8VUxGS0qFWsLN/Kh5NawKx7zzikJ6D3vGsy4nbSI/aCHp
	snx/Kc2PgXGMJ3yQ6hZH5LiI0mWq4QEPG0hMT1mp4RlN0=
X-Gm-Gg: AZFdTZdlrqyKCOl8wGfekzxAejH03jQnqv57iEyluqxot3fidNSSAvK/WxheaN+g2N4
	H9V6oYPprpwuD/frYTUPdMbYpgHq/7ld3TzFH1bMCXnMFsKRaa+lyD/JUPIOT38cBKpRN9qZliP
	iGQmIUi0R60ugtUUNXzIX0zlmZAiaSlp4iqEhvASbS+ooJA4Wwqe9nuIMY/xdWbr7Wx8rMD5p5e
	W9gN+VxFC0+mqDx/QlLDEu+J5wbkcrCSIM5B/JQ8d+h40aqBtlC6k4FI80wSrmNWjT7pf4TC2Pf
	mXy0gntr1P1qTowKHhL+jtCAP6Mvb+Va73A7MzgeYcyf3EApcilRpEAvLziW+u6JOHXh2sG0ZFg
	n1Yd6bo+o+Bx5MM1yBUGEGcseDgEdsz/fLsJyQS0mTw==
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123822125e9.35.1797257011706;
        Mon, 14 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123820895e9.35.1797257010687;
        Mon, 14 Dec 2026 06:03:30 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm1274695e9.4.2026.12.14.06.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:27 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:24 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [PATCH v12 10/11] virtio_balloon: add DEVICE_INIT_REPORTED feature
Message-ID: <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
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
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Add VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED (bit 6) to indicate that the
host initializes reported pages to zero before returning them to the
guest. Advertise that guarantee to page reporting and verify that every
completed buffer was consumed in full.

DEVICE_INIT_REPORTED depends on REPORTING. It can replace PAGE_POISON for
preserving initialized contents when init_on_free is enabled, since the
poison value is then zero. Nonzero page poisoning still requires
PAGE_POISON. Do not negotiate DEVICE_INIT_REPORTED for encrypted guests,
and clear it whenever REPORTING is unavailable.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 drivers/virtio/virtio_balloon.c     | 27 ++++++++++++++++++++++-----
 include/uapi/linux/virtio_balloon.h |  1 +
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9d93cb5..142f11394b6fc 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -19,6 +19,7 @@
 #include <linux/wait.h>
 #include <linux/mm.h>
 #include <linux/page_reporting.h>
+#include <linux/cc_platform.h>
 
 /*
  * Balloon device works in 4K page units.  So each page is pointed to by
@@ -205,7 +206,8 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int i, err = 0;
+	struct scatterlist *completed;
+	unsigned int i, len, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
 	for (i = 0; i < nents; i++) {
@@ -228,8 +230,6 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	}
 
 	if (nents) {
-		unsigned int unused;
-
 		virtqueue_kick(vq);
 
 		/* When host has read buffer, this completes via balloon_ack. */
@@ -237,8 +237,12 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 		wait_event(vb->acked, ({
 			for (;;) {
 				virtqueue_disable_cb(vq);
-				while (virtqueue_get_buf(vq, &unused))
+				while ((completed = virtqueue_get_buf(vq, &len))) {
 					i++;
+					if (pr_dev_info->host_zeroes_pages &&
+					    len != completed->length)
+						err = -EIO;
+				}
 
 				/* Stop waiting if device used all that we added. */
 				if (i >= nents)
@@ -1088,6 +1092,9 @@ static int virtballoon_probe(struct virtio_device *vdev)
 #if defined(CONFIG_ARM64) && defined(CONFIG_ARM64_64K_PAGES)
 		vb->pr_dev_info.order = 5;
 #endif
+		if (virtio_has_feature(vb->vdev,
+				      VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
+			vb->pr_dev_info.host_zeroes_pages = true;
 
 		vb->pr_dev_info.capacity = capacity;
 		err = page_reporting_register(&vb->pr_dev_info);
@@ -1221,6 +1228,11 @@ static int virtballoon_restore(struct virtio_device *vdev)
 
 static int virtballoon_validate(struct virtio_device *vdev)
 {
+	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT) ||
+	    (page_poisoning_enabled_static() && !want_init_on_free()))
+		__virtio_clear_bit(vdev,
+				   VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Inform the hypervisor that our pages are poisoned or
 	 * initialized. If we cannot do that then we should disable
@@ -1229,9 +1241,13 @@ static int virtballoon_validate(struct virtio_device *vdev)
 	 */
 	if (!want_init_on_free() && !page_poisoning_enabled_static())
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_PAGE_POISON);
-	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON))
+	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON) &&
+		 !virtio_has_feature(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_REPORTING);
 
+	if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_REPORTING))
+		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Disable indirect descriptors to avoid memory allocation in
 	 * virtqueue_add during page reporting.
@@ -1248,6 +1264,7 @@ static unsigned int features[] = {
 	VIRTIO_BALLOON_F_FREE_PAGE_HINT,
 	VIRTIO_BALLOON_F_PAGE_POISON,
 	VIRTIO_BALLOON_F_REPORTING,
+	VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED,
 };
 
 static struct virtio_driver virtio_balloon_driver = {
diff --git a/include/uapi/linux/virtio_balloon.h b/include/uapi/linux/virtio_balloon.h
index ee35a372805d4..17de46c629c2e 100644
--- a/include/uapi/linux/virtio_balloon.h
+++ b/include/uapi/linux/virtio_balloon.h
@@ -37,6 +37,7 @@
 #define VIRTIO_BALLOON_F_FREE_PAGE_HINT	3 /* VQ to report free pages */
 #define VIRTIO_BALLOON_F_PAGE_POISON	4 /* Guest is using page poisoning */
 #define VIRTIO_BALLOON_F_REPORTING	5 /* Page reporting virtqueue */
+#define VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED	6 /* Host zeroes reported pages */
 
 /* Size of a PFN in the balloon interface. */
 #define VIRTIO_BALLOON_PFN_SHIFT 12
-- 
MST

