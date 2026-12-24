Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075985;
	b=JQOvFTVAUaiPUo+mtnjiJzAfbkwVxMG4meQl73WUlOUTF8B8HzYDBS69vr+3y6CauXNE
	 roakL9s2y2VfwlOWql3Kx668EkHz6ZO7jRSrmjNJ/AMJT+EFctpqwjFCsFnw+CAyhLq07
	 rlwJihOMvkqI+0kgiuuGBT/Kj9KxZGaZ1tFxgjWbpYsBF5QwzHEbGSdyvTqPIeCtA4co1
	 IXx7lAjZQFGMW5jliGpE87s2nZ8HWIRA1Bu9GG01Yfkjcg5ni+ED1lGfU30olTTR1/Xd6
	 LBnCsfnTEQj3WYgJlR8LmY/z0SCYZIIuR6jbkgdWFyFMRky/uZ714bOTgsfOfxXwiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
	b=1cq2jLFUDvt1uIpSR5Hu4OBo+v4KiAzTVPedMRKhVmDd8F/HGdAX32WBpnhxpr+H4d7x
	 4OJUxTOX9FoC6uX4r0YSBiG925Tkn89ONcV3+2Y4xgiXXKRUsjdqcBMJKm7xgaWIH0ijV
	 vvJPR0qLm4luP5og4K7GRRn3+V6doX2ntmelHX1Wcs9c8kJJqeZwiTNYl6K+P/yNXPWhz
	 HpteejIQ0lwFMRAvdwfFFRue7TS7vxVBkI9vrMuIocnYI/2htLPzTZO9F1QbPgwHEyoaU
	 si6bMjc8eJdtNOuawis+Fdt9LPfk0R8qSyjkmebdPQ4NcBw66NGrxkOov44x/t/YvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5838606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5838606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59c999af7so18775015ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075984; x=1798680784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=qkyLpb+WSfZ7oXhftiFKwRgUnE3X8zNgXoYt+8gM3QWE8+MkxlFRcXv9vdjuQew2Ic
         XPOaDUkpafsWq6Y2yGEl2SRtTKVTHAO8n/B0W09NgcFvOHClNJTRSskmLGuYKz7gI+ay
         3AsoimyxIZ88D07dt904vljeE6v6AxRvfJzr/FmIdnD/ve2SpVpGmiM+Cu+2wxQcpjo3
         SBONsRrQDYC/+gKmdp5BKF+exKuKmdaDhKOS3O05b2XVm8erE5LkQl1Hf/jgprQivwAp
         Nav8R1GKHCYpIhcnmhNNt4OWzJ+5qurcele0TFsSvx9nVVgoJm+6Ogmq3QTIL52YsRIz
         l6Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075984; x=1798680784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=aaawuzNrvjeUoDvKnTTrJ1mcAJZbzIlsVNP8m5odTnVp7jK3BecGbTiXJsakkFKyyC
         482s68lDc96+9j5w8pcR5fKHinghTIQZ20XNq8ktZsPk7dzDefgSF5YBhHUDdGKRDXz+
         c+GrTMMrZpdnd7K02yuvq+fyAj1lACZa+qwpYV5srwpdJPZmxLV1MjuFKY6Vwn2Ip2ZR
         KPqnc9M4lVdLujE0CNB7bRVjUjatzrNc5vt57qx89IOMMQ7kWod3f11DRJ5+QXm//5qj
         X5mA1FOQyY4xfvVhOQuVObm2g1BHrLp1r9NsUywlm22kwFYVMebMCn+TGiCpEdA8S10R
         aJRw==
X-Forwarded-Encrypted: i=1; AL+hErGU6lQuX7frqaHIUg85q3nHld7q9lp/HseIeQsd3Egfc+dk4gkONtCg66d32Xp1mL/GJO/sbewFpWO0css=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiOGEMWlW5EhD+chFCeHUhCeY3TMdi6nxI2Vv+w1HsGeCDWz/K
	scAagErf02G3ZfFoRczzZHiwGrtGv6OfeMzQ/LlKBC+Tm4EtSHDsn5we
X-Gm-Gg: AZFdTZfXq/a+Dh8+zJ26Hoh6UfUQIdeq19ejUgS4CH5ISfVcyfdK1YKSKnsDlkwuRZX
	FnkIjnfbXabUSn+Pap9ZryxFWHMZyvMIi9C1w2FvL/bWPNMuOWcyU2ove5K9/9aZDYTwKWdXxCT
	geqqarMjrmksmBqpuIpaJqVKiJ15K8prHMLdyfqDtE3R9sb6K8q27QAGf1IaTGD0+KaScoC6Zdv
	s2XMFnQIb6H6SQ74Vd+uz1T9jbzHApRkG+lCNJRgz7hFNwaYYBSA/z1x5F4tFFM0Ez8eRtL0/dv
	5AVHdkPAn22CUd5udAF71l/kYLozbX+pU52HKMdWK6scOuA6khHMIag63PpVZ25ut481gi8UbK8
	k44iy7pA1LZlfOXpMSh2NC9Ck7dGTW5fPKoPbczaImQ2SC8Guhj6iy3w2q9cV0Zbot4CyCCxTqn
	I/zPoKbgOye76A2iJTx4IKiQ9yVA4c0gZUFE3XOrJki4Ufmbh8immhv3zm6+CYIiXOFqwMipRQZ
	+o6vB5hxL/p2f+1ep2R0e6VslrFm2B0VPFpVSdb5pUk75HM9dAewRNZ9qGulvJxB+LaoLR+3hB/
	1vAF3J7418EC0cWSm+160TsKqy36RGeeZHC4iQMykMEJulhAmcoSt2F2rK+EIfn6TG1uvU+uJF7
	4K616b5OGdG6b1PB5IHFZ6MMvt0z+/MQreLzlv7hS68uV92n91mZDOxaliKbsYzVXvQrvnSZztD
	HSUnNlJOJ0xwi+8+IFA+p7iSdAkt+qxDWs1eSrt2oAOJ4akTpLAgxhvbW7xzisI2SKmAEEThjho
	S1wU59fPszb54W4oZSofZMzUslFlmi3KpCuRdfEeqsIMwsr59ihDdB3unjt9u/VE5XpwRu+xPOP
X-Received: by 2002:a17:90b:4c45:b0:3b9:d165:97e8 with SMTP id 98e67ed59e1d1-3bbbb4a13d9mr6794075a91.10.1798075983866;
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] scsi: target: iscsi: factor out iscsit_stop_kthreads()
Date: Thu, 24 Dec 2026 12:02:39 +1030
Message-Id: <43f05f8ba2ac0e5cdef5e10f7420e5312b047020.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <cover.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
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

iscsi_target_do_tx_login_io() stops the RX and TX kthreads and releases
the bitmap slot inline on its error path. A later patch needs the same
in iscsi_post_login_handler(), so move it to a helper next to
iscsit_start_kthreads().

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_login.c | 17 +++++++++++++++++
 drivers/target/iscsi/iscsi_target_login.h |  1 +
 drivers/target/iscsi/iscsi_target_nego.c  | 17 ++---------------
 3 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index fda04eb..77d4d0e 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -644,6 +644,23 @@ out_bitmap:
 	return ret;
 }
 
+void iscsit_stop_kthreads(struct iscsit_conn *conn)
+{
+	if (conn->rx_thread && conn->rx_thread_active) {
+		send_sig(SIGINT, conn->rx_thread, 1);
+		complete(&conn->rx_login_comp);
+		kthread_stop(conn->rx_thread);
+	}
+	if (conn->tx_thread && conn->tx_thread_active) {
+		send_sig(SIGINT, conn->tx_thread, 1);
+		kthread_stop(conn->tx_thread);
+	}
+	spin_lock(&iscsit_global->ts_bitmap_lock);
+	bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
+			      get_order(1));
+	spin_unlock(&iscsit_global->ts_bitmap_lock);
+}
+
 void iscsi_post_login_handler(
 	struct iscsi_np *np,
 	struct iscsit_conn *conn,
diff --git a/drivers/target/iscsi/iscsi_target_login.h b/drivers/target/iscsi/iscsi_target_login.h
index 03c7d69..02c5f6e 100644
--- a/drivers/target/iscsi/iscsi_target_login.h
+++ b/drivers/target/iscsi/iscsi_target_login.h
@@ -20,6 +20,7 @@ extern int iscsit_get_login_rx(struct iscsit_conn *, struct iscsi_login *);
 extern int iscsit_put_login_tx(struct iscsit_conn *, struct iscsi_login *, u32);
 extern void iscsit_free_conn(struct iscsit_conn *);
 extern int iscsit_start_kthreads(struct iscsit_conn *);
+extern void iscsit_stop_kthreads(struct iscsit_conn *);
 extern void iscsi_post_login_handler(struct iscsi_np *, struct iscsit_conn *, u8);
 extern void iscsi_target_login_sess_out(struct iscsit_conn *, bool, bool);
 extern int iscsi_target_login_thread(void *);
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscsi/iscsi_target_nego.c
index 9bd4a6a..cf81620 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -362,21 +362,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	return 0;
 
 err:
-	if (login->login_complete) {
-		if (conn->rx_thread && conn->rx_thread_active) {
-			send_sig(SIGINT, conn->rx_thread, 1);
-			complete(&conn->rx_login_comp);
-			kthread_stop(conn->rx_thread);
-		}
-		if (conn->tx_thread && conn->tx_thread_active) {
-			send_sig(SIGINT, conn->tx_thread, 1);
-			kthread_stop(conn->tx_thread);
-		}
-		spin_lock(&iscsit_global->ts_bitmap_lock);
-		bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
-				      get_order(1));
-		spin_unlock(&iscsit_global->ts_bitmap_lock);
-	}
+	if (login->login_complete)
+		iscsit_stop_kthreads(conn);
 	return -1;
 }
 
-- 
2.39.0.windows.2

