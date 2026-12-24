Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076532;
	b=HJY1j6mZv+EhDB0Jk37bcooM5BrqC8XTcpvdu8nxVNeMZuDbk4BwbY0S+rBJ4Mh2LfGs
	 mb8V062awZX46W7QS1P4eFmZiiGxY8hNBzyOSmcBEKWNdYP7yac0gD/aTpq6k1EqeuEhK
	 C5/l3SfAS4Ougarj3kubqxi0rUWW6tVsfK0UZ9APH3nHzMu76mnDv7BuvBwpnHOMUN/b6
	 ri3FBsxIDMIM4UI64LGK2iGeYo1c8VoliRnAsRXTHd/wFKxJ+OlfztFg4Cc4hKSc+awCD
	 1xI3tMhS5IFt3tSE0ySRl88OTosYKED/hHb/y/kR45XKKin2wJ5o4VI9So7OExUCe8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
	b=pvHd8TGy9niJbL7iyj/FuHCtoEmkkBg1grsTdE+esMyc1ROR3vr7B5h0O30I2Cn2goJb
	 HJ9DyQHinOhca2mHZ7FIFBzNQAelHn3TOw3sZNpHJIqAH2v2IXR/bQID8lrUWhhaly8jX
	 z4yc6dQucw1g3DZnqE/RzIPTyze21oqJsUHWvZqTJw9xQBRcx3hi7mFwGhBx3aI452DId
	 3MfduK3ANq1inzXgnrY5ta89+u1O2NXw64PQw5OGzChMESOYn4YX626W5s4cXV3DgjNKg
	 TEjMMMx6bEq4o4hucFQPSf1EF7WiOCwB1xMltTLigv6nqf9taoBiJWnYYJI4TY5/HeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEXcL31R;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF85606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF85606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEXcL31R
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so2755423c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076531; x=1798681331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=JEXcL31RHXzc7bDLFVKvHWiWE4QgFpb8WDiYj8md+n7p7S8h9y5bB42BJAcho/DryX
         cUTglbli2lKWBPwG79nEQcOlszrJXPQfKtikeq9YHjULH+nCdaOrpoeWc7NDlRC0ovwC
         9w02kSr0j+fzxHLtZAdqmA7KDc+XvDew/I886/CXxk7OZKdW5TwgWSr0Gzx1NnVochVq
         YTlaxHctvWrELhMt7VjPDchwvV3pqUsImKoo3nSvu/gOGLUtRf2bI7sgh4JbHgs0Nl4q
         jqb7OS1TKRSkbYMTEl3z45eM4tAgLBxMqyw8EWLLLiuBgHFEQgo1Fyv8xxGvvXQFUiGT
         eOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076531; x=1798681331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=g/d5N1B+tjFcHYEHrOoXgbPehJU8wAVRESUr6EhMPqQU0vpXPsDtlWZ4eX5Pn29775
         u/czyNllxwqliJRSIN6Pf38/ctIjVTz7uqaNsFaAIBtr3yhs4Oz9LYlWlmUBrH4yiefS
         mnczdWfduwQPThgXasHv4WwrqbG5nGu6noN+kmE0SxJatGj4r8WOyVq485Y/MYYh5X49
         kK6pOdz8HhbeD6+drhGnPBDe1zuHYfBXWsdKnyp8miTwPFpmnqowmo8tejhk+LEX44SN
         jD9q/Htxf+vXnSJXi6IOhun87LvvAdupZ/+/NZLLBTa8DWMycmD7M50i6rt766tzDXpC
         sGkQ==
X-Forwarded-Encrypted: i=1; AL+hErFF1KM0JM8+a/xfpefbSudX/mUGrLSUt9LIyZbjXWO6pot28w2jo11GmfR/ORBTHryE8yyPH8AkRCqsyPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiekwwY7vs33Xe1S/0Af/SQVQegjfvSsyu2r2viIPfwNHyiqlf
	6E1oelbMzWgprELUUJHYNDu4buCb5s7NnfWwpIXEaFtz3mP8lGTQapSG
X-Gm-Gg: AZFdTZc9/e7NJjhNbEmC1Z9kCbCFfz6adN6WE+uo/7/fLhxvx0DoZ5GDm1E7kpJD1VU
	rlrBXMPiAcNFvj7ucq8q7JNdk/kA18MDmmadCgs+1CK4rau6EKSPWpFC9w7acpAcEvQ/lbsR6C6
	kIz25L/o1p2bPUe8L5t/AzS4Vp3meSugDT+9SExpT+R0aq6VLmL7iv32WNACNSZb+5xYdDd8VbB
	BlsVQaKCqp/Cq3LK9RVjRmP2drvydybQMMmjKmZemVcDt9O3nUiZ1Xdf8Ff3pVBeF9P7ZWFatgb
	bCemV/OlYvpn6QOzBAOQi7a+xoBp7g5zQeOwA0b0qBAgGXI/ghVy8Pu7zzUxvV2cW+3JhXHb6ns
	AGWNIsZhaqPsMsJAS7bci6JAQ1EBCcc2Ci7fk4kmpofm0lO3s3xuh+1x8Q0ZY+WMtwpLsFHUBFE
	tRnESvyoDRJP4xn9n1pbMr9zK9c9+RdyrLJJmN8QaD1aQPafyQK69oXgDyGa4Aypqq73/x/aolj
	pgQLFLeLA5ge3iCPxuKcAUEXLG2GUZp2yP3xdiTPY8TYg95nEC05iGtNsMxrY8MvXH27sGHnDn2
	Bjuw5SISBR0QfMtQ8beYoPM8tAS3FRjd450sUt14r65nx+BF2xaknovpF+A10g85dMLv3EjhF0D
	9qAYRgprQNfRtGO6A+vf4/4vHzkQHEXHQvkcfkt9S
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr5990954c88.1.1798076530990;
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm43914338c88.9.2026.12.23.17.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 08:42:00 +0700
Message-Id: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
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

hdr->vq_index of a device-stats reply record is not checked against the
vqs the driver asked statistics for. vq_type() maps every even qid to an
RX queue and every odd qid to a TX queue without any bound by
curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
queue slot in the output buffer:

	offset += num_cq + num_rx * vi->curr_queue_pairs +
		  num_tx * (qid / 2);
	...
	ctx->data[offset + i] = le64_to_cpu(*v);

The output buffer is sized from the requested statistics
(get_sset_count()), so a backend returning a record with a large
vq_index makes the driver write 64-bit values read back from the reply
far past the end of the ethtool stats buffer. With all device stat
classes negotiated and curr_queue_pairs = 2, the first write lands up
to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
to 0xffff) and the value are fully device-controlled. An unprivileged
guest user triggers it with "ethtool -S".

Only accept records for vqs the driver actually requested: 0 ..
2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
when control-queue statistics were requested. Records for anything else
end the parse, the same way a malformed record is handled by the
previous patch.

Cc: stable@vger.kernel.org
Fixes: 941168f8b40e ("virtio_net: support device stats")
Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index b2bf34a..9692950 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 			break;
 
 		qid = le16_to_cpu(hdr->vq_index);
+
+		/* Ignore records for vqs we did not ask statistics for.
+		 * vq_type() maps every even qid to an RX queue and every odd
+		 * qid to a TX queue without any bound by curr_queue_pairs,
+		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
+		 * an unvalidated vq_index writes device-controlled values past
+		 * the end of the output buffer, which is sized from the
+		 * requested statistics.
+		 */
+		if (qid >= vi->curr_queue_pairs * 2 &&
+		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
+		      qid == vi->max_queue_pairs * 2))
+			break;
+
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
 
-- 
2.47.3

