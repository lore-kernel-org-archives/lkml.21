Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596761;
	b=dq8yLa38yQLH4Liqvd7drtS7B+C8OqzGV0Nhwu+nUeCjE4U9ZrTwgyeDbsIDmHtj0oCd
	 vnQsUKIdnRk+dMZv/L23qdiSIcVQK4/wlQxAneICUl/fuDBzwTinQzPvA380thkOnILlH
	 X4Yf+kDwhUVuYWaP20g+ecWT1sWExDV4+Rpkf+eMktskimWGuG1ehnLf/MXO6+5sJs/9A
	 MacsenKEHW+wVy9P0BGv9vH1plJ/YSQUOPyGOgEHuwbRHNruRNAENSg+Yz3CZrgz9mU0R
	 rKp16/8bqCc5EFaWUWg1INZ5hOSzGEQwG/O+RU1rPrG4XlEnsr3kRmpLdZal7HYWFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
	b=g+AuJzg/UJDr1/9guCaKExoWYphU+wW5PIepnJqH+klzXQ3+50z4BFHqNg/YBXfu9m5W
	 hbS3DCTGXSCfQsoCZO2QkWAl63m8+GdhCn8AbYn+bIhMjo/ccw8m64jCVaeudFznGNZOq
	 99uXNgF2qaQ7mbxX0T15fbQmN1ZGGkJc0GxDodICWNu2zc61QyBy03ecsHqDoTvy0ClfG
	 rn9bAAnVvHqkLXwtd5CDLozN8RhlFTrdPZ+inkrlMeTVxK7ZGbZF0B8QskGkHMjl+Nly2
	 i8b2GaLQVCaBBxH1eDY+IcHQlkFtd1ARYcqgEUWkOufaTyaq/yWxixoxR1Nv3I5h2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA1360705E6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA1360705E6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12402105e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=g1d2i4iHOuxHHYMC50q7OLMHnS8npzdn6xW++TaSklq78CP6Qv0GejYdTKEZuOwWbh
         /Vb5B386LVr5ZAbDiyQkLaRKL9ODpldSvNdJzlVeZQwS3j4IUuEHFPipsjvKriFA+7AS
         AUMmDluCrfGjLzPjGlLUfJ97V8bxV3UCCmZ5Un0vAeIZmJ6JQo36NUHwTUqs8J3qnfT5
         aGpGgGzkxbpCkXyk/INfKctkkQ7/wS1HIYPpY/h37IFZFW8WulWrIvtpeU3UGOthEFzZ
         28MiqXvhXif6nKez/p6ftAPIag0YJVGpPDG+7l7WYpytaLGj941X+8hSJAjqE7PPmqVO
         hqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=ipFguzSiEUQsC9j7wywK9tIyBtid/ldBfT0xMtcxvv8ZIoBo+CDa1HRRwQjrcJU0x2
         N6Nx71kzDnQTERisfc7jEGL4zVRNJKOLHpuLwreIK8AmKMyDSEIEinXMIbk0QtLRCESv
         EarG1mdbNoOhqga7vCw45BpaUZoMnOaK8dNNE3rwcPTlpWU+VYnlXoDOYHqRj1P9PiYA
         F6ciKkJsZMyuE4OwTv58vyfBJGsaAFeoiUtmU54XC61+mvC1srsnW3yqquPvFd0r0NeE
         CQclMOTjw8WxCmPs+nSs1GXvkUQ/jl+TxrEkEXP8BECUw0vQ+iALvxGOy7qpvlSA5ssJ
         553g==
X-Forwarded-Encrypted: i=1; AL+hErFp/2dJKZpfIda+FNhs3yPjAhwkSxcc/7cRief/ESGnfxPox7LcAkTDDGcdfBKhlQRY05IDvcj1c0+E1HM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ4luq/K915fQ6kIquKBnAWn47scrags0VrqI4vo1jQ2+OmRBd
	1P9h0xZ5xITeby92KmurEH58qr/xzMFlyW+hNldy5ajBvfb0WHqfjEyi+C8Up1Jm57Q=
X-Gm-Gg: AZFdTZdiUxLkO3i5mjYuwvNo8auLxGdce8Cf1L7+KJAwf3NioUj99k2cSNE0hPkDnK+
	dLUZff/G6eCDOmCkIsl+HTkw8r3GY/ZcCbGjSFsUcD/iWGReW6lU20AVd4OIvCQDDWCodX6UpIX
	RBctIwT3rebIgsBc6jM2TzMAMzaofVK9WtyFgTPesSmN7iXSVeXWnKFOt79QTzwNVaU/oxXAh4F
	fmVUAcRwzH3Y8ajtClV/iBBLOxNqAkK6r1DQaPAewsT7LhqX/rvGzeACJinWkMzmw/9qf8IiUrH
	MipOM1j6xOf3p0Y4HChe4yOWpwBNBSrjPGkrIQWwy+1WBwlKWT5GorCSxRQPUrBXfXosUBeeb1M
	6CbdDHPTRXyiWMmOg+FY938HwDVfPelZIIG0p8nu+QfsMoIFMppfyjzEgK2kM6dxMQLz/l6xcP7
	jL2pQP74qx8F3OTnU/jH/Y22tbjgIK3Xku9y6ZvNNDw8GdbDvdGFF2pMzKxDUyfVpK08im0+VyU
	BbF8KsbDfU9SbdiJNPoZqp48A2mv7DV3Wovv0Z67yU2EZaI+WVqp5ZUF3wTx3P+mf5itPnqyvDi
	sW5Hg7hPGn+c+L1Ailbc7QY0qKuHNbX40lF805OssTAGr5MNvvZ0UBKCdvBD8s1Sw3dSqHrMnND
	GYnrq9zGkW9FrFXdfaJ6xsmG9Tu5JqiLt7tITCtkOwyUXKRvdxuc=
X-Received: by 2002:a05:600c:4f48:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bd9dee925dmr87465545e9.0.1797596759624;
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 37/51] ceph: reject delegated inode ranges that wrap around
Date: Fri, 18 Dec 2026 13:25:11 +0100
Message-ID: <20261218122526.3429257-38-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ecae526ce541..10088bfe64da 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -695,7 +695,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

