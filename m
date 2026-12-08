Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739765;
	b=OGgO1YtAlJS2QwF4YD3sYg7FGBfKo0mc6qn1Oscs9AvguEDlHJe/8qTTx6ynQS8gL+5h
	 HB+wr6TVLxyvsqNt3fajF+TRQJuEDyydJ9iJxFWonxltqNqYDqTnAhNWXIBQA5wU1n/8d
	 oRVkZFk9Ek2NuuL1sUH9oAfMBIKYvBsts1PRm6FiOGzgg8xD/EsEa4Z67NMqDnTUNYp7l
	 oe4ZkV1g95+5oNZPfGKatO341EBMG0BeQGCn+OoCi6z+AQTZKi4tSX32EooIkZ3WqW8pE
	 EyrlkYg+LaD4sbijfkQlooC9FBC1RSs9Iad12v/YHCphFArjeSWtQNa63iw6uw+wZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
	b=Rg8sIQ0DgGWzmwl9lGkyFzNQzawZNTHVu6BoInoeqrYvDdLhSXnIUaVx5EyOOpukBC9i
	 hPyQcQEfQDOiEk4baTXiVssYhgYn9RvKs2uMfTdK+VNsvSCt7dMHt+HMb8s3YLA0gIVe4
	 hgvs3AS8qJeliNml9+B7L3rfls2WBWPZrZ+zq8jv0FnrRD8gZOdQSTuzzwWQqJAa/ZmqS
	 QeLjfLznZ3SoIsIoZsW6o5RGDY+y7+mAtbREjmaTAgFYvHTtDLZDYgjccMmWPBaBjoUEX
	 PkGUk0oysBmIf8RkfrVAzeZrKH9mMZLBTVwaGEdz+42R+5MdkHEZbN5xrv/We2FnCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D069606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D069606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso29562525e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739763; x=1797344563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=GkzLiPWIGGjPJiLrKQJhOrgzbhIw0BYpzrTDWpeua5jtl35uKZ2wkckliBurxswTdy
         IfDsznDvnmD9QLfdf4B9fEdTJqU7T5D5KsRjYSS0iB6kd8OWus4rBecyUTICQFnwxGFX
         /6YXI4AnXLFlKuaYpSKah/CtTs9TBI3pklnVZyBB5CUmfYfqK88Iz7EDM/l/9CjU41hf
         eN5B1H+2FLI7qYODGRy92wdrEXd9+1oEoW0a2ED4M+exUBs6wnAqMFxFKbfiOYzDmbHK
         WzZ9NIVcL7CxtkiEeM0zlbGdJL0dzxRCBNoKuIhn604eYQJth3QM7Vl/y/C7fAxJdVZi
         tj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739763; x=1797344563;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=zhpdr0VD+AOaWR6MiKqEVReZEDftkDudGZI59EgGTgmMcPOFiJFmKIdLbVfxcMqGpU
         ZEYebL0xvGb+4HxByTnHRvA9hmTZcDxqV3u9b1uh/TAnNHL46KsQzHsWNjgDBGXxh1WX
         FhSluPg1CMSafHZaZnazRQ8NQb+2v3xpa/nVpakvGS2hGwwTDtS3SRvKVQXJs7YzrNgj
         b4Ym6ksD8A4UdgC/XUY8W1LTB7NraNejFfynX+4gtqUTzexgn+ZmpIlQrF7EQgYi0IlH
         ZfjCqaCmjuAxaHEW2cSmNWnCoruK94aYNEm6GxibwsQF1nB7lPxbxNSfaHoVeu6y4iXy
         DMbw==
X-Forwarded-Encrypted: i=1; AL+hErGuGy5QElSoaUxVxusD0R3C9hHEMdJ6IAYeuKSWySHangKbF+eOUBKkz1UY7H+zd0lZ6ym9Bzk1ZTt7g8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z94lhxtGp7Dru7zzJunrgLP8Y20CIrpHiyWTBYV9IIALCFZrNGi
	hJgickjQUGYXGgR1r0annm/veUEwacmFTLBdO/t1OAEIZ5bhkmOv9bIowJcdL9UoST0=
X-Gm-Gg: AZFdTZfHVBHAv8EWx8zP+sUgbKuJ1s92knK4Xubxq6FedYwgPyYeIybCO5gdcU5eZ12
	JqJyblii84UQMM+/n20GlbKFVGqXcjEn0xcBJGkF2FNRRZD1PlUMozLhTszQE6QEfOcawtEP4B0
	spQxy9ut0aqgfts3jJuMGwoCkVlQaEX8omachA0vRtVMjXG8PdfGpcCoRP/lUu4WjAkZnK+mFdJ
	JZFsJPXx74xZbgmsnWxzSGohuTWS69Sd5LA8jzJIDuA9ZD+z7NnxUbMGzS1jI3qIyIwFDnV29uu
	Yg/Xxf4BnA69Biau45tRGIbK84In54tuY4sBRnDraAj6OzyC8o4/gZAVdfvzqx0+p4UsersHXfd
	M9XU8qoi8zwmJ9f8mcGvGDVWz1/xSemkgdgb/XGiWXECE+Gbo5IGRwgkGuM5qDrRBZhe99zWk1S
	0sl2td2CdqtmoF84NIIdCtJ3QmQthgu73XwgFAeklYY9TUCI85SXlaROGtrb3d4NDtokxmy82eA
	V4ILGrrpVk3q2XX4GMuvL65Rbrn9kMxA1DJILTjdWH7dPvISGSyOxmuSnvC//0T1D9y5kAe/A17
	paRRN3JYt8xe1M6DBuffncncEw==
X-Received: by 2002:a05:600c:3b28:b0:4bc:3ef:fddc with SMTP id 5b1f17b1804b1-4bc03effecemr93847155e9.11.1796739763336;
        Tue, 08 Dec 2026 06:22:43 -0800 (PST)
Received: from metepc ([46.197.185.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm32088282f8f.52.2026.12.08.06.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:22:42 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
Date: Tue,  8 Dec 2026 17:22:23 +0300
Message-ID: <20261208142225.866279-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
and other queue writers update this field under the queue spinlock using
WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
hold the queue lock race with these writers.

This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
calls skb_queue_tail() on qp->req_pkts while get_req() calls
skb_peek() on the same queue without locking:

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

  write to 0xffff88810cc353b8 of 8 bytes by task 578 on cpu 0:
   __skb_insert include/linux/skbuff.h:2325
   skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
   rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53

  read to 0xffff88810cc353b8 of 8 bytes by task 65 on cpu 1:
   skb_peek include/linux/skbuff.h:2179
   get_req drivers/infiniband/sw/rxe/rxe_resp.c:62
   rxe_receiver+0x140/0x11a0 drivers/infiniband/sw/rxe/rxe_resp.c:1602

Add READ_ONCE() to skb_peek() to match skb_peek_tail() which already
uses READ_ONCE() for the same reason.

Fixes: d7d16a89350a ("net: add skb_queue_empty_lockless()")
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 include/linux/skbuff.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index a3ff380d43f0..dcf6c81585ee 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2176,7 +2176,7 @@ static inline struct sk_buff *skb_unshare(struct sk_buff *skb,
  */
 static inline struct sk_buff *skb_peek(const struct sk_buff_head *list_)
 {
-	struct sk_buff *skb = list_->next;
+	struct sk_buff *skb = READ_ONCE(list_->next);
 
 	if (skb == (struct sk_buff *)list_)
 		skb = NULL;
-- 
2.56.1

