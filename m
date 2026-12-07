Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.60.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638916;
	b=tp3u1TObQk8kVsKo/QNvPJINv6hkWJp+GTxIezKbYHjgm+qaCXQU/HSQ7hHkefkoOdsL
	 x6Z1u8QU6O+3w0y7dTUuM4ZERyZBgPRxnUmwU0XqxJhUKHA43xwk4HjB3qkmaZVByl/Vd
	 DJUN0LbZn/nbYCeqXYtoMfkoVcxlKfa6yFx9Pt5LL7Eyk7Ysmmj76U0ybQaDp1YFpn4SG
	 Iupf2DkzOOT8u/65IEu0tfW0Ase7+BMGY3Jbyss+9sfsM4ajYcc2VR0i2dFZ6493h3Pkg
	 OKjZakRd0t9t1H/Z8CLbaOMdAnZ1zmkSCDZDv5WbOFke7fVWdf0gw6zngxjNknZtdMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638916;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
	b=rb9b+5cD1slxcT3CI7J7cHRHGx6F0torckpiNFis3EEoZEVU7bPobuZO/rpF3P+jQpLa
	 +RQaFrS18IMwOgzoCkQHRI3HbtrLLez+j9mV/fKf7qsyHKC+xUavIj9IzuEwwVdsbtGg8
	 Sic73PpYKVZMToxSGhxZ6oDaeSo3YLsWKutU3qXMfTGEnUhIt6zWyHuJnGyTMOZVkxff6
	 FWRoi+34P8Suk0Jrw0z9uF9WiReiSqOO7vPxWH4LujQKJOxpEklQfWciFNsNGLYQj6kbG
	 0f2fDF7h1ZsGPDrPHWb8Hwr1byM3j+rH5ucLTxBypJiY83lluYg0NvJef+SkMl8Kwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=KvdBqa6P;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=awXTfU6S;
	arc=none smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2210D606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2210D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=KvdBqa6P;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=awXTfU6S
Received: (from mailcontrol@localhost)
	by rly01r.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALrrH1475102
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 10:21:53 GMT
Received: from rly01r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALjSL1474292
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 10:21:53 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly01r.srv.mailcontrol.com (MailControl) id 6B7ALjK11474282
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 10:21:45 GMT
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by [10.82.0.111] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALhSh1473949
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 10:21:45 +0000 (UTC)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f81059so2951435c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638903; x=1797243703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=KvdBqa6PCYTbHEx0XGYMGhl8iu+YyAz6qL05ZJbx0K/rDbAIBrN4GQVqw7aU5sFcNa
         bxh0v3ytWnFoW2nv4GvgtaZuqrMht5nKS2n46yoO/j2UPiFKrKUjV/GymrSM5lrPem0s
         83ICJppvuF7PZALSR7I9QUYINs7IhmgFGYwuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638903; x=1797243703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=ihfCWhFeoRqSljXLsWl5EyHSNxNUam1ewdTn+q/scxzCNJzCvamCuGphxZdkL5uHCv
         J7rA+Lpmbf2jF5pECLczMCq8aZj7kdxiSX2hq2f+/1Sz9dGQvRczGeFOzmCWP+++f8gj
         s3YwzsIy8m+7GXANesRgZWPykZd39Z/B2Nn4cHAtWktTXHRfwzUH26tnksAWY+42RB+P
         XBctCa5eHowkbVmvNZqmwCI09Et3XH3J8ovyKHYtGIahjb7LJpaucMO8T2V488dMt6Ep
         jEfMAd9Wfs0UFmp3GyP35GIeTal+TJeUlOpGvdf07ofsdOcKDJF9d1d1bo/br0fns8zr
         YU3A==
X-Forwarded-Encrypted: i=1; AL+hErGk6Se9u8+makplkbCu6iC5OucPTnGhiAUIu8FgiTkNSG44ikzPEJ73V2BcZA3v3Fvx+gLTVsFnM62GV0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Vt1iQeAFZAXUPSo8y6WypmVVv1ucYX3nikvsjbUHcCcClAXe4
	J19LaLi26ytqSyKzlV/rQiIOe/xD3+2z6X6PPIGfY/AijYRK1eZ1jLJ1lAVPS04lfqm0XdCoUdz
	1XYNO1N8NLoNXYy7RW6sRKxwWpWPrwJf06v3usalj17nkxuCj6s8r8LTDx90xf7zAuZFoVvPFNZ
	AoBufJW/rz4BX+rQaL
X-Gm-Gg: AZFdTZdHkU6I0ad2e91mqFCrhhv1KJU5sLwhVZU/B+2uEdW6KXDzt25oT6HDLQabiLj
	Ba7e5JaaEAkirS4lof4Q/IlZA0rcb5jaHF4TiVLWjSLwff8Xlt4EbZ8mdQuxXS3KK0VyyPL/0nS
	kdHDXZyLOsP0ynYncqKyEJihLrmXr6IRr8zPBHEwCspeW6LQrEtvCWdSN2EN83RBL/9BMKN8+Md
	+0r83ZGI9uhFXLVVH3zlLVZL3RddjCPYcUf9p/GgQof2muL6gVa94ZvYjUSSlVkjhm9VCM61Do9
	pHt9UVMtaNTcLqU1AEa65lxiFqjOLulS7u3is61AXLvO0Lir7HTX3zAVpMPqBb+/VXD46vxoK2h
	KoVNUmUIUb284wvwFQRDvV52FRfNtsnETwcaWPTxb5skJjLuAaXCQ0uAbj9cIh6E=
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200148c88.22.1796638902999;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200130c88.22.1796638902392;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm33712217c88.2.2026.12.07.02.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Mon,  7 Dec 2026 19:21:16 +0900
Message-ID: <20261207102116.70518-2-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkxMzpGUEtleTEucHJpdjrcX7XzZd1tNIbQs/s0aC7Hi5OHECXB7A3PmZZTgsVQRFJgdEY6kiOjeFZCneNfBW8IyeyvIHMkjPRX86dSgZvf9ASmLjysbNnZ2QxzEVxFsPpFtX+PpzU7n3L8CWNlNnGxffmU241VoxJS49ncttZZI7jB+HBglHC6LPaNSPRe+RMMOqcnC8h+n1dQqq/9vI8W17zqygEJ0bmXb/3a5s2vv4ufnumwAXW6CbjEP55xexpR9X2ApCgH1K2G4Q6fpGfv2UsxfCOlJZOtcBCqnrMHIPyveQGJlhDM6Jl2gRv8JfEJAm0USn8tm+E1V/mkHZW5ZVSooVknFy2AT+elo95Q
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.69
X-Mailcontrol-Refers-To: 6B7ALjSL1474292
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:in-reply-to:references:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=; b=awXTfU6SiMDvPR8M5qRKptMwp3bUZDfcWAboYjoXu9D6APx33Bs/9bi/srwCRrWL4fDqJI0Xp2tix6/fghycb2afxyqpiS9ZFzbSPQpbpYbBxVBj5vl/0dxM7dsgMXwnfDXGGUoktApmqIvCXlgpf6fSuGOB4ZxSPb3QsBb7rPdNt4P8L2dSI0pvP3HckEXH2HbmdgxuDibkfu0nvzd7k4mjo0GEy+gR/hpcURd8FwkWpn9HudxXCV1/QCZn7QlrG9Yk9rvjsFYXmpQYHh5rrWWhc00kTcvQnofYuE7kAjTHHWhWR8GEoWN1V9f/PbXgQ1y8zMqNzogaqR4D4oZCfA==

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

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
No changes from v1, except for the trailers.
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index b649eb61cb7b..d2c1a91a3352 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -25,6 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
@@ -2302,6 +2303,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvmet_ctrl *ctrl,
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
@@ -2313,6 +2319,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };
 
 static int __init nvmet_tcp_init(void)
-- 
2.51.2


