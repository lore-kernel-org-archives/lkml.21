Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482613;
	b=Bghp+ZHn5H4ptIimAUurB/Ygy/c5WvgMUQ+4BqYbrInbnGSG/Jfx/Qnkc/XoBsW7v0Kd
	 Ndi486OFFX4PlCtMZ/xfvYTeTYFTqT/p3Ca3t9VllYxl7i1NVkrhWsp138TP34IQNCLZO
	 a0zTQVr1U2dYOkn35uEvIHIZ3E5cBsOzaPW/7H7+Tg8EYFgAkYgYRCRIwwLk37RNUoLG1
	 PMm6nf+U8i7hFeAMtJo6uOCrNhs9mnLyytD2lmip5TaLR/598YtlCTP7AgKT5fTzTQ90/
	 UEkejWKVbT8GNSuzQ5l9Xa3gJnoKoP6YDi//yURvPysM8q1oGtXtAtvqasbCMQFI9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482613;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
	b=dWeVarLPMlHliPLKg12Yoz1OUP1ScIhEavgpZ2ICgjLXN9Ikiey6OBNQCW54gwEucfWx
	 DxRdd7tQ2+RwuKbSWhdTw5FBJ2nGgMPSnbhmVrEda/2bV7kY+5zUd+HS9TlFLl9LSst/Z
	 A2r3KS0x6txsD+EtwXV98oQdNMn4ub4LBzCWbYd+lnxM1GME0HIQQ35vnUhbiJIJvW+XJ
	 VCJRPHDD86TrB69qEwI978Maj0VHJp15QHFkdkq2eCiLWZlzQDEpFfwslUDXLjOkH08ad
	 jRM27KKG9BwK2FFTCOasePmp6ZboWRO2EvNSXQ/Khezj/rgyKMXw+KjAlNu6uxcXWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Z/ZrVE5o";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dSaYIswN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00828606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00828606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z/ZrVE5o;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dSaYIswN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
	b=Z/ZrVE5oR+4j4aK9hH1LkiXQu+zvdCmjL0EKA7Q7Nakd6btRac14SvYzQPnVwyzs0gi4IL
	qj4G404C0WOm9xat9ZGORExA9J3m6s6yAjcyqXxs1BMlwhYYpKjWAAStJRzWLqxtJjhX/m
	H1yxIC7i4TcEOxBowOj03ke3fIoeQI4=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-329-ZTcgJ5N9NuavBI8k8FQ2ag-1; Thu, 17 Dec 2026 04:43:28 +0000
X-MC-Unique: ZTcgJ5N9NuavBI8k8FQ2ag-1
X-Mimecast-MFC-AGG-ID: ZTcgJ5N9NuavBI8k8FQ2ag_1797482607
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c54c61a9a7so115893e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482607; x=1798087407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
        b=dSaYIswNPrFZ1X9WBuvvCBCk84G8FyA/UHzH5V5CIwd4vOTAamNNoCgBx6QkmirGyb
         J+HS/c+HrXf+wGvwZXDDwjwZwUtmw8nVNSaeaP+w1JIsuFevUUiFXvaNK+uLBJo1pylk
         d0lhOVDxuMGTEuE2WDd7ZdKx6bTYxm2u1asEGfbTFsoUPb3V8Jm/1MfwrGSRFfwGqhyX
         nIX3hEaf1ZMMgJlhRMcg3acv8eRpaBiVj5Ya73V81RItzLcSXehDpgGQTLrhyU87kYh2
         jql4szrnP3994pFiRg/wBUjLXqSXDfGjXHWPrOgzUTNSVXGgFnTR4b3pb1fud/N8tZV4
         6USQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482607; x=1798087407;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
        b=rAf+mr9S7/RFKP6Fav+70qEhdWRaL8xlB8EYazJAG51YzbdaSsPQa8lQL5iBoK2sG6
         vLTHJWqn223IyPCvMlrnY+eDyedLOHX7kbI/iPAP6xQtQJPtGkWVd7gYdRaDfMKXL9tx
         59hAjM0x50UKlV+uG5IeIrZF2dbSnZ2H27LpLrha+xKq0mspkwNDTuWpE5aciv054PDX
         g3vXsDI15zPij1Tsd+aKhj4utM1zlj7xo83vF2mAcjJL1gRnTrTbN6oyhTSIbI4sSg2W
         xLy440J1TV7bj+G/RMwqv4iRBRlXu0aLuMiZ7zPYS71WP1f6/ztCpGrH7LXiJsCZ+1XG
         FYng==
X-Forwarded-Encrypted: i=1; AL+hErGYYP5BOCluPZXsRZpChh4GWRZZfbW9b9GumRRDkQnItHJSeJJ03WSgHkeA7pQBL7F66Kk2oszTPbUmOU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo0ur1TAYt+HFaov5goD8qzfkpsMLyUzJ0/DXd4VWByhIxQJnb
	yraWB34GnDnGYuox1Bhz0aWLLngv8NnFxwvXxz6xd7rX3vmORY9o9XyzrTIvaLY46S/63HtArP6
	7JDNILWwSzJVA5YiWFqFXxw4pPwHMY9PUGdHoE5UdljWTKSkK5mhEyR4n3T+KR365
X-Gm-Gg: AZFdTZeiuOJeUR6jVhNc0v8rR5sz+QaT4mdxz7Z37dNbx33QXJdd5GMwl7vjVI6EnX8
	uM6fJp337NxoxCY/SE8GkAQyJGogkHpyyj8+kHnM/cauoE3r6uHA0YV1QppnTu4pCbp6APHS2gd
	Spb/3ow0KijGGUWx59o0ZTLNA4KYmmoAcmST7MWRtlxZfKE4bAfWtMN2hKxsl0LXJN9V9ewtro5
	YQPy1NQy08kV8I3IpjvOLUZonTC/SxWh/9heFpI1hM9vmYkO3lZ9Ddabfx4jRmn4bvglQPM97Gh
	StyCJN3TDNM10izFevHqmrbs7Vt04qzMZopOMkOREIeeLwX4mr6P4zLuKk9AXESoid6NDE7HUOP
	pnoTvG+XprNa+BKJwq6GC8pa7lKi2qcnWqH+/FCV08jjnYX+QYOl0MgU1GxYRWJ/FU5yn4wZxyg
	AFU0bl
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id 2adb3069b0e04-5c55ac75b2bmr156190e87.7.1797482606983;
        Wed, 16 Dec 2026 20:43:26 -0800 (PST)
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id 2adb3069b0e04-5c55ac75b2bmr156171e87.7.1797482606475;
        Wed, 16 Dec 2026 20:43:26 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:25 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 16/19] drm/nouveau/nvif: keep the pushbuffer clamped on a GPFIFO wait timeout
Date: Thu, 17 Dec 2026 06:42:05 +0200
Message-ID: <20261217044208.3464597-17-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

When the last GPFIFO entry is used, the pushbuffer end is clamped to the
current position, so that the next PUSH_WAIT() comes back to
nvif_chan_gpfifo_wait() and waits for GPFIFO space. That function first
waits for pushbuffer space, which can move the end forward again, and
then for GPFIFO space. If the latter times out, the end stays moved: the
next pushes skip the wait, hit WARN_ON(!chan->gpfifo.free) in the GPFIFO
push and are dropped. Clamp the end again on that timeout.

Fixes: d1fb887a08d8 ("drm/nouveau/nv50-: separate CHANNEL_GPFIFO handling out from CHANNEL_DMA")
Cc: Lyude Paul <lyude@redhat.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nvif/chan.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvif/chan.c b/drivers/gpu/drm/nouveau/nvif/chan.c
index 80c01017d642..8119813d8c24 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan.c
@@ -83,8 +83,14 @@ nvif_chan_gpfifo_wait(struct nvif_chan *chan, u32 gpfifo_nr, u32 push_nr)
 			chan->gpfifo.free += chan->gpfifo.max + 1;
 
 		if (chan->gpfifo.free < gpfifo_nr) {
-			if (!time--)
+			if (!time--) {
+				/*
+				 * Clamped again, as by the GPFIFO push: the
+				 * pushbuffer wait above may have moved the end.
+				 */
+				push->end = push->cur;
 				return -ETIMEDOUT;
+			}
 			udelay(1);
 		}
 	}
-- 
2.55.0

