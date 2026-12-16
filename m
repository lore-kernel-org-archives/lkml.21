Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433146;
	b=nwzUPBhprRv9O+dpdFYvzX5a7t/ysuTJH5PGvhqF10yFv7LNQqrzZJ/qAOOtC6+e+jMB
	 X/blTTqoUlhHnGoUJ8dDfR3cbc6wTAmBAHapiP8FuOyVI6TuBoa3m8gxc2/ZEr3UuNRyd
	 ufo70+uN+HVHJvcyATiNGNqpiaegdxXiYc4hcFwo9TuTKJg9gkWiz9P4RKx9QX8JWFFrx
	 37K0V7U+1PI9b1bK+qHpOfLXt7Zd0JdiJKQ8jUl9K9c5bRu6C3ukwf7oY3YA1MrwEc5Es
	 6K6E4imijw794iDShrEWNRpZQZkwLfeHYJJs0Ht9Dr6VVxcz3JX46FDwec3yUh2saJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433146;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JO75g0XkydvwjRslCGWPdQHjSAUCAGWTpKPB/W+UF0w=;
	b=x8gt/qEdOt50xKXUp1UsfbYu7MpbpjiK9lZtI+N/iodwit3GcfB3XGs4m8eWYcuLJeeL
	 YtiP8Fwi6nDoU0jICsw5w2kfx55dZ2ai5Qp2R1v4Fn3zycMyTyO0w+s7XftdOt7SWHH+b
	 ec+4S48XYcc6u/8pZziK22vl/4GU1XQvYDRTTMJgOuXed/fgzHowD01SBTL5NG0U3ZGqP
	 AgicfinfmNMuIrhNoUadV4lszVXlYmKnBlT8Hzdr8MSdocJd67HaCqibY8D/jZdkIgFIs
	 GAibnyxzHL9DMIzGNNkkzliFhRG/OLUUEW77FBffCK9QCxTUefM+CrR7oGGX+NGaNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JGNR0kM8;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03A8E606A321;
	Wed, 16 Dec 2026 14:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A8E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JGNR0kM8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=JGNR0kM8/tbri8tN84ErZXFdt1crdNhw3Wiw3xDJyIxyo3ylLpuKmwQ1OthymNLEVA4oZ3OMu4wzO
	 og66DVXWGzFeRsGKLvviV5KqjeDHkK5LD0pw9Jks/Lf+1VStrsUCZ5pliVL3oVwe+CnUMkIUCxkHqQ
	 UWnChIlLQ6ZPKXog=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b22a72e989-dedbe;
	Wed, 16 Dec 2026 22:58:54 +0800 (CST)
X-RM-TRANSID:2ee66b22a72e989-dedbe
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b22a7272c1-8ec3a;
	Wed, 16 Dec 2026 22:58:54 +0800 (CST)
X-RM-TRANSID:2ee56b22a7272c1-8ec3a
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] tun: drop packets when vnet header is too small for tunnel offload
Date: Wed, 16 Dec 2026 06:58:47 -0800
Message-ID: <20261216145847.10537-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

After TUNSETOFFLOAD enables UDP tunnel GSO, tun_put_user() expects a
24-byte header, but vnet_hdr_sz can still be 10. __tun_vnet_hdr_put()
then writes 24 bytes and computes sz - parsed_size, which underflows,
so iov_iter_zero() clears the rest of the reader's buffer before
read() fails with -EFAULT.

Return -EINVAL when the header is too small, as the comment in
tun_put_user() intends.

Found by code inspection. Verified in a QEMU VM: read() on a tap device
with vnet_hdr_sz=10 and TUN_F_UDP_TUNNEL_GSO zeroed all 4096 bytes and
returned -EFAULT before the fix, and returns -EINVAL with 0 bytes
modified after.

Fixes: 288f30435132 ("tun: enable gso over UDP tunnel support.")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/tun_vnet.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/tun_vnet.h b/drivers/net/tun_vnet.h
index 3364e08dd6e0..c1b5ae40c31f 100644
--- a/drivers/net/tun_vnet.h
+++ b/drivers/net/tun_vnet.h
@@ -159,7 +159,7 @@ static inline int __tun_vnet_hdr_put(int sz, netdev_features_t features,
 {
 	unsigned int parsed_size = tun_vnet_parse_size(features);
 
-	if (unlikely(iov_iter_count(iter) < sz))
+	if (unlikely(sz < parsed_size || iov_iter_count(iter) < sz))
 		return -EINVAL;
 
 	if (unlikely(copy_to_iter(hdr, parsed_size, iter) != parsed_size))
-- 
2.43.0


