Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470221;
	b=t86dHs66vh5s3D/X6KbIxUBQhM00KQFRuBmVR3ErYE5T14x1CxU3wUp3H0iQ3Z93Sfo9
	 SqHU/DH2N1+I73KZjXak9Ra8cLzDsCHw6/TKY542HipT57ZBFZSQo4qU7RvADfwx+5x+E
	 moOiiZDJrv2BV97wHOcqXEYe9frJIaHzcUpa99aGa6hgf/nGoN41M7fszl21FYN7ETbYP
	 mvDwVQogEu2rRrWt+ON3RNzOcRXJnZEHN3XYD2P9BR08joxjuq4JkYGBWcl4EdiaJsFYx
	 XyTPsJGw5qUnFQqUKNojg9MKcfW69AuHSln9ifWWhxLX8csTd9Fkrs9OuBb7Z60GSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
	b=C5KcwrmJJbi7lJi6DrYB3+U8TO4wx2cE5VTvZJQuy1XgAacUkSPIIh4leF4w4Nq4ostR
	 4Ki4/6HWsn5j1Fn7XupkUHCDj+NhtrOc8N9acZDAZr0sQg/2i8MVx9Qn5uRUg8NwGzIUQ
	 3159BtbKW7ESvAl7eeTzqeIcpYlQ1OmD1duTDciHz27jStlJ3hYfJ8KAfLkUbBf98EJhQ
	 v1btWCXkiJzyy6J1gtUko2Nm+oXb92LDtGx4I6CRkknpSucYHjm2GftzbjLy/HLXqIBGg
	 e0+41Tf5PXikr+WIYI0m8tIQRYBOnlllRlOZe2Ub/NrOooHBfyZ7GNjYzzbQ+DKbwvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFEjgoqj;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0F9606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0F9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFEjgoqj
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso2441918a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798470221; x=1799075021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
        b=NFEjgoqjBAwQ+5783KZib20zhOw0RrLLd/tVo9LFfqB85LFonv4ebUaFQFcKXFoyJ1
         z6IjK39i6VF70xYUDejP5tM+qxxRzIYo8MwJLTbyxXBO4Zij4hgeEBTqhDi4hBNtvEUc
         XvZOWGC6pYu1ReIOILGZ/YrIpsYg37StfpJh/2AiMv9w7/WqAqCWJL830J/Z3Hx9AN0l
         UGCPV5PF4tVKyz6JSyIGcTxn0vk+7jn03M6raUXLyUrp3JIvUAB3klHF7CnskGrzXpL8
         wBpYuRHE69a8uWdLabU7nGstaykehD39LWswxi3Qdq3/FTHirsWpks+hDRTxwCToNJE2
         FAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798470221; x=1799075021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
        b=AQnVcb/+AaQceCpIBhHQQyTGrga+RJX8qhLwPZkCnmeMIdRe+dPsaArNIWxjFZkrRq
         yta7VMOdSwBfij+H2oPwVf4Bh/+Tefb0tjv9iDvxxVJFbILmsfMekoQFsGSK19ycAlvW
         gq3mo2KG9nYZXJd7Y6B8jskEqTxcNNmemB/uwkuRMFZM9UUzRaz2Pbyz3XquhBBtiMy+
         ZjBQrBfPLosr4jLcO8DOZnC6vhqppdqZqZcftQ9j+QMmMVDaGT5+TuNhO1A9uIdj4gZ3
         sbcumm/51rUK72xVzWT/YqhU+8L9mAM/5zmG+hoK5E5CMLl8ProsQxC3ke7qBzarIs/+
         WFlQ==
X-Forwarded-Encrypted: i=1; AL+hErGYZY0thiPhRUGPmiHuvKETMcEoRQlFBPkplsnE8mhJ6dmxPVXVHbFWi9DmOF5fszlk/h6RhVQ3f4bcFzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiYZ6HhlUM8F0781Ai5NudaSE2ZbPkmTvdkxixIGy/Gu+KK+bA
	MIe7bTzKP5c5xw/FMrC+dd0/OSe7DPNMtCB5kRg2OKxRIQOJak63jlxS
X-Gm-Gg: AZFdTZfZ6ZncNVtCe7io+ryqc3hJgZL1ceCkmAGQaT0wLey/mgVLX7XxNLPZmFndr9/
	buKamXf40SQAbUt1k11s8tAf71yUmwHCOJ44wgIXZCUI8uBfIlpztV4A/TRXK7j9NsZsRkNr4Zx
	wrBs9zdNG41t0JCaNKUYNy1glgYfN/+YFgp8eNcRKz9tdMOurctzU/fRbZUrIk7CrUgJWUPpzsi
	51KAp3wyoio80MWb0epX2kHMqBd6aTKxyB1vyn8hFu74X8nmC6yUgil4fcyFlX93b9LJbSERCw/
	TR3xmUsb8OCuD658c+fBz1QnGGmYX/Y21186ymeeiQChlun+UZlmsdvI6Kl9Mmxy95d0lV15UKr
	StmZh0XPfEyppSJRRPDho0EOeycOySNPQfwOm/gGWPAGR5PclhK/wzgf+OeliNuZPmqXypdZAao
	hxf0oCB73hW0/H+JqEXfbetVi5JdDe5QTUVnGW72BS45tPMvjcegoIo2N75+ddncx6uVLDUBucT
	FnfZHHs+8FaCdcpw8qWwcRwN31CHUO1uDUX593ogei1drZyWuwX8zfmtdaSqtqV+nBqTMExadjB
	N4HfVDpEY8lP1V8sHZPiR5RsgEq47Hjl8mRZeTqyrLKWSGk=
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3bbbb7bcb26mr14821253a91.52.1798470220588;
        Mon, 28 Dec 2026 07:03:40 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm45104586a91.9.2026.12.28.07.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:03:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ksmbd: validate startup interface list size and bound string parsing
Date: Mon, 28 Dec 2026 22:03:32 +0700
Message-Id: <20261228150332.421597-1-congnt264@gmail.com>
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
fits within nla_len(attr) - sizeof(*req) or that a non-empty interface
list is NUL-terminated. In addition, ksmbd_tcp_set_interfaces() parses
ifc_list with unbounded kstrdup() and strlen(), which reads past the end
of the netlink attribute if ifc_list_sz exceeds the attribute payload or
if the list is not NUL-terminated.

Validate req->ifc_list_sz against the netlink attribute length and verify
that the last byte of a non-empty interface list is NUL in
ipc_server_config_on_startup(). Also bound interface name parsing in
ksmbd_tcp_set_interfaces() with strnlen() and kstrndup().

Verified in QEMU: a KSMBD_EVENT_STARTING_UP message with an oversized
ifc_list_sz or a non-NUL-terminated interface list is accepted before the
fix and rejected with -EINVAL after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Check that the last byte of the interface list is NUL when
  req->ifc_list_sz is nonzero (Namjae Jeon).
- Drop patches 2/3 and 3/3 from v1, already fixed in ksmbd-for-next by
  commits 30cd94afaeff and ca360c9fa254.
---
 fs/smb/server/transport_ipc.c | 15 +++++++++++----
 fs/smb/server/transport_tcp.c |  9 ++++++---
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index 4b0b572a3e1b..fef7a2a2ab28 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -307,10 +307,17 @@ static int handle_response(int type, void *payload, size_t sz)
 	return ret;
 }
 
-static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
+static int ipc_server_config_on_startup(struct ksmbd_startup_request *req,
+					size_t sz)
 {
 	int ret;
 
+	if (sz < sizeof(*req) || req->ifc_list_sz > sz - sizeof(*req))
+		return -EINVAL;
+	if (req->ifc_list_sz &&
+	    KSMBD_STARTUP_CONFIG_INTERFACES(req)[req->ifc_list_sz - 1] != '\0')
+		return -EINVAL;
+
 	ksmbd_set_fd_limit(req->file_max);
 	server_conf.flags = req->flags;
 	server_conf.signing = req->signing;
@@ -413,10 +420,10 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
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

