Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524018;
	b=STqbMhe4CnIv/1tYdiTNebr2lOSS2IGYyLuW3H+y6oinQbMGVpzINWOzki7VrJaXvRpI
	 w/HTgZMQ6uMn4ColnIjLygwCbE6YoTtaS+oo8XauqrlRIPwal5+4seuTx5HITuxDsWd9E
	 fJ30/yF12kfqEIRfqk9jDyCmsLhDFcVyeO8KpbkCMVAoOS9OWBCOWm0jDTY3Bg4LBbRwD
	 +2xFyWmXKagaWiSmzK2bixCBW71vVEUCtUzeDgLdfwDZbcyELc15zzMZGgegqZPeiiiQ+
	 SQurtQrlF7sqDteSXMWyBl6eYyZKxCNL3b5Ddx8ixZgAZoZcLNao6+oin7ELOND193A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524018;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EMUBVisNC3lxct26rIpK9gbDXi9uNQ9C/yczePYxhhE=;
	b=cVUOaueL70jvuZy504oFW2p4G3g4TlWIOv5IDOuK3WHyQrNKeXtKXfNCemd3GV9XsqOH
	 f0u0eelNMOlHfP+HCUoNkyNIFE3gIcClM75HUkT+101tZdH9jQLhgXZ5JYY/6/XD6B+bN
	 ariZ3609sO8bjFy/H50ACh1XWAFjobuRdoVrKF5b4lKv2VhjeASnUtBXlrvCgZaqQPaTr
	 jQc6cAB5zZ3sAAyrAbvXlWnF5Z2Lnfy3jDYTP1O6BEglWqPEbYrjYKW6MCddSOAwnYtfO
	 UPq12QUuWASNkF21MUrDk0TGLsR0axajEUMMdmmpORkLXhl+CJ/vYDdNXxklkkif/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=J5xeSFdS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SBcWBQ5x;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC0E606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC0E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=J5xeSFdS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SBcWBQ5x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 06965130018C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524015;
	 x=1797527615; bh=EMUBVisNC3lxct26rIpK9gbDXi9uNQ9C/yczePYxhhE=; b=
	J5xeSFdSIwbg1+gAnwHk5EGgls1Y3p4nuhyFxFjiBeoArFARjduVioGNoizxJb2O
	6vwnH0CGcg5miOfG2DF54K751M0uYDgG4Ktx6OIYxArldNN3aApnPlDBvb0leaIb
	36VEt88osS875c/C6HveEMynSYPXUzqi6CIsr2Taz82U8kd+S3Ix/6Lw2QOQPg8u
	lN/skcQAyiWRyM8IvYfV1pxIaLKhyeIdCdAMdE8VuIHL4yXTq0rUpEAuzBJYiuzF
	UYDsYRLEBGWdq2XqQ5rWsXfLyn3rxM5vMgj4wd/Ab45JuJCmqx1+mOJ07EPnBTUC
	8lvRktZpjD1pxo7WymMIBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524015; x=
	1797527615; bh=EMUBVisNC3lxct26rIpK9gbDXi9uNQ9C/yczePYxhhE=; b=S
	BcWBQ5xa8vXtCwksN4ZBfM7V8ANJbILSjGHX5bb36TeiJOhSEVRwpleOu4JfFvPR
	kKH+qK0AlnaSYpUkzc7thCFxeRbxSlnIkFnMsHOWAFZ6+4jX2tJYauciWKakiz61
	UARkIX5/5D1mwG5dh78ruucNpez1GHGt+Ml3swHPdbueTL0DnqJ/dPtWzh2alv3c
	8rVuNx9xT+g2s4kV9XgLwxVw4SJQwiOEIxDsJpV+0ObEw2DtEEHJiTIBjajqCsqr
	9+DwjF5y5shmlIsc8Y1bhjnPRGm99ZZw9313nFnqIf2DLNQ7Bgi6g8osZ6fOFgBz
	rig7KpQhpBS9SJyJgxtVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524015; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Xa53AyVOGr147bKKs6qfYPKbxPe1JNiyaGQf/5oTunTTwXu
	vR6ry6/riFahPpFbJKqQlM8Xp4oE2icz8N9KXBL3Pqjp/Q4fSuoJyMAZ2TSo4aLh
	/RT1CerYf+vqXSvACXtoj8hnRsaVo3YJsBbffnph5tCDx81LZaV0+OhZg0VA0G0v
	IRJ1HYJJJGdYhBDGGPZB12jjq7HNpmlE3BOn+o58ZV5xVh93GXFyQifUkq4qdGRO
	kZzUAJnCUw8/YNp8gLuOoi8CACilb2nNt0Aaw8PxrGlmqoAoTPd+dUef/Yax4N+R
	o63G900SAgJzLmaNEVUyqJh+is9uqH6xRBFfu7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ORrQXYwFtc2K75WAtuW1ksahcFI3kPG3vzEuIBGsa8g=:74Meq7UyOH1sKje0anPuKI9KAKZpFnD4iJoWzO3xBI8=;
X-ME-Sender: <xms:Lwoka25_hHLsboL6vxWl8SYbP3bGh6N8YOy0hCxEFJM_vwsWrSYQeg>
    <xme:Lwoka6vp3YXCuZOl37QQQJd0eGDvRFP3zCoNQXF1IvCVer17L6nl3oa4tzsLW5rV_
    GeCmVu3mRPfoVCElmgoQQm7amdMardMdTqWpmG7IBzUqRor-Rp9s-JOfA>
X-ME-Proxy-Cause: dmFkZTGvKY1twps3BLgmSRU0An5lxpdYRLZ1979nnrjkkH7XI45Nq6y0MWSCtIxW6f2KYv
    7Vpm1lJ9o/laWuI6OzgBGuafQdMxSXKysYVlbUOzyfOmiEx8rGc+Pw/qB+u8ZOKrewhnRa
    5Nr01tw0y/gQ+RlktXDMgdPktGQ/7JfWFRHKGAC/L+wEKywp0HBglrsnRVo0AMxsgXov+J
    O+nrUnsXD/lS+oGx6lvMEP1rYl2VA9+f0V/cgxTuCmN3I34igo6zDwpVzvEWmy9D0jeJoi
    9yA0zNrQLTjNh2Rt4yp5ekvOoxcUMy3S7Ctt+YLcUfJGHaXuXED7gWAikbQnV5p8O4oZSp
    au2SdJ/KUcA+0JByHvdZRLUkQgqauCzR+EsNQV/1V9VPskXj+CZd/IdX1T6Cz/RN5xPlKc
    QcY/SVt56CEhPRZdqUiI/kBRscOx/cmxs8jkbD/FKWyhkDrqrnvznkffonYJ/466siH15u
    QbG0YTN50a0GDOseItLgG3ure6A85htfDQJro7mgK2wyfTuvlDf7ISG7nuATucR6trFgkZ
    86aFUhl41ESDOclk0n892aSL5uQcn/Q2nC+AG6Xoa0uWPqNYM9nSdzI+e/gs7zdC8rqDdE
    RgRmqjJ6n6nI5Xr9E45anf1EmWT7vx+mpXBcEIqukN7A0Xc5HJoJX+/S03DA
X-ME-Proxy: <xmx:Lwokax1tVd2UqFzfT0jmdpn9riVlxTNEv_EdxoDeVaJ8peT5kcx0rQ>
    <xmx:Lwoka9TKo-qQREXK1Zap9W3hbJkJzNAXYSjuCnXpitXQ8brDSdOcmQ>
    <xmx:Lwoka1Rc0gJgSt-OiZ6FG4N6zDimuHPZHXiT-hgwblu0z0Evc-QOQQ>
    <xmx:Lwoka-UGE8YNWTovx3qiWzL5KGa5NTaJUYeyZ0ZZ4wVkIi0qVuKDUw>
    <xmx:LwokayXPK34obbp2jd0dJ2hYyo1YvR3cX_cy-PbptZP6ns7IZnUaJmZV>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B06BAB6006F; Thu, 17 Dec 2026 11:13:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9ZMF3vZ4Uro
Date: Thu, 17 Dec 2026 11:13:15 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Christian Brauner" <brauner@kernel.org>
Cc: "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Christoph Hellwig" <hch@infradead.org>, "Chris Mason" <mason@kernel.org>,
 "Chengguang Xu" <cgxu519@mykernel.net>,
 "OGAWA Hirofumi" <hirofumi@mail.parknet.co.jp>,
 linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 1/9] ovl: fail syncfs() if an error made upper fs read-only
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

syncfs() on an overlay returns 0 without writing anything once an error has
made the upper filesystem read-only.  With an ext4 upper, dirty data and a
write to trigger_fs_error, syncfs() returns:

                    on ext4    on the overlay
    v7.4-rc1        EROFS      EROFS
    now             EROFS      0

In the generic emergency read-only state, which ext4 uses since commit
0f366307f44b ("ext4: use the generic emergency read-only state"),
sync_filesystem() returns 0 instead of calling ->sync_fs().  syncfs() turns
that into EROFS, but only checks the superblock that it was called on.

Fix by making the same check on the upper superblock in ovl_sync_fs(),
which still lets a read-only remount of the overlay succeed.

Fixes: 0f366307f44b ("ext4: use the generic emergency read-only state")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 7268391894c29..1a5efb2d07800 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -286,6 +286,10 @@ static int ovl_sync_fs(struct super_block *sb, int wait)
 	ret = sync_filesystem(upper_sb);
 	up_read(&upper_sb->s_umount);
 
+	/* syncfs(2) only checks the superblock of the overlay for this */
+	if (!ret && sb_emergency_ro(upper_sb))
+		ret = -EROFS;
+
 	return ret;
 }
 

