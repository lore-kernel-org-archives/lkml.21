Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972371;
	b=J7phCSMZhm4Ti+CNvOCGCbdVQQGm22K3UqLayOrIZ2fOuXjlZA5JfT8VDTPVoO2mZxXk
	 dgqO1xA2JFrWUWT65UrZtwOrwg5OZbIDX6WtT/OdSKHsVhcCW4zBS1KWMN1u40EwsXoYy
	 XR0bSv0CHUGeeXJh7o/dYDGWPGurJuI4H/5oXVptaMaV6phNlNuER49tuUdXGI5lczsZp
	 U9ZazQNZtCbuBqOkjEAcFjzMVvnO+ItEYhj7P6JJ9af1dXAlG6R6mZ/pxtxbTHYXXtuNF
	 C/jbit7hZX6BiLLDd1OoqrhjG7CAEQJJBD1/QfkWHivzdTa99ewHL6kuAjnnAtb4d/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
	b=ZqIrCMRbr0ZDWta6wQtdQTyXqfrCYjlIr9QdgaTBwIe+OZFgx/5KTLyJO+iDFpu9imJK
	 1A6n40OKZhATBYeuetXQZJSuNEZuL+kAgbgXYgce2KlHqqTNLONO7T7q81Xl3AJzlXTHK
	 KlpHCD+Wx7T/9ed5hpz2fidJhBA2I/4djIRotpT9sKQNW5Mgmv3uZ5S/JCnZf8AJjlBdR
	 GV0jnEwVI5XUyHZrSBC75HnDSH5wwsFe7XtUgCHD21vwECameHMOD8oaM24JY5g3WDuv8
	 WlRyP2Oz9caoSIpf3CRJ2K4HA5rzdflY5+WpQ52LX88NGkDEtIdD0fym3eWWcNTk0FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ijnDQT/n";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCCD606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCCD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnDQT/n
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so744834a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972370; x=1798577170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=ijnDQT/nbcl6oiU3K+zWpXCAnsUnliw4C4QrNtjm2Xj6z69Jh45fGTChmx2BQOwUcH
         n+arcXRi0kKyY1bZtp+VJ7arCVTMXUtRA03vx0jhGF/wEmTLZY4XsntYX8IlP/Fm6rho
         EjqJM+JSyPRzjHhDyfWi9gVPq3I/QbKP4fwpYJjoxcD2xEXzQKmPXuex+MQ6yptbqVnW
         PYemxxeenJlOknchVOKC6YZf/P1mFsivI4gyX3/kRBsaVROzExnA/Dw/xUsX8eGbIs2f
         cldMzSAg6WhohyT/1FnWTEtGqWUGJz3fKZlpPiVsh6XWFX8E6zv+slXIVd49LSy8QWOV
         AZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972370; x=1798577170;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=ZjUZYvv5VAsimrAE6s2BvtLo3OcQAyLxpfgjZPqrRAZ94Xaporp5S4fXiTUmAMiwIW
         g6/V9K12R0K+FqbzHy0y+Gm5KvMQtYFHwEFdDOln7I4iWw/Q7GDkD/8wxpYt6J2d/mp7
         3af9MhLY4bp1nw6LHOTaa8NveH1QOpVtx9AuYM+50K6Ce9zsQAf4mvTQmlhCGIV9iDgk
         3MLAmQiLTrzRbCGRv9gDVXSYGA4kvPl3598TlfcKxwZTcTXzINF3b0GrWvkB0Jdy2mXA
         JFz3yLbV99werWLM2vJb02AORi8PPqXbQyweYQptoAaMs3hO9XIPjPkRq66Ao6qiUUWZ
         1LcQ==
X-Forwarded-Encrypted: i=1; AL+hErGl07nJUMw07xU/QYNgVkli76vyPhH3+N1icFpQxDhrTZVWyx2ICGedofJt/yKjaVtfhB55zVA2oYtRrZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7LKDr4WlIf5RJPFraqC2DQHIQo8KRYidR1JBIlrhYUXpsfSHf
	eVv0dGQma5lqgz07qBKhQ5ZX4JGgtOqfkl0soD7CZ81jRP8kncMBh2at
X-Gm-Gg: AZFdTZeMjDiLt2cV6e+j2A5V58yZ1wy3nOf1JIJs6VhB+IXyAmkfpHUbHAr/89oc0fu
	wrKYHR12+udOP9A9rrVxjI9cksmEwCNuDnTVVP5b+S7nFDWCJZtE5YIfppW+5QqbLyce8eZQZsI
	dPjps+agicKI6a1nZ95upIuSUq1sgUV0cvjk12CWb2KL4IDIFs1Y48w2OOA/fFt9LjIyufRguAy
	0uTICNFTZD2tXrZsz0beXxkBb1pobB0Rq5eLGXc+Y6KOxYsD/Ik7xhYbwczAR6cl0VRtL8/WZ3C
	m1b4CtPXI+2dsPKCqUL+r3AAGxJ7ObK/rfSLsBcaV9Y9ezydpo0+TGMpFqtCdJ2pV0r942VT/9T
	gQ+zDeZOEI7ldPtKMQH14eSRM+/xzWaewaaJQmAgO7A9osno7upY9DKw/qVdub79WM1I6O5SeaS
	9NLfzmkES7S1cl1ipdFfjuEaii+icnnJiIwgIBOgud718G1ZK15eWbwtGvhtuqnFuSnpJj4zw+o
	dpMum2NnL3WTWY8sEVNxOmzqlvtxUgbvBr1x3Wa0mIll3MEFq34w9Ascf6M5XEd/yiFMSKDbDkK
	8+XFnTE1UcbxC4pEkFlaIEJNP5UhMiVEeWwbIaX3I+CxBpzrxu7LVtCoSQDuVuNU1c7AvldE8gu
	mARBUfSevF9gSftZM+FnaPdxtx6GjmqukZDjoKP0=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr2088417a91.4.1797972370291;
        Tue, 22 Dec 2026 12:46:10 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm17271962a91.12.2026.12.22.12.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:09 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
Date: Tue, 22 Dec 2026 17:45:06 -0300
Message-ID: <3a55c949-fc4d-4059-bcb1-0e1299eb3858@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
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

Commit 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION
RESOURCES") made the PERSISTENT RESERVE OUT registration paths return
TCM_INSUFFICIENT_REGISTRATION_RESOURCES and added an entry for it to
sense_info_table[] (ILLEGAL REQUEST, ASC/ASCQ 55h/04h), but it did not
add the new reason to the switch in transport_generic_request_failure().

The reason therefore takes the default branch, which logs "Unknown
transport error for CDB 0x5f: 29" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE. A REGISTER, REGISTER AND IGNORE EXISTING
KEY or REGISTER AND MOVE that fails for lack of resources completes with
ILLEGAL REQUEST / INVALID COMMAND OPERATION CODE, telling the initiator
that PERSISTENT RESERVE OUT is not supported at all. Before that commit
these paths returned reasons that were in the switch.

Add the reason to the list of sense reasons that are sent as is.

Fixes: 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION RESOURCES")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..1d83388953 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2129,6 +2129,7 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_TG_PT_UNAVAILABLE:
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
+	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

