Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061115;
	b=mS8gBt3GnCTvBF7XXloMn4PbRQrEvPqu1o/+Nh2YRs5NSDorK1nrt/GV8pYILu49jMxw
	 htEm0QmnKZHkUtfPBDQP7ccUG8MqMMQm4NzoGUKQpA/cp58QoETvUs1jG9jKMGVFYMe9V
	 ITrjC/cL4awL3mJP0htqb+RpekIp4KsI1mXHGgd9H72xxCCpcA1EzH9JbRjqyQKuVNVvg
	 BqFvr2QUx8HwcQlABpUb1RhyCuyiGrEVn3QklijFedAlmYhmgNzfBKf4EauPRJ3BoA7fQ
	 PywIqLetFWG28IslUbcesRDKfJPnZRsxHc7QXJ+GVEITCdRO855pep2f9D156ziyPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
	b=jq77tPRdOTVjYw6aVo4VCyjQ+M7WgyGYS5WkY7/ejf65bm3EZzXPfMPUZR1vZ9AmtU4W
	 4u5zCbzNY9AYToMc0jwDjZDv+OPLXVoxE72Rp9oKE1pwPaaV1q9bUmyv+l5QARUUYEMsU
	 +o2s9xx6QBmfF5QDCM9Nlh+y9bFws5bR6KvJVdN23WXVBSZylxGk7XweI9FbAAHl6pHAK
	 poua6xl4kN3LosBNiO4gufeexGIPVt3vCWxQaGaGWF6Mi52kOmgOOMMcWyLRV9jaiK0TG
	 EJQEbjRHjHXaw1xNS2kBZWIA1H94iaM7JU1mC7bJxShr0uzNl1Z1ZYY5D+7YlyeRGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBD5606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBD5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so7239816f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061113; x=1796665913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=vwxcmBiTPm6Ww5kSaURF+RrXP89a50hAKZt5evUpvSmYjyyWUCWq588MsAdsjwpeSM
         SjQVyf30MymOz91bMyhIMG5exL8bG8gi8T8CqrY+yenaois2XkZtQJvlW+mbJ3fZClH1
         IvYza7UygTYD41jenqBXElnCuFUn0oHVWqBoDnTJUjochox5fHX4Pm360mn/WQ6Ng17K
         o2LTfLNOyafFq9Ba4YMvaUxxkRgtVAM6uo1xeO3uwKRPtqmMg97QRlROPRMWqSyxcYMl
         4A2Ia03qu7tzKv5G+1UJS8UrRrujoJX1IRQ4y1Ug+qbcSHygu/ftT1Q8kXOl+f17VqD2
         eLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061113; x=1796665913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=qZ5l8DwxrTrq3vwfmwSrwLPC2A4h8s3xoBYtcHZiHbq5jBd+rowIX7m3FZfGImNycR
         yZoRPiAXVncZaEHrlBT64gqKP7X+K59Ghlj4b2774swwsTR4AqBi8WaGcQGGC3BWkW0N
         WBCUjSXlibwqAG/0BhsMoTgE4oh/s3uHdeTQEHRjzOOgm/EHxNLO4L4GiJqjl7/SimmM
         WUyoAuFzqV90B42X6OcCIoZjqeLqi5w6Iic/CVDpMsRWlmUjzLWVsd46dsfg7csog1Fo
         JVFUdJO1rAqeCC5ByDB//ampAUPi067BruPRKZkaC+prAUgvdpxNUpbca3kGhx1pdtLJ
         SP1Q==
X-Forwarded-Encrypted: i=1; AL+hErHvjTuLfm8qzbwU6jRg1Wl1OvjqV5HQFyzrsywUiZ8NiaLxxtpFMetENZ18lE6UiA/eH9fP4oD6Km6QZk0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+YjOqfJNKW2SvkDOjZ/vFG3MNyLtwbxevhtPxSnQUHrp/dsNE
	59z06dBfibf55tj0XxKAVZL/+fmjTKwGyysq7zKcXghECIcJanDDcRz4+Q16bVXt
X-Gm-Gg: AZFdTZczVoYNToNNike9uHX8feM5uS63WSnYGHCemisLAHVPATixgFRcGMhy1Cc74Ch
	wc8yUvqG9t8yQiGSSPvLKtSOlv48yJAv2/ESUlz7af25UsTV99wy8U0iGd//pLSxas4Ra4lGDwC
	pNfx+oD61yX3oOzHOFlpBJ6KBbRydEuNKI/jv8MkxxIA6vQsrvrf2rx3LZZVN1m2+B3zycmcohA
	rhTxH9j6DAEtQT8TRs1RpNr/ZRamhcL4reP+gs7dyj2YanH7CGMAV9KW82AG8jov3gKSU4QC+gl
	fQEAZq+6NIjzwhchPEPcEQgHQnSY/22K9MdNTf4E97LSxY3K0Fw9lTJ5lZPqBPaqz82sDwOn/qO
	otHF/md+CQFPO/sGuzVPcDhBjxMIl2XjyoaVNvMcl+A1F2tdCRO2QFvjWAlY0kmQMA4ab3Ty+44
	wtbiPE01PV/GHTPFQIIbnJGzjLYdYeTo1Om9z6R3RrPu0vP8dsVTv38NZMnY8WhGVXMioRVn8zR
	G4X9gBDWF+i5/HtnqQuL9fyRGsPLSIk3Kex6NHs4yIKbITDcSMhDgQMXtcnCV2Qas7lbnNn0po/
	VQpO8YyTCC+cbeT/tdjBww==
X-Received: by 2002:a05:6000:4904:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4abb3c37a2dmr64871061f8f.11.1796061113302;
        Mon, 30 Nov 2026 09:51:53 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30030387f8f.57.2026.11.30.09.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:51:52 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Tue,  1 Dec 2026 00:51:09 +0700
Message-ID: <20261130175134.88024-1-petrvaganoff@gmail.com>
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

Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
block, folding in the existing AF_UNSPEC early return. Drop the
now-redundant checks from inside the TCP/SCTP block.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
v2: remove redundant addrlen checks from the TCP/SCTP block (now dead
    code after the unconditional check above); consolidate AF_UNSPEC
    early return into the new switch. Suggested by Sashiko AI review.

Link to v1: https://lore.kernel.org/all/20261130165425.79011-1-petrvaganoff@gmail.com/

 security/selinux/hooks.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..9affbbdf557c 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5284,11 +5284,21 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (addrlen < offsetofend(struct sockaddr, sa_family))
 		return -EINVAL;
 
-	/* connect(AF_UNSPEC) has special handling, as it is a documented
-	 * way to disconnect the socket
-	 */
-	if (address->sa_family == AF_UNSPEC)
+	switch (address->sa_family) {
+	case AF_UNSPEC:
+		/* connect(AF_UNSPEC) has special handling, as it is a documented
+		 * way to disconnect the socket
+		 */
 		return 0;
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
 
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
@@ -5311,14 +5321,10 @@ static int selinux_socket_connect_helper(struct sock *sk,
 		switch (address->sa_family) {
 		case AF_INET:
 			addr4 = (struct sockaddr_in *)address;
-			if (addrlen < sizeof(struct sockaddr_in))
-				return -EINVAL;
 			snum = ntohs(addr4->sin_port);
 			break;
 		case AF_INET6:
 			addr6 = (struct sockaddr_in6 *)address;
-			if (addrlen < SIN6_LEN_RFC2133)
-				return -EINVAL;
 			snum = ntohs(addr6->sin6_port);
 			break;
 		default:
-- 
2.56.1
