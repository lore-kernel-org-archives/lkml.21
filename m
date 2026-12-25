Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242114;
	b=nsdU8acqf1aNJu7znhfRLPGK3gBVb9VWmpp5NXHEe3S/keukg5y6Lu3GjaVZd/C3v1rv
	 ACkxlM0yfmKy4PwjpYdlriZawoz9lX0au7+6XjNNkWbvHTNh5pV/SxOzckEpGetOuFGuU
	 bPeQVCYUf2fAvMBHHEtIvf7dSWDzuFkiuvvc8Y6ayxmvkFj0Y7r/VKz+R4CV3x4hSUKWQ
	 HCFx2PP5kPEP7NAeHNUnNjjrDi6t/VyC2Tcoc/o5ZO+JKRQWSbNKnhXEveNPnnYzSdv0z
	 9GvM2iP5EC0vRs6CNhZQfcueuP5Mew6PLJPkYFZ/76gcSoptHLY0nrbL2Z/DJxpAIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=;
	b=U4Wgt5GbTXu1y8xYl7UaEpUnNq0zMsTy28Il291Myke2LY5isN2ts/YDoRKotzq/ecMP
	 C2U+QSIThubJ2mVhqpik+nvh983C6QuMimfSfpzQgSug+mbGopbdj7jyvOXQRq+b1k9z2
	 V8q2noawcicvfVuf74VZOynAN/CHqFRYoJn2gD+66MnX284N36eE/c8BVRG4SA/eyIKSQ
	 I4SozkPvicY3abJJQ+m2Tx9pR6Q23UU5XyXkwZutocLmuqexs1Jpy7H61mnIfLpzhceAb
	 n8gZDfpjpvshJ6zuOaOjo0DYQburoF0vDN3GnIYHDI6RAQzint39r2FR1LfBeD65ICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=Yydvlxzn;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F66606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F66606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=Yydvlxzn
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95302c86c24so465982285a.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242113; x=1798846913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=;
        b=YydvlxznUMlySvf3F3aGeFO2OEy5eYCKwq2cb9B80gPpNfdWeMpjugfUe5GCAjF3GU
         NOkv9buHhdCjAsCCxUSUJ/umB3rZtWLefgkZ7KvoQ3Z94Ps8pt6/8ByDplWdFPdTeAOH
         6dB1Dmy03oSzasufTxeGvG1C9kC5tkunAE61JqFXAbO877PxLFeX8bYTPannTJp88jqs
         P1VVS4JoVgoxJaMQWwpYV+GGo/rj5kMnu3m3mgUXSU+s1xQxU48YiK0/OiRKIiknmi+d
         aABh36fCeArFmq7+PllQEVKDREfhw+HSRK3MZpldxa9TcYDX0wY7ZlW0f1TpNh6+Zn/O
         knTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242113; x=1798846913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVmO8X0No+IJSK2L/mXPd953zuaI1x8GauS7X3keFx4=;
        b=CsxmPtHc4q6GWa7JFp/b6LUBmVfPLUYs+p+DYP58Ow6wDbsO8G4M1UB9/avspjyUXi
         xgcnbC5OAYn52G2sAitjSF1Z+8hLYo7sENYG+B6nn2Uoxh2cC5npRYcKXULmv3DUhHY2
         8BN3XRmi98CGWrNYhwqKmk836iJ+mUA7xPgQLE82xd68Ok+/si3BJ3Z9PJMh3xrlhVEI
         ltAbTHVW3xIq/m4Hdy3DlQ4xj272h/XVFmOUIpSsmIVN/vqeq3vHvYYHJVFjQNP+5XD+
         zZoHkXUKDj3PocvAl9RbdaxiLXonKTSovWJU06WqMwTUIXdRIl3kS/E4L0n42EpZxD57
         WjfA==
X-Forwarded-Encrypted: i=1; AL+hErF/jsz3eTDYHNBURn1xGoQFUAxqDymPOzRCdUoYN+LupuuzLl4A/ttWOI9u+RLx1Gnn4gBhC6FnXqMS3zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/jNIjHVYow/yy08w4sIrMs5gYTIk8IpKU3qwxTCDGW3RUPIBq
	v8MZzRrZCp+TzuruXfS7QffjdVqjaEH4uSGVxEhRL6G3A6PawGX8LTQgvPZSp65omnQ=
X-Gm-Gg: AZFdTZcxkTPQb+oqlDvk9QxDWGmCMxSzl7V2dJtP5VgNbp+Jzq5t2HXY9ccasH6mpo8
	U+upi5WRPuU+jdxisyAIHv+x+HO74U6cvjhxxPGCNp6e5M2T6CPzCHDFwz63AICUjVVnpmzVbHF
	Nb0XFvfYuEh6xfhO7SXSr/xPP2JcoBQLfncsitcG92/dWKI4J7mD4LJbPog0gxXR+iqLHENPapT
	oClCd0jPDB8ct+KE9C7VuYySdPzZEranKavzQkmJ5C02J9aafhEB3UrCLmpY/uN+vIUXLhbSprm
	0Y/034jD+tbWDTPUQu73EKebwZww3sWrgM/vqh6Qa4LQcAP55yBV6EvGhrqQMqWRAKUbFzx2v9S
	9C055CTvrOZwtpdSwefEzNQK5dUCzlQmR4w6MxnR78bh5Mfgyna5Rr1nBYhbVpJlvMELjhHT6+t
	bG5AH3FDUBCKvFNG0ZWK1rycDlTFgk8bIueWWpJLS/s3fw+VdcakP2SD0QsDU5GX0/zIjKsdpCY
	ehn5RR9G8cN63rX/V7mGkxYhyOIJ++uc1anhz4k+4NqOdgFSMUNw0c7+8TQnbw1RXibG2JjCSYe
	MSvbBC7Ey3KsVMWyA9DiZdX8Z60tE6MZX2usPl0rJZQEW8CiAenDsJbm/ISrQd5zba7j7tta1qK
	M/4DnmnKrsMeWRh6k0sqYbDQ=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id af79cd13be357-9562c5d205emr2655523885a.43.1798242113597;
        Fri, 25 Dec 2026 15:41:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] nvmet: support offsets in the Changed NS log page
Date: Fri, 25 Dec 2026 18:41:50 -0500
Message-ID: <20261225234150.77636-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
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

nvmet_execute_get_log_changed_ns() ignores the log page offset, rejects
short reads and clears the list even when RAE is set. Return the
requested portion of the list and retain it while RAE is set. A read
without RAE clears the entire list, even if the host reads only part of
it.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c16734ea98f5 ("nvmet: implement the changed namespaces log")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU with KASAN: chunked and short reads failed before and passed after.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 515ad98f39a7..b5a3d5d8f533 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -501,21 +501,24 @@ static void nvmet_execute_get_log_changed_ns(struct nvmet_req *req)
 	u16 status = NVME_SC_INTERNAL;
 	size_t len;
 
-	if (req->transfer_len != NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32))
-		goto out;
-
 	mutex_lock(&ctrl->lock);
 	if (ctrl->nr_changed_ns == U32_MAX)
 		len = sizeof(__le32);
 	else
 		len = ctrl->nr_changed_ns * sizeof(__le32);
-	status = nvmet_copy_to_sgl(req, 0, ctrl->changed_ns_list, len);
+	status = nvmet_check_log_page_offset(req,
+					     NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32));
+	if (!status)
+		status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (!status)
-		status = nvmet_zero_sgl(req, len, req->transfer_len - len);
-	ctrl->nr_changed_ns = 0;
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+		status = nvmet_copy_log_segment(req, ctrl->changed_ns_list,
+						0, len);
+	if (!status) {
+		if (!(le32_to_cpu(req->cmd->common.cdw10) & BIT(15)))
+			ctrl->nr_changed_ns = 0;
+		nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	}
 	mutex_unlock(&ctrl->lock);
-out:
 	nvmet_req_complete(req, status);
 }
 
-- 
2.53.0

