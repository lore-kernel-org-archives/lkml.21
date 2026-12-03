Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.58.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796293958;
	b=5oen4GtFrWJDmaJ+b5SjRxxeHunA1PhJAGuvm3saai4ObjY6/p6LUki75Z5JMTnI0B72
	 0TbtZ1DRIg7Ae83dUQ7R41UbAmh6rdZGW9uk7F5P5p5XT1MNTmAT7VVNj6nUkVH9nA13E
	 B8rdT8TfWVkJGM34oHDka0bvUzS3emOikWhuHD7GrIMTr93FY8nsONU+VVNO7J6LQLrVG
	 MyKvMiRJqm5y8wKFGTWwxONyVng0/QixOR4ihQiWLevvtfinO7TWrcpku1Q9uNmLOz0hY
	 3CPdNx5UeYOivRW/Dp1UNEQ0qtMLAcK43I/KfWx6vICer018Mc+YyTD8j6TgIaNq8bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293958;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
	b=O1QixMmnLQY4le0Zm1Qbc/emEvgwUwoNCqXZEI9B6h8+5LEXzBre3C3Gu5rNV66JS0ol
	 X+sA7OWhA4nGaw/17xxDTRA59r5l2Kb9KAD7skckeAyXXMIZkyE8NaFxkCikfFeFAJzGr
	 b5MXfxgqWE6l52RUbQW9DRbvrfbzuyE6Ssytf4Nh5WPyfVyJqJCq/hxI/fjgSx5F363eb
	 kKkZ9MQc3WFj+Ibj3XfgwS7GuZa2k96+yCn5R91k9mm4vkTDlUdwX8pgkiwpp8I2VK8oY
	 FIGn9xmwqBy4n6VrlHa0JJuM7BC+F6AEa6RcK9yTAEQKkxfKow4FGLxZrQ0q1lWP3gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=ijoiS0I0;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=KeTXxaRW;
	arc=fail smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BD3606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BD3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=ijoiS0I0;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=KeTXxaRW
Received: (from mailcontrol@localhost)
	by rly12m.srv.mailcontrol.com (MailControl) with ESMTP id 6B3AWYF11815934
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 10:32:34 GMT
Received: from rly12m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWR1a1815601
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 10:32:34 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly12m.srv.mailcontrol.com (MailControl) id 6B3AWRmU1815598
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 10:32:27 GMT
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by rly12m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWPr61815446
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 10:32:27 +0000 (UTC)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so109121595ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293945; cv=none;
        d=google.com; s=arc-20260327;
        b=l4WmD8sljPVp9F6r0bRsMgL5sfjJqi/IOU68YS2lSR+TGJR8C85Th9jBYfQHWg46SL
         KBgFgbgOz7sHAXMqG29HYkn8utPcRguk6n7znBmk3bdfM32HyEycZKnrHsRX0Qbw8S3M
         gYae7h3PbRmq6oLG3q/as8lqbYC6GMreFziils6cPn5ka9yMOHY3Ki7/ro6zh8XQEOrX
         d4hPeR+IJ4da1eSixClJ9+Aai0thr05vP9Vhfrx4Qez2vJKl96NdHVxL03TaCnzuvmOJ
         AtYz15HyjY/BTEjcXk+yhDSncHvabMcpx58DYGv5oQaalXJmR6hQHDL/Jtqahj6/I3Fh
         BHyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        fh=B3PUoIzqTGwE2PmNxCuLqsywoHyYMffolUL/0+LQLrc=;
        b=J2BmjNPnklY+qwLL0I/0XOum6O0tcHu2ZA6wyvHth6dqSScHk0uUXsdpNZsWq+qGHd
         znG5ysqbZXayV099pkXkFBIFZJzqHXXl2XT4GJ/o25aeTiE+h4G0dGJhXxC6qYnUbzAt
         zfQgs/NZUYtZWiRZ9c/q6cj6JkA3Iq0wLwHijLiu0+cLe60R1bnvsHNmSU82UH8l8zMe
         mWmqhCvAWYUCA9dPr4WvL3azJvp39CwO8LRH7nx0VsNOryD5/9N+a90VaKnrgK9hHQW5
         fb8K/ORnALB9ve7UNAxhChkBv+lYEwB9cMotPyc06icQnbV7+iiY+u60A3vZfxh8gfht
         GDAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796293945; x=1796898745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=ijoiS0I0YQzo44Ryc1GK644r74bEuwFtmBdaDYOS7QxqjSQFx+jRbYgvS2N3o6F21h
         m6uGnahY1Z1/MiJV5HOh4yrg9p3xXTcLB17WD3Lq80q5CEtsLbddp6yYg3sx0YOQtxzL
         Bg/Dta9N+7794/fb49Uk2i5HieAm9wnjvHwGE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293945; x=1796898745;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=tUIySpDVxWmvak66FTaf9hMQ/h8HFq2/aADLxYNKmSEWA1f7Y1n0ayiXxs7byuX/4U
         pGRCmq+Clf1VVPA9u3vCdY7vkDfn7f+HjWuPhfymEul0j6uLedAsbUmk45bOIUS+kOSg
         P5rrQ3xGw4LngM5KN86s8XN+B/PkTFYgUtMLAfhmsasfAZ5d6W6HLsh4E7C6hb4CL1eR
         DmVDswAnnV1G0ONJL5OArAakKZrWiLj4T35dSCtXR3fi+U2Zy7ezpDkpkOEaq3diSQqo
         2f82nIbWyx+2c2iMKjPLh+T2dHLH6L1kW6DDBwlZShFuSou3orxMj97xOM01v+B1WnOV
         73Ew==
X-Forwarded-Encrypted: i=1; AL+hErG3G1XsTPgbeol0t4II+eUO4ISBoCYdi1hnDxgxxyhtphynjQsPQUluQiShTUne3uRB5WnF9PGWbBd7TK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LheqZ1nCsm9md96iJOhQ9jYbJxfeJwp4M8JJKGGBqmrvmYWrG
	aKGXZvHkyVbQoPY3806ACi2XeMYJM1JUQKvG/N7z58Kn7zWjJbXofXO6HtiLiJftJn3Jbvv/LkU
	ccksLC/2cf9dqKqhS2PBXrY77MH9UsKxehMTqFoArGu6w1psuu/nQkbTx1TOb8+7pLUsveCreJ8
	hglEuNIZYpLp7btWadJACjJGKbqZqLbHKrE5AclGmZPviFMciwr9D3Uc9Lr0W6gxk0NUo=
X-Gm-Gg: AZFdTZd29pjmP0SAEoUfsAybk80IJq97YY4Y+qDZFa1LVZo+GZayYLu7ytl2uPXR6Lt
	xyqHsmmQD+LshWpdDFE/pE+TipXhI91XSrqdje5KZbHxAJYCSkXCLUeCRP2hw+z1lWHbDU4BIrq
	w/8lQR0ml8rcE0RBVoimtdG8d/JkUFGK9oTPV29TNidGeCoXUNSiS7bp8m
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f041c7b2ebmr465593545ad.8.1796293944833;
        Thu, 03 Dec 2026 02:32:24 -0800 (PST)
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id
 d9443c01a7336-2f041c7b2ebmr465593265ad.8.1796293944461; Thu, 03 Dec 2026
 02:32:24 -0800 (PST)
Received: from 345703897596 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 02:32:24 -0800
From: Kenta Akagi <kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 02:32:24 -0800
X-Gm-Features: Aa3M54p5TbcZ5X6XhE8WfscIdMbk0794bFEMm_LZ0TbN2B0JhIIwa9_ukMhHVUY
Message-ID: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Subject: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjI5Mzk1NDpGUEtleTEucHJpdjpzoMjO1R8Oxnxi2HJJUUXcAe70XUYe0D52GVxbLdYTpPIDE6Xpet8XScnuGqMphwZRO1WdY+U5lZ8dgQns69ZgMcDAVyaRnLYjkWlKCFFx2ggiv1vm6KeBCf7oTshTZ7FukTQhiS0Pft2N0IAl27LpBl2P//uzBwfdEHUBZJjZOC3lRuTPhJCNqDv7s9Lsx3rRf4aldUs8su62mxTQGm+dqIhm3QafXsCYiHV/68aJbsPD1aFQm/o8HVTpaKx9quyvWqBfG8lGN9ekPfhYeIGHWnF3aawlg2WwTzvULFt80auY0wVv20QZEwKlwDGZ8RoCypRP5HPebXrezq8LlzjQ
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.198
X-Mailcontrol-Refers-To: 6B3AWR1a1815601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:in-reply-to:references:mime-version:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=; b=KeTXxaRWIS+LnXHqSVRO5yXXbo5KxI8D4fQcM8Up+HB2uOJFnnXiUdz/S9Vt7JBZEzHDn+w7Ffp/xJ/pwTZeKUDSVMLKlk9IzAfzVnb6XVSsk7R+be2WwkRh9ezPMPmVi+EkA8nqAlrV9gYnmD6DuYOwA4UK6vczu0twRaH9TV+RIlQ82+aE4CEqhsr+7aiTlsPQ5WD37YouJShORLqzCnwrVYaaXLCEsPLLR03HnsA4p+HdQitOkp30JNtQ92E8QJKu7yacbhYUCQ4FaloAVe6YotqALx20NIxOwCfsZ3kEIM5EB9vofht5j2yND4Dch8RY7xSccMBRJiXJnA7fyw==

Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
command buffers") added a command-wide SGL length check before buffer
allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
PDU; it does not advertise a maximum command transfer size.

However, nvmet-tcp does not provide get_mdts, so Identify Controller
reports MDTS=0 (no maximum transfer size) by default. An initiator can
therefore submit commands transferring more than 4 MiB, which the target
rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.

Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
The existing allocation protection and per-PDU limits are unchanged.

MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
Match the advertised MDTS to this existing limit so initiators avoid
submitting commands that the target rejects.

MDTS enforcement remains a follow-up. Passthrough is unchanged:
nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
has been reproduced.

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before
allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://lore.kernel.org/linux-nvme/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index c70804efb853..6507ebc3b5ac 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,6 +24,7 @@
 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
 #define NVMET_TCP_BACKLOG 128

@@ -2301,6 +2302,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct
nvmet_ctrl *ctrl,
 			(struct sockaddr *)&queue->sockaddr_peer);
 }

+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	return NVMET_TCP_MAX_MDTS;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
@@ -2312,6 +2318,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };

 static int __init nvmet_tcp_init(void)
-- 
2.51.2
