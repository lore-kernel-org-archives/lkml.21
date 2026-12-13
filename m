Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129258;
	b=Y0GgqeA2Y8fsngCobM6ZRz8BFb/bxPZ6yf9e411XA6dh6mu3UjgbbtRSB9y3+Nwrvlzo
	 tE9MdUwiakn+u1wjdMn6g0NH3l9Y54vkBciwgJMV+/TULLtgucRNpU5iIXjL6IaNtHgby
	 ESrKLJarc0tb5RiLpv4SX+4aU/D4w1gzLPaAbCwft6dUNupwh+0rGZLFpBguqGCN0qBGk
	 Uf2RzBGNQdJexdRfMcQUQQYMiHwb91CELm63Gid30jNAvNEyOlQMwhgcxURrhidLlP7fp
	 uv4/Y3PcL6eqlsI9+FKn1JoXjFZgfV6S9/CIqs/DWKnfHhYEfhwe2oHgjAZf1d/cyhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
	b=ceAaeisd+7AF4sUUtOTxZurOjuS2OiNczqh4ru9w5KlzKMnyHaUaR/2AWAmagtPQkX61
	 +DAIs9/0WU1zjLyNj+yxAY12KaAmM58ok5mHSOmtl80JRxycDUuCjXQ3KDxcfQKz/vbp/
	 SZPwyPCegt/OzrPYKKqQMj4y30ZXfG/hAuleEwApyBeH6nG9KbjZXj2yr51DCjZHupNnA
	 zRTz7mp5V4wWkzTZdyDEFyqFB+6S8GAmVAgQjH3u+FB4qBIFHMjCuq7XMrIyJlt2fj2ev
	 ehCbax/w4Z5klQ0nRbewB35NJ27QFQh/9eAATgJf7eQI5WevZUqSgAZqFIHu2tB3bkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D0C606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D0C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5430f70c827so24466391cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129257; x=1797734057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=TxmoyCWFbaBQYluKYv8g3iOKYsrr4yfB4K9natWTPXw0s1FLEKVMHanj/2vj6HGX2Q
         1XKCYrqaI9qhDg83x2KA/Q5+UrtyI5gUsBHQJ4OZLs2Slt/8y6XQpFUuaaVoBusIn1az
         Dx0as9hbi2/X6OcEKXthNjwcDqkxT8fod2CR7BUb93ZA3mnYGPz5/Hqeq54vWFnf01Vq
         Gbeklfg/TPRY3UdcnKnTEMF/lEzIIqr6Wov1tzENDMoF/MvHXKkvh8C5QcA+oSfwkoQN
         4E//7Q5NXTrcnckvcX8gPgH7PfAd9tjJJsUQ9EN5lOJ+CJ1G4nffw/hWzlo7cPrfccbc
         Hheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129257; x=1797734057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=O2LXWjTJR/PzHooBVAdyjgjiqXpWst1HjFBixb6uH2lS1rkkwF+PWXgGr2eAzXqTfI
         tCLVYRZSJYF6JhLYUN1Sjtd758SVOkPFhPczBYkMjaVtgETpid5dReMAQCRzdn6xtz7l
         ZxWJXJSNdQ95KjyFVvCywwwJPNrBWlue/WWjC21bAu6jZkl/JFeYw/5rFkoiClC+QSWA
         kIYYSaXD/1YHV708PyJ4bzKIepKS0I7P13GPBCBgaqNb4o38B34aZWaq7wq9Ayxh4k39
         ATvPDU+xkWg6oOarM7BQbVel7TJOUVXDkWqSDYtyM2pt7/X5D2vmB+QwXuEPLmAbu15w
         wmHQ==
X-Forwarded-Encrypted: i=1; AL+hErETcPXjrbV2kJlq/U8xFGILn16nE+w+txR6mzbH7l/oYCDYlZ1aEXi7s9OGxYfEEgNBuY+Os5/B+OCSuIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ky6jy6Cm8AeDoBpwU3CLdiZZJUpt88wYUPyANSh8Bx6F8CIf+
	qtLqQsgplFXlypm5gdtO2ZCK7dTQ2Ay4FB8iA6bPm8fi9I6M5Nb4bLvTTKLMJiFTZq4=
X-Gm-Gg: AZFdTZcL0VuDx8ONyWCbnE37sXwWS+lI6unrSAri3qPKN61rrFKNM+csrv/AuHdAW77
	kIBv4z3mXPcJTD2aXV0IhHUJsAD1nVCdwIF2ljm10lxxZUX1mvmwZuNe3QTEI77BnuHVXUZWasV
	xZce2PBlJBRGN957lKDxeUD8VdBNFiCAqdr2pmUbZ6E5e/qND7e44n3NSM9JET+PQM8Wy58K3Ep
	qphA7iH+WvenJPwuUqlTo8LVYlcTEImNrWw2MLPQKgT1DCLOEqMd0R1gflfw1OZKc/IGIFK0zAF
	hEspwjkIbj72CJS0Y9jqdWRGGcaZQWZAAhDuRsC/1MXk4Wb/4HaNLu5fyuI1nUKQu8TzVwVEo76
	Nsy3FWyO54Zyfwny9KgYaecPVWM001hMyXRsegj8lBR5X+DvUSIgGPJXMtJsW3OnHtzwNaaV/Ov
	w9Gh3Sx4i0LhxhAFqj/jw5rYRvl/ON0sSpZX2bfj2e4eDkMXaogdp+F9QI0AFOq6TGuuf7UnWzJ
	AMb8AK/wnvNdi01JjMvkozYzc4h82htHcJ3fK1ycUQLin0GXPssNdkI/JOgRd9nVL4FhhlDObSU
	Q0oZvdwdsl0K3EB2sPitkp5EEOPWy4/0oRfpj5SmfN5ZCptJG4w8mkLBxQuDzIrtE03T6ebBKgV
	HvQ==
X-Received: by 2002:ac8:5a4b:0:b0:55e:ee19:b2b8 with SMTP id d75a77b69052e-55eee19b5f6mr15288251cf.26.1797129256968;
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd28d1fsm4684791cf.9.2026.12.12.18.34.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Reject SPEC_I_PT REGISTER of a registered nexus
Date: Sat, 12 Dec 2026 21:34:15 -0500
Message-ID: <20261213023415.86861-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

core_scsi3_decode_spec_i_port() skips a TransportID if its I_T nexus is
already registered, so PR OUT REGISTER with SPEC_I_PT succeeds and
registers the requesting nexus. T10 proposal 08-025r4 requires the
command to fail with CHECK CONDITION (ILLEGAL REQUEST, INVALID FIELD IN
PARAMETER LIST) in this case. Return TCM_INVALID_PARAMETER_LIST instead
of skipping the TransportID. The status of that command changes from
GOOD to CHECK CONDITION.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: the REGISTER returned
GOOD and added a key before the fix, CHECK CONDITION and no key after.
A reproducer is available on request.

 drivers/target/target_core_pr.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..996397482aad 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1731,7 +1731,7 @@ core_scsi3_decode_spec_i_port(
 			dest_node_acl->initiatorname, dest_se_deve->mapped_lun);
 
 		/*
-		 * Skip any TransportIDs that already have a registration for
+		 * Reject any TransportIDs that already have a registration for
 		 * this target port.
 		 */
 		pr_reg_e = __core_scsi3_locate_pr_reg(dev, dest_node_acl,
@@ -1741,10 +1741,8 @@ core_scsi3_decode_spec_i_port(
 			core_scsi3_lunacl_undepend_item(dest_se_deve);
 			core_scsi3_nodeacl_undepend_item(dest_node_acl);
 			core_scsi3_tpg_undepend_item(dest_tpg);
-			ptr += tid_len;
-			tpdl -= tid_len;
-			tid_len = 0;
-			continue;
+			ret = TCM_INVALID_PARAMETER_LIST;
+			goto out_unmap;
 		}
 		/*
 		 * Allocate a struct pr_transport_id_holder and setup
-- 
2.53.0

