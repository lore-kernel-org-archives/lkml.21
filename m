Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986942;
	b=QR9xBwpOuKQks7sj6PKQNWy2lrXsrweA6fhAlt49QWaiyzEKLe3uoZw53MwcjYoZKJcL
	 2BdnXSC4gIo8CxPj8qjKrlBalhYa42mq7INetKPcaZgBwe4M+iJN2bRDvZVff+oU6a917
	 nsMRbQFGjLpVhxJ7yWY23NBaB62MQ1fmeZihBT/7iDlD50xBqz/0DXb1K5U+QCITlBNfQ
	 V0aajC1XbEWHTo++Qociu6c6N3CXDVxpUpoygIv2oOgrkAke4Cr6mrLtlLcr6iyeAmrxy
	 /WW7VpYdMOUd48akDKYjZRr6kQZRjygGmQbYlOJAwKQb7Q0oNIPrQM+RJwm6wfpfVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
	b=bvfOnHXgmuAXyHgBmanePckIsDe+I2tOtn+kVF77CEkAeb7fHpZ3zNmxPCuUNR5uWGrY
	 3LknRe/c6UPUB7K+nVZG6DuB7CC9NGQeiCQLspKRfxUs2JBbtRe9h/GdFQMhqSNQa9isM
	 CQhMibypaqIOzDHmSja6Wj6t3s/U0f5ys7bja1nDCySs5Osm6EgSsjw4RHy8mFBZNCsM3
	 E4BW7wqRg6GcMKcbcc0l0bpEvOn2Z3MVxD7rR7EkXNev0dyJw7DTBb6weEXPxpEXb4Wzw
	 xNgUH8Zkl7RrKI7i/euylcmzMSLfEkeob8FcHXbfHTgVaV37YbpWaPMlY65dGonpTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL+GMGHU;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECBC606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECBC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL+GMGHU
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f7672db1d2so3207015ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986941; x=1798591741; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
        b=xL+GMGHUZJoqVmY2JDuM+eShED8IShtl4MhmCX3Fw5JpqFkkOZ2KrcQiPmsBtHIILz
         491HTTKze/KPy9JG9nCJPJpm85aSB06IkOtKmwDcfg6LESPjvSfGWwXyVc8t1q9T5BlI
         onTitpOzCfPmfKx8oZp//GoMpbb516xPYJIiqolApROTayoKOQe4R3JkY5pmzjX1T0vZ
         fhqr1gQTOVFMd9MtbA/G4abU8XvyCz6UgPMlt8Cmc34cyUyLNjlHrvnWVyH6jL1cAwpm
         ixJgf4B9t9asrrt3Mc2o1v7Ink8xOI+cydFUKBtZ+nEOt3XzeLkHCxZLbzWNW3PQHNFk
         jX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986941; x=1798591741;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
        b=C5/0GOlXrUOWYKol28FYGpLHoucVT8nfF1PR2ttizJD2qV+YOJBTW7TmzIsVpj10fI
         kF/5G3SB9fHeE5fQbsK+Toew17V1eSjG7eYAIBp9whsDqym5Qz4DRkYhReuq5RtWH3fk
         VHogDzuIqrwDxvXISbk3hyzxSRi+BWZopBrKy4UNcldP/ABhNs/7IRWZiv1muXKaQlmz
         O4TlF5bLT2QfPM4KVga+ml5NISOwf/bcLP8Jc63pAufDaXE4IYYNxZOOgd0EVZ4ooQPh
         cBvNIaOGUCy5Gt86nSztmkUFV+Be9wzGLASUdtv5yECzn0qVds8A45eZH+WdMgOB0G6t
         PLBA==
X-Forwarded-Encrypted: i=1; AL+hErGU8tmr62CYu+mvmV7cZzb01yVh8hhtbjFz4wx4bI0LxIiHvyfv7dsmssawNiklplgYUhy5BZyCuRB7yE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmoIk8N7iGExEzoIPeVcWmVKOkLPvB6hSDVx0TVuxB8ZE8zNsM
	+eXz2//EphlZrZQUIkEUBjcw/SXO/G7EEDx5N/LtSPiJezyU1HLB/tP6
X-Gm-Gg: AZFdTZckYBrqJ9hmiDBtaCaoyixqJLBSYyZEYCbEcUzwwaVWM6q0KYEPxTNsQzdfnJJ
	PHTqPiGyQS7u2P7jy7vTUdmFF7a7v/dX5o3d+3f7XdKuT696FHd/aGzYaoFRgd/Y9fpMNOSU1mZ
	CSnJ0SSpjK1BPXI02sS4/RPKvSc+P0V3zjEplv0r++Phx49i4EzVZa8wbTamM941Di5YUTNVcut
	sLM7lA5c8l/EZEjDHMpKzaUR9aslGoHBwkLO/fBfyMDRId2rkz5iJ2xQto8WtliiKA/g8l5D9Ri
	mEVxuVhFXca/MQiR6+UfvhdnNPBuOPmqn8bKhpkFFZD5nZDMghtdWuQZRyZmcrEnqDILco2P1S5
	DBDkrYKrSvZ7iTFWbDxVVt77kUXYSWzRVUx0nWIPCEoo9PuJn7G4rfA4s5vPw3QtTiGf0kj0sx1
	pNC5qSZs1iq3iJbYrpCA5oqtuccLgDK0Q3CfcwdxQZbh2/zmMOMOREZIiTGGhB0r8TuKleQjlol
	J9ldHIspMI57wy9vwN4plpxWfSExToFgs8rUs7AU2ZMRnqUz3BEJ3xWQux7fxSwrHfNajYIUqws
	WIi/Nboo+a61wRZKhAQao1aydP2OJB6ZMEea9aQn64F29P0ZKZCZlw==
X-Received: by 2002:aa7:9319:0:b0:8f2:380a:6bf3 with SMTP id d2e1a72fcca58-8f274d98c90mr2430036b3a.6.1797986941160;
        Tue, 22 Dec 2026 16:49:01 -0800 (PST)
Received: from [127.0.1.1] ([137.132.214.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm9451293b3a.22.2026.12.22.16.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:49:00 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] xfs: update st_ctime on both inodes for all RENAME_EXCHANGE cases
Date: Wed, 23 Dec 2026 08:48:57 +0800
Message-ID: <179798693793.509060.16023690853914526031@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In xfs_dir_exchange_children(), ip1_flags and ip2_flags are only assigned
XFS_ICHGTIME_CHG inside the cross-directory directory-handling branches.
As a result, renameat2(..., RENAME_EXCHANGE) leaves st_ctime unchanged on
both exchanged inodes for all same-directory exchanges (file<->file,
file<->dir, dir<->dir) and for cross-directory file<->file exchanges,
updating st_ctime only when a directory moves across parents. This is
inconsistent with XFS's own comment in xfs_dir_exchange_children() noting
that userspace tools such as backups rely on ctime updates, as well as
with XFS plain rename(), ext4, and Btrfs.

Initialize ip1_flags and ip2_flags with XFS_ICHGTIME_CHG and always log
both exchanged inodes while preserving the existing cross-directory
st_mtime updates for moved directories. xfs_rename() already locks and
joins all participating inodes (src_dp, target_dp, src_ip, target_ip) to
the transaction under M_RES(mp)->tr_rename, which reserves log space for
five inodes via xfs_calc_inode_res(mp, 5) and already logs all four
inodes in the cross-directory directory-exchange case.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/xfs/libxfs/xfs_dir2.c b/fs/xfs/libxfs/xfs_dir2.c
index 0c0402a..eca5fc4 100644
--- a/fs/xfs/libxfs/xfs_dir2.c
+++ b/fs/xfs/libxfs/xfs_dir2.c
@@ -1053,8 +1053,8 @@ xfs_dir_exchange_children(
 	struct xfs_inode	*dp2 = du2->dp;
 	const struct xfs_name	*name2 = du2->name;
 	struct xfs_inode	*ip2 = du2->ip;
-	int			ip1_flags = 0;
-	int			ip2_flags = 0;
+	int			ip1_flags = XFS_ICHGTIME_CHG;
+	int			ip2_flags = XFS_ICHGTIME_CHG;
 	int			dp2_flags = 0;
 	int			error;
 
@@ -1090,14 +1090,7 @@ xfs_dir_exchange_children(
 				xfs_bumplink(tp, dp1);
 			}
 
-			/*
-			 * Although ip1 isn't changed here, userspace needs
-			 * to be warned about the change, so that applications
-			 * relying on it (like backup ones), will properly
-			 * notify the change
-			 */
-			ip1_flags |= XFS_ICHGTIME_CHG;
-			ip2_flags |= XFS_ICHGTIME_MOD | XFS_ICHGTIME_CHG;
+			ip2_flags |= XFS_ICHGTIME_MOD;
 		}
 
 		if (S_ISDIR(VFS_I(ip1)->i_mode)) {
@@ -1114,25 +1107,18 @@ xfs_dir_exchange_children(
 				xfs_bumplink(tp, dp2);
 			}
 
-			/*
-			 * Although ip2 isn't changed here, userspace needs
-			 * to be warned about the change, so that applications
-			 * relying on it (like backup ones), will properly
-			 * notify the change
-			 */
-			ip1_flags |= XFS_ICHGTIME_MOD | XFS_ICHGTIME_CHG;
-			ip2_flags |= XFS_ICHGTIME_CHG;
+			ip1_flags |= XFS_ICHGTIME_MOD;
 		}
 	}
 
-	if (ip1_flags) {
-		xfs_trans_ichgtime(tp, ip1, ip1_flags);
-		xfs_trans_log_inode(tp, ip1, XFS_ILOG_CORE);
-	}
-	if (ip2_flags) {
-		xfs_trans_ichgtime(tp, ip2, ip2_flags);
-		xfs_trans_log_inode(tp, ip2, XFS_ILOG_CORE);
-	}
+	/*
+	 * Always update ctime on both exchanged inodes so applications
+	 * relying on it (such as backup tools) observe the change.
+	 */
+	xfs_trans_ichgtime(tp, ip1, ip1_flags);
+	xfs_trans_log_inode(tp, ip1, XFS_ILOG_CORE);
+	xfs_trans_ichgtime(tp, ip2, ip2_flags);
+	xfs_trans_log_inode(tp, ip2, XFS_ILOG_CORE);
 	if (dp2_flags) {
 		xfs_trans_ichgtime(tp, dp2, dp2_flags);
 		xfs_trans_log_inode(tp, dp2, XFS_ILOG_CORE);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
