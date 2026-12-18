Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576224;
	b=bkVEWiLFcqK7ZtXqi76a2gIViNYZ65jRk1ilJGixmZUs4Q113L3/5OtTCydwrCz7uHE3
	 5G2n7yrKs3aBxAjXA7wf+ZetxZ/UaRKLi3YN6CvoZngmjCA84Ozhr1Gf51r+zHlskVg0H
	 dyA+oymcMc7+07xTm9phH+yWo50kjWV4ZIquensRXjrqMYK6cZ1xHlKWZl39pSQO74BY/
	 pbcjjXt1KIgO91nPV2E/N1tQq3lMat56xyCdGdlkBUV43Jw8XDEbIULWD2CZOOV1lvwnh
	 qPdbtb9oKa3FOElYJgu2s+Ir90vaydt1Yah6Re8UFdQHKs9TQcR1TBESzuvltGonLvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
	b=vfARDXwi6j/QZDyI9uIiCjvGcFCi4kqTp/+20pioDmxUhiNq9mafjULwvuqG5yT0iWPi
	 S3K10BHWoiCtFR65u1jy+rBoR+AXqjN1RnyPNq9j1y6lz8GmPEaj9QDVfRw3VBbhemTks
	 +JhG6eT6EFEZNeD6nYZcmLmFy6ma2eaecZpb/hRR47+Dj0cBGG946rDWGimFZWWNEiyp2
	 fXFrJ0nGvI8tE/s8O86RNDyu66qmF6xfuEnpGB6oOfEHVlxSw+mQPD3qhT2x5dpqCQ+Sm
	 bZsxo9/QT6pQpxv4lPZVltXWnsUdV7MEoQYAzCJbdI+CHDuh40RT8dWacv6bCA+eOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BA1606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1754678c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797576222; x=1798181022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=ILJsi4AuZrHLmiwt72LA9DxCu935zoNpqwq+mW+sChhDuU4jm5N+Kx3Ykd9BSKr5XY
         UuqraA9cchHenW88ENpiPgCLlsJlKTgpAauT7qTR+l4bub18F0YTKOaiYWGEVvRud1Jh
         oWSVXgX0fMP8A862JwIIdj6PuVid+HjCENaru3QR9+NkkNGHMOa2q3nHcFaBgkEtcFIV
         IVpowZKPPTfz86WetKvq6H0UwnEmPCXHcZwapvceNUkYnomklgSD9o2NQ95Z3PS5S/G3
         DuFgs/xCwxDzDYERXV6k4MaqQbK1J6pIAOBCiqXYaBp/kEdCSEe/cdAQh5WJfwiVUkOC
         o1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576222; x=1798181022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=FRpz1I9wbbuf7hEmkP1IZC9YdrG5zTiuiV2SiTvOVh/ZAdioLZvlGYf1yJUcb/IYPj
         0hj7/4vU9IK1Km5pYW9gVeGRifzN9YvY+gRszO+P1SiZFkgBErEppssfKnZOPVwrPz9W
         mqU+VVuj+JNC+eo/DQs5An3tn2Mt+zgRCSzwS0RiZAR0/jk6mc8kcogMHCSLW7XdISKu
         MTx8r6H3HcdtzCefl+KFtIJhevGWkGC9jWojGV96rVPEy39qhQyv7CcsuU/SNZMpJPhN
         n0l9xWbNiisI4HyAOPk8KFhsGlbXWwZCVcMuYWjCJzJnWEu/fcqS08KDtLZwF8iNq2tv
         IAxA==
X-Forwarded-Encrypted: i=1; AL+hErF1yn9wKkt43wuJgoOfhNLoXqLmmjR9aNMXpMkdFadkIluWPe7Marfr0wwFeJOo+GcfDH3isM0Rh2vYHps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB32biFM+MCtTQ8mkr/jxZ0Vb+qeqHBT28/V5OvIjnIc6f7SYt
	GLbJhSs+rjrur33itlcKtSKreCVw0MGBlBGamU1ZOQcKCgCi2NfDmUdh7qveL4cTX7bJFCO8kCl
	1hHCvhrYJ
X-Gm-Gg: AZFdTZcVoxnKZs7HL/sr+1qyp1Xxp5IxAHV4O2fIQkZ9oWBf5O6v9tE95znOSDmQlMH
	IP3gHGr/6HdH9yOJH3KvAAbj5sicQMZ9JbehxmP6Da/KlgJ3ZXRGv1NtMQnPIZXHHeiHOl3mj0S
	qcz9AVkLhkUnoh3MwTuF8BL0ZlI3IDEo43xzJw2KSoXClgPEemH1qYseeHw4fYv0rrkJBuLuHGW
	8DbxujptiHummg7Qj7Km3HlOrQypRWWC/+58c6eBlmAB6tojp+V6mzzec5L13IpQ+OaxftNZmNx
	+Bxkbh1iEy3yaW5n3dr7X5jtId2rhFAxYX/gZS/pd20YMZxA9z4JPVpY0CuFxBLhhPXVU+e4wXf
	aLD1+d46rwTfv3Y59apnEU7ZsKZuyPJZcbHu72qGEkH+7XB51pm4HkznzeTAtJG2MbwRVVR5oOL
	4Js5P/0SPtuFN+Jj1n3HGnecJvFDtRDAJ/y3I7SIDp1fkXFQVgh5Ii2HrktD/fBApdJL52rwpxw
	Dj4v24Yq9CKEIWa5mFgze6Q0JoVRYVE62+nY4GgFiFLiJRvCs/4QjS89uPEQx7ciky9BlZBeddu
	WmOPJysGl3iaIGgdAZSRrRYWRnunPtvAQETl2Rjmb6W+YnBMUYOK39rgLiOx+/KEw37bNBFJngz
	9U4h15UQwYkCZpEa3KeCoWbAo9sFZUHRj
X-Received: by 2002:a05:7301:37c4:b0:387:312c:1d5f with SMTP id 5a478bee46e88-38a84dab495mr1417529eec.21.1797576222092;
        Thu, 17 Dec 2026 22:43:42 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm7862022eec.29.2026.12.17.22.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:43:41 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	co+8aaecb7730dc51f3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: openvswitch: use skb_set_transport_header_careful() in check_iphdr()
Date: Thu, 17 Dec 2026 23:43:38 -0700
Message-ID: <20261218064338.469489-1-xmei5@asu.edu>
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

check_iphdr() computes its checks in unsigned int, so it cannot see
skb_set_transport_header() truncate the 16-bit offset.
Commit b9b77e243003 ("net: openvswitch: use
skb_set_transport_header_careful() in parse_ipv6hdr()") converted the IPv6
call site; this is the IPv4 one.

OVS_PACKET_CMD_EXECUTE builds a linear skb big enough to push
skb->data - skb->head past U16_MAX, reached with a chain of
OVS_ACTION_ATTR_POP_NSH plus OVS_ACTION_ATTR_RECIRC. The truncated offset
points back into the skb's own headroom, and ovs_nat_update_key() reads
udp_hdr(skb) there without re-validating, so OVS_KEY_ATTR_UDP returns
uninitialised heap. The ovs genl ops are GENL_UNS_ADMIN_PERM, so an
unprivileged user in its own netns can do this:

    head[08..0f] = 0xffff888016d5bd00
    head[10..17] = 0xffff888016d5bd00
    head[18..1f] = 0xffff888022151b00
    head[20..27] = 0xffff88802219fa00
    head[28..2f] = 0xffff888022d48700

Use skb_set_transport_header_careful() and return -EPROTO, as
parse_ipv6hdr() does. key_extract_l3l4() clears key->ip and key->ipv4
before it inspects the error.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+8aaecb7730dc51f3@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/openvswitch/flow.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dc..46c26a693b95 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -201,7 +201,9 @@ static int check_iphdr(struct sk_buff *skb)
 		     skb->len < nh_ofs + ip_len))
 		return -EINVAL;
 
-	skb_set_transport_header(skb, nh_ofs + ip_len);
+	if (unlikely(!skb_set_transport_header_careful(skb, nh_ofs + ip_len)))
+		return -EPROTO;
+
 	return 0;
 }
 
-- 
2.43.0

