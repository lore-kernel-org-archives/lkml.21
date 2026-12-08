Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753941;
	b=1ZQdKuSJnDUgeN4Q0jCZAAQU0ue8uH17r8KrI1y4GKURA1JjFMqxKG7V9EehrIl9XHh6
	 r6CM4XOp9eH1Iw5aOBp+zte+lRaj6y9XNz5gCN378MxFs59RAfBZ7EVkMawGJXhVrWIqF
	 AFSH6g+V4WtltyTcG5ZxgflmXKwiUuNKyoxeTQf2SdFyY+HWUxP+rcnKsFDH39UyeHAhf
	 IFwm9Q+EaqQJTgsZbu5bNZUqGi5XO3SmMhnLXm9KFTROyEE3nK6xutmupm8t0IbKLqDvr
	 gmVGJAnHiWAiTjNiXf+E5yVT0vv5Mw3TYF0nEXsBnFga/05sbUzIGzg5gmszqB+7uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U1rLAfPrrFoEPabL5I73RzZ4Lu5BYJRqs/WMO884U9M=;
	b=Kgxz0s4LK7HpHJjygxTdaavSZCE7y1jJlvQnmNgilXKNV5BO5QARydZouhk/pCSvV1zs
	 /o+FPouq7mfdqrnWKTI5m8yP8ZeQCXJljRTshWJM737uirNS9iPr7Lnw3UGXcpELraQhz
	 4Ns5P1ODk0qmS3up1G1bgslhkTKL027Ek9m2W2DmrlENSNfc1sVo2zye200C5leXuLS8o
	 rRpknp0oIIqKXNm4yLI8xf+VT9zptQ8wHqjf50VcVJ+SB5C+DKPr5y4U1RUiLZkZAApMI
	 K8XrxqylJxrMQfqSL/d6kcXLwln6kW1yPqJEhKSLcbtBzIZD1MVmAJqshUHDS+dVeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWY3SZ3A;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CD5606A698
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CD5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWY3SZ3A
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-170135e43c7so173406c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753940; x=1797358740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1rLAfPrrFoEPabL5I73RzZ4Lu5BYJRqs/WMO884U9M=;
        b=OWY3SZ3A7cl9mXsQxfeAuQvRmneS/TrAluw3v+krkyLq+hFg9WSJPlHxDTCFIG7AhW
         dbHs1DtJzogPXEKvALtqkXfwBZuNKI7nJIIeUMBja2QamCK8F8/B6qiXErodhOzpm0Wu
         9iXw21yZ6qHaLM6SkLE+zSjox6QSXXnfjvB/uMCWPOIzzXSHihKu6vAvwXyQkrL2EF1W
         gxwQOcf6ZYp3ZgJtc+Eg6jGyHeqF7/UwVclUzvTdqCNNAkxR+Wu7faOwTSLXKNr6eu0S
         wpKZWhNa/pEZjC+3Tl6BAfYwbPXmLwDpjS6LyLbULbuda07bZJw1O4x4IK1p0YW8Dsus
         jlYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753940; x=1797358740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1rLAfPrrFoEPabL5I73RzZ4Lu5BYJRqs/WMO884U9M=;
        b=OIEhPWaZGRQ4UgOUvBsWoKpbHoBGESwIFR8x3j4gP5kanw9N3QwfRdRnmErhiYTbUg
         k2KeqxfeSrLW3XlKKmpS/g3iQmPW1f6B6FJ5iO9WlMILhTG5bCI30NOh+izUEiaJeMGJ
         5wCsVQqkyxV7YOj3Z148GWCt+WatGs/gtsioVx9jjEzIjZWg6rG4O9PfKktem54BwkL6
         bTRDpLqCCGXaIpyfP+xKNKTNJleYGhszpYcioHtZu5fL1X15WXQu1BMbcalu8DABQQ/u
         +lqFPjZiTLPHUZ1yM2EzsS4PjsiIW9N0CisTC+zGibTrWomuGB1pyLfAnb0mbrS37Iml
         nq8A==
X-Forwarded-Encrypted: i=1; AL+hErH26t4iILZPl0XnniS5PTfEYXZLRANNPlOAoNFQYD+0aUGrtqvRwBoAeusdbYkwZjkmt74tXxSdQhkpjqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8b/TifVpVqaL/jbkkTNIaCyFn2Rx3q/4VRtxkdW9Nvc4OBUHN
	pcDToIa0OiFPjMvihvZargtWCzCitdQGFCBKSJh/P2wduFKCE7+O0vCr
X-Gm-Gg: AZFdTZfBWCF4Y0OYLmRROL6rtUeZVUHa19bXTSvVbzlB7A6tOy+VW/jQ1870EK0J4i4
	a7LT8jQedcTbx3zNE5ZLoTqEympa5jfM9TSJfqysclfrDu6DkLi5WQm4XL+5wtv5r3rBkf1UDd1
	qG9YjSSketqdDG1hydUA777gk7ZKazzHnrPFhYXqAMH9ffahrspqohlE3O6JVLf9xMbUIWoBHI4
	e7tvjzP+4Kq3bOeFDWV/MHl9ID3kEW/5tG4zuzXK9TyQ0boVSgPOgZQMSubsfupOsoJxSM1jINz
	FggZAJv/nLAvHMWo6zNM9u/u6dEnQRBISxm+IULxUHHlUp8Z/FVpL+6ciCLofQH9GZvSD/NgaKx
	vsJMCFVWNlDdu/ujzV5jHTjttbzZgxNCaFAleGbQPz6E5RnI3iZLosWQWG5mWQSvI13C2Yf+MQo
	EgVCT7Ar2U5N/VZrSivyWPgl+1mJm/G9WTPv7D+EKqn6BzRhnOYt6FesWSq+By8/Rshjy+nyqSh
	/iQKU6Qrz+aQZ9dauIAh9wiGFLIT0nazmUZEGobOAkjdpiGOLOAxHl2/GscfI1/v/2/+ESWpAu1
	B+Iq8flrk9ChSB7MD81JBHsEmL8UTyRx8HNFxr4DB9jZOcq0mSmdTwRxFXkgmnD2fS8=
X-Received: by 2002:a05:7022:3f07:b0:19b:39f4:88c9 with SMTP id a92af1059eb24-1b5fe8209a5mr4344c88.10.1796753939542;
        Tue, 08 Dec 2026 10:18:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm171853c88.1.2026.12.08.10.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:58 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 2/2] ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Tue,  8 Dec 2026 10:18:49 -0800
Message-Id: <20261208181849.4155628-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208181849.4155628-1-praneethb2002@gmail.com>
References: <20261208181849.4155628-1-praneethb2002@gmail.com>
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

ip6mr_update_thresholds() reads mrt->maxvif and mrt->vif_table[] to
fill the output interface list of an MFC entry. Its comment says that it
is called under mrt_lock, which mif6_add() and mif6_delete() hold while
they change these fields. ip6mr_mfc_add() takes mrt_lock when it updates
an existing entry, but not when it fills a new one.

Since commit a4c98421720a ("ip6mr: Replace RTNL with a dedicated mutex
for MFC."), MRT6_ADD_MFC holds only net->ipv6.mfc_mutex, so the MIF
table can change while a new entry is filled. No harm is known to
follow: an MFC entry can point to a deleted or reused MIF index even
with the lock held, because mif6_delete() does not update existing
entries.

Take mrt_lock for a new entry too, as the previous patch does for IPv4.
The existing-entry path already takes it in the same context.

This was found by code inspection after a static analysis tool flagged
the IPv4 twin (Clang context analysis checking the locking rule in the
comment of ipmr_update_thresholds(); an LLM was used to turn the comment
into a rule).

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - Retargeted to net-next, as Ido Schimmel suggested: this is not a fix.
      No Fixes tag or Cc: stable, and the changelog no longer claims a bug.
    - Added Ido's Reviewed-by.
    
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23) on
    next-20261204, and applies to net-next. Not runtime-tested.

 net/ipv6/ip6mr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index bf478ad071b1..e435838ea2e6 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1524,7 +1524,9 @@ static int ip6mr_mfc_add(struct net *net, struct mr_table *mrt,
 	c->mf6c_origin = mfc->mf6cc_origin.sin6_addr;
 	c->mf6c_mcastgrp = mfc->mf6cc_mcastgrp.sin6_addr;
 	c->_c.mfc_parent = mfc->mf6cc_parent;
+	spin_lock(&mrt_lock);
 	ip6mr_update_thresholds(mrt, &c->_c, ttls);
+	spin_unlock(&mrt_lock);
 	if (!mrtsock)
 		c->_c.mfc_flags |= MFC_STATIC;
 
-- 
2.25.1

