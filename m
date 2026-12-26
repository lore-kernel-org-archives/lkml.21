Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245594;
	b=hkrfHyonzPbbnCxc8hvzEzotCQW2MePqJlM8PafZ9ug9yXULDFOuTvkVNLp3uDnSFOg9
	 wUOtd2G6xdF8KXC6MNoLC2pEu8SI/LB+g1DIwnScWGFacilu/20ZBAM84f8OGmf2t2GZF
	 QElUrwApkDfgyzMDpcTsl4kGdkB+OTpD0xDExNspb3zTbCWCxzCWVNtWb0OrKqFYGx96a
	 WSN91D+kPLsVJDOt7KtTQxxrCFo57ByIf30vdSvnd3fmu9OAdQ9abfBJd+YYiiLC+9n/G
	 N0yfYlyKD+9wi44n/QMb3fVzePl6MgoANDwO/hDnRGhjWT0GHO6IckB4PByhVwOl10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
	b=sj3Wx+O2YLYv135GgSxX+JpImAQjzzD8DVX8lL4usqrAHiY+//zoYU+8ZiOmmQxlBg8P
	 5zXOhZq05L00Jw61yHODSc6GlLcoMqWHc/xunPhAjKnzxi3YXejSN8k8yrkyH56jq0m6e
	 ttAGue65DoOvsyKacNx0rZ3UgaJqnzUUNTKxHcAq1aCisEHLZ5Phf6za/URw4G6gH0zZP
	 suaGdzTP0ZJ8xyDugzJUSQHU+DyEPcE4p+DJ3CyySW7qwLKsMmoB5Kj0KOS22wrNoY9CT
	 hqLwUej4ijk3IN3FCLarub6EjCf5vFSZtlVlTUiZjLQmJ/uQTQV2YfapXwc6XtVwCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86646606A323
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86646606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso7959156eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245594; x=1798850394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=H2mYXzfaQSueieczhP4UrgQmaaaCDr8P0eqZbTWJJsuYL57Myd+KZFZh7zQXRypIBu
         KvwDEgOqNP+BtQb6vbb1g+JHiPz9kAGdFU3Hwb7FdshbYVgaZLtxwvP8J9bfaNfo31Ks
         /VC1Dmy5CvA9uvodL00nvogfwYt0MvrOsIgBqOpDfykB41K8F0iave0wKEsRQcWADPT3
         LQZpkfPZepqvMStMvEk8w/R/b5KkYAhFcUcXPE+saFBOw/TkKTupU7JL+JwVUJ5H/rXN
         Zaz94dofAiGMVupztayxCP4l9r8uRsWpnopD+n1aLH7zjfCToKER64nLw0sFz4NlRI+Q
         iGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245594; x=1798850394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=xLCrCeVcSI74F6/Y2XIwlCdtJxeR1ksqC6DL5dyRbgoTCwu0xrkcde7xB9tEdk8CT2
         ANeINTfgJp5gH/xYb7kvAvK5JluyrcCHYFINv/j2NqqM46WjYZA6FfgRrUfg022zIqqe
         RKOQukP5oscwpvH17ZM47BEHeBilw3Uq1S7GMjtvQ+i3vFMonVSN/pzlSNf+ss43PWUD
         oy206PfWixZt7ds3U4SzvyRLdPxpBWEhoDucpH0q2ydypJ5hxdVcUeMCvMbmQ2s1iMTD
         CXdo2e/PdR/m/jxvOJpX4RCu/OpLDdjH3MViTwl58C2aUN7/MWFGVW3l98mL/b99GXGh
         yl3w==
X-Forwarded-Encrypted: i=1; AL+hErFdzrMM/d2PxlcjcJm+v2G0pY3xj6hE1j5Y9ck3oY8NHTFDEkBq3UFMsxdphsw7MqDlAigvLLh0syNBhWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrozX9wRswojg235QVwd7P85voDbf9u3QCJnOm/Gxr9Ec2ktql
	vgNSlu3onjuIAw1FwC5lSBW9g5svK3WfRN7lZy3Q1xrQcheYWG+10VSz
X-Gm-Gg: AZFdTZc2FRb2So2KGHmrQ7x2RiKycnSbbuvZubaAV6ybX4h9DL1Xb8tN+iL946fKReK
	8C7K+pK2qjH97GoxRtYlNsU5QubybDm7xhsgNFj2cYOFMPDMBDAv8XmUGrFUVX5hPffoq66OlGz
	9JWsfrwu9JCDsy1mwt4eV8FnfkWiBS7a16NVLv+gbasMmnoGPY3MmzA/TlAAU1RMTxXrWwf7gb4
	xLkP4w3MDkHV6WB/klCyxGvmSDbsJrWhC/EJt+xmQ/ncoT7iN6dvlI6Vm+AUHXafqUcIISmUDag
	McTqXSJbSqHzIh7QM+Y07QuO+2jJU47NBfvWEL2O1eWtjM0BgoB+UkBrOgdLIjW2YHbxs70joMa
	Gl//tYSLQbE6DmgLy9T458N80TYMAYS3AERWpYTvahMt/MvU8SKldU6+H2TLPfbU1d/Nmi11cTm
	aKL8zVx0WVWlKULEchPOkhPo8p3jmI0Whj7g9kPjz24k4uRBMhGN+eWoKUmO5FmufSDUMbaQzIn
	NEEstrofqmSZxFeI0iyj2ghtNl5HkoWJXp+4olyrxD2QbMEIUDjhFNzbWdZB31n3kgtDsL1ngJs
	PG3XARSVby/1Rg8I8jmch609Uc0x76sdjS3gI7jaF61pLgIcXx2+jfFgY2fD5zypnRLMsxBijuF
	PG/Y6jdsTsMbDT4uK44Bwd8Uzc/kPSQe4497diLI=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr18659223eec.25.1798245593604;
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42152627eec.15.2026.12.25.16.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 2/4] scsi: target: sbc: Reject UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:38:19 -0300
Message-ID: <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

UNMAP takes its parameter list from a data-out buffer, and
target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. An UNMAP with a non-zero PARAMETER
LIST LENGTH is accepted with any data direction:

- Sent with no buffer (DMA_NONE, e.g. iSCSI with an expected data
  transfer length of 0), it reaches sbc_execute_unmap() with a data
  length of zero and completes with GOOD without unmapping anything.
- Sent with a data-in buffer, the parameter list is parsed from that
  buffer. Core zeroes the data-in buffer of a non-data command before
  execution, and over tcm_loop such an UNMAP unmapped nothing, but pages
  that a fabric passes through (vhost-scsi) can be rewritten by their
  owner after that. The command also passes a Write Exclusive
  reservation as a read.

Reject such an UNMAP with INVALID FIELD IN COMMAND INFORMATION UNIT, as
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
does for the opposite mismatch. Check while the CDB is parsed, before
core allocates or clears a data buffer for the command.

Sujal Tuladhar's "scsi: target: sbc: Reject WRITE SAME without a
data-out buffer" makes the same check for WRITE SAME:
https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index 48a9d98ab7..0cc04bc64a 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -1049,6 +1049,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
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

