Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256976;
	b=bWahGn8WktNyfLdu+iCVAVepJtpe6iUu6y9P+kibiUoRv0659Lg+Yzy3QFUHvGngmhm1
	 g1YafeLPo8vIQY4mRbXF3CMexNO6CuCR7wHivHe8+Lhq1CxUn91Y8VBwpyOKR5ii+IT11
	 ixxb8vZyCqlZPSLYPjWiG9BLOArwkkrwfDX4X0YmpkK2cCUv5S/u6bchMroLS7031uAxh
	 OqW/tFPNUM7baqiUjLcEmaXTcnMcJU6yfuct3lBW6rRKkm6Z3aUoo1ouf45IFuw7EH66g
	 gBoxOvz9igGAq01Lo/yuvTFgikqwwqwcg3OefHaeS1DfNX4VtW12pd9njzse8FFI9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=vI+oJfnlWVCIEZm6fWUHz8JYwFXJyr74ucjcWKSIcmTbm+Q6O9cblJekvwPI8LAVsMbF
	 kMdJ99JFUCUh8xpsl3LzEOKKUcgG8Wvm0zvTs3cNYS+5RRllqYsPXem/7G97kJzEhB+4r
	 dMt2tLFLpzuQFPx5IMjv9JjsUuWVdgSUET4rqGj8ROdaJlllqNza23CLu7Lbiyx3Ocjok
	 W2aA6p6oWNygklkRjOLPY3LauxN9zvoZY+1kyT8axx40Yb1fzrIV7QukwP9fFdEOyf12j
	 Tn74kdxbyVcXDxJLor1YrXgpu7rxztfRo54+RURTizEX89RctEir8WIe8xfLOG2GEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=erla7o2L;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFp6i20C;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED16C606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED16C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=erla7o2L;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFp6i20C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=erla7o2LHjnEBTTRirZA8rhL0MuUUsLTmukykGRVEFEzdcuAYHY9AYGqEKfhzl56zgAqsR
	wU1mNsXEycabaiw+Q+Sdrn+aUnf9w0pkWJYB+3s/2LKS8rEqdDenUKflzG2H29KrQwtrJB
	pDUqBTk0u3gIosRJewOdmKY9ZiB9lLc=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-OHB-mIEEMw6-vnvBiHtbUw-1; Mon, 14 Dec 2026 14:02:51 +0000
X-MC-Unique: OHB-mIEEMw6-vnvBiHtbUw-1
X-Mimecast-MFC-AGG-ID: OHB-mIEEMw6-vnvBiHtbUw_1797256970
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5be48f8ead6so1125798e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256970; x=1797861770; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
        b=WFp6i20Chk51E/O6XuoSf8ECykx8RNPi3T274yNIyxLzJCukH2OE93S7ZemH/LpVn+
         XxcfXgrbwflXezOwP5kBURvGqg1WLj8neNBkymkgIV6PtH2A+ySjhC79Ic2oWPWGxJ3U
         5MMmx8EcduqUtVr5bwxSYCgu4q5ViZbL0S5YQnK+HM4NY/2CKHkrb5kIFICW4+0BlLGf
         LqsQyz2sKMz64qkDaw7AmaI7odSFd59ZS5y8RvUUDyO49x+cU6XhJeCFsF7hXH3tp8Yz
         yYd+KClVcGJmCCR8OSxqQuZPQDkp5bXpfwrYNXnFTysQpxMsEYv+4uEjxhTZojKBHjJr
         UbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256970; x=1797861770;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
        b=FY/imEsF4oyNZBVULRk+PER8PrSYB93hrsfRiJ2L+e5RMf8JZRhkiSnLdtXZu2XxyM
         e5qPKwNGrZ9+mPC0WRzBm/FGywQyXoN4rpI7rxXlA2cXeREY2BqJDkGgpbTn7E67Ilme
         DfnmZmUbuapUupioS0sD22csrLE11pDI70cSl/5w2J30ih7CQeDt52+wWDm25THPp7J7
         dQ0y5IRe5e5jvSp2K2JjvNf7MvaHhdyRnqyHoxVGj3XykiIYHI5XriUgF6i/NnbNsDdB
         xCjXUY4QFo2mNZc653rN6DZMA4aZp0KAmSZ5tN0pNlIZA+kVKea4/jiQ3O8T7ThON7qs
         LHYg==
X-Gm-Message-State: AB4q+uGI9CQdbNkZqDIt2jTcsrjrL/LWMUOo2f4GgHdcgnIwO5T9db8z
	wuUeR9Q7bEa43zrsgos+wYG1J/V8HH33x8/BsQELTCrWQnUKQoxdBA/NZanjkkdnb5BhijKaBlw
	Om4GYjcUZRWz+vY59ojXSuBcYk1Bh2Jb2UJqS7xnPJgiS2dwoEsdjEJZImeedS5t8oyQmcfxNGP
	mamiTb75f52cidW5ix1caGBIzgxF+JV94L5CDidUToyp8=
X-Gm-Gg: AZFdTZeAzOYR7tXbQx4bkc8VOeOgKQhCZEzuR+4ch2T0BWh0gA+0Ki1oEviZ2pTDjqM
	1SRePVVTw5SuNTvjB/AiwUoIbUw5bhZHz/n3/1CH1SFpsbhbTC/uRCww7MSOTw8pRY2RrLL9qFw
	yfoQdizSTVr+/kq3yoVhJHhJJMV665SkXo1Sqw76D8dzDji7bgpGiVJVJWRZ7hVVUzl0mLsIku8
	4ycguzYaU2GPOFouZcl7KqMYRYsvXlxKoA0RUhB09oK8SEkSi2FCv2N4xhLSpP+xdzc3BsptIId
	TfzpoYq1TbuessKywOiNLskS/ys49Q1UhU504vQpl1cPJnj7MSRwBzZsnsa0TMalerA5y1yIpRb
	vAdH4IDUBybXbnRuaQDJLh8US8JyHq9s+qmZ3MiWwLg==
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403449e87.67.1797256969660;
        Mon, 14 Dec 2026 06:02:49 -0800 (PST)
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403337e87.67.1797256968455;
        Mon, 14 Dec 2026 06:02:48 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d989esm11575317f8f.32.2026.12.14.06.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:47 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:43 -0500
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
	Ruben Hakobyan <hruben@meta.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v12 02/11] virtio_balloon: submit reported pages as
 individual buffers
Message-ID: <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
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

The virtio_balloon driver reports a scatter-gather list of free pages
to the VMM so it may discard unused pages.

For an arm64 kernel with 64 KiB pages, the default reporting and
allocation orders allow entries ranging from 2 MiB to 512 MiB. If the
report contains a sufficient number of large entries, we will end up
with a descriptor chain that represents over 4 GiB of memory. This
violates virtio spec, which says:
	Drivers MUST NOT add a descriptor chain longer than $2^{32}$ bytes in total;

Specifically, submitting $2^{32}$ or more breaks Rust-VMM.

Submit each reported page as a separate virtqueue buffer instead of one
buffer with an sg list of all pages.  This also avoids indirect
descriptor allocation (kmalloc in the reporting path).

To avoid multiple buffers causing interrupt storms, keep callbacks
disabled while we wait for an event.

TODO: as an alternative, keep using virtqueue_enable_cb_delayed
but add buffers after there's space in the ring.

Note: if the virtqueue is broken, wait_event on
virtqueue_get_buf hangs.  This is a pre-existing issue:
the old single-buffer code had the same hang.
Besides, no one removed virtio balloon with surprise removal
(which would trigger broken) anyway, no point.

Reported-by: Ruben Hakobyan <hruben@meta.com>
Tested-by: Ruben Hakobyan <hruben@meta.com>
Fixes: b0c504f15471 ("virtio-balloon: add support for providing free page reports to host")
Cc: Alexander Duyck <alexander.h.duyck@linux.intel.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <02257263433b001cd0a55a52486857df81dd4246.1793057483.git.mst@redhat.com>
---
 drivers/virtio/virtio_balloon.c | 59 +++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 14 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca262926..eb84ed9d93cb5 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int unused, err;
+	unsigned int i, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
-	err = virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
+	for (i = 0; i < nents; i++) {
+		struct scatterlist one;
 
-	/*
-	 * In the extremely unlikely case that something has occurred and we
-	 * are able to trigger an error we will simply display a warning
-	 * and exit without actually processing the pages.
-	 */
-	if (WARN_ON_ONCE(err))
-		return err;
+		sg_init_table(&one, 1);
+		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
+			    sg[i].offset);
+		err = virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);
 
-	virtqueue_kick(vq);
+		/*
+		 * In the extremely unlikely case that something has occurred
+		 * and we are able to trigger an error we will simply display
+		 * a warning and exit without actually processing the pages.
+		 */
+		if (WARN_ON_ONCE(err)) {
+			nents = i;
+			break;
+		}
+	}
 
-	/* When host has read buffer, this completes via balloon_ack */
-	wait_event(vb->acked, virtqueue_get_buf(vq, &unused));
+	if (nents) {
+		unsigned int unused;
 
-	return 0;
+		virtqueue_kick(vq);
+
+		/* When host has read buffer, this completes via balloon_ack. */
+		i = 0;
+		wait_event(vb->acked, ({
+			for (;;) {
+				virtqueue_disable_cb(vq);
+				while (virtqueue_get_buf(vq, &unused))
+					i++;
+
+				/* Stop waiting if device used all that we added. */
+				if (i >= nents)
+					break;
+
+				if (virtqueue_enable_cb_delayed_max(vq))
+					break;
+			}
+			i >= nents;
+		}));
+	}
+
+	return err;
 }
 
 static void set_page_pfns(struct virtio_balloon *vb,
@@ -655,8 +683,11 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_FREE_PAGE_HINT))
 		vb->free_page_vq = vqs[VIRTIO_BALLOON_VQ_FREE_PAGE];
 
-	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING))
+	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING)) {
 		vb->reporting_vq = vqs[VIRTIO_BALLOON_VQ_REPORTING];
+		/* We re-enable callbacks after add, when we want them. */
+		virtqueue_disable_cb(vb->reporting_vq);
+	}
 
 	return 0;
 }
-- 
MST

