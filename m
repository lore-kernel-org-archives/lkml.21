Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235806;
	b=A+3sxZ4+TcqSdDKHH8dmXNA3RRu0xugqwYo9PGJGMlLI3jgaQHmbxbsVUFoKn2FoWpAE
	 PggH1QMtY10/YVAXX77HMnzA5G9OF5P2wuSeb0jViH7oFeFYwHvghuEsxs6AP8T0xePX7
	 FHN0q9vjhNxONKVz1T9maHjckVv2bRqe285NEQNIuebn3q0CQEuIAgqjs84P1Xorb0G8d
	 KELFuBtr1qEL4jYrTpwa42nRe1w5ZRtbn7c69zR0lgbPzUb9ITnPLxG9mcnkEwyCgTcMV
	 5vVWDpzGLXPA8ZDwsfXK1EAZkljHpdwYgEROOSD06w5VYsu0oFE96CKzsb+Sf3RrPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
	b=nyAjoDqsJkvjMOQXZbHajhJVHQWJhHMQ+YyvBxNqU6LQtcYOSPwKvPoXcJA0dm7mR7YC
	 S7xBa8C46CpfTMkJiLUVBWVtww7YGoixFZb9Xo/QYoq0cW9V+GgiGNSgn2pf+3aEZxS4r
	 MObIJ9P2eoVLDPKNkXIZwgM3PApG6TJjvOxjBM/oeDLl8hFBJhTSvmDOpj9Inu58p6P45
	 BXn6Us2BxKXSTufP/A+ZQZSW6ulG2iuWQbdZI1Q/bbnn9lnnUJ3MY6N7Apnk/U+qHVcyS
	 Ok+PU7S5ms/8f+IGUwrAmr1MjhU5ITsmRMqq3Rrsn5LsLIk5D5wCzgOTe5rq/be4myg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A94606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A94606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so3610081c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235805; x=1798840605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=avhoK2mqTEcrG0ByU2aDKEIaG3Dx4l/1CvxQFW1zytVEJeb2Yoy0pPbqVAZogVadaW
         Im1n2K1KJsqhQ9JwbD0uwliCaYswk2R/MjSC0IImnfvd0qBMiRfTEz+kGx/KM5hwuWuX
         pOyeW44Rjfq9idGmcHlSu/4dltmK1M+EXJIoMknh1RidgQOVevNSddgVfaFkZKMEa3Pc
         YkLCJgoXDw1xZ1J31JEoT8lUznzO5sJUzWK85ByYlKi2LQWdkOKA8yugEdXM+aaeftWi
         p+CKS0ssmdUV4hkuIluaqh3242Z12YtCtvsnBV1pBhrLkSiWzQepfm6i8iNA7bHN2RSL
         wefQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235805; x=1798840605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=0hnt0cnRuHHZ/DIwGtLqjMt3WjAeMa+jh0V+6FYH3AaMXmNS7xkRlCP1aRCn42vRdj
         5uRXSTuBx8EiWE8LILzdSjQW9af5AMzUiPyMIET1Ur+umBREg59Gqlzb11fe3CP5QmiV
         ouqDzo9uMr/dC7PiMYAPa0tRu5SFPppGNcQpOMHnDyoIeVfLsMUJZykKRFKSh9oExnPo
         oXHceV8kIJWKYPY45i4U+vxGm4/u5gdulwDLGufnzX5BUC4QCtxqiSCMIhP2Nmn26/5k
         T/et4AGVKxFJVrNKtmJPSFmnET+hEg85KUex9uotncbZFxTKMYnsvY0wlCzlvq9+/yyf
         BAGA==
X-Forwarded-Encrypted: i=1; AL+hErF61kBQPg69DONR1bKrnOyDy5EIwZ670oYJUEuxzjo+wwlznJOJtY6OirXuUP/kjr/upkxezEq8WsgNcxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWAaQi91vx89cVIqmEKSFudINQKgjrQwxRKyIax8xsZ7VAdQaL
	YIz2Dv92DXQXgIt2hEuIu1CZix24EhVsY9wtGb/a/AsuUHsmWgrCr49ad4zrUpro
X-Gm-Gg: AZFdTZfTZFEyp7Vhxrx48xF1qk9KijSWMeg/vvNkq7lt1mH84hHU0x76/C5HnqBlnRM
	XvVlsqh+HSKsLOEaGcczho4UFBkMbsSNBhSYMcc1SURL047rNAfw2q0BC3bg7yd8Xjx5gp1+OO/
	QJkbPSOM0QKz3WkSev8UVuKlDQHtPO3UMqch2n89vd77DzkXMrCjXr1N4ahIdcE4klnAU3hYlKu
	yEdRo38uq/5rX3nkbxxQmD4y8+4F3a6BHHHCLVHh1NIS7np+OOFnIWFKLor1bE9PS9rYXxcHM/U
	aOUiziXZBJX40EMDBAo1Sy3j679o4zEfRdJwPWHfBCQiFSbLQampQ490NGglpVoulxeLgCJrwKS
	P/friiWowuwPTQS7NQbXduLeyarwd1w5AWOJjPjacYCqSA4g6oL4NiSxltVEsPvU1kg8XTnVYk4
	yNoUW6kZoMWdRcoD+8j5T6dV49bcdSExXHqO2gTuunPSS8u5XHSTCyh7dv3rJk4PBt4R91GTgxq
	dSWWkWWdoMtvMjjRwvW9906hyz2Yv7W/TlNYzTw4kZYd181d3IO+utrlRZggNSicyB0Zwq7bscS
	ORUJ9SdUX5YD/UZxYrC/OsL9rYBDc7bpCL0aSOXF/acCvZakX7SaN1CCylRkQ23gyBS+pB/Ayfp
	W5sQdFc3aKdUXbzNOzaZe0NFTY8dFPEBetUl6Ww==
X-Received: by 2002:a05:701b:4518:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1c9b8c29e89mr12695182c88.19.1798235804119;
        Fri, 25 Dec 2026 13:56:44 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm59777685c88.3.2026.12.25.13.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:43 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 18:55:37 -0300
Message-ID: <ded9d2f6-2725-425f-8bf4-6f202cd6a2d6@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WRITE SAME without NDOB transfers one logical block from the initiator,
and target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. A WRITE SAME sent with no data-out
buffer (DMA_NONE) or with a data-in one (DMA_FROM_DEVICE) is accepted.
With UNMAP=1, sbc_execute_write_same_unmap() then discards the range
without looking at the data; with UNMAP=0, the backend replicates the
zero-filled buffer that core allocated for the data-in transfer.

Such a command also passes a Write Exclusive reservation as a read: the
non-holder check lets DMA_FROM_DEVICE commands through for registered and
unregistered non-holders. Reproduced on an iSCSI fileio LUN with
emulate_tpws=1, initiator A holding a Write Exclusive reservation over a
range it has written: from initiator B, registered or not, WRITE SAME(16)
and WRITE SAME(10) with UNMAP=1 and a 512-byte data-in buffer, and
WRITE SAME(16) with UNMAP=0 likewise, complete with GOOD and A reads the
range back as zeros.

Reject a WRITE SAME whose data direction is not DMA_TO_DEVICE with
INVALID FIELD IN COMMAND INFORMATION UNIT, the sense that
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
uses for the opposite mismatch. A WRITE SAME without UNMAP and without a
data buffer is already refused by the iblock and fileio backends, with
INVALID FIELD IN CDB.

UNMAP has the same gap for its parameter list. Sent with a non-zero
PARAMETER LIST LENGTH and no data-out buffer, it reaches
sbc_execute_unmap() with a data length of zero and completes with GOOD
without unmapping anything. Sent with a data-in buffer, the parameter
list is parsed from that buffer. Core zeroes the data-in buffer of a
non-data command before execution, and over tcm_loop such an UNMAP
unmapped nothing, but pages that a fabric passes through (vhost-scsi)
can be rewritten by their owner after that. Require DMA_TO_DEVICE for a
non-empty UNMAP parameter list as well. Both checks run while the CDB is
parsed, before core allocates or clears a data buffer for the command.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..c8443134d3 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,18 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB the initiator sends one logical block of data-out.
+	 * Reject a WRITE SAME that has no data-out buffer or presents it as
+	 * data-in: the UNMAP path below never looks at the data, so it would
+	 * discard blocks for a command that was not sent as a write, and the
+	 * write path would replicate a buffer that the initiator never filled.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE) {
+		pr_warn_ratelimited("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1041,6 +1053,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0

