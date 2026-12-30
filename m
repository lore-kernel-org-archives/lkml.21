Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608696;
	b=vPInhMyja9AccI4maDTbbgL4OtwczLotg3EsDcPKQe7OuRgGHwiQdk+9toZLPwuB8zDW
	 yrIjX2K3awu5hv1yJu9asn2lgpMHKSHbBe4Z0Ov0cqJMuo2+fXiJ/oemJQUxISh3ORLO0
	 +Luxvg7hAMbJCTRo+mDvSi02dMJvfqCRLwAcCm2xinWWbwXFKpd8RypgPyixOpePuBg5X
	 PUh6TztWR6DVAg9ws1q2AIgN66gvVmqs8u/t+9Gc/gxSzSECQqb0kuneyCYlV4ACENROm
	 3Kws1zsljp+/sYOQWdxImRvlyk9G4tL/DrlEl30iqScE8NSaou6hWiXLpbueFKlk0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
	b=jKdTp1OUrCBETHhfTux9Pcpb7Da5isTVSl89oLRzCns7AvnequDs4Ac7WUA5jGjM1J+U
	 hWHm98tckYr78clJYdNx9xsx4bQQVKCRBBD9c3P5gJlYayx2BOyQuzmVAi+IcqIDyFmLf
	 J2GpEHaTIbDc98CZClVTYfbPevLFi7zx7nxYNbwDEg1g4/4up7c27Gq/ZKkqe3cv4tS8b
	 /qq1kqkL37LbRxkr/ms6Vc05r+SitD6xNU27CL/RVpPXMue8qyZLU5tVcKzVSyN82sMgu
	 fK/I87kg6otTWyHzvxWtfLapZJnWl+Tfv3JVbTEVb84E3g8sv/pfl2UsAUwISFsDqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKQynkMk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDAD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKQynkMk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so37332185ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608696; x=1799213496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
        b=KKQynkMkCfKA3tMW5k+vlXpfxNGueOHG1WbEVRPLdz039UhsjWTHYCRub7fGEIBMUI
         DjLDgTszK2NqBI6MXxyKQnq6FrYjwBliTg9UMtcgNKOilzC4WJnjC4YU6Qjylietc6v4
         /tAHV75K7jQSNquvdosdYlDTgMCK+QmhCSy+vlN4nbToFOb2edy2QZ/3LnltBXS91hkG
         6Ht+8sCy+jjaoO08zbpMVHEWWW/GwRQZ04Z7eT2PfZJYrP5hCjS7HS7wSxFhmOqsoHc/
         Hd6C2uYAiyme+dxQy3X5VD+qlnOdfgaSntvAiy4sdr6AsA7U4LBPbS4f63CkHSdVi9pt
         o2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608696; x=1799213496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
        b=zSuUZhRlFdPwAF/3u4wGYMGVovQlg63s0rg9eTlkUdVGDwd5Z5vNUCqJ8D9bIC1SiH
         iKPU8X6CutFs19d2/WgoyrwWKQ5CfTJq69ESdcOVr2UlGpjia6AYWJxUxM0eD5eciTLr
         zONrT3BcD6Qvnme9iBw0ywwGbfjaqQUyFHpgzDvf3f3UzvVlnEE3VFVoC9H0dUzvEL9+
         5SEMPk8NCCMkhkXYNMhVR85szCnZGR+kyR+BD9qZ3v0HadxfmL53yjdGqsq9nfyJ3Hh8
         +H2jGrX8f2PG3lQHI+wedUNtN32CYCnSry8g82O3JZaU304KCT+ywfCQwRF0Kf3iEaUR
         XBRA==
X-Forwarded-Encrypted: i=1; AL+hErG5PPfcaSHePhYvdP7ctaL7VY7tjMkgHhpUgTLvL5FJ92TeAbvDMamoQrlCxTglrUmes/YVijmXd7VCXjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTaV5jSBVrQvjkVRx9WZ2c9WQ9dALnpaHSigzle3mpsPdCg/+w
	4zDSAPIf2+XJPeAvHMRLxtTVnJxcAOijGFuBjoCouVV3xMrlyykm6x7Cq7xL6Bds2a8veA==
X-Gm-Gg: AZFdTZf78mObIzmR+fGEyk0/7QfcDNjjAOUzoPB4OELqKryV5Bhsvnz0iOqB03frBh4
	Z27Mrgnjbz9qfACmOVPwgql5FyctXEXjiAglpL59dXqCXMAfaVLoZPIj5ClNV5fvlKAv1MUun75
	gP+Kb4A7AKRXITAQc7v2NvL883me9Ga6Wcjjza8ueJuCGdn01pjicaJLUbvlcrkUh6P0wRm9SXC
	UodbC7k/NfZoBc8hzjXJKeuh3ZNveh6MHUE8XJlA5OnRnNZtGjhyFCftV+hUv0R5FNF/BACoCfp
	CEc0LE9Llh4KPzCkOI+631hEC7y01oy2SIYU8Z9IHcmxfLvVSOuYYq2nxLk+xpvJNVIdC2QUsd6
	gKMPFYSaU5nadhRIM3WaMLc78R3cpkb+BOqgX7mGGMDrrAySu6/j7OrvnJtD93/MbHQcVMsSaaO
	bFm54TKoEW9Q2Fn8dsIVHeaOY098sVwtjQip5vLi+u1OW3SDync1uNq5+lqY+XYPe4ssyKwXhBk
	nwZ53qKL7kzL68TcpXTa+ijkOcsh4L11ZS7xPTRrYMGikZwfn8cufg215I91qoKDkmE2gtBj8Or
	9f9vVyBrrN7Q+aUk21BJJGDmt5Qki7bOGdWs7ytuxN61jILF8MDvZDTC9jRZj8/033FdQPL3SEQ
	hKkbPWbBssjxDLuJmaE60AaF7JdkgZDr6ng2/WHzczBPnYvFJzlEaBx+NLbpSZohKUA3mM7F66b
	dL3RePe6iRKtqF0L59SMzIV5gjibMRAgw=
X-Received: by 2002:a17:902:e84f:b0:2f7:7797:d05 with SMTP id d9443c01a7336-2f777970e9amr150420705ad.39.1798608695450;
        Tue, 29 Dec 2026 21:31:35 -0800 (PST)
Received: from jayce.internal ([116.124.66.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm222275065ad.19.2026.12.29.21.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:31:33 -0800 (PST)
From: Jechol Lee <mr.jechol@gmail.com>
To: john.johansen@canonical.com,
	georgia.garcia@canonical.com
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] apparmor: fix dentry reference leak on namespace mkdir
Date: Wed, 30 Dec 2026 14:31:28 +0900
Message-ID: <20261230053128.1083050-1-mr.jechol@gmail.com>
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

__aafs_setup_d_inode() takes a reference on the dentry it initializes.
For dentries created through aafs_create(), simple_done_creating() now
drops the lookup reference, leaving exactly one reference owned by
AppArmor, which aafs_remove() releases.

However, ns_mkdir_op() also passes the dentry through __aafs_ns_mkdir(),
which takes a second reference in the non-NULL dentry path. On rmdir,
aafs_remove() only releases one of them, leaking one dentry and its
inode for every namespace created and removed through mkdir/rmdir.

Make __aafs_setup_d_inode() just initialize the inode and move the
dentry reference acquisition to aafs_create(), where the returned
reference is needed. This leaves __aafs_ns_mkdir()'s dget() as the
single persistent reference for mkdir-created namespaces and keeps the
existing reference for the root namespace dentry.

Fixes: 5c6c7ae93236 ("Apparmor: Use simple_start_creating() / simple_done_creating()")
Cc: stable@vger.kernel.org
Signed-off-by: Jechol Lee <mr.jechol@gmail.com>
---
Tested on v7.3.11 with QEMU (tinyconfig, AppArmor enabled) by creating
and removing a policy namespace with 140 profiles each round:

- before the fix, inode and dentry counts increased by 1 per cycle
  (8 cycles: inode 1393 -> 1400, dentry 1387 -> 1394)
- after the fix, counts remained constant across 40 cycles
  (inode 1392, dentry 1386 after every removal)

 security/apparmor/apparmorfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index 6e5a3cf..6f15ea1 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -316,7 +316,6 @@ static int __aafs_setup_d_inode(struct inode *dir, struct dentry *dentry,
 		inode->i_fop = fops;
 	}
 	d_instantiate(dentry, inode);
-	dget(dentry);
 
 	return 0;
 }
@@ -366,6 +365,8 @@ static struct dentry *aafs_create(const char *name, umode_t mode,
 	}
 
 	error = __aafs_setup_d_inode(dir, dentry, mode, data, link, fops, iops);
+	if (!error)
+		dget(dentry);
 	simple_done_creating(dentry);
 	if (error)
 		goto fail;
-- 
2.53.0

