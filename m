Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434355;
	b=QNUgjNxBmxj1uoSJLn8Atlav+F+WfKATeF7NK+fZDUXXUQzE/U65690V8p1pdE60Fi3e
	 +IwAmYb/M9VuRyaBI9vyRfhU1dD0daMT/FeakwVlRVgJaFtNhrQLzd9jnX+HPEXYf7W1w
	 as45gFISo5ByFrk8L1s5h8CON/g3meIdoWNcg16uGijqVXlMsPzXj2EI+osyTuHhHnrHM
	 2DwJkixjpmuP/GdlA32Zqm9NzZhjIoCNRgmdp/aPkvyleIIzxLlX5Vmx12Xlts1bwJTi2
	 Isw9w8rfu0ZGQ++OHLaj7OKcoVw//QuxfPFZ1zUK9hAylYaTw1hIojnR5IKj0ilh8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=;
	b=SimGYu8TUc//vaJZFrCNur98+mOZJlep/BekqAMh49XRBVpGxzQn77EmH8Tr4o71q+2I
	 iRZaE8D2tmu6oFYSOftnxMpu7WomMsgAF/NpymYZd3qYR+3r2tE8Iv0YZdRwus2O1ylZU
	 6OhgWFs+xcAATQUDjVHSQ7ksjIEVHUkIlpv6UOtBi1DfeJTpTCQW1JyHdhhsrfHkJUGci
	 bZ8+6EnlYOLkl0e8FMvNXzrS4z/2F/qfYLduaVxBpRZwl+cuDE9fwEtknxoqDJ1CVeAXZ
	 ME9mvGpUylpBIZuA7lB0vbQI1DAppBtVafHNFDlWBJYr9tubFUg8JgjVvlJbdBR8OSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ke4OdC9N;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D254606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D254606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ke4OdC9N
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5366ae57896so15887391cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434354; x=1798039154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=;
        b=Ke4OdC9N3S/32HWuMGkO3tNtO4G8QP53TCqP4O1shNCuWKT+K0eNnc/RM8TOtIvfQ3
         t1dtEo8qAqZNWNo0NPyAnHHe1zICgzplv0vXggRopeSgIL7Ad5OGyT6sUfqwasE6u10j
         HFK6TKFaWdGT5wh5h/chdep/XI5L4V1YEyAEHRnae9wNrBDckSGf8TMW2VgavIEC+dxQ
         gYqLR1hSxYA+DGHQysfh3123NULOoyGN3sj04q9TrBo6XKOkkKwhA61uqucM6LiPNkCJ
         sXYDtfqlUeA1aHollBGWsAf0B74dok/DcksJZXAXj8VaQ6TaVuzhwTwkMGx/XQsDZJpa
         t6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434354; x=1798039154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=;
        b=2EsjaW51euJEXKX6KSAqg+DHeLeqz8ILoDX0yH7EysUkbdm7XeAH/DBA1bGuVCmS20
         P+9+v43gjAGG1jNzywfogtq7KmZ1uBFDcZVdQnOGd5lcRCfySPitDNWCC4VEJgY5pnnB
         mpO2TCK+Zl2rWlMNMctLa6VEbJBC0W1GK9LVBJRpVKpgT0GXIeM/Zyt6K548EiEuD2ZY
         wAyVbWLP+f6dP2/br299e9XYdiL6JteVcxyNOkkgfcAr5+UlLsf5L8x+G4jtjzISqImu
         kXVI2b1rUbIoD0uK3Kszk+Ccv85TByvgPLzpsqqP+Hghm2FFlJ4oeHEF5Nu53oc9J8VV
         fTPQ==
X-Forwarded-Encrypted: i=1; AL+hErGINumE17LdoKRpcLcawwI9mHgya1fP0F7URQwlvlzmnrica1fEVMneb5ImoGPogf/scg956yPU3TLzy9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlhM+rABGwIUCJStx/8WYLuYCFyCnDNBORo92GsWR1ovjI2Dz4
	cl6kPiPztu1akQp/cgneKTIrYsZ2D6ouFrrdTcLddafyDjTMvayHr3qCb1nRpBTncZdtta+QfrK
	qOUHwBbU=
X-Gm-Gg: AZFdTZcbqBRsylGLC3b1OjI25H9Lt8canEu5j6beJL5jxfLm7SstB+AkAYZwfS0SuPc
	cd9RX/oYliCPM60oHLXofUxxSkw9aDKBrovABkhuE5g7v+isWSukj8zgT5qlXV9aQZcjBX4Vyyc
	Cz8hwoDqXXRBClnMhRIKABM+tQVJxM5h5tPB48x50PnTSVifIr+lEb74LS8JMGoZdOLlMOY0hgg
	cLi8tYonqJKm/8cYNy85eheuhjb5mb+GRuiiL/9T6sU9q3ExmST2XNgvRSfBk0WDzD9HPMKWWtn
	SRwGmo2LMBfR7qpfo/Sg/VsWN740wgdAL+AX9frZym7l5dVcPo1IinzvUYsTHsoa3rHWgH/h2OJ
	QYXltj5cIsoD2e/ZSEb4iDkK9gGNZQ00Jh+4vYlYQe2GGGzjprJwjwmGe1ITptplTe7GI/jM2t7
	garl0BQ6VqZdqimwxNPtUAmTXz+nnFM6o1QTkkBPm5HecHMnijJXlGuI1zEKtkqNmr9u/klrkA2
	7pVnVgu1bAzEMjBTz0GjOqbLUATnnoGJFsOBx533LxljxlcOqz8wTY5rnSNlkxlhV1AwOHxszNw
	rwCnb5ZDBlYVWYi9W7l0R1/bIxXOw4/32f19F38qSCSZjJ65oMd4roPIVWK2EqaR5vPFHqvrbfz
	I/coCZ/hq3xHoKepYY8fOa3E=
X-Received: by 2002:a05:622a:1a82:b0:532:cb9d:4896 with SMTP id d75a77b69052e-5603fd07a33mr36452081cf.9.1797434354118;
        Wed, 16 Dec 2026 07:19:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm20945376d6.20.2026.12.16.07.19.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] nvmet-tcp: complete commands after data digest errors
Date: Wed, 16 Dec 2026 10:19:12 -0500
Message-ID: <20261216151912.84124-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151912.84124-1-bugs@stellman-greene.com>
References: <20261216151912.84124-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

When an H2CData PDU fails the data digest check, nvmet-tcp drops the
command without sending a completion and tears down the connection.
Instead, receive the rest of the command data and complete the command
with Transient Transport Error, leaving the connection open.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 872d26a391da ("nvmet-tcp: add NVMe over TCP target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with both patches on nvme-7.5 c39d0347ad6e in arm64 QEMU with
KASAN, port inline_data_size 4096.

A reproducer is available on request.

 drivers/nvme/target/tcp.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index fbadafcb2fb8..28a8ce1c69b4 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -133,6 +133,7 @@ enum nvmet_tcp_recv_state {
 enum {
 	NVMET_TCP_F_INIT_FAILED = (1 << 0),
 	NVMET_TCP_F_R2T_SENT	= (1 << 1),
+	NVMET_TCP_F_DDGST_FAILED = (1 << 2),
 };
 
 struct nvmet_tcp_cmd {
@@ -1388,20 +1389,18 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 			queue->idx, cmd->req.cmd->common.command_id,
 			queue->pdu.cmd.hdr.type, le32_to_cpu(cmd->recv_ddgst),
 			le32_to_cpu(cmd->exp_ddgst));
-		if (!(cmd->flags & NVMET_TCP_F_INIT_FAILED)) {
-			cmd->req.cqe->status = NVME_SC_CMD_SEQ_ERROR;
-			nvmet_req_uninit(&cmd->req);
-		}
-		nvmet_tcp_free_cmd_buffers(cmd);
-		ret = -EPROTO;
-		goto out;
+		cmd->flags |= NVMET_TCP_F_DDGST_FAILED;
 	}
 
-	if (cmd->rbytes_done == cmd->req.transfer_len)
-		nvmet_tcp_execute_request(cmd);
+	if (cmd->rbytes_done == cmd->req.transfer_len) {
+		if ((cmd->flags & NVMET_TCP_F_DDGST_FAILED) &&
+		    !(cmd->flags & NVMET_TCP_F_INIT_FAILED))
+			nvmet_req_complete(&cmd->req, NVME_SC_TRANSIENT_TR_ERR);
+		else
+			nvmet_tcp_execute_request(cmd);
+	}
 
 	ret = 0;
-out:
 	nvmet_prepare_receive_pdu(queue);
 	return ret;
 }
-- 
2.53.0

