Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013477;
	b=M0UCVDlE+Na0uULJWbw3tNFGTuZ/ADq3MwT24wCmax1qWtR/kxJt38lWn+pC2T2LwBCG
	 RSsqwxaVqNzTpf5TFfc8TCjNkMvPfO2WfoAFw8RqSrRFYdGj2kEfpJ+R2ACgW6oS5HmCr
	 ipOrszTJfk63qm+Ce9iJ36LA4TujH24si0bYhnmyenztsNj/CvK9rdpE72Su0/gz5gvZN
	 juQbB3Vf8XhMULnGCRgVni+y38uQ42Z//xgTV8HrrQNHM431lqIAuFwFlj5UlE/4XJCO2
	 ow7Ab6EWwkF5w3RKPTyLgbndZD9pUBUA/fMSGU4cLU3J1KIYK22mCHW65VnXA5w3u+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
	b=IeOs6AxHh6KXuLWkJ5mX9nMJXWePLTTbr+Q0RvLU72FMWLbn+OjPy/sXd3mC2fNsVwLT
	 RhRMWZ+PRz6Lr5JBWizHuao+WvJ7YcGGOA8S5a3aGWKlwCdpv3P2qEc8PnoF2LKh9V82t
	 eZzzurs+k5fMFC6isEEuQaT4y6MupVc2rME5KFfjCjq0PCqeYyD7Mgan1Ee6iPUDAZj8c
	 WYh4SJqgTpH7WR6IFDsOHdaenfc24K88xc/GaVb5lqBNTv0ELoEQAPDeGFAks+E3bObTy
	 iqVighzp9gB01SNdv2qxeGksHMhSyKrE4oqFTSEE5gR8V3+6ZUWX788HL0NShAPG2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcHZFxlW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE777606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE777606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcHZFxlW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1967609eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013476; x=1798618276; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
        b=JcHZFxlWoiys7KjYTHcTIFHIyZEheOYy3wgEu3Q7HyFabACp/1BEZpi/37KA4WLpTw
         teAdosd5diYHq4qn2KvHPeqXZLWMZ4RNp96ZQ0NbnZYZ5sqFR6C8vtP6szpXu9jEEDr+
         KJOHvS2/fcfvydwz0azAJlvhZdiN09cNl9Lyucok9rsig7vpDH52ZIZD0sFmak84rhMX
         3G5MPN0LzoYP46TC20emy1wl7ECcvdQK/BofMCMxOcgsfXCrdvV+TFDCc0FgujXMpiun
         XOb51ZfEe2GXyoTIW6WggcstYffxIWsvlDBZ/dlrWqyIHLLspKjPNQuoFHu35KupmBvq
         TigA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013476; x=1798618276;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
        b=zNpnpj9E2EITAVu5pW0Xmjgkq5NykpS80fM7UU+kK4H158nSUzUtX1p11bk7IGl1LQ
         z4GvRTb9AwbZzfliBmajqyXKdPnPordA4N1GZuCKR5hVqcJQp8Ret65Bu1qyG+nucghc
         8FqZqzJM4cvpY8fdfEPusZbYmV4e5sC7nVvAHfUVPnhnju054eQ2zv91HxOctTraFCS7
         yO2U8gfZ0lQr/V0q1Xcd1kgMICDL4LfI85D6ECo/oPC0ZHD0HIawoWCyX9TpmKj0KRYM
         ZOCuwGbt2gI+UqPn2/ywzBONgNoRrt6AgghUy0WoN0mg6UHWp6i9+PkssIY0HjlXE0O7
         Q44A==
X-Forwarded-Encrypted: i=1; AL+hErFxWCzjkCqsTE9kbIlK18dlMwJ7SS86w0uudxtCFge6EWRVdmEw4lFQTcpCIcJhxKBVwJpjRg5PdileqjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHavoRE/u4sQU/757oWDB3Wbg0kiK6YRd+1pG/evRvHxUbBrtN1
	0fxysbA+1vUWEuliyP8C283VSg41qaD3kCrzpukpDc4jlulh4B/qaEVe
X-Gm-Gg: AZFdTZfelJr7/+7EZDwI7C7s5qbbR3RwPsCq/haHWAWfjgA6CL3Yt0DGNHloU7mex+G
	YqvGg+AgN8zajAwVizrXPFZU/Atz7qMGQuo0Qyt2m2v75DbH1IEbHgP8XpfqDTdQ3Af3wtKOyJc
	FbXJ3CEmYyoqt/4qTQz2h7jBOyXD5nDE6HzDXi4iSQgB/MJPeUexWmrHLPXv4zthf7VVncZiWlB
	r5F/CbShaO4WTbBGzx5h37GatJt7VDjyHuyMf42o6g9YsMR9TO3qWCDuGqcHRraXqZtaQ6OyOgw
	ukWE2fGAiHOG5fDcJDESEikFE3a63dvR0ViRCxtcHMJHTFNzPOgAW4TLWtqru1RI6fs1opzjw+s
	WLubUU4mIUVLz/9TOe7nZN0QINp+mW8rTTxFBrVxdDztpImO59CGpEcfCS+f4We3AjF7pag0YLM
	Z/2eJCBsAqDq8065XXuhHKc4AW3u9vn9StzpHyMpwazYTinVBPNkdHbbDSvaUZHpqnvQg31c5OE
	y7hAaPtRS1HJhc4v6x3khWyrWcSePA787ly6JW4Zhuel/QR2Z11FAcWDfIjPxSEKcjCgRcAxclq
	Rj8p757SHiOrxIyGmvxL5C8v8We1yeAWVzi+rNIZu7MQzWaAtajfk/tlnPpM4w==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr6090447eec.8.1798013475633;
        Wed, 23 Dec 2026 00:11:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm1820802eec.28.2026.12.23.00.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:11:15 -0800 (PST)
Subject: [PATCH] scsi: fnic: Free io_req tables on fnic_scsi_drv_init()
 failure
From: Alex Guo <alexguo1023@gmail.com>
To: Satish Kharat <satishkh@cisco.com>, Sesidhar Baddela <sebaddel@cisco.com>,
 Karan Tilak Kumar <kartilak@cisco.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:11:11 +0000
Message-ID: <179801347142.3158229.4933497850938522152@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

fnic_scsi_drv_init() allocates one io_req_table per copy WQ in
fnic->sw_copy_wq[]. If scsi_add_host() fails, or if the later
mempool_create_slab_pool() fails (after which scsi_remove_host() is
called), the function returns an error without freeing these tables.

fnic_probe() then jumps to err_out_scsi_drv_init, which does not call
fnic_free_ioreq_tables_mq(); that is only done under
err_out_free_stats_debugfs, which this jump skips. Probe ends with
kfree(fnic), so the tables are leaked.

Call fnic_free_ioreq_tables_mq() on both failure paths of
fnic_scsi_drv_init(), as the function already does for a failed
allocation of one of the tables, and as fnic_nvme_drv_init() does on its
error paths.

Fixes: 9243626c211e ("scsi: fnic: Modify fnic interfaces to use FDLS")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - 54428671aac8 scsi: fnic: Test for memory allocation failure and return error code (introduced fnic_free_ioreq_tables_mq() for the first-table-failure path in the same function)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/fnic/fnic_main.c.
    
 drivers/scsi/fnic/fnic_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d812d..3ccb46969a5d 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -656,6 +656,7 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	err = scsi_add_host(fnic->host, &pdev->dev);
 	if (err) {
 		dev_err(&fnic->pdev->dev, "fnic: scsi add host failed: aborting\n");
+		fnic_free_ioreq_tables_mq(fnic);
 		return err;
 	}
 	fc_host_maxframe_size(fnic->host) = iport->max_payload_size;
@@ -688,6 +689,7 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	fnic->io_req_pool = mempool_create_slab_pool(2, fnic_io_req_cache);
 	if (!fnic->io_req_pool) {
 		scsi_remove_host(fnic->host);
+		fnic_free_ioreq_tables_mq(fnic);
 		return -ENOMEM;
 	}
 
-- 
2.43.0

