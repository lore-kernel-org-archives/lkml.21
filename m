Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367086;
	b=Q2uhqczKZQwgOxon7RqGOkM9iCNU88+PD3H4OiKxkcxdRYUqT6tLCchbUqboo+TQMd4L
	 0omXvfPLn+ARGJjlbn0KNqx1J8MwtLM3xxvYgp/D6GtPqR0m4DDTgLtQoI+x6An9Y9qmz
	 8nZAlJhtBF4HdJl0rXqNPsrHw4toL/KmPtyLmdEE+GlMd3jDHRLkx4wsjK3tpMeNSqc8k
	 9njVbg8myiPu/NrqKqwdwiyXaxOPOh8r62l0+zUK5rq5fyY7RnR6oBstdzFV52okr/MCo
	 tQA96UkINoOkBglBq6oc/SgqPbdPnrduDtTiEe8b/5zPxS8A9p8M9NmzrkES8DiclkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
	b=kuPkSffvUpEkb/PABP0lAGXmKdVEzzbVjBypLn7Sy7U+G8DQFmDNNhI+IBRwmMujV3k0
	 7sTZdnaL8HnPCOw9gowVTYRorJxJCE1V+DvmJ/Vu0mdQQdG9m9pjrjm+tJXD9X7icU3NX
	 7a2SrXSIg1LiM2SwznBYZ9NuhxHG0iEBBCYKGFe0r5JDDdzTLFwVUysWtUP0ijyFkA/LK
	 Fr77nBuI5NRSJBPioZ3i8kdJn8OQPYyB4VMrcvCUE/Xff6Z6qDbRJ7UF570l7ezhzBxTC
	 ZskQzN1jvVY5WbMmIodSy6bdFKvaJNLKhaiVHR/mcmcNuEK3uGQWyA1vmlXETpmqcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvX3nZQu;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2599606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2599606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvX3nZQu
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f77259413aso22824235ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367085; x=1798971885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
        b=zvX3nZQuc9UsUOa/3izSaIz+cr6c8/5/xKv4FttwYXhgTP32Mfj1Zq4LMuvNqnBWO9
         CDKqOg9cGpGHnIGQFmTuPzIX45SX79JKCQc85BZ87u7TYgcZ/hDYAZ/Oxcsr79XWlfrj
         1e2b9/6ylSOp3XFS+ZnOvc2ItOdn+ac5wD3Cj+Qlb30AHtKRzNUDD9+FrSlMQYMAdVgX
         HBmJhziy2UyiILOXKUefN1MFbyRCPPnkeSM7OjJge20Upn2hMqajWXNHLeZf1WPiNip/
         27EssuN+BekKMWgpQn4EloaJYYiADuehSuhpmzG6osTnZMENfVytQlO6cRHAzUdfR9Am
         lbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367085; x=1798971885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
        b=bGdzYeSBVjWC/BD2rpDLE2LUANDbaZlnO1Nu5TYcWF9tJsL7sLz7gam20qVzw6l1sK
         wcgZCtfisoBJ/KATrqPyM14ZyBVrT+d/OYAgXAwBPYraWFFJq3GI6+2Qfdzr+bZ3W+cM
         iHTNa0ffYiop2DM000dCmy9iK0cFHsDxtEWkQXAcL0J4AsX2vSPrm0PyMKnIWDKutoLs
         qzowkNZ7i95ij7jy0NJEYnfH6lNHjfdSsK1/yB1PGJh5bZHxu5IKcBWSzasyVsqq8IN4
         udEVyqg5TKSyrdsI4yK7dCWkRMuXEUBnatZoh9hIrk83Hqw3PfUEdeE+S2LBvQiouk+g
         60vQ==
X-Forwarded-Encrypted: i=1; AL+hErHfwLWBTbjSTPyMmvcXBEIDlUj+lpeBO13Oz2mlaSqEi37IKe4jFeQACix3DPJ8ZDZyr4cfm5moW617iog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDPRgLtGVw2nWGEK2YFIftfalqXJw9/BXD0yzt8KxiQpK/DIMv
	DTdjNERcFCohfrlDymZGP5vizUYvXabyQ9jgZdvUvXhc7Bn9vXS9ugjT
X-Gm-Gg: AZFdTZfmfVBCA6uDQ7dBpn7ZwjTBEW3Dhd91JrilkEAhnaUjXjKEhxLYnC3rg7LUHkJ
	73mKotKxElxghlaHQgoIqmt58sY7cTsuldhf0K3SAMRHMXrUIdynVbnkd0i8OwwUA1jMBp8Eoga
	+d4BaU7fuLqfujJqGenLpN0wEWr8E46+rLUekzMLC+sITcevrM0VhzVmFekPvfPn0fJ17QX3XBz
	Jx8tSloVSLkFOwfe8blbgzOt2w/O1R0oJ/S4RIrm/ygXuCGP7O+tG4jyXI6fAiCQSj1rcnjyNEQ
	aGmPhCO74e5XWJaXgf9hRDwYoRUG4WVZ8gNksX5HW3LFCbt3MkY7+0RUMGGqQBQGjolgh8m4cX7
	4En9qXQ2CvMmBNB6z+19Ej84lbbSTpC80N7wbmWExcw8Y+5sut6j0xVR6m2BqQdYtMIoWs6pj8v
	zVHam2O5WuKNWBHNLZsYWXtEoPm95Fsfinu4My0bpYgtcy7CFcgtVWuHGF7MtohC3zvSX8kh3Yn
	f70Igg4LZa/fEZ4Ji6/dpP5A/eaCzTa+FG+iA+9ddP94ixSpRrpzKm2O6E47sY4NtC0TNNUKaMA
	feoTYVBAHC8SKYajncOrVS1TmuUxYRMRcdoSySlKBiKOmg==
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr147879155ad.15.1798367085064;
        Sun, 27 Dec 2026 02:24:45 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] ksmbd: validate startup interface list size and bound string parsing
Date: Sun, 27 Dec 2026 17:24:36 +0700
Message-Id: <20261227102438.177048-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

handle_startup_event() passes the KSMBD_EVENT_STARTING_UP netlink payload
to ipc_server_config_on_startup() without checking that req->ifc_list_sz
fits within nla_len(attr) - sizeof(*req). In addition,
ksmbd_tcp_set_interfaces() parses ifc_list with unbounded kstrdup() and
strlen(), which reads past the end of the netlink attribute if ifc_list_sz
exceeds the attribute payload or if the list is not NUL-terminated.

Validate req->ifc_list_sz against the netlink attribute length in
ipc_server_config_on_startup(), and bound interface name parsing in
ksmbd_tcp_set_interfaces() with strnlen() and kstrndup().

Verified in QEMU: a KSMBD_EVENT_STARTING_UP message with an oversized
ifc_list_sz and non-NUL-terminated payload is accepted before the fix
and rejected with -EINVAL after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 12 ++++++++----
 fs/smb/server/transport_tcp.c |  9 ++++++---
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index 4b0b572a3e1b..f121928d7e25 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -307,10 +307,14 @@ static int handle_response(int type, void *payload, size_t sz)
 	return ret;
 }
 
-static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
+static int ipc_server_config_on_startup(struct ksmbd_startup_request *req,
+					size_t sz)
 {
 	int ret;
 
+	if (sz < sizeof(*req) || req->ifc_list_sz > sz - sizeof(*req))
+		return -EINVAL;
+
 	ksmbd_set_fd_limit(req->file_max);
 	server_conf.flags = req->flags;
 	server_conf.signing = req->signing;
@@ -413,10 +417,10 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
 		pr_err("Reconnect to a new user space daemon\n");
 	} else {
-		struct ksmbd_startup_request *req;
+		struct nlattr *attr = info->attrs[info->genlhdr->cmd];
+		struct ksmbd_startup_request *req = nla_data(attr);
 
-		req = nla_data(info->attrs[info->genlhdr->cmd]);
-		ret = ipc_server_config_on_startup(req);
+		ret = ipc_server_config_on_startup(req, nla_len(attr));
 		if (ret)
 			goto out;
 		server_queue_ctrl_init_work();
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 1045eca581c3..5c7f0817817a 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -661,11 +661,14 @@ int ksmbd_tcp_set_interfaces(char *ifc_list, int ifc_list_sz)
 	}
 
 	while (ifc_list_sz > 0) {
-		if (!alloc_iface(kstrdup(ifc_list, KSMBD_DEFAULT_GFP)))
+		sz = strnlen(ifc_list, ifc_list_sz);
+		if (!sz)
+			break;
+
+		if (!alloc_iface(kstrndup(ifc_list, sz, KSMBD_DEFAULT_GFP)))
 			return -ENOMEM;
 
-		sz = strlen(ifc_list);
-		if (!sz)
+		if (sz == ifc_list_sz)
 			break;
 
 		ifc_list += sz + 1;
-- 
2.25.1

