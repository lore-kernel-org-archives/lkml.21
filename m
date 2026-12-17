Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533883;
	b=NS9dqDUosyryDnPH92nBXpmGk/e1mWTlUhyAc5EK+VO9/W9KUvaCamIo0xlSGPmQcSMm
	 iDgHz5uc0H5EHNEZkL2ysiiB6q/YKci5cfAA8MrzAY3cBjZOzqZD43Os3YAVzGGOiSq4S
	 5gn8qtQ347hHr4E3BolGb+5JiE4QENHWytcYlMQxHTYSsquLp3mNq0pSnDzufLygLST1G
	 LwtJRJ1t7zlW9hACc9WhTWrxsMCzZlB7dTnnJsrqi9ADygYYOLWYlVv+RQ82Fdxrea+wF
	 dOC6O+Dw6GKsT+sO+Y4xB/kKeHhOwrrhCQhdq7Dtqe/XvsKAmu+TTUNFlYcsN8oLWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
	b=U9gBY+l4Gd+4Xb7S2cDWC0A1Z340n5cABrh8GReamE0xYH3+EOHIGWhCXDTD//BBMsz6
	 2hxQqDBaPBbF0WmyMFF6eLlQj5S+Lb7zJ+v4J7//7QiuNF9JwDppgzeQTFDc4JdMgbUla
	 sJBPDZcWOdGD8zYyvJYvKQHbgOQXUG/sc8ubN6Fv5m32oLHpB9aQ/AUGwhMj3A5tR8hpP
	 6X8IfOBdK/v/vg+URPlOFqaQ9Nl2FeIKRcGU5ceBq2maJzsPK2nSldW3YLdL7yKXvQbl3
	 9QqxjPRnUA/wl5EqhUDHG9U78lDygiS4vjjo/psGnC7SfpnydPoAg0txZM/uM8Q1Gig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h165REYq;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E81606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E81606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h165REYq
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so317179685a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533882; x=1798138682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
        b=h165REYqAbZtWFn1Ae1D9MRfnE2dmJzXLe4cu/1YgnAQNAYmKhqUfTpfmAIuJPmr47
         IRPRZl/mGKTMc7SHo8fBRwFZHmAzNjPQzC2R3MQR+A8xlbqsqKQ9f5zC8V/Emga4E/Wj
         ueB7JDeCp06an2dc788Kcxccm05b6Susc1Bsc3rzkdkvxuHyZghNgcrUi9ONZh846Enr
         +XB8WtTQ+Wp5tQWef3dAwSeuLxtmMMd11tZOeOExj0cycPb0PICMQFilBz3KvRMOovzH
         K29ZEgxeySKkWiGiMqMR2H5y2wFnvrEc/gLoQ2saJUYygolXKSGdLmOnmJGz83aDZZNX
         MlIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533882; x=1798138682;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
        b=PzIYf8QCrP2phwEdbgadMkYFMFh66gM8oArMKNSq2L9NAY8ftm9tB0874um4DeejLK
         3LmrND/2cNl7niZYn6WClQ8H316+kemV6KnFVtvpVES+WaJ9RZNTlM2y6O1vRpHf8IaQ
         Dh3zeENb8fyeCKy/fMSbKoaiJlhu2ZQIDzH74hgQ0FexUJYPi/V0JoUYJh/J77qiIRqM
         uHRRgHSzkZT5SdI+X4c7FQUxrTH+dt/0phSfmpijV8K2poRDDLs3GZDtISL952gZc5xi
         zbyky5xxpmuJ4a7nG6hgBlcG2urFiDnbo8egx7ID9z3k29xS8XNo1MYFC/OR0cZ9nGnJ
         KH3w==
X-Forwarded-Encrypted: i=1; AL+hErHxQuZXZzKA5OzLtyirAQje/1B0U++01OVb8OIBe/kfQCLYx13JiS51qY+ELX7sIZ9r6jz14+yQHYVXecY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFumqy+3gW0zwdX4zfaDfA/eFx1GoYnWHGzNWS7F5lRCuSHzZmv
	j+jfNIiNEdu71KJnvLoxNiPUPKoT3yTWfUlnP2VrUF3PHGwJQ3PRzEZ6cVu3kgXFpCcRGESJQU8
	CEIXHYz6Ng09rQ6fy5nOTjw==
X-Received: from qkntr14.prod.google.com ([2002:a05:620a:2d8e:b0:94c:8dca:a13f])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr512182085a.23.1797533880111;
 Thu, 17 Dec 2026 10:58:00 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:54 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185756.3837321-1-madhavadas@google.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: Handle composite error masks and
 retry -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series improves UCSI error handling and transient CC
communication error recovery in drivers/usb/typec/ucsi/ucsi.c:

1. Handle GET_ERROR_STATUS Error Information as a 16-bit bitmask rather
   than a single scalar value in ucsi_read_error(), so composite error
   codes reported by a PPM (such as UCSI_ERROR_OVERCURRENT |
   UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90) log each active condition,
   return the appropriate errno (-ECOMM), and log zero/unknown error
   bits at the end instead of falling through to "unknown error" and
   -EIO.
2. Retry partner polling tasks in ucsi_poll_worker() when a callback
   fails with -ECOMM, capped at UCSI_ECOMM_RETRIES (3) and paced with at
   least HZ delay to bound lock contention on persistent errors. Also
   mark queued partner_tasks stale in ucsi_unregister_partner() so stale
   retries cannot fire against a newly connected partner, preserve
   cached connector state across failed reads via temporary buffers in
   ucsi_get_connector_status(), ucsi_get_src_pdos(), and
   ucsi_check_connector_capability(), defer publishing 0 alternate modes
   until no non-stale ucsi_check_altmodes() retries remain, and suppress
   dev_err() for -ECOMM alongside -ETIMEDOUT in ucsi_read_pdos() and
   ucsi_check_altmodes().

Changes in v3:
- Patch 1: Unchanged.
- Patch 2:
  - Keep ucsi_register_partner_pdos() and ucsi_check_cable() unchanged
    to avoid single-role PDO re-queries on power events, doubled 10s
    -ETIMEDOUT stalls on passive non-eMarked cables, and SOP' plug
    altmode retry issues.
  - Mark queued con->partner_tasks stale in ucsi_unregister_partner()
    under con->lock so delayed retries from a disconnected partner are
    dropped even across rapid unplug/replug.
- Link to v2: https://lore.kernel.org/linux-usb/20261217062650.2954177-1-madhavadas@google.com/
- Link to v1: https://lore.kernel.org/linux-usb/20261217055646.2906771-1-madhavadas@google.com/

Testing and tooling notes:
- Verified with scripts/checkpatch.pl --strict and W=1 compilation of
  drivers/usb/typec/ucsi/ucsi.o.
- Drafted with AI coding assistance (Google Gemini) for patch
  implementation, changelog drafting, and build/checkpatch verification.

Madhavadas Pottekkat (2):
  usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
  usb: typec: ucsi: Retry partner tasks on -ECOMM

 drivers/usb/typec/ucsi/ucsi.c | 162 ++++++++++++++++++++++++----------
 1 file changed, 115 insertions(+), 47 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

