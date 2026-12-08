Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761450;
	b=uNjZ71ZJbuljr6nqgggDA4VJEIv9/j+W3WKNoeKySbC/s8+Wk6aJlp8R4UBP1aAAS2lp
	 L9WHaVRE0iiVTQTMzHfHTbTWBC+yJxhKQcJUw/9ixa/O0Vvpn43J3ghLi5KbI1Ltf0I9T
	 84l6BLo8TfqcF5QoS8t5paATRu4/psH0FERqEabU6fKdkl3peatHTtI25FVFalT+PVrjY
	 z+TU6c2aJwinnbgTgyHgAn01rx6q+mIzfSfuWFKy8y48vbXq0/oden6TC8+zoYCU+jZCe
	 E8ICAdPOhOiicfJPIOODAt5pF3D1XEN/uHD/1DZJEaeRMOav1KniC5ZpwPzyzDsThpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761450;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7i9CZMG6yq5CeqrPD50eQG9DHKNwzXcgUsBv9pTX6bY=;
	b=R3lFEQLK3tum96Y4amCxv+i3OoUMFrJbftJEfLyU0MpWhRBhJBf3fOfEFFM9paZLoenh
	 UNp4kU7cSI9sgExVamY4v6ZZh1/l+4wzbcLmq1YTqftExnG3ETnMFXLEldKH79+a0vZDe
	 4UfYRqHmJoTqqzLdVjT6a+QwoI+X9QlcxgkWLOglwFZ70CgiUw49S7wks/aoYXUqjqorK
	 Elv4YCLBlX/PBMTEUGOhftZOFgqOv9EeYaio4VSR6gbTmXOKk0gvx9hrG7tCE3dwLSjqq
	 iQHPG0t+xSRaGs9Jnkv2aqsIAsB/qgMw/LXLUEZxDLHiKV0qDR+QYzi3i/umKDPyVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=MKltBqSK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QMmElJe6;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CED0606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CED0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=MKltBqSK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QMmElJe6
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9C75F1400167
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 15:24:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm1; t=1796761448; x=1796847848; bh=7i9CZMG6yq
	5CeqrPD50eQG9DHKNwzXcgUsBv9pTX6bY=; b=MKltBqSKAhC/Xb95KKtdhpYWUD
	N52t66Vh9qcdNLQjRYydMCpQ/zQ1jAuNNKMLCQ1fwVGfxx2L/UhCCEnI5gU/KnN3
	F4nTjq8/ij5Wjh4A9iaZbmxIKclguvyJ7ZBoPV/xwo/Warr1NQl+dlhJ2zGhAOA9
	N+hOYZis0NqFkEvO+AIYXQlPgPoe5cYnlsGV1ph5D89nQ9i6vW+wOnHm//dyeP6o
	l9/Um0ht8jITi/Oi9r52wjbQiyKUNUp5uJhAEkGGqUUIHuLnQXKg8VLRaAgzIr1+
	P/Q0x0JKX8+cWKCjVtSM/l1GQanGKLhkUX7tAzg4XOy2GOi7D+nu9pTVLagg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796761448; x=1796847848; bh=7i9CZMG6yq5CeqrPD50eQG9DHKNwzXcgUsB
	v9pTX6bY=; b=QMmElJe6p1Qh2VeAOwBOSkYkct89hLFgaU5v2hUhBNziInO12a9
	kXAXUSpjNl/TwZPf9FFCOnlbpcrts7V1hO5vjEljjFZwBJPyEmmGMrqOoGvfcfl2
	Izixl5xr7WhiZpFpSdWI3ps4n/W6Ktds9+VSQWt6+vGJ7CxSSTaaDeC6+nU5M0++
	ERmY1YQ5NXbeYH0kgDA7zN3/KWtzSyeFtQvrp4IlU11ekMpL0EnXiwUNFimBTBt9
	y3u0P7DNr4mo7vm+D7TCSo/zDycyb9Wp+hoMq9tf1fmJXVXpF1Wu55jn8Irdsn2L
	OEbRHHCYweyg0xv8pDjCQ7dA9ihsiMWOCBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761448; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DT5izg3wkmCC6vU1C95zqc3ZlEkC/owrv9QK6EEMkszApvu
	L05Dfy8AmN38wSBzHHxk67wSUhcgs9yFajiOAiBpAxiBRyYAOesCfW+FG4840YZm
	bIQu1tjUuqw39/QjMKimN3cBQgRL/2ZIeuTcboOQIYNJWp8eGK/jNTXrmmeIAnNx
	uvcgzz4aAyK6YBb5ulyoadVCcWFvLC4wRihw1hOPxu/jIZo+fMtEnAbbMFWmqzdn
	p8bcjwouZS3ic81ca5O7r65qbXaOxDvDTaAyKi7S/HCXICViCpb7c3S9BCnq1vZw
	T+MYOC7vIpVcogydGBbJ9fp/ssHlvrVOHo6QlqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:2i6RlqN/NEoECB/HZi6Vrj0jrOY4kf6Xgz0RF8SsRvY=:7i9CZMG6yq5CeqrPD50eQG9DHKNwzXcgUsBv9pTX6bY=;
X-ME-Sender: <xms:aGcYa5RyZFkb6OyMHXGeBAxv5pdLZ5i1HeHZfU4PXN_uTffkYsZlfg>
    <xme:aGcYa5vVxe0GPKj2qzdzQXsS0skIEQu0Zf70cT1LDj9JGBqVr17uITVl5c96I0a94
    w5HS9ntTmerSTUF4EEeBKQtJ_ZpdThGfo7SInaaBAYrUFViRg>
X-ME-Received: <xmr:aGcYa0egK8z5yi8-5SFpOUeV6O7DJRKLZKYiyh5WYvfSYX1E80jGKe1HeQq-611FSntNx35FMeJ2phqaEaBEBPqvagwEYQA>
X-ME-Proxy-Cause: dmFkZTFeM4LG2XBLGJ1SJHfUfZq25muZMdVjMHoXGpBLFiMyMMQD2T8CRh2U6+/FdKGqqu
    6X0I37y82H1lv3nN9nroXsmY1pflssBpxUkbkuMFE58ZlVPPu3dbkydLjXvcdV+sSSmYRW
    vZBCqURk+xe3Ytkg99UyFKUczD5Y3NppJ/wvQbXkDQSIobkZ4cq/mW7Iy1iqDX4w4AXqVA
    MvWSj0eEuue9p/qCkmgwinH83gCoYuTJXWI9Hd0oLkYIawcHcZm+xX3AyOjGb7GOmH+Nov
    ZaL9CU4zIYiZb0nGszy4kKJUpqPBwaH25ccDbOE345jUyTuQIxImvULekttK4pBODPH2K3
    EiM7KuhZa0sHxmDPVV6SgQyw3C9Iivn3V6Pq15WxMRjELE8IZSndtLRc03Y63636t1g/7b
    id3GopDDlaoypdb3wAgI07dELhWHxvANAtGOkbb7TUBxxdGDGkkTrtxVfty5381XvJoh+p
    WnYgiYmGv6uk1l4kaac5HXdokV13mDdM19A3EjYmwBReiJVtmXPSPpzRG/fqgkL6n3rA1v
    qw2G+Fh4p3sHzsFuoCYElvScfGUEvVnScz/fdewg46YHkw0r+pUenRqmHwWPo1v6sLbCMI
    N4uUlT2wyzcp2WBwnsuD8JsCPty7p+xTf/bw9TJaTvfUpdJsoXjl1kE6kkdg
X-ME-Proxy: <xmx:aGcYa2KJfNxD3xPK3N_01urPYCtNE6IB2CxuKDy3nndS8O5rhPpMCQ>
    <xmx:aGcYayaA8QekOnxcsNWGd0PojluyNGwQJTv7x0SxLCYgvrQFVFvKuA>
    <xmx:aGcYaxuhqDOMxQlXdbpdmUjebo4kA57JiSek1ZyHmpujV3SDWMl0PA>
    <xmx:aGcYa_vjbX2iZaM4iq7TJLS0QPIg1K1EUO8ZzIOPex1wPuXfN3M9Jg>
    <xmx:aGcYa1T1DVdJObW8QG5wa4QyWGAYCnhChPyG8ea7K62oGhzRu-rz5htp>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:07 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] multiple-filesystems: prepare for changes to VFS locking
Date: Wed,  9 Dec 2026 07:23:03 +1100
Message-ID: <20261208202401.4038405-1-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
Reply-To: NeilBrown <neil@brown.name>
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

Just posting to lkml for sashiko review

 [PATCH 1/7] coda: don't d_drop() early.
 [PATCH 2/7] hostfs: don't d_drop() before d_splice_alias() in
 [PATCH 3/7] afs: don't unhash/rehash dentries during unlink/rename
 [PATCH 4/7] afs: use d_splice_alias() in afs_vnode_new_inode()
 [PATCH 5/7] afs: use d_alloc_trylock in afs_sillyrename()
 [PATCH 6/7] afs: use d_duplicate()
 [PATCH 7/7] procfs: drop parent lock for d_alloc_parallel() in
