Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228212;
	b=URc/eGMwMBlSwHl1we9ljZQKKISLc3J/PnCwccbFurb++chapwrYLEvGtjGpVjYjmMqV
	 j9oc0zHbmy/uQchocueE3WQlf2uq+G+rzfLaSboGuIE/LzljoZYKgt0WRUD8ht0DdOccW
	 S2fMDp2sH6Lc/zPvqBLMknl2mnYZII0KgzFkGRORTSDTh/6XZgkNBVGCFGMhv0/LfP+E2
	 BB2ukXjdf9UlCgguqyYF37lossuZ2IWKYmvS9CnxSME5vG5SFldD31VQqSlD36BjPdS/8
	 D0DfFFXKXm+PT1mael5gDo2rLfGZqHlpahCi4G2bEKwOCHE4K+5g3seoqGzY/NT4SrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
	b=mv11kV7aZjbnDXNE31Y/TWhSwA/vkcNCOBOms9BXoHCNENtxV969+VLnaKVS9V9S5zCM
	 ZjyXIqGZzb7UBFnporpVdpQL97MP7qLAFPLn9ZMPHZXwOr3vIIzTKCVKod2b7jHuCcSn3
	 WQ+v05mQWvHrBJRf3Gcoe0OdwknXtOraawMvQjbM1r51uE9nuxPz1J4Qt5kBNWxRIt9jc
	 Icsr5JE/kPG3+hMNsk07PNLyiVsr68vuDEoeBVEFLN28i4RSbCMhPHWs9ci1/bhZ2Kh0Q
	 arpT3sz9l1PC7AoYuI3B9LDTgn/Usd+wOdqDrM3xOMorxd7nTpXa86s1583fqRqtIIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I18pypd2;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC1A606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I18pypd2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so3511354c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228211; x=1798833011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
        b=I18pypd2/7TesL6wNq1z209H86+sG2POZa5KvfPZ75BFe533fExoDC4oT4X39KLCPk
         OSqePNtG89mJOj48DFvEvvG54LFlRB8mocpKwh2gcpbm+OhRrPdPYrLWAqiLzm9m9tRh
         VYDYUClCZbcFinUeDYfRtBmZXGD8LRKglbFrI45g7mMjrE/uWIkr9f6Tz5d8yxorLJG0
         E5tGxMBPGX8B5a64+hmt6GtEagDh1T4VosAwxjZC5S4VwOElxv6406XsfLe0IRPrV2Ke
         yJ63hj3MRhfCEfy28k23zENfW/qubH8Ts6iKkjanKqxUinY/vdyW4NtBkmLCa1qpaDtd
         CGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228211; x=1798833011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
        b=MlKCJMSV5F7nG1Xsk7Vxi77hTNkIeo2vGjEPmfYeYLMdypARKWTDtXl/Luaoh4WP0n
         /XSYCYQBeuqKD8c+v7yK3zCID4O76ezGDMXkXU2FJmQ8tUWmlMH+vMviKvZ7LeycJJFq
         wjCs507kyG8wUUaCO3AaGXbT4it41K0/YONyhvG5UbdMFreWCyBe3wPX4EeP2LuKd5SG
         Pf08eA5Yg2iV1oV7QHrHkL4LjDrMPm4IOWEUQJhWzF3x53sl4gi4tjdmllJbGH/ZdzUb
         0DTBxLjzCno7m8RRxaPxXeGGmoI32ZJ25j5a/QDBssTKFTTPPaYgIEeze/FkRlEWNe/H
         zpqQ==
X-Forwarded-Encrypted: i=1; AL+hErFxO/t7/k7WppmR/4TV+3Wy3PGhl2grOv14LlsRNDyhEc8E6HGnBTSsjKAVXFFPUbGEPUkYSWgGWyTFy7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKqX8E/WJzl9oZabokbBvvG2lYcM6e4RFYByw+jhOs/COAOWWa
	1efqA0HRMn+7UQ1Z3VF494Tw/9I0m6A8hLHoNocFU5qgs2JSgAhQBLGU
X-Gm-Gg: AZFdTZe13xh2RLbUelKM35gCIzpmVEnYTutWYEeI5dn0YAd/jlZcjAdAzetMgsij8eo
	x3AV+orqgTZ4KUApzaIQ41Xt2CiCJVFByzc6wPaWAaNM3KVV9bSk7a09KXMlMz8cNBdWPjr7aF9
	E2OaVUgXJhTdRHJGpeOA3y0w78bfU7MI0ErXJ9l9i54ihqdUnYZM7+r8wXU2xJxtDfmDZFnM20m
	Zjmv/P70ZV4xbKGqt1rYnOuAMY6cYpzq7eFZTA1wMcdqXJ7wjzTeB3lA4ZwCssUd5KcoLKxcpN9
	gZejbhY+YXkmGPpK0XwQBRjlwwp9DVvaW4bwLGKxDZI5gY1vjKGT7+9+Lno1oN+saqCwa7ij2b0
	ZV65vaO1yqpf49YYsFV+hojp8dXmyZOrQbd+E9PR7DQgOWP3pG2kDjb0B1ieXbBLIf+60HV4c5k
	ubT7Qw7GEYKBt7QzgkSkk5AqBTQ72IK/nTX1Rg68k9sN9iKsCyCPDSGEhurNfRTlKGkhUNg/Q6H
	GiEh6Vhy3P8K36vu1T3rIdrv99TR2iMp6Fe6j/mPsmoAE1/4kwr/ohVhJKMEhi297ylyzu8s0JS
	KvdufFn9PkSGfg22smvu0nCJRs2WTYAskZ0jYUfFWntzWbqljC3iomZLVA+1m2X9NJeUUA0mBqI
	m7IWs//cAlZbP4gBUG30pJZIVxN5stdIm4kgyl4qVkyVCb19+rIVQrtSuxxy4vvUPW+8fJVRyRx
	ijJwCrmKSibgMci0mS46wYJFA=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr17883282eec.23.1798228210541;
        Fri, 25 Dec 2026 11:50:10 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:10 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Fri, 25 Dec 2026 11:50:05 -0800
Message-Id: <20261225195008.54115-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

A soft RoCE RDMA READ can complete with IB_WC_SUCCESS and byte_len set to
the whole transfer length while none of the data arrived.

The responder is the first half.  read_reply() leaves rdatm_res_state_new
before it sends the first packet of a read response, so when that send
fails the resource keeps the state of a response that is under way while
res->read.resid and res->cur_psn still describe the packet that was never
sent.  The next read request at that PSN is answered with a RDMA READ
RESPONSE MIDDLE packet carrying the PSN of the first packet.  Patch 1
chooses the opcode from the data that was sent instead.  It also keeps
the memory-region pointer NULL when resending the response of a zero-byte
read, which has no valid memory key to recheck; without that the same
failed send ends the read with a remote access error.

The requester is the second half.  check_ack() returns COMPST_ERROR for a
response packet that cannot start a response sequence without setting
wqe->status, so do_complete() reports the IB_WC_SUCCESS the work request
still carries and make_send_cqe() fills in the full byte_len.  Patch 2
returns COMPST_ERROR_RETRY there, so the requester can retry instead of
completing the read with the unchanged success status.

Six more paths of check_ack() return COMPST_ERROR with wqe->status
untouched, so a peer that answers a read or an atomic with a NAK
syndrome, a reserved AETH type or an unexpected opcode ends the work
request the same way.  Patch 3 sets IB_WC_FATAL_ERR on all of them, as
the one path of that function which already does.

Reproduced with rxe on a veth pair between two network namespaces, with an
nftables rule in the output hook of the server that drops the first packet
of every read response: a 64 KiB read completes with success and 0 of
65536 bytes.  With patches 1 and 2 it returns an RNR retry error after a
finite retry limit, or delivers all 65536 bytes once the rule is removed.
A zero-byte read also succeeds after the drop stops.  With 5% of the
read response packets dropped, rping finished 2 of 5 runs before and
5 of 5 after.  The paths of patch 3 were reached with a responder changed
for the test to answer a read with AETH_NAK_REM_ACC_ERR and a send with a
reserved AETH type: without the patch the read completes with success and
byte_len 65536 and rxe_comp.c:899 warns, with it both complete with a
fatal error.

Tested in arm64 QEMU with two rxe devices on a veth pair, with KASAN
and lockdep on and no report.
Found and written with the help of an AI coding assistant.

This is a resend as a new thread, as Leon asked: the first posting went
out in two parts a day apart.  The patches are unchanged.  The author
address is now my work address.
https://lore.kernel.org/r/20261220234734.16951-1-evanfengff@gmail.com

Yifan Feng (3):
  RDMA/rxe: Restart a read response whose first packet was not sent
  RDMA/rxe: Do not report success for a read whose data never arrived
  RDMA/rxe: Set a completion status on the remaining check_ack() errors

 drivers/infiniband/sw/rxe/rxe_comp.c | 17 +++++++++++++----
 drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
 2 files changed, 27 insertions(+), 12 deletions(-)


base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

