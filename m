Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813118;
	b=PQThu/yk1NdWWs2lhmXybEECy3WRYhV/0vRwuFRRaCMK3YG7PLOA9o6/lcEgQanND2qS
	 +B5Enxlva8LGJV3uViRHhV0IKdynal8RJ6UyFwYMKOlaFgH0LbbuWX1/VnYCC15eE/fkV
	 j3wA8v8QA0uAZX+7aJXJFNrzvI3CNZskX4dczul2TyihPHS67K4X0u3o6DSg5d8Dy+IFT
	 Td+lgTKRcUgGMfRfHSAqQzLoGxer/I50NBsvaXxMgG05WlaJmwm9KuQhINpnLFMpE60ox
	 6o9CSC/bDmUVU6l7C+kPsG/63H/ZTvmEvQnPH97Rcgg8cgj81gBkZ+/XRr/4fFwDgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
	b=GAgIllV+Zq6J2WXCJ0P/yxsH1h+pSKZ7+S6ltyH+HWCo8fZ3NEitbSlDvBJYandapg8u
	 2odt4sz+uK6n4FHzb0C2ZcG0Xxk9/LTaXNlIRTxxOleNnwsiJhXH90Y2A/7RJZ8KhNwID
	 oTNHTs/z0Gp/Hw/AftVkyqCCljhjhcBMzOZk7hhgE5MYNPCRXNqRw4FS0Lj5YA5/PoOwr
	 R5BKSQ4FCNNKJpuKBob1flMXS0IbRu0S7urnERdHwzHlTfZ2NFl6UXxa//P3VGdId4vhA
	 lLiBw4JCU7xHYO0lZdygM+lVP09HNvFkgQTS/cThMyv7Bsv+yz5z2jsZGQ2Nlt4G9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlpeX88G;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4DB606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4DB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlpeX88G
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f743644693so49260635ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813117; x=1799417917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=vlpeX88GYEoPitW7tF+mMmlEz/qGZ///SJArcKEWvLHojY1/vyT4zkbqov5yAsTiGt
         taFpcGzbF6O4B+aXWGkXP9XrMxsVwYzSoRsvv8C9HjNsl2H2AQugYn/+2ufC1mI153BR
         3hGcbYMfRHbraaETWIhcEDf4UseuXI7Khp+EKFm5bWXoDwOCVjHDztv34UR+LEKv7AD4
         B9RpT+hJVcD4UI6Raf9+DuLAcGeWcG9gDXdxCbW4rzLQi2pLr0V0rSDUqooi1LZv1o3S
         VcILARGaNW4OAiQRMjmkhqaNORhDQOry0SVVoyidbrSjaerRz0HUGrJLFyRcuQvfPFrl
         oJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813117; x=1799417917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=Z3d/6z/5hqRDFPloHpzBK1ZRICmJs6kxDERpXURE4Ewn15fwMzVRcmm4DHdq/7L1ph
         +Qjvxd5XYwRPubCalzzdWP8k3VxaHyY2E9Npc6alniKjWyCWZ5dm9sxwidy85k0F/2Ox
         /UVNJd7HTN2iy9teaEqlzWVZ3TQpUwzAVD0fdUXoAM+2kw4oSjhard0kxr4vp47luteQ
         6sUatXk0YhqjC2J3XJYQ6h7xVU5nWoxq7O1yea6h+KCTu0zZMZ/Rk6puweQYqjHix4k9
         hoGxpNO6ckoh18vzE6rXnwVvsO7J4PMa7CDVzqzmVZvViVRjmqYILthUNtAMJ/biDVe8
         W5XA==
X-Forwarded-Encrypted: i=1; AL+hErGvpD1dwzYsrqzPJ8BZpV1qmriix3L2KJdEt1oEYDij3nSk6XPOK/5A6qfu5bvWkA8ze82vx2ewLwQVpdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1UfdqeFDR3CCNvFxIFBHgHV5U2VANuu9Mgh2G1PG/TY/5Bp8u
	ljD3aY9f5J5qyzh6hRvBwqHfuBTuHNXS8VzyMX+czYvr1Ndsr5WkexiqlnD/Ig==
X-Gm-Gg: AZFdTZdI49AQidZKBhpvEgUNE9QhwBrTH12YTNjdH03suMBu5Y8sC79RdQ75w/U1JRo
	SnGKGHRQMfrfb6eXqYUWl1GwEKc5Zl1SPVr2EQp22KqH9/ClFHU/f5g+yizZ/L/K/u19+MiKqW8
	qEtDEcQ1lA8hFX/34ebiRcdfnmXBsMtLOjs3QmCWKdELj6QMz57LPi1mhb6xYsue+W5/8ImGR3X
	FfP34wjqzDhJSQQtXzqpkzHGAxrZI8HsHHZ6arIqevm7WI5atzePFNxlUJYpnAR+oiNtKGZREKF
	1lhHJ5ITLQeZrx+BPKKI7mrXKw7Pi3lD/VMH9plgVnblyME1Gd8SHpsEzJaBLHf5g5Ppl31JVFd
	6lG6ZWlY2YS7NYBskBjlBqHa8mM+hOGFIhSaQExRAQRBKmPoC6PUSiwXCb3ozSCXBVEdk9Vl8e4
	/gl479pv2Z3ZRNh3rPgCdLWl1VIzYbqQDz1qRGwmiv2wjly/1aaMuhyD/mjgkzjJLR+j3d3re9B
	76JHv4YK1EkoDx+I4edtaQr2XstE+787LQqZRwyTYRGzxiGGGVUWOgjLDPhCFoX55qD4R16ZL3o
	69f2MdPMsYihGRu5EcgfBSTReR8Xc20L0aDUJg8x7NJ6kw==
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr271183015ad.42.1798813117481;
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Fri,  1 Jan 2027 21:18:25 +0700
Message-Id: <20270101141826.1960754-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101141826.1960754-1-congnt264@gmail.com>
References: <20270101141826.1960754-1-congnt264@gmail.com>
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Set rc = -ENOMEM and jump to the shared error exit to free the list on
that path as well, like the other error exits of the function. Found by
code inspection and compile-tested.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - Set rc = -ENOMEM and jump to a free_list label at the shared error
    exit instead of returning directly (David Heidelberg).

 net/nfc/netlink.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..900efd0f0ad5 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
-		return -ENOMEM;
+	if (!msg) {
+		rc = -ENOMEM;
+		goto free_list;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
@@ -420,7 +422,7 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 nla_put_failure:
 free_msg:
 	nlmsg_free(msg);
-
+free_list:
 	nfc_llcp_free_sdp_tlv_list(sdres_list);
 
 	return rc;
-- 
2.25.1

