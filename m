Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028404;
	b=Om4Efri3eZ6xC1wYt8JCGzGqU0OgUu0+t5y3fqRP+mEj6+QIsaIq9NVokg/8kt3+/mRC
	 WEdQV3KpbZQBBy3xKQ/ETe8c8w1FMOB9HISRuYf8g7FfIc9d1x8rgNLviMMEwi2NoKHFv
	 7ifpgQTT0B1Ba7l2EmnSRb8ZDFOIpLOG67bBOqwhM6X+gEIws1B/2BHLjwHrdC+6ONutY
	 T46AxsIla63cZQf/enCyxu1s/4LeRDXLgnzrwseRuU2y9CcMhQg1KwBG1mo5yoOXru312
	 uB5axMESfxh0z7k0lU7gEX6kR9iaDJvTyFYxcNyHhUZ92JCZjYR3MIhbZRVKkNTjYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
	b=roGMVP5vAEqyYiNFjXK+8vkpen6/T6kVBlHcQ6pEqy7BXig4I+uVSHAwy4PdkyEXTBEn
	 ZxJCRruKAqp+lBFTU6aSfE24+OR75VI0+t3ihyUVK0mMNn6ODkeBhMlXDn6ZuBpcUsc0k
	 dTTc9FAViWkLyME2whlGPIBuwZwmME0iM5RJ8uUP09QE0R94IuD3CZKqWxgRsdiWRZrOk
	 IwX7xdn4ZSwIhi3K5S7rjqD5m/PCcDWlFrkIWyHI0vObyfLGmfSYL9WCpN1x03DdNkE01
	 bFONMAqXxcu/wuRIp1PWsAOpmn48nvnU6tzj3iOIMWRkxBkGoLFuX+bXHFJFEk6DcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK9UP9+6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E010F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E010F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK9UP9+6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3467339eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028402; x=1798633202; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
        b=SK9UP9+6guFo6jMNZo4ggN/8ax3z7+XxKISO2AC1aBFNjn7stB4FUok6zH8wKa3mqO
         QhisHaRLdTeSkr4jbgooDwaVOVJCopJq0bwqmf3BeACs3W/5il3tJCbOBQ0UAyenofwl
         ry+md8ZE505CGMoIF+EEIBwrju6iEF8mXYIjZ5c8I/6UdwHel6N7Lkv7/t/aO8UW846p
         DixDmHPNnfKhnvQbDLi5jYNILTOTgwYp3WwKLrxG0NTWGiv7OUFPz5t7NuMPokYjOWi+
         eoJMrw89KGO0AE6BGtJrZrOX9ma7qZ86mESTPrLpPs5FaLV53yAhuVybL+mV/BzXRegt
         n7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028402; x=1798633202;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
        b=j+1lqoAGKHACmaZ2Swqy5VVcfuiA+R1XibNAcFSED4o7slXpvDkDftuByhRZAusQPo
         b8FajxqU8GdasijR9TCtI1PMwRnWqAvMGLkWxWfLq5U5JB/t9Ih166Ls4U0so0VgYubW
         isjQYQ+jOaSDiVb2WaqadPJ9f/YEC8hIreHJNp1cbbuRhiNXMGcwgri6QsEdZ25FN8vd
         scul3i+y9WiKFj/zWFO1TX/CIhNIvb4SvXV9cOduWH9II1cYTYTjZK9AyNlhtWcAE6Mm
         Yw5LwUNBiO2kAEFTFuz1eWpq042BpiE8qspvwanAg0obwaVvJfeY04/YDZJzKymYCnky
         f6Hg==
X-Forwarded-Encrypted: i=1; AL+hErGJ8IKIWBcZ8+EsmEV/aQXpYKKxR6Y1M3FAAdOdPTkZf4qikzw+em4Jj2ct8HlBUbPCx6c9fUq9yBjtnZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3hY0iBRYZE15m3PvYggSIGJOnwceix17Oep0+aRELFeyrRFkm
	SjIkgS5N0z1TT+57roPJpxCV0mn/sGhI4gMDwyleFE06gFzxwRuAVN+O5+IxXp2G
X-Gm-Gg: AZFdTZcdthW/GZjTcz42jDSx+fwxmOz9qInCYzKJ2JdBi0mDCD6fHEnQFXLl6gdDUOh
	R4m25PZr8EZ2nrPkzODEiS4G0D4d+5OBL2pV0AhnSF8cxGMrIpzKkU7UHBcPtdjWanPnBxLC8jN
	MgVLkbmvSL4LYDYNP8gCKseQQ8NXV6zZOfBrX9xfHJfNnCOEwam8Lw+TvX1Yi5Y5vg3Ihly4ldE
	T/KJcLwrgIfMuc8XHDaJgwic8xebcTryg7GEDCPQyCfdjC263COUEIYvPiEI9hBbcHoWED1ProZ
	0pzN+LlIJpxB43JCSAQxWsPkl2Zvlfl0n2Hzdjkc0+JB/VoGAYsHAnT9ssHkdLGjdV5pnJNkEDl
	Nd8yw9Wci0w9DKmkoLwsGwK3jafv7ttEsUSc4tujhHdIxBGPsPhctQcggsvqkPW3jlDHEXDIYMw
	VBXZkPHhbg23+OsCQ/xwjo0wCsPs65IeqE8yPA6AoM04pR8S6goYp5EYdCgiIWcsCXhsFheYBRX
	Zdcuf+cAwALD7UM6VUNy82s4iKUPC3f5QtCwjhB0qWKQakrVLpw8JIjmZ58Dt8D3D9Of06myRPH
	+262EqxleCp0o8cSc57JvWCF2LK6gvPhT3xkzyEchTwMvsPZ/bwu2HZoouUWxQ==
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr5294249c88.3.1798028401845;
        Wed, 23 Dec 2026 04:20:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm41440440c88.7.2026.12.23.04.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:20:01 -0800 (PST)
Subject: [PATCH v2] scsi: ips: Free the flash buffer in ips_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:19:56 +0000
Message-ID: <179802839656.3380996.9499700944248531156@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ips_flash_copperhead() allocates ha->flash_data with
dma_alloc_coherent() when the first packet of a firmware or BIOS update
arrives. For a multi-packet update it returns with the buffer still held
and releases it only on the last packet or on an error, through
ips_free_flash_copperhead().

ips_free(), the common teardown used by ips_release() and the failed
init path, frees the other DMA buffers but never calls
ips_free_flash_copperhead(). If the adapter is removed or the module is
unloaded in the middle of a flash update, the coherent buffer is leaked.
When the buffer is the global ips_FlashData, the ips_FlashDataInUse bit
also stays set.

Call ips_free_flash_copperhead() from ips_free(). It can now run with no
flash buffer allocated, so return early in that case. Otherwise it would
take the ips_FlashData branch when both pointers are NULL.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Return early from ips_free_flash_copperhead() when there is no flash
      buffer, so that NULL does not match an unset ips_FlashData (Sashiko
      review).
    - v1: https://lore.kernel.org/r/179801271593.3143763.9819992114217726352@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/ips.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
index c7d6c5aae340..63b8b063af90 100644
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -1862,9 +1862,12 @@ ips_flash_firmware(ips_ha_t * ha, ips_passthru_t * pt, ips_scb_t * scb)
 static void
 ips_free_flash_copperhead(ips_ha_t * ha)
 {
+	if (!ha->flash_data)
+		return;
+
 	if (ha->flash_data == ips_FlashData)
 		test_and_clear_bit(0, &ips_FlashDataInUse);
-	else if (ha->flash_data)
+	else
 		dma_free_coherent(&ha->pcidev->dev, ha->flash_len,
 				  ha->flash_data, ha->flash_busaddr);
 	ha->flash_data = NULL;
@@ -4237,6 +4240,7 @@ ips_free(ips_ha_t * ha)
 			ha->ioctl_len = 0;
 		}
 		ips_deallocatescbs(ha, ha->max_cmds);
+		ips_free_flash_copperhead(ha);
 
 		/* free memory mapped (if applicable) */
 		if (ha->mem_ptr) {
-- 
2.43.0

