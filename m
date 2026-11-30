Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057701;
	b=vFc+4sYQ7tVPNqKdm3PDf+0L22lwc15f53AAkiOR+pl/QniBJmxuJZ5KLQ/1awQeggw8
	 +r5FFsGRv7Yxy7uG4gXBCVHSxGq2bA4f92Bgcu5/jEEYRovuJuadstyx3q1Aojp+OcG4u
	 LNBlFyKI0cqnBy/RdekSrVwOzE/31/If8tPLqNrU0WmyvfdRtLvJgM4XS7rpdGpqWQ/zd
	 o/g1Cki3p9XAQCywWaP2d4/23CxpSZA1JBq4j/MRJrP+UI2o6OeG0dy5eqRigRL+usH9d
	 sR1XGN9Mg4aEpSi++Dy8ReFMi5jxwF7QHwGoeO4J3UHiIsT5TYxbWB6fUOanuupnruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
	b=VmA/K9t43JUshM997cv87beaq4Qs7TSeNHSjEgVH/lAffJNC0rmyTS6QeGtIQ3vEGeXE
	 jVZs+JeiOD8P54HP8+RLUlgLE4/eekU/IENyIHH0pp7bgSW/8j9Zr4CG5q//8wLBovzl9
	 ieG1Ot3DRi+1U/opzgEJnSAGcPZqZAvmRhoatCPB2Vi7H/IHwtpTsVCblSlDmIMXUc+ku
	 ZjYGCsXx4KSZ2j6bkkHUTm/QY+lDl2cx0qk8J7wgJpYAaj6e91y+LFRUFNdvyWIT3AzEa
	 /ikjTUrn0yw/Ik5fSJvwXnYebQMN9dsmkjbseNGNKIdx51AfkcIEYI1W/IIAh/Rgaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C46606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8342753f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057699; x=1796662499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=r3PYRzqS2MsX3e6Q4vm/qX3qeRmVKg1e4MP1QjhJE05MHIZ3ZE+MKW6CZ0I2rY2vHi
         sSgpdyiShbOIP1gKctLFaKMdpBKdcuNTLXM2sdj5x1mTpEqLOgdmW57tEoBNR7aLTvII
         KiWobS59tEohPi0tG0QzN6p24cRTioyUYYcCytn2RrhR7KFPbryNuBmhsh+2kmrokZCQ
         mH1Qnjeyl4FfPbfizjaT2JyfkA5jrISiEuLPLqQCSjmYluGhLUZj7OrbiL/oYromtezL
         5D7qNfCr5pGYkMOT6wVSGF8Re/MqpIRupvJdX18M0b+R3C2FIxMXrboAFc0NZwvDIuOQ
         5bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057699; x=1796662499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=b/TMhJNanII3G0af1o/8kN86rMQF7ocNnl8t2g+6DJte16WErOVRdxhJ36lZMgZyJJ
         R/r8L3FOCBFHmxWlrRwHULSm1FCjGwpb3pZj+jEoMmOY/9+O/uqM8o/jN0as+GboJT4i
         Nfk9O+zvmzVxdj7puZzKEGowuvfDh4lufHUyRYy2lH91F1loRVS9WgnnKbGFBfo5Hf0j
         4oJPyJfuJVKSdMQM/08F8d+hO0mazumKNDfDtdDoRCO13qtVKMkglj5JV5JaQlQQv/Ee
         /Bc5s+CPudToh119hZ427w6PRqAtMyo+JaiEVKqps11bw0qpA+Wq2kcJKng/bXAydmiR
         eI4A==
X-Forwarded-Encrypted: i=1; AL+hErHejZjbzYTclS4IKqAzkZKGbxGXgB/Hwv8vEUT/uK8lBwhH5HnyTnwv5QYRfWFmUTMd/WKsNFT0wulNgdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VFxWFW2yiZls0JF7FKbUpvnAMhGoP6aW8XJ7BkbjnCe9yK4aR
	Ytt8/hqNWrMVxx63iWyNOVDV7ep7a4H2IpP3/+xTkEv3yKEKllvP+1Sy
X-Gm-Gg: AZFdTZdLq9/0bwx4iiQDxZXUFatAgv1INnBEmjDGDpWmWsObk5v4x5Lg9+wRFY2Hn3G
	BWi/UIk6GsWDCHYbDok5yRtjaTWNCeIIXUkdDD+jCLwY/YdMeY77arcxT33N+sqj7shXBMUAuha
	jsQr/k24wUfvTsHPkm5WW7nwim5I9H8RZ6GaftvTta09N9UOJJ0zmQwJEdpax6cbrOTHddjwJEh
	r5Uhh+AypvMI7rdozk6mm1AED+hR9qUN2MbzT8muHVmBGvKFAw53nUCI1qhsQRY/L+k2XchJOMv
	zM8h6aWAF1WFky+t0SiMYRyxuU8KJg1DV7eNTmoKH5dE+vYymeYBKHAoJYBa4PNBRWvnN+lI0Xc
	CS2zT2sknNsrFWCGyXCl3GXsGAY8NXl2fSig5pdyBvAEF5MWhw4uY8l10Tbvp0XT7ApEBvx4VtO
	cBUZRjvDiiLC/ynCCGoiKgIeFRAUzbL5uXxcNGH+09hQsnOZDKD3bSg0ceyOj6A+RZ3/mNkZw2u
	7rAgHaHBrTNKmPN4O9Q9IZSt1ta4vsAmcCcuzCtpDsVkU3oYR6uSQ/CK3WnjEtgysw8NHr1UsBU
	RljIoJoprVFJIc/pZgO9ZhAAY6je5jMv81hVkZj7Aa8=
X-Received: by 2002:a05:6000:47d4:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4abb400ae31mr43472459f8f.38.1796057698409;
        Mon, 30 Nov 2026 08:54:58 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm66190095f8f.44.2026.11.30.08.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:54:57 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org
Subject: [PATCH] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Mon, 30 Nov 2026 23:54:22 +0700
Message-ID: <20261130165425.79011-1-petrvaganoff@gmail.com>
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
Content-Transfer-Encoding: 8bit

During fuzz testing, the following issue was discovered:

BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
 net/netlabel/netlabel_kapi.c:1144
 netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
 selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [inline]
 selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [inline]
 selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
 selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
 security_socket_connect+0x83/0x130 security/security.c:4708
 __sys_connect_file net/socket.c:2049 [inline]
 __sys_connect+0x19f/0x270 net/socket.c:2066
 __x64_sys_connect+0x3e/0x50 net/socket.c:2072

Local variable address created at:
 __sys_connect+0x94/0x270 net/socket.c:2061

selinux_socket_connect_helper() does not validate addrlen against
sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
uninitialized sin_addr from the kernel stack.

Add an addrlen validation switch before the TCP/SCTP block to ensure
sin_addr and sin6_addr are reachable before netlbl accesses them.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 security/selinux/hooks.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..f8854bfa62ce 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5290,6 +5290,17 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (address->sa_family == AF_UNSPEC)
 		return 0;
 
+	switch (address->sa_family) {
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
+
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
 	 * for the port.
-- 
2.56.1
