Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923252;
	b=H5GY4qeOZF9p2HmzELHnTxM0JUKycMrB+CVn0URju4BkE0mtLEZ0661UeQ0yJrtEV3nB
	 Rve7Xez98wBaD8RjVCNfcB6hWnY1wXTgljAspiSSCbkusV61t8Rs2TYIc45cDAx7pdOeS
	 2/YJLqfgZH86MoFzYUqoAPpGu9Mv4hNSSPPAF/mX28xNBM6QgPcPKRUK8R/iEq2Wt9I0A
	 tbLqOQouZgTypPFjqXWAzVW4vWk5dQCghKnnUW9iSXZ8Px7uNV97bRp7AkNtfJgXuhkoS
	 nbbcgJ3js7a8E/UjtX7MTEruhfG4Qb2oCt5sIC34SD4LiaoE16D/dXETqERbnziQRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
	b=AEYhzpiL/k3PkrYAYywXGAQFFdpdDj/h/1qEeGG5m6Y6WahW877yvUhewwofHiPp6tFM
	 gQHfHIEdznl+4oRf3yLrSv5EiVHAVyqgWYWr367sH3qZAgVOr3cy96jD2ZG5L6l6I8CnQ
	 nHH6td7SXOhIR8wOwg+XjJw3ALcfgr/8xzJ3r80aVqfLkWavbW9dwpHENk0XL04p1HfXL
	 iTvmzU7ExdKc8Kt3U7ar8PrvDWnV8vUhaardQXBQxUAJYDCGE+vXmHp2U6pHPV67ANpuG
	 LL5KBJQK6ity0wleNW6sCCS/A6yEABOstLBeNWVNs575jKqA5DWqp+fF3SQ7g4NppTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545E8606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71d900664so4430155ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923252; x=1798528052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=HYDn0qDAJ2P6ClxTZ/P3EA4RQklCZP+1Sh3yza7/wlqr98mS/4FxXAjUyc4EsDrSfg
         6O9sY7epyYXyMKc3T3hgoJnisC1uLXFcYFMxtieyD5QPcLwuNVS+kaZA+Qj9TfA0ieZu
         /MnhNQBlLv77FlGsVk1L9GYQERI8fohD4/bsrJiwVpLeUonqZxhI+xxv17EEB4uNhrT/
         Ca6PzSsEXM2xrdeZTsVlJua8LbgY8eZtpnRXXp3MaSCqPrlkluq8BR7g9t8XhqyMUVuv
         aVMkdaAot7+haHjzEPaZWkRbAoZAmDkJC8K4sJfEerPCWBjpBEikU9dbbtyU8FhumAJw
         vmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923252; x=1798528052;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=MovcgpT44lz44OhIIztL7lCtx8Zv3aLqtMWhtxL9VpUbMPCk4IYDEM+xMfF4KOHD9U
         DCE6iNnloegxmwVZ+SEvqYRQ94/2f2GEMV7IWUivSfF2CUFqxuIeOFKpeXuk/IdGWPcC
         89pWIHtzgCcH6XNQBhXHel2293RkyfPapw7bIg+bNAHxLz1aV4Cw5DP9CdLrwUgwx5pj
         hbzTGGK1Q9JjmdX5sBYkI6XuYaz4um8q5/bk6EgENS7VhXYD6Z62iHToN48r619mW+Qb
         KkTBJAXbygMdRj8vsglVPGteM6ZLmuATf4iGqF/MudYcmlhTqLRFU+E5YmGJTOQ6a3Q0
         lNRw==
X-Forwarded-Encrypted: i=1; AL+hErHej86bEb5BLm9AFSP/HSZ/w4InPKgs5+0W6n26bEKSOtg/8btuM1EcwQMDN5ES/AHOyWLStfRJDI9rKL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt9ZHwRCCY9a6lrkIP625Ky0aedK1JSQyv+4MMTErd4xH5zYe6
	gxXRkcywE/ymrrwmXp0xNFd2BbkTlFAxNl9t/XGSOBf/+6JjzDD6vI+U
X-Gm-Gg: AZFdTZeyisnpf6UKn0u7OlMZqN21MF2LRj7xSw5T+XZzSlJwmvFFJdbkgeo9mOi2hP4
	o+QG6hMxAW2lHq0Z0ssZ662VaPgQCdC8JwN7Sfemk5C+nPx2RO4C0tYx39iopXTa/0ZpUysDa6I
	PdfD8it03PEiDNJ2yO5S64N1jp6q3PzulYXuO+vcvCTN8+W9O2AumQDXrjgGbiRl+sFU6/y4WZ8
	a+eX6PWKbxWzMHTAV5mi49x2XL4C9qrGvyODpZoBJE55ddxXTY1NWmivreuCpiKm1Nr7RVGv4Wt
	pJ9dpA2m8WeHsWrVv0nwtiQ79Kha9lyM2Wwvkcx5ZpE9HYfwXr1/gh86F3Hu7G0zgIOPZbrOm3u
	UfAeOKtDelIWG4i3UCenqttDg5f3KAcegDfx6RgmAknNlwgxVwStRiNFHeY3G6jt6K+WFuVKClI
	j/H5DY5Ag38ZiKvIB+lY7L4vy4CGW717YtT6Ekx+g3hIHjx53/tNLGKow0lOBj+cIeFFlLeHEbr
	vFnePalc7n/PNGpqjh1pPCRK/AGF07ENXpH94Ya3pkDgRkPBVVf74nGdSEPXGwbb4bRip9VF3I/
	DcVWk4XG+ntZJO6m5/+6qCA7QT34kPb3tmR3qeaPv5wacwun9BI77ZYA1zXkvew8Ji549vsEOE0
	Ui2R1zeOAC+JZLAff0Q==
X-Received: by 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr9362505ad.20.1797923251640;
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm47747245ad.58.2026.12.21.23.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Fix no-data commands from Write Exclusive registrants
Date: Tue, 22 Dec 2026 04:06:41 -0300
Message-ID: <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides commands that are not listed in
its switch by data direction. Under a Write Exclusive reservation, a
non-holder I_T nexus that is not registered gets every such command
except DMA_TO_DEVICE ones, but a registered non-holder only gets the
DMA_FROM_DEVICE ones. A no-data command such as VERIFY with BYTCHK=0 or
START STOP UNIT with START=1 therefore completes with GOOD from an
unregistered nexus and with RESERVATION CONFLICT once that nexus
registers.

For the ordinary commands decided by this direction-based fallback,
Write Exclusive (type 1h) gives registrants no access that other
non-holders lack; there, registration only matters for the Registrants
Only and All Registrants types. Commit 1ecc75869226 ("target: Allow Write
Exclusive non-reservation holders to READ") added the registered case
for reads only. Refuse only DMA_TO_DEVICE commands from a registered
non-holder, as is already done for an unregistered one.

This also lets registrants issue SYNCHRONIZE CACHE and SEEK under Write
Exclusive, which unregistered non-holders can already do. Whether those
commands should pass a Write Exclusive reservation at all is a separate
question that applies to both.

Reproduced on an iSCSI ramdisk LUN, initiator A holding a Write
Exclusive reservation and initiator B issuing commands. VERIFY(10),
START STOP UNIT (START=1, IMMED=1), SYNCHRONIZE CACHE(10) and SEEK(10)
from B return RESERVATION CONFLICT once B is registered and GOOD while
it is not. With this patch they return GOOD in both cases. READ(10) is
allowed and WRITE(10) conflicts in both cases, before and after, and
the results for the other reservation types do not change.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..37562b903e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -578,18 +578,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	} else if (we && registered_nexus) {
+		/*
+		 * Write Exclusive does not distinguish registered from
+		 * unregistered I_T nexuses: refuse only commands that
+		 * transfer data to the device, as for an unregistered one.
+		 */
+		if (cmd->data_direction != DMA_TO_DEVICE) {
+			pr_debug("Allowing implicit CDB: 0x%02x for %s reservation\n",
+				 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+			return 0;
+		}
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

