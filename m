Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983211;
	b=KAoGC8SnxpRWIxcsfqyLDo7JCLvaXv0X35npmGI1V44lrNQE3b9feaP1+Wc+lAfTGOtP
	 3jjwfIl6TOEInb8oyvfCpT3Lg/HIG49zguZqUaE0e1aaHc8uQxCUO2mcNNrMBGqtYGGnY
	 AG4sl9NI4xZVvdGk4IsqSEotlN9AxNG1iPNrWOBy5QOAdnvQj66y4TobK6ZMNXVidpXtC
	 CF22j8oQJGH2SThN3SwjeFiKIEu3Dnjhl9iatBWXOyd6L4R6idZbkXkCEGPCP38H/zYGR
	 Fq8ANAkrRotO0i0lX7PQRIaSgOb+xtOe7nKYzHyNZjvwluL9n81oWZpC32ujuXU979w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
	b=L+wzjj1s/+Pvc0fOI01uAAVOnhckbnqBC69Q+sW78h1H17w0KPYToT6GXaFjj0p3CuBY
	 6UTUf+FQW19Zbjbj3IuTSfOP1DrykYjRImK460v6e+4+DJngA/LLnoQmVezhFb7GYSpuZ
	 XIydlLBU3dZSUZqcd2i8LsMPzLDw6zfY3OgLu2PcXQaFVO83t9zfwjJNtPSB2OXRDtbsK
	 k7dso13q1k6MBZXG8ACEtgzFQ7oojzXJd0l8WEwmc2LsQGC9gZ4Ltj5qIqqVItsXeZhtu
	 eV3+IFBM4EZLfLod0NRhamfe7gAZx9DYDF2ZGu2mkGOn202ABz3TCBe8IGQKqPdu4ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131AF606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131AF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1404320eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983210; x=1798588010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=sBuqGJRmaLBQG4huGNfYU50C+reJcfMjA5z9scxs9iSDkUsN03Gw7+lUMlBzNqo7Lm
         MV0d/f3ip9FNTRymZI3Uggr+sX8OAP4v9mwiO0mv13NI1c75TfRBEb6KgdL6RW2ZIR1r
         Pur6VjFKCyjFT3fIf+YXhYP3/n7uvz8cIx6fUgU5IV5FRRxL6Ate/wbgRz2sH2uep+jH
         8IMUx8KH14HYC/gjP4DbDVb+LzmS1QNOzM/MGrMsvVcgIAAhXu71W/F0kW4omJsOyHL6
         KgCrvW+1OC/36J/S2WwTaunxFEyiT+X1eKSjlFYpwFTGv0jZle5sDaKiSMTKMmZlC6zH
         ru8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983210; x=1798588010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=HWiKsS6uMmzN3R9P2Ez1R8qW0JP+gIsJZpmtAn/Uv+RPrOmEFMhZsD8QOL1+Kf7xOO
         04t+nuckL09RnWEVwXCU7UIIjnV3NQBmlxuiMbEQImbLZNGqd58ls+0ma29UlEPwKr+z
         kIkY9AxwmZMYdi6NtcCEE3VbxqsWkaGcOLBsogn7K9z+rVIZV95lEktnIZXovTtlW0Rq
         OQYC8t5BeJrT2NCwyGKwfgJVR6xN/aeVXxFGbUZiQ4f89kcFF2sDnnSEYuv1skwPtaIa
         i1NlfyTWpmwJ+sE0loty2YmIHym3earZz4Q2mLLv11q56/CBr3rHy41FTS7ecsEGA1jZ
         hQKg==
X-Forwarded-Encrypted: i=1; AL+hErE361Ed6dXYC5G/nQ2DxW5etYaSJ976sNrhcNpHW4tHE1Grd0S3PbiSb4ZDv+qEsuQvBe7wHKqjFZLxEko=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHOmvGkoj3Kvqhsc33V6eJeObDYeU2h7FlTq+e08emomZYSNYN
	iXYgirPe/qr8YoSx9vIJvJwkdv29LxShkAXdI689Wt5V+sW39rrzlywW6OZJSBlAnFM=
X-Gm-Gg: AZFdTZc6p5fxHLM+Vgn5Lu6ToVQ2hekuoaqwu28KlUnWxUyRHZPa3EuiWol0E0liAsn
	eLyzLWQaDzHo1mbSElcJOYxzqUmesi5GAh3fHN0kmIuMOAvquKUwZkbM58w57EJaydjNJ1kS9TV
	bXYA3V9SEgd+gHfcTlSWISSMm5QV4SyLhYx1FVpH2VSp0J4xsmBSEqcUAMhdHy9/zq2y30a7dZq
	HYX1b+AlkutwIOljV6yRbw4eD4lwPaMXJOJLbl+WW6cezESwKqjiswy0ukDksP33nrEsh0ak6AZ
	cLUZFKiAzH/WDUS52CimogLI5DfQoHE2XAXblElWML7B9oFAjZ2Or/NfhUu7BcfmPREOq1y3w0I
	mivaKwgbCzvJO9bf6AiVpc/ZFlAeh5G43vgp99k1vvpetiZAzxQOzeUHsoKcWwsJWr6LVbNZShh
	0rg+jBoz4Xv2TTH3zUfAuT1NdfTicp56ur2p6uaFY1zD945oXmJqaG4eVeX+HluKN8jbHKLjaVf
	HbFfKwxE4HjPa4qyNN0cmjZHSKNXyh12IA8y80OCePsAEGQkm5cpR0GmxVLhSf1J+qcZbeDyd9v
	uRoRkcCXQgiVtDKqgWAUiNE/YD0iaLbtIifXtu5XmxEp6FSfQzYrTGxHH+R2Quu44W+m/DUUYbI
	dc1wXjCWUhHuH5B32DA==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr4942160eec.32.1797983210245;
        Tue, 22 Dec 2026 15:46:50 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm38428453eec.19.2026.12.22.15.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:49 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED sense
Date: Tue, 22 Dec 2026 20:44:56 -0300
Message-ID: <d95fde30-51f1-495c-80ad-ccb1a13c63aa@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

transport_generic_request_failure() sends a sense reason as is only if
it is listed in its switch statement. Any other reason takes the default
branch, which logs "Unknown transport error" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE (ILLEGAL REQUEST, INVALID COMMAND OPERATION
CODE).

Two reasons that have an entry in sense_detail_table[] reach this
function without being in the switch:

- TCM_INCORRECT_AMOUNT_OF_DATA, returned by rd_execute_rw() when the
  data scatterlist is shorter than the transfer length (ABORTED COMMAND,
  ASC/ASCQ 0Ch/0Dh).
- TCM_SNACK_REJECTED, passed by tcm_qla2xxx when a Sequence
  Retransmission Request for a command waiting for data-out fails
  (ABORTED COMMAND, ASC/ASCQ 11h/13h).

In both cases the initiator is told that an opcode it has used before is
not supported, instead of an ABORTED COMMAND it can retry.

Add both reasons to the list of reasons that are sent as is.

Fixes: bbf344e54ed9 ("target_core_rd: break out unterminated loop during copy")
Fixes: c7bd85a7b9c5 ("scsi: qla2xxx: target: Add back SRR support")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 1d83388953..aa3c1a330c 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2130,6 +2130,8 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
 	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
+	case TCM_INCORRECT_AMOUNT_OF_DATA:
+	case TCM_SNACK_REJECTED:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

