Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810461;
	b=XCkEkjvH8YQ5E0oyLSJactG84cen2lZBT3SVrzArCtvAMKfzFdCAUYKkOuQUq6UJMps+
	 GE3gJ7aRWqJYPRfXe1kle/R3UEHGLqht8HlxuyktHiRIZf7M+F2gyXxPw9adqfNWA5nMc
	 XJXEP7jeZbMxzhSBS5uuTD13ly7sOixX6Ty3no0KT2sjdB67JUkeyWaucR4Yzwor/Mp8C
	 mNjfZg+6o7jIGd8tOcwiAX2czzIc6Tg+gms/uI3YahTZVY+7vnKETJDeAfdZ89E8Zeqzu
	 J4yF/Ml5CXJ8EFUithvvbynGTjQwt49gsBJx03G0TejJGE/EZstC5IemMGKvuQUolyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
	b=tHZJYII8nNVuukgtSZjbShhLJzFlMECer3EE4zjxc8ldds9i7VHVS5Hc1q/aLThDw1Ja
	 oxS3SPXRnYg0BzH90ObGMOaVlaOnJe1bJ4BmvoF0vzGpdJQKcHAxcpnOpUUUNlZMLHGVu
	 G9enB/Ma9BWmBcRHIq5vMpCm+ldAHXwzOT+Fv98287HDfJxivLXVHF6b44V35QpuhhIxC
	 EpGQE2lkOx4KMNxmO/BPlV6Pfkkmtb/3lzOcsm26I8e1rKOGhMHnrHg1eb+tGNLbmmsvh
	 1fw7vZQm5C6bmb8/vUMCRzq2wpz2mZ2r9+yOVf2fOjblBX6FRBWNcFTD1NLLtDaQfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjK2j2pt;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AEE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9AEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjK2j2pt
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9545d18b1bdso20369785a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810460; x=1798415260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
        b=hjK2j2ptVFVWClrY+ivk2KJbcMSWt7exVA3YtF+UeHjAovYzt9iznWG9sshMzJImdq
         E7MzDGSeNrVCYn5No2Et0Hg9Fb/DsEGHcqxoHWuhiT+3dEmXj1lfKlmvmgbdObFsy7L+
         ZRUD/waZVV/iJMD1B973unJCCOknThmtinX5EEgJM5rqJ4E6Jp0YIgtWZyOPLPNB2iBy
         uzatEOLeo7YU167rdhaRlYqfzQpd72JZFZ4hh8EwY8DRNAF5TpjHGeI//SysSjn3Txdd
         Pgz0KrcPefw+IGcOf8LOw6OBM2l8BSoi5XLShh2T9mXP471ru2HAxJJqzijHX4zaOzXZ
         rgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810460; x=1798415260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
        b=KdT1YcQkpQjIB8fVJJNpRIlERsAcyPz1SAbpkaRWMMppKI2EAlLqzWhmITTaJD6XId
         UVnCbcETtiRWhic3K+YGalqxvAleoeHjwpo4OgPDDSUI3tNe5ck8d5kL2nAlb60xEEYd
         byXbnc+DLwwg30c9SCwsg2JyHjUEEmigMepmMuGjPbJMJEQn1gTUF0u1vZUpOd86lYt3
         E+eBWqhM0lgdQqrv05MzqqffZ44xtH+cy7dnoeNo1D5yhieVXrSsu/zMnuxM826zhB01
         5BGxADV4JA7UlyisQekqeFg+QxLyfwMIp2oA12ljn/LmE38LC7Xal8uVpesG/mXqr4HB
         GnEg==
X-Forwarded-Encrypted: i=1; AL+hErGA3pEPdbALyuUXoJ5lnA3eOf0vM9nj+splyNr2AM8MPlWkTZXdNoYWhZas/foMQJYKFtF+Rham2BFDdcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFopzPT7i25Gl5kB4qumqlUEZ16vk6Hzo0fCgwjpf0zb6YRydCC
	vLOsyHj22RxSrt6WNr8mUP9boMbh4OyI6IraU9CieJYj7LLln4VjtyoB
X-Gm-Gg: AZFdTZddaVZq494v74fkV9+R4ieSZDjyOu8K8uWofydmjl9vQfhdtpfYPj4Y/MasVrf
	h6Y2tI19vjTYZPXXTo7gmc4NAP5PcXH+jdaEj32TMW+pZmCkDWuSDd5XacU1wm03edCFIKBPFM4
	odaVd/7hCa0+AZggqo0de4NAP1CK8nXHmvhSZrh2ioNBaiTPL81xUMX5oEhHfMJCWOhKXTV9iSh
	7tQvyKgOONz3Jl9zRMl1KakiESTPBxDeZuCvkTT5lwunD8WJiYkzEcSOg9wb01kuQnkhfU+KeUo
	A/k1vl/aPG/wfSkx+UVC1DB2MWcenIT2PAATeMtEszhY3myEWXzES0ZYQo5sOGqTALKzOUnL5Wi
	R04/5R3VACauExCIMuHBSYHBNK/BUvzqEs5GZWChxENlrYHW9uOsFxffL0kHYsKgyE3qLl9Kj9b
	OgrY+1Bhkv5Fyoc7JFHmFOw/zHiNs2cjCsLS3ir6OcKwedHi7JxZkxW3yQI7T1PngcIHYO2Dv9D
	EbzqqyDolyqLKPGk/fY8xxwmXRfGjQwsfylBMFcDQRsuIt8PccpDmdQNEH1XzDILr49AfjRcUUi
	4rDC18y1Xc5KbJclS0rzeyc0hnTzsB7T4TQJqcWg8TMNuZSlhjHaIpo6F7IYJSkAYORNMV9ZWsf
	tGYVjFs48J8g3jqlt49Wn3oTuTBM5r0Xpkxy5MbMBQVOfXKmBwL0jfT1V7w==
X-Received: by 2002:a05:620a:17a4:b0:954:10e9:d9b0 with SMTP id af79cd13be357-95410e9dbb5mr307723285a.23.1797810459653;
        Sun, 20 Dec 2026 15:47:39 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm426563085a.13.2026.12.20.15.47.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 15:47:39 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Sun, 20 Dec 2026 15:47:31 -0800
Message-Id: <20261220234734.16951-1-evanfengff@gmail.com>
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

