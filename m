Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839550;
	b=ZZKGD3OD0QbaYgXK7DOg0vcctCEP1tNgop7ab8FlTf+U1dyGOc0btS275PJxEhXw/gok
	 UdG28j8qT1xRBU+VhUK+9Yn4pzTYesyb/XYKERPzGm2TIAQ2Z+MGr68XyZo4LMmy0MhbM
	 X2vjGYfTVu7Lc80KRv6fvCZwvHhYJ4MQvP2ohaU2nMzuSJH8LcE1gnLfV9wD/P67S3Lt9
	 DCgBVOCRGYczMhULJTaN+564mSLWtGWRwCDJGKkqwofvwd+FtUi5RWBZ9IrXxCAmKdkuI
	 pV4q0lJFrd0OaQMh3wc72C33Iz1+VcTZ/HuQ50jD74yaqAa9/RhHM6m70bckM1xVaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
	b=rH3HtkJEu9+q5uYErFolYmLFSVxiWUjghiL38/a1ICZg95Z7L7OPnD95yFUmCab5BK5J
	 8tENEZLhQV4ygXNwIJDT+oslpjFp31a096Z9yWU4hT+HaqMMNulorjy1JdC8D3/FAN34r
	 xQjnxyftks/QQYj/DpzAPjP5l6ct2Arz+tj5AR2BdZRtM8FEuxtRsrXrlFnHbSZfVvagI
	 gzwJp/xftekgtx2peLVQCrRYWiROi4snk5GH8EIeSkY0Ot7eWnf7vCVxIxtUXtEjttTCD
	 e6jeBoQ/Y40qcHl4YT+ilXU5z80trXybVDLaFu5O/zWPiOU6IR+aQ22pJoQUg+jNwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Lvucp3hv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2A0606A696
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2A0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Lvucp3hv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706571f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839548; x=1798444348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
        b=Lvucp3hvC1G0KIaSrFUPrzw+RA6l0lrahXRxWsuyNNBtHV7TkNuns/fGYb3aU4gdos
         FNESj3FTbj+uMItcDcl3jjnhUPpN1mL0TSnJ4bEkHKuE4zUm5TAJGSXR1I/ksLi1zE1r
         fn0X66BQb1KXWL+DJ9bHRvpwIENQsew4ner+hmlhaoU+5a7i42rfByVofprvXpMkD01q
         CtpYt1U/LjrIvAABOSnLcyrcv5D4Gz0tIhMgXYSy5hvVVq7nfotvCGCyxvMx7w4Q1C+9
         sqoutosgr64/FKpXZgGS5Lq01tEMXBSiEraQzo65E+KDDQO13QjlkWYu7lLhm+5u8mJb
         eFIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839548; x=1798444348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
        b=OK3Sa7r53qxEHymbN3TktOXX11X+HvkND0okEK81UtByvzkgnBN9OF2F5gTgUzxz85
         BbeRgVLX/pZAkyCfGRKyJhkf/KmYlkP4UFDA8vYzHk74jk5oCmzBzbgsCOW4aUJ6uiIE
         41/Z9/dk/QgwYVC8RINM0iyAUvdlbC5crY2CQ/Bg9hmRGIl/NFFPpJtCzOyEiTxOFHb9
         4kEOzPL04vpc4XP+ckt2z+kvTUZnFSdiFqO+I/QQhNcf1FDg1rhXlACbhxalwcU3Wix5
         5YojRkYlkJL6nn9DZQLRAoMqskQBTJSG5mUhIW0u3gfqT3B9H8Fxvj14r/Ee08wCYrZO
         LDXg==
X-Forwarded-Encrypted: i=1; AL+hErEKjDGVLxktjHiB4HixHJfTbTOTnOzLkjSrx//a7EbrqOYQTm5Xflo4xQ04WerhJBx5MP2sVIMT+J5oeBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1o+D52KtHJTJ0A1H4N4bppMis4n1ty3zXJsUm5tLCYRHtrO0W
	mZs4ZdI2UswLhA4hhr9G0f4uWQE8DPHUHwiUdsV02Y9iMlAD2O5Ps/PVQRNAhirNkfztDuoyWnK
	h5kr1UCo=
X-Gm-Gg: AZFdTZft13+PWTfkQjjw9U9FC5mEqLhpvGzRjKMYNt0eX5xxlp0M9C2OpU6onNH/0zY
	WzeVn6YN5xsxBkKoJc3K90VGYw/zxgl/X0NfSjGv92UyIU32KQ09TA/YtqhWSmQEX2hIp2WTm87
	plmGUQP/7azDOvL9BCCx7nXQF2Vj0nVYhVFqGb+WksEg3f1quiyViRSzCl6nMnyMKd0iUSncBLf
	S+E60roMpU0Kdh5KKJ/E/GLttWazzsLV7Opkwkq+Hj3tQ1n6ecGYqM8ikmIJ6SbD0wxqzeCnaA/
	o1kDQbLn/h1NIF5Z1mI8MmfJbJfFt7oSIzPvL7Srl02Co/LLEBak5p7Carm3DLQkmpKdADktFpe
	Bip2gS/v5LO/SpTMubupR9ePdxkHwYgdxhqTOo8l0N5w7satnaz7/+GZtCPi2L8uQG48R1DcG74
	z7A4rwW5sTA5BAaOLesiJqllDR+AyiAOp3Xsn++P+DxWhFQPuoRP7j73/1RBANynvZ92Y24xJcP
	nCU8gkBtCThW3zDA5zeL1GjKkjM83f/OSFfAzj2hBSQfl9jSvlQRVUDgUlMtHFKWy1m/OG2lt7z
	GKEWAoeGfrSvxuZkVHkDz/XPcJfwZpDpMCfP5P3u3Zj2F9XrzlHo2p86vj4uBMkz8trwg6EE//e
	xEIv1kDLsh2E0Jf8Z/cbUNIi6/3ST1HFDBj5TQOGU6oZyi/zAQg==
X-Received: by 2002:a05:6000:2507:b0:4ee:88d2:a575 with SMTP id ffacd0b85a97d-4eee3f6f175mr9889347f8f.56.1797839547952;
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 03/64] ceph: don't take the root inode away from the mount request
Date: Mon, 21 Dec 2026 08:51:08 +0100
Message-ID: <20261221075220.308494-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop Cc: stable: it needs an MDS that sends an unsafe reply to
  GETATTR
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

