Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983203;
	b=y/cJMyeEuqNGZLKWo8vruB7gOhw2RF94eKdolmcIFTnjoxa/6dQbx5uzqTN/2g0sZfJi
	 ICxRFAzastKb3GZ5kysUN+RCACW2e8LHUNt2tYCbtCb81nCE3VPBzlEcN6jcXqTp/yXbP
	 R9etFZ1pQ2PvsIZqImzpm7xzy8BT2ZsCKv0qjuzG9XR15LZ5LIcPj8ItCoK2ZqaK+Z60w
	 d/ai3//LYqJWKK4KSPC+Rc62xI+Aky7rXzbEVm6drdh6ij5XHHbSQlhK5pH7SFstnJL7G
	 O3B++7YAda53h6XHXsna8OB1pwgRyyqhJ72+yJ8YaSOuF2TVnN50o4i3fiRBPXdpA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
	b=cmyLZ2XU6pnbI5SF6i2zJQH3lFkVYFfQu6niA5UDBea6KxQ67wOt1mHXwKf7cmBUiTTz
	 lKbQLmp/4b9ZcT/wemQY4hepXmSpkqADeR/Dv/A3/Yv6nsor/ApqkqYuD7AKm5+Ms4itb
	 5UYtuGQGGoKAJKyaK0zl5KiNWPoMXv7C6VSH6MQS8heQfyytC5yisFR8S7f+v/xILk6mq
	 xggiGsp/UmoCUV33UE4ECEDTJ14dciSUoo2LIj5oqNQdmhGth0EfTPHiQJyqR0W/cJY0j
	 rGcuBrf+PJsXQjchm4wCg/Qp1j4tH2h8AU/zwQOSl5ihE9LGYDzdaxGGBi3nEDw7rHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A954606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A954606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so2123529eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983203; x=1798588003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=jWyLGXJrX2bJrJpQTHLZ7kRtt/rZaeRINEzEm6/igI8QppSq3yjhU7D9X8wpd7ycNb
         Eoqdn7OeL5TycxCQ4EH36qDHKlLDiFj4Wqlp/Q9DLfdAFjeitJSWYTELkJ2ZJu6gG81r
         WptjGGluiXdy7rcELNE+8xOXJbWlxvqq1rmHInwdaGFu8sIXNk2Mv3usJXR6xqmb0e0q
         iK/CFzcj3V3aT1c3go70U48nwJhion2zAblUWoGsX9FbYvYQ8vN0V8IVzRK7iUMK8d5n
         MPMQGq2rUWmdRBKebP3MLO9iXpFOo3LR7CtvVPqW9Y2czMeJD+qIPD1syelx1wk2ivw9
         1kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983203; x=1798588003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=sH4BY6Rj0riRxNY/CpMWN/TD2/vcEmaN574HW2zg8yD59vZug8jP1wiZ7Vi2/poDSr
         /G03BRuXfCHJuLxaqZoX519RKFC5rjb7gK2LhUT472qdQmomsGk3ueHWaVZsPGov1QmO
         k8fwLtjMT9510yHhFx5HJ3ffz42o6bSnZ5GTBGGal6envLHxR87BcH33rFVr1AW7QlNI
         uTGOkArA9QN1mNG81pBQjspuxiCXYhffisHt+Vul9oqIcRBBRFXd3KPnuFPDmafIY81x
         btEWq7oPR5SRNVg0Putz+DJ5yzOP3fwsFvbwC/Xck9e2hp+CwXFg4GslW2G3eWVAjVdW
         TpQw==
X-Forwarded-Encrypted: i=1; AL+hErFP8HvusCnHUhFBSowLbKD1jeX/PvDQ9HNCwktJT9GbL1z7O/2ZNot6y8qXuDjojUQDdPGy+av3zC6V0As=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF2XK7ww0SNx6ZnXF3jRDtjlmG9Y9d65ADZCx7QZtLO3E77/qP
	ymS3D82A6XoJfE3PQNfeo6b9tnPMW8atr59TpLQfinYjelFNYP7jklsB
X-Gm-Gg: AZFdTZfB15pwEQ2GlY1XXB2Dlo+SB/b416+jWQR2kfuQd18UQ9z1/Pjac8LutZTzz9m
	9/tg0EaMM7LCo0VDy3oQX8Srd3R/RxnkMqF0QTbUxl6CxNiHJ1HXyUmO1b9wVLyHUsY5265tYBl
	df0JN8S6gYY5Vf1yrxvGZhRapy8cxapVXsL2SiIqo6guJGghVC9qqGszfqTs9s9+7wpI04XdPDl
	XzrjCfmTfs0HU/O3xXz5Bk7tT8oothCi/tpOeM8z8lruDT5QuF5oMUrBJiwyqJgykq4V9eAeUK4
	RaS3XIdXXUs8zde3t6XCBsgpBt3hyGWdSZ76qEA1cu+WsXaYYBoldAWnAqIQVhmd29i/oO6G/PL
	9qiyTpF7zLvIeFoRuit8jveJZodiy6vGjX0EuYCWwKzTDm2AFwn6djL6blF9j87bxV7urZii9bv
	iM2hS5WnXK2ME9g4NwxZ9rj7D1CuKhNiaai8k5fkO0VE4EJEy9MzzY5J3T9lLHqwQvI8gojEXcC
	yJRJCbrg++bWkmVnN15UR1EWsC6AMgse9hDqaC9mdEx+/N+ERbddi8xCabVlBcYGDrElEmhYPUj
	10aQV3spaBbcTTGACEGHI/SZrYONdeQHb5cMpmaInCNjr+pNskE7w36l2XUP0VMKUYfSkLaD/96
	RT56+qJC4fEKgXysKljs=
X-Received: by 2002:a05:7022:b149:20b0:1c8:99ea:9d02 with SMTP id a92af1059eb24-1c9b76f8f9fmr3346552c88.10.1797983202355;
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm35176367c88.9.2026.12.22.15.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
Date: Tue, 22 Dec 2026 20:44:54 -0300
Message-ID: <f859568c-c236-41ce-ac11-6581c2c2add9@gmail.com>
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

When __core_scsi3_alloc_registration() is called without a se_dev_entry,
__core_scsi3_do_alloc_registration() looks up the entry of the I_T nexus
that received the command and takes a pr_kref on it. That reference is
normally dropped by __core_scsi3_add_registration().

With ALL_TG_PT=1 the function then allocates a registration for every
other target port where the same initiator has the device mapped. If
one of those allocations or configfs dependencies fails, the error path
releases the registrations already allocated for the other ports and
frees the main registration, but does not drop the pr_kref taken for it.
Removing that mapped LUN then blocks forever in
core_disable_device_list_for_node() waiting for pr_comp.

A REGISTER or REGISTER AND IGNORE EXISTING KEY with ALL_TG_PT=1, and a
SPEC_I_PT REGISTER with ALL_TG_PT=1 for its own I_T nexus, reach this
path with a NULL se_dev_entry. The other callers pass in an entry they
hold a reference on and drop it themselves on failure.

Drop the reference in the error path when it was taken by
__core_scsi3_do_alloc_registration().

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 059ba8a452..1b2d100c7c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -854,6 +854,12 @@ static struct t10_pr_registration *__core_scsi3_alloc_registration(
 		core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
 		kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
 	}
+	/*
+	 * Drop the pr_kref taken by __core_scsi3_do_alloc_registration(). A
+	 * caller that passed in @deve drops its own reference.
+	 */
+	if (!deve)
+		kref_put(&pr_reg->pr_reg_deve->pr_kref, target_pr_kref_release);
 	kmem_cache_free(t10_pr_reg_cache, pr_reg);
 	return NULL;
 }
-- 
2.55.0

