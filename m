Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012790;
	b=1RYBe3CqolxsjMXMsBLkk0Dp+LnChC+qT/dYsbBzXsVLlhByzkbp7rfkjrC21DgctSOZ
	 EUiLiBLiMQu5BxfxK7LrihRnPCbqcWcgkw1B1T2bZHOtqnJyNydKIQwDVlDRdP3Z+66oF
	 NjGGpKazSRPU0rtvTY9H/ExMEs/c92XAfHC7YAnD71zz+ffZVBO7wnr6kSB/ajtY1KUCp
	 Hyxm7/UJpjlsS3+ylOyeRc7Qwq4K911AY/dL7LEvXz9kXCi5/VniO38LitVas9rIosVPo
	 1jI7TbegWg5PCxjGgXLTSHu9QTJzs3sc3LhpG9edZo/e0K+bDZJlI9ICVTunkH5A0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
	b=2U67lTu7ZdVnq6ThgGRj1tBInghiFJokHNrx+ZOG08WUW5oBkVXiee2I80YXCM1DMWfb
	 duAPgfwui6ti+hdaVkTcvt3xU2Rqo5gihZIay74CKfjZYwXOWbaI/YtYnNSvyQQxoWG9W
	 kNdLsrkxKiCgv1XWtBYfiwCqtC7+2aHByXpkumGRI5dnUwoorlNer8DWtA8mLrZHaRO3L
	 7Wv9wmehQh2GAp29E8y0sLvXeJoWfXf1ex3+dJ+eX6wnYK0P7ENaWAvYBApvtDnPjvkaE
	 et2P3iNcQEjp5GMZa2c9PvCSrCDLNhqlUs/+Us/KOZw8EJSmeUwMSa8ncZHCrVRU9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtCoNP7F;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD995606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD995606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtCoNP7F
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so2018161c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012789; x=1798617589; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
        b=xtCoNP7FjDCwDepQrU/FAaDv6zJoQwKbIbAtyuEB89jTytWXwFwm/aDrWoopCqs+CT
         OmkwEFiBDl0ktbEGri/xs5bicBCRNBDb1TSvSvnqi8N4LyYda6bzsx3gh2EcvT4KPIvC
         Vjz9z0aw9xEeDe+mNaWqGsLW2QHu1Cekg05ICTmY1mDDQuQugX6FzkOLirtc4kCbLsrg
         GVDUAoNagPIZDW5hhl8rB2irfQF6S1oPoCHKyIwPWHUu2xv5R0XfCdYWCSsop46xdGCz
         DtmmrUbRgLR6m0N1E2NzCTjveaMJWso4yfKiqLDe1elid12dHqZpsSnvd1QY/iareTDT
         p+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012789; x=1798617589;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
        b=XPBsYIPtokXnqMlIUNGJkS3ntKWt9401sj/GbFroyu0NyN1vANIQVvYhl0U6qv8v3M
         uxqgt73VPmWhCcwB4cBN8M0f0Fwu/E+BHQws2K1/ZHUXtwskYyGYQ3tfvLOfOVhqaZzU
         wT85xicUCfCVtCDwupOcK22M09qSxLkykN7obndX0A2/WDQL0OWQGrLZCW4qhglXatMi
         7mywO+cEG/IqpVvyhLaDGpsSMtg25zJ/aVtcrDpikp5kOK9GXAJS3H3GADkOwUT6U0QH
         Bix3VFg6W3NU4nfCAdDW2JhvKqL2WbgaxkLr5QJoOUIG825n1KrpbmB1znud8LGDI8/R
         Z6qw==
X-Forwarded-Encrypted: i=1; AL+hErGoPn3T5dbdn4jsV6jBNEBEDzrDXJxv1079BOoDZPOwMnI+vhFWAwuTcseood+Y3syUZFD24ivRbLzz7h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEokhu1C9ejTYjQlMIjWl40SyL2MVOYNj+4c4GVR1e+u7MvJ7Uy
	35NAjdn09ABUN9q5WbGJFOs27KEVVk+7s6IdafrCva31uUEBvBMfX3+w
X-Gm-Gg: AZFdTZdSW/R9QhveGI26wwlacP2oiTfR0zihjR8OYRmZAADCVM99/+d4R87kstgI6qI
	3YItlRJ2zmhTKPK1dd/YB57XRNEBv6L6vZsyckx8aQ4Yxf2MEpBDX2kmcbCtJ9d2HNjisTvwsf9
	b+MYYirpx6cqebbn7wrgxN3zIQH8GfXjjLggkzfdAhW+egra3I5jTftmGrdUfEsAbiO12j+6dxH
	JbmvtSUZ4QZiIrkeHUCMkuZTBNxWrhSishb1U1Q9vmUToZat06PwizZeZdGiWARX9NF4GULT3zh
	G3cKL1kPH9krIBpECY28GzYdsod5tS/0opCMvhzpfIECT4YlKVNL2DxV/951f9WSECMvgRbUF7n
	yF9tETqkV1zUkoMj0sSLLgEqWlBKl5E5uskXNhFSPYZf193o1xDvhuzLIQGevB2ekiAYMfDUN/n
	pTDohnvw/6vR2sFiEmkyWc0PTIfjsxIvkrORdBieLZ5ee7cvUUxlGsKgag2fToqhliTCr4Idvgk
	eBL4hVdJLEcVK2zaHXir/d0aJpe/qO7Ll3vzwhvXxc7medhVEJdeSzTzrmVvOls+Q7YNJPSHPbU
	/pX9k6rvFxXkjvOR43l/WKcd4AbuzUqQ/OGJ0CkV8GNutnMoD8RZk9mc9AJAqA==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr1358651eec.22.1798012788878;
        Tue, 22 Dec 2026 23:59:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm42837454eec.9.2026.12.22.23.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:59:48 -0800 (PST)
Subject: [PATCH] scsi: qla2xxx: Free exlogin and exchoffld buffers in
 qla2x00_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:59:39 +0000
Message-ID: <179801277967.3145053.8155719947455161012@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ha->exlogin_buf and ha->exchoffld_buf are DMA-coherent buffers
allocated lazily during chip setup, in qla2x00_set_exlogins_buffer()
and qla2x00_set_exchoffld_buffer(). qla2x00_remove_one() frees them
explicitly, but qla2x00_mem_free(), the common teardown helper used by
the probe failure path and by qla2x00_disable_board_on_pci_error(), does
not.

If probe fails after qla2x00_setup_chip() succeeded (for example
qla2x00_initialize_adapter() fails later, the DPC thread cannot be
created or scsi_add_host() fails), qla2x00_free_device() and
qla2x00_mem_free() run and the buffers are leaked when ha is freed.
The same happens after a PCI error disabled the board, because
qla2x00_remove_one() then returns early before its own frees.

Call qla2x00_free_exlogin_buffer() and qla2x00_free_exchoffld_buffer()
from qla2x00_mem_free(). Both are no-ops when the buffer is not
allocated, so the existing calls in qla2x00_remove_one() stay valid.

Fixes: b0d6cabd355a ("qla2xxx: Enable Extended Logins support")
Fixes: 2f56a7f1b5d8 ("qla2xxx: Enable Exchange offload support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    - dc035d4e934e scsi: qla2xxx: Avoid that qla2x00_mem_free() crashes if called twice (mem_free is expected to be idempotent; the helpers used here NULL their pointers)
    
     Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/qla2xxx/qla_os.c.


 drivers/scsi/qla2xxx/qla_os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..cff79e023b63 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -5038,6 +5038,8 @@ static void
 qla2x00_mem_free(struct qla_hw_data *ha)
 {
 	qla2x00_free_fw_dump(ha);
+	qla2x00_free_exlogin_buffer(ha);
+	qla2x00_free_exchoffld_buffer(ha);
 
 	if (ha->mctp_dump)
 		dma_free_coherent(&ha->pdev->dev, MCTP_DUMP_SIZE, ha->mctp_dump,
-- 
2.43.0

